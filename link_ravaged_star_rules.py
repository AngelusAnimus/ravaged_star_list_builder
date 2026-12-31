#!/usr/bin/env python3
"""Link Ravaged Star universal special rules in a faction .cat to the shared rules in .gst.

Usage:
  python link_ravaged_star_rules.py Veil_Touched.cat Ravaged_Star.gst -o Veil_Touched_rules.cat

The source catalogue is not overwritten unless you use the same path for -o.
"""
from pathlib import Path
import argparse, re, uuid, xml.etree.ElementTree as ET

CAT_NS = "http://www.battlescribe.net/schema/catalogueSchema"
GST_NS = "http://www.battlescribe.net/schema/gameSystemSchema"
ET.register_namespace("", CAT_NS)

def local(tag):
    return tag.rsplit("}", 1)[-1]

def build_pattern(template):
    if template == "Heal (Unit Type or Name, X)":
        return re.compile(r"(?<![\w-])Heal\s*\(\s*[^)]*,\s*\d+(?:\.\d+)?\s*\)", re.I)
    s = re.escape(template)
    # Replace longer placeholders first.
    replacements = [
        (re.escape("X+, Y"), r"\d+\+\s*,\s*\d+(?:\.\d+)?"),
        (re.escape("X, Y"), r"\d+(?:\.\d+)?\s*,\s*\d+(?:\.\d+)?"),
        (re.escape('X+'), r"\d+\+"),
        (re.escape('X"'), r"\d+(?:\.\d+)?\s*[\"”]"),
        (re.escape("X"), r"\d+(?:\.\d+)?"),
    ]
    for token, replacement in replacements:
        s = s.replace(token, replacement)
    return re.compile(r"(?<![\w-])" + s + r"(?![\w-])", re.I)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("catalogue", type=Path)
    ap.add_argument("system", type=Path)
    ap.add_argument("-o", "--output", type=Path, required=True)
    args = ap.parse_args()

    system_root = ET.parse(args.system).getroot()
    system_id = system_root.get("id")
    system_revision = system_root.get("revision", "1")
    rules_parent = next((e for e in system_root if local(e.tag) == "sharedRules"), None)
    if rules_parent is None:
        raise SystemExit("The supplied .gst has no sharedRules section.")
    rules = []
    for r in rules_parent:
        if local(r.tag) != "rule":
            continue
        name, rid = r.get("name", ""), r.get("id", "")
        if name and rid:
            rules.append((name, rid, build_pattern(name)))

    cat_tree = ET.parse(args.catalogue)
    cat_root = cat_tree.getroot()
    if cat_root.get("gameSystemId") != system_id:
        raise SystemExit(f"System mismatch: catalogue uses {cat_root.get('gameSystemId')}, .gst uses {system_id}")
    cat_root.set("gameSystemRevision", system_revision)
    try:
        cat_root.set("revision", str(int(cat_root.get("revision", "1")) + 1))
    except ValueError:
        cat_root.set("revision", "2")

    units_seen = 0
    links_added = 0
    for entry in cat_root.iter():
        if local(entry.tag) != "selectionEntry" or entry.get("type") != "unit":
            continue
        units_seen += 1
        profile_text = "\n".join((node.text or "") for node in entry.iter() if local(node.tag) == "characteristic")
        found = {}
        for name, rid, pattern in rules:
            matches = list(pattern.finditer(profile_text))
            if matches:
                # Preserve the actual parameterized keyword as printed on the unit/weapon/boost profile.
                found.setdefault(rid, matches[0].group(0))
        # The rulebook describes the Options keyword as the choice among leader-dependent bonuses.
        # Pilot catalogues express those choices as "Option - ..." text, so detect that form too.
        if re.search(r"\bOption\s*[-:]", profile_text, re.I):
            opt = next(((name, rid) for name, rid, _ in rules if name == "Options"), None)
            if opt:
                found.setdefault(opt[1], "Options")

        info = next((c for c in entry if local(c.tag) == "infoLinks"), None)
        if info is None and found:
            info = ET.Element(f"{{{CAT_NS}}}infoLinks")
            # XML order: after profiles, before categoryLinks / costs.
            insert_at = len(entry)
            for i, child in enumerate(entry):
                if local(child.tag) in ("categoryLinks", "costs"):
                    insert_at = i
                    break
            entry.insert(insert_at, info)
        if info is None:
            continue
        existing = {e.get("targetId") for e in info if local(e.tag) == "infoLink"}
        for rid, display_name in sorted(found.items(), key=lambda kv: kv[1].casefold()):
            if rid in existing:
                continue
            link_id = str(uuid.uuid5(uuid.NAMESPACE_URL, f"ravaged-star:{entry.get('id')}:{rid}"))
            ET.SubElement(info, f"{{{CAT_NS}}}infoLink", {
                "name": display_name,
                "id": link_id,
                "hidden": "false",
                "targetId": rid,
                "type": "rule"
            })
            links_added += 1

    ET.indent(cat_tree, space="  ")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    cat_tree.write(args.output, encoding="UTF-8", xml_declaration=True)
    print(f"Updated {args.output}: scanned {units_seen} unit entries; added {links_added} shared-rule links.")

if __name__ == "__main__":
    main()