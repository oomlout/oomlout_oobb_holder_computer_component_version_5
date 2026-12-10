"""Sourced datums in mm: X across drive, Y away from SATA rear, Z from base."""
import copy


def get_drive(**kwargs):
    oomp_id = kwargs.get("oomp_id", "computer_component_hard_drive_2_5_inch")
    ddict_drives = []
    ddict_drives.append({
        "oomp_id": "computer_component_hard_drive_2_5_inch",
        "width_mm": 69.85,
        "length_mm": 100.35,
        "height_mm": 7.0,
        "width_max_mm": 70.10,
        "length_max_mm": 100.55,
        "bottom_x_mm": [-30.86, 30.86],
        "bottom_y_from_rear_mm": [14.0, 90.6],
        "screw": "m3",
        "thread": "M3 x 0.5",
        "target_engagement_mm": 2.5,
        "source_url": "https://www.seagate.com/www-content/product-content/seagate-laptop-fam/barracuda_25/en-us/docs/100807728h.pdf",
        "source_detail": "100807728 Rev H, section 3.4 and Figure 6, printed p.24 (PDF p.25). 61.72 mm cross spacing also tabulated in Marathon manual A29. Generic mounting pattern; 7 mm reference envelope, not every 2.5-inch height.",
        "pattern_source_url": "https://www.seagate.com/support/disc/manuals/ata/2250pma.pdf#page=30",
    })
    ddict_drives.append({
        "oomp_id": "computer_component_hard_drive_3_5_inch",
        "width_mm": 101.60,
        "length_mm": 147.00,
        "height_mm": 26.11,
        "width_max_mm": 101.85,
        "length_max_mm": 147.00,
        "bottom_x_mm": [-47.625, 47.625],
        "bottom_y_from_rear_mm": [41.28, 85.73],
        "side_y_from_rear_mm": [28.50, 70.11, 130.10],
        "side_z_mm": 6.35,
        "screw": "unc_6_32",
        "thread": "6-32 UNC",
        "countersink_source_url": "https://www.pencomsf.com/site/assets/product-catalogs/screws/screws-catalog.pdf#page=23",
        "max_penetration_mm": 3.8,
        "source_url": "https://www.seagate.com/www-content/product-content/video_3_5_pipeline-fam/pipeline-hd/video-3-5-hdd/en-us/docs/100805921a.pdf",
        "source_detail": "100805921 Rev A, Figure 2, printed p.22 (PDF p.23). Four-hole legacy bottom pattern; not a universal high-capacity-drive pattern.",
    })
    for drive in ddict_drives:
        if drive["oomp_id"] == oomp_id:
            return copy.deepcopy(drive)
    raise ValueError(f"Unknown generic drive OOMP ID: {oomp_id}")
