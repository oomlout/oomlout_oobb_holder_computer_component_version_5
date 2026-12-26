"""Deterministic exports, mesh checks, studio previews and part instructions."""
import working_export



def main(**kwargs):
    render_previews = kwargs.get("render_previews", True)
    write_documentation = kwargs.get("write_documentation", True)
    settings = dict(kwargs)
    settings["render_previews"] = render_previews
    working_export.main(**settings)
    if write_documentation:
        import working_pieces
        import working_3mf
        import working_assembly
        import working_catalogue
        working_pieces.main(**settings)
        working_3mf.main(**settings)
        working_assembly.main(**settings)
        working_catalogue.main(**settings)
        import working_verify
        working_verify.main(**settings)


if __name__ == "__main__":
    main()
