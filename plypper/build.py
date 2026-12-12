"""Compile a project with the same library selection in the CLI and debugger."""

from .compiler import compile_module, link
from .libraries import UNHANDLED, library_profile, library_support
from .runtime import builtin_names


def compile_program(sources, includes, diagnostics, warnings, *, profile="", library_sources=None, debug=False):
    profile = library_profile(profile)
    if library_sources is not None and not profile:
        raise ValueError("Library sources require a library profile")
    use_library_sources = library_sources is not None
    routines = [
        routine
        for source in sources
        for routine in compile_module(source, includes, diagnostics, warnings,
                                      implicit_return=use_library_sources, modal_read=use_library_sources)
    ]
    builtins = builtin_names()
    options = {"profile": profile, "sources": library_sources}
    program = library_support().compile_sources(routines, builtins, includes, options, debug=debug)
    if program is UNHANDLED:
        if use_library_sources:
            raise ValueError(f"Library sources are unavailable for profile: {profile}")
        program = link(routines, builtins, debug=debug)
    if profile:
        program["library_profile"] = profile
    return program
