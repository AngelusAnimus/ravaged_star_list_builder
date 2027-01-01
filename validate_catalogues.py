#!/usr/bin/env python3
"""Validate Ravaged Star New Recruit XML catalogues against the shared GST.

Run from the repository root:
    python validate_catalogues.py

The validator checks structural integrity and cross-file references. It does not
replace importing the catalogues into New Recruit or testing roster behavior.
Only Python's standard library is required.
"""
from __future__ import annotations

import argparse
import sys
import xml.etree.ElementTree as ET
from collections import Counter
from pathlib import Path

CATALOGUES = {
    "Gorkog": "Gorkog_rules.cat",
    "Veil-Touched": "Veil_Touched_rules.cat",
    "Immari": "Immari_rules.cat",
    "Steel Specters": "Steel_Specters_rules.cat",
}

UNIT_CHARACTERISTICS = {
    "MOV", "W", "DEF", "LD", "Models", "Base Size", "Unique",
}
WEAPON_CHARACTERISTICS = {
    "RNG", "ATT", "ACC", "AP", "DMG", "Special Rules",
}
ID_PREFIX = "rs"


def local_name(tag: str) -> str:
    return tag.rsplit("}", 1)[-1]


def children_named(node: ET.Element, wanted: str) -> list[ET.Element]:
    return [child for child in node if local_name(child.tag) == wanted]


def descendants_named(node: ET.Element, wanted: str) -> list[ET.Element]:
    return [child for child in node.iter() if local_name(child.tag) == wanted]


def element_text(node: ET.Element | None) -> str:
    return "" if node is None or node.text is None else node.text.strip()


def check_reference(
    report,
    source: str,
    element: ET.Element,
    attribute: str,
    valid_ids: set[str],
    label: str,
) -> None:
    value = element.get(attribute)
    if value and value not in valid_ids:
        report.error(
            f"{source}: {label} references missing {attribute} '{value}'"
        )


class Report:
    def __init__(self) -> None:
        self.errors: list[str] = []
        self.warnings: list[str] = []
        self.lines: list[str] = []

    def error(self, message: str) -> None:
        self.errors.append(message)

    def warning(self, message: str) -> None:
        self.warnings.append(message)

    def info(self, message: str) -> None:
        self.lines.append(message)


def validate(root_dir: Path) -> Report:
    report = Report()
    gst_path = root_dir / "Ravaged_Star.gst"

    if not gst_path.is_file():
        report.error(f"Missing shared game system: {gst_path}")
        return report

    try:
        gst_root = ET.parse(gst_path).getroot()
    except (ET.ParseError, OSError) as exc:
        report.error(f"Could not parse {gst_path}: {exc}")
        return report

    if local_name(gst_root.tag) != "gameSystem":
        report.error(f"{gst_path}: root element is not gameSystem")
        return report

    gst_ids_list = [
        node.get("id") for node in gst_root.iter() if node.get("id")
    ]
    gst_duplicates = [
        value for value, count in Counter(gst_ids_list).items() if count > 1
    ]
    if gst_duplicates:
        report.error(
            f"{gst_path}: duplicate IDs: {', '.join(sorted(gst_duplicates))}"
        )
    gst_ids = set(gst_ids_list)
    gst_rule_ids = {
        node.get("id") for node in gst_root.iter()
        if local_name(node.tag) == "rule" and node.get("id")
    }
    gst_id = gst_root.get("id")
    gst_revision = gst_root.get("revision")
    if not gst_id or not gst_revision:
        report.error(f"{gst_path}: missing game system ID or revision")
    report.info(
        f"Shared system: {gst_root.get('name', gst_path.name)} "
        f"(revision {gst_revision}; {len(gst_ids)} unique IDs)"
    )

    for faction, filename in CATALOGUES.items():
        path = root_dir / filename
        if not path.is_file():
            report.error(f"Missing {faction} catalogue: {path}")
            continue
        try:
            cat_root = ET.parse(path).getroot()
        except (ET.ParseError, OSError) as exc:
            report.error(f"Could not parse {path}: {exc}")
            continue

        source = path.name
        if local_name(cat_root.tag) != "catalogue":
            report.error(f"{source}: root element is not catalogue")
            continue

        if cat_root.get("gameSystemId") != gst_id:
            report.error(
                f"{source}: gameSystemId does not match Ravaged_Star.gst"
            )
        if cat_root.get("gameSystemRevision") != gst_revision:
            report.error(
                f"{source}: gameSystemRevision {cat_root.get('gameSystemRevision')} "
                f"does not match GST revision {gst_revision}"
            )
        revision = cat_root.get("revision")
        if not revision or not revision.isdigit():
            report.error(f"{source}: catalogue revision is missing or not numeric")

        ids_list = [
            node.get("id") for node in cat_root.iter() if node.get("id")
        ]
        duplicates = [
            value for value, count in Counter(ids_list).items() if count > 1
        ]
        if duplicates:
            report.error(
                f"{source}: duplicate IDs: {', '.join(sorted(duplicates))}"
            )
        cat_ids = set(ids_list)

        # Catalogue entry links must target an entry defined in this catalogue.
        selection_entry_ids = {
            node.get("id") for node in descendants_named(cat_root, "selectionEntry")
            if node.get("id")
        }
        entry_links = descendants_named(cat_root, "entryLink")
        for link in entry_links:
            target_type = link.get("type", "selectionEntry")
            valid_targets = selection_entry_ids if target_type == "selectionEntry" else cat_ids
            check_reference(report, source, link, "targetId", valid_targets, "entryLink")

        # InfoLinks must point to shared GST rules; categories must exist in the GST.
        for link in descendants_named(cat_root, "infoLink"):
            check_reference(report, source, link, "targetId", gst_rule_ids, "infoLink")
        for link in descendants_named(cat_root, "categoryLink"):
            check_reference(report, source, link, "targetId", gst_ids, "categoryLink")

        # Profile schemas, characteristics, costs, and modifier fields are GST-defined.
        for profile in descendants_named(cat_root, "profile"):
            check_reference(report, source, profile, "typeId", gst_ids, "profile")
        for characteristic in descendants_named(cat_root, "characteristic"):
            check_reference(
                report, source, characteristic, "typeId", gst_ids, "characteristic"
            )
        for cost in descendants_named(cat_root, "cost"):
            check_reference(report, source, cost, "typeId", gst_ids, "cost")
        for modifier in descendants_named(cat_root, "modifier"):
            check_reference(report, source, modifier, "field", gst_ids, "modifier")
        for condition in descendants_named(cat_root, "condition"):
            check_reference(
                report, source, condition, "childId", cat_ids, "condition"
            )

        unit_entries = [
            entry for entry in descendants_named(cat_root, "selectionEntry")
            if entry.get("type") == "unit"
        ]
        weapon_profiles = [
            profile for profile in descendants_named(cat_root, "profile")
            if profile.get("typeName") == "Weapon"
        ]
        selection_groups = descendants_named(cat_root, "selectionEntryGroup")

        for entry in unit_entries:
            entry_name = entry.get("name", "(unnamed unit)")
            profiles = descendants_named(entry, "profile")
            unit_profiles = [
                profile for profile in profiles if profile.get("typeName") == "Unit"
            ]
            if not unit_profiles:
                report.error(f"{source}: unit '{entry_name}' has no Unit profile")
            for profile in unit_profiles:
                names = {
                    characteristic.get("name")
                    for characteristic in descendants_named(profile, "characteristic")
                }
                missing = sorted(UNIT_CHARACTERISTICS - names)
                if missing:
                    report.error(
                        f"{source}: Unit profile '{profile.get('name', entry_name)}' "
                        f"is missing characteristics: {', '.join(missing)}"
                    )

            entry_profiles = [
                profile
                for section in children_named(entry, "profiles")
                for profile in children_named(section, "profile")
            ]
            boosts_profiles = [
                profile for profile in entry_profiles
                if profile.get("name") == "Boosts"
            ]
            special_rule_profiles = [
                profile for profile in entry_profiles
                if profile.get("name") == "Special Rules"
            ]
            if len(boosts_profiles) != 1:
                report.error(
                    f"{source}: unit '{entry_name}' must have exactly one Boosts profile"
                )
            if len(special_rule_profiles) > 1:
                report.error(
                    f"{source}: unit '{entry_name}' has duplicate Special Rules profiles"
                )
            for ability_profile in [
                profile for profile in entry_profiles
                if profile.get("typeName") == "Abilities"
            ]:
                descriptions = [
                    characteristic
                    for characteristic in descendants_named(ability_profile, "characteristic")
                    if characteristic.get("name") == "Description"
                ]
                if len(descriptions) != 1 or not element_text(descriptions[0]):
                    report.error(
                        f"{source}: Abilities profile '{ability_profile.get('name', entry_name)}' "
                        f"must have one non-empty Description characteristic"
                    )

            if not children_named(entry, "categoryLinks"):
                report.error(
                    f"{source}: unit '{entry_name}' has no categoryLinks section"
                )
            if not children_named(entry, "costs") or not any(
                cost.get("name") == "pts"
                for costs in children_named(entry, "costs")
                for cost in children_named(costs, "cost")
            ):
                report.error(f"{source}: unit '{entry_name}' has no pts cost")

            unique_values = [
                element_text(characteristic)
                for profile in unit_profiles
                for characteristic in descendants_named(profile, "characteristic")
                if characteristic.get("name") == "Unique"
            ]
            is_unique = any(value.casefold() in {"yes", "true", "1"} for value in unique_values)
            if is_unique:
                constraints = [
                    constraint
                    for section in children_named(entry, "constraints")
                    for constraint in children_named(section, "constraint")
                ]
                has_roster_max_one = any(
                    constraint.get("field") == "selections"
                    and constraint.get("scope") == "roster"
                    and constraint.get("type") == "max"
                    and constraint.get("value") in {"1", "1.0"}
                    for constraint in constraints
                )
                if not has_roster_max_one:
                    report.error(
                        f"{source}: Unique unit '{entry_name}' lacks a roster-wide max-one constraint"
                    )

        for group in selection_groups:
            group_name = group.get("name", "(unnamed)")
            group_constraints = [
                constraint
                for section in children_named(group, "constraints")
                for constraint in children_named(section, "constraint")
                if constraint.get("field") == "selections"
                and constraint.get("scope") == "parent"
            ]
            minimums: list[float] = []
            maximums: list[float] = []
            for constraint in group_constraints:
                try:
                    value = float(constraint.get("value"))
                except (TypeError, ValueError):
                    report.error(
                        f"{source}: selection group '{group_name}' "
                        f"has a missing or non-numeric selection constraint value"
                    )
                    continue
                if constraint.get("type") == "min":
                    minimums.append(value)
                elif constraint.get("type") == "max":
                    maximums.append(value)

            if minimums and maximums and max(minimums) > min(maximums):
                report.error(
                    f"{source}: selection group '{group_name}' "
                    f"has a minimum greater than its maximum"
                )

        for profile in weapon_profiles:
            names = {
                characteristic.get("name")
                for characteristic in descendants_named(profile, "characteristic")
            }
            missing = sorted(WEAPON_CHARACTERISTICS - names)
            if missing:
                report.error(
                    f"{source}: Weapon profile '{profile.get('name', '(unnamed)')}' "
                    f"is missing characteristics: {', '.join(missing)}"
                )

        # Each unit selectionEntry should be exposed through one top-level entryLink.
        root_links_section = next(
            (child for child in cat_root if local_name(child.tag) == "entryLinks"),
            None,
        )
        top_level_targets = []
        if root_links_section is not None:
            top_level_targets = [
                link.get("targetId")
                for link in children_named(root_links_section, "entryLink")
                if link.get("targetId")
            ]
        target_counts = Counter(top_level_targets)
        for entry in unit_entries:
            entry_id = entry.get("id")
            if target_counts[entry_id] == 0:
                report.error(
                    f"{source}: unit '{entry.get('name', entry_id)}' is not exposed by a top-level entryLink"
                )
            elif target_counts[entry_id] > 1:
                report.error(
                    f"{source}: unit '{entry.get('name', entry_id)}' has multiple top-level entryLinks"
                )

        report.info(
            f"{faction}: revision {revision}; {len(unit_entries)} unit entries; "
            f"{len(weapon_profiles)} weapon profiles; {len(selection_groups)} selection groups; "
            f"{len(cat_ids)} unique IDs"
        )

    return report


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Validate Ravaged Star New Recruit catalogues."
    )
    parser.add_argument(
        "--root",
        type=Path,
        default=Path(__file__).resolve().parent,
        help="Repository root (defaults to the directory containing this script).",
    )
    args = parser.parse_args()

    report = validate(args.root.resolve())
    for line in report.lines:
        print(f"PASS  {line}")
    for warning in report.warnings:
        print(f"WARN  {warning}")
    for error in report.errors:
        print(f"FAIL  {error}")

    if report.errors:
        print(f"\nValidation failed: {len(report.errors)} error(s).")
        return 1
    print("\nValidation passed: no structural or reference errors found.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
