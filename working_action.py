"""Deterministic exports, mesh checks, studio previews and part instructions."""
import working_export
import working_documentation


def main(**kwargs):
    render_previews = kwargs.get("render_previews", True)
    write_documentation = kwargs.get("write_documentation", True)
    settings = dict(kwargs)
    settings["render_previews"] = render_previews
    working_export.main(**settings)
    if write_documentation:
        working_documentation.main(**settings)


if __name__ == "__main__":
    main()
