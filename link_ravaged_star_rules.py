#!/usr/bin/env python3
"""Link every Ravaged Star universal-rule keyword variant to shared .gst rules.

Usage:
  python link_ravaged_star_rules.py Veil_Touched.cat Ravaged_Star.gst -o Veil_Touched_rules.cat

The source catalogue is not overwritten unless the output path is the same as the
input path. Re-running the script is safe: existing links are preserved and only
missing rule-name variants are added.
"""
from pathlib import Path
import argparse
import re
import uuid
import xml.etree.ElementTree as ET

CAT_NS = "http://www.battlescribe.net/schema/catalogueSchema"
ET.register_namespace("", CAT_NS)


def local(tag: str) -> str:
    return tag.rsplit("}", 1)[-1]


def number_pattern() -> str:
    return r"\d+(?:\.\d+)?"


def inch_marker_pattern() -> str:
    # Source data and PDFs have used several equivalent inch glyphs.
    return r"(?:\"|”|“|″|''|’’|′′|′|'|’)?"


def build_pattern(template: str) -> re.Pattern[str]:
    """Convert a generic rule name containing X placeholders into a matcher."""
    if template == "Heal (Unit Type or Name, X)":
        return re.compile(
            rf"(?<![\w-])Heal\s*\(\s*[^,)]+\s*,\s*{number_pattern()}\s*\)(?![\w-])",
            re.I,
        )

    pattern = re.escape(template)
    replacements = [
        (re.escape("X+, Y"), rf"{number_pattern()}\s*\+\s*,\s*{number_pattern()}"),
        (re.escape("X, Y"), rf"{number_pattern()}\s*,\s*{number_pattern()}"),
        (re.escape('X"'), rf"{number_pattern()}\s*{inch_marker_pattern()}"),
        (re.escape("X+"), rf"{number_pattern()}\s*\+"),
        (re.escape("X"), number_pattern()),
    ]
    for token, replacement in replacements:
        pattern = pattern.replace(token, replacement)
    return re.compile(r"(?<![\w-])" + pattern + r"(?![\w-])", re.I)


def stable_link_id(entry_id: str, rule_id: str, display_name: str) -> str:
    key = f"ravaged-star:{entry_id}:{rule_id}:{display_name.casefold()}"
    return str(uuid.uuid5(uuid.NAMESPACE_URL, key))


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("catalogue", type=Path)
    parser.add_argument("system", type=Path)
    parser.add_argument("-o", "--output", type=Path, required=True)
    args = parser.parse_args()

    system_root = ET.parse(args.system).getroot()
    system_id = system_root.get("id")
    system_revision = system_root.get("revision", "1")
    rules_parent = next((e for e in system_root if local(e.tag) == "sharedRules"), None)
    if rules_parent is None:
        raise SystemExit("The supplied .gst has no sharedRules section.")

    rules: list[tuple[str, str, re.Pattern[str]]] = []
    for rule in rules_parent:
        if local(rule.tag) != "rule":
            continue
        name, rule_id = rule.get("name", ""), rule.get("id", "")
        if name and rule_id:
            rules.append((name, rule_id, build_pattern(name)))

    cat_tree = ET.parse(args.catalogue)
    cat_root = cat_tree.getroot()
    if cat_root.get("gameSystemId") != system_id:
        raise SystemExit(
            f"System mismatch: catalogue uses {cat_root.get('gameSystemId')}, .gst uses {system_id}"
        )

    cat_root.set("gameSystemRevision", system_revision)
    try:
        cat_root.set("revision", str(int(cat_root.get("revision", "1")) + 1))
    except ValueError:
        cat_root.set("revision", "2")

    units_seen = 0
    links_added = 0
    variants_linked = 0

    for entry in cat_root.iter():
        if local(entry.tag) != "selectionEntry" or entry.get("type") != "unit":
            continue
        units_seen += 1
        profile_text = "\n".join(
            node.text or "" for node in entry.iter() if local(node.tag) == "characteristic"
        )

        # Keep every distinct displayed variant (e.g. Impact (1) AND Impact (2)).
        # The old helper keyed only by the shared rule ID and silently dropped later
        # values of the same parameterized rule on a unit.
        found: dict[tuple[str, str], str] = {}
        for _name, rule_id, pattern in rules:
            for match in pattern.finditer(profile_text):
                display_name = re.sub(r"\s+", " ", match.group(0)).strip()
                found[(rule_id, display_name.casefold())] = display_name

        # The source card data represents leader-dependent options as "Option - ...".
        if re.search(r"\bOption\s*[-:]", profile_text, re.I):
            option = next(((name, rid) for name, rid, _ in rules if name == "Options"), None)
            if option:
                found[(option[1], "options")] = "Options"

        if not found:
            continue

        info_links = next((child for child in entry if local(child.tag) == "infoLinks"), None)
        if info_links is None:
            info_links = ET.Element(f"{{{CAT_NS}}}infoLinks")
            # Standard catalogue order: profiles, infoLinks, categoryLinks, costs.
            insert_at = len(entry)
            for index, child in enumerate(entry):
                if local(child.tag) in ("categoryLinks", "costs"):
                    insert_at = index
                    break
            entry.insert(insert_at, info_links)

        existing = {
            (child.get("targetId", ""), re.sub(r"\s+", " ", child.get("name", "")).strip().casefold())
            for child in info_links
            if local(child.tag) == "infoLink"
        }

        for (rule_id, display_key), display_name in sorted(
            found.items(), key=lambda item: (item[1].casefold(), item[0][0])
        ):
            if (rule_id, display_key) in existing:
                continue
            ET.SubElement(
                info_links,
                f"{{{CAT_NS}}}infoLink",
                {
                    "name": display_name,
                    "id": stable_link_id(entry.get("id", ""), rule_id, display_name),
                    "hidden": "false",
                    "targetId": rule_id,
                    "type": "rule",
                },
            )
            links_added += 1
            existing.add((rule_id, display_key))
        variants_linked += len(found)

    ET.indent(cat_tree, space="  ")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    cat_tree.write(args.output, encoding="UTF-8", xml_declaration=True)
    print(
        f"Updated {args.output}: scanned {units_seen} unit entries; "
        f"found {variants_linked} rule variants; added {links_added} links."
    )


if __name__ == "__main__":
    main()
