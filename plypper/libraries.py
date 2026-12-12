"""Integration points for optional, locally installed compatibility libraries."""

from functools import lru_cache
from importlib.metadata import entry_points


UNHANDLED = object()


class LibrarySupport:
    profiles = frozenset()
    include_directories = ()
    builtin_names = frozenset()
    native_objects = ()

    def add_commands(self, commands, compiler):
        pass

    def compiler_options(self, args):
        return {}

    def compile_sources(self, routines, builtins, includes, options, *, debug):
        return UNHANDLED

    def bundle_options(self):
        return ()

    def link_metadata(self, external_symbols):
        return {}

    def options(self, profile):
        return frozenset()

    def initialize(self, runtime, program):
        pass

    def release(self, runtime):
        pass

    def pointer(self, runtime, event):
        pass

    def routine_name(self, runtime, name):
        return name

    def invoke(self, runtime, name, args, values, function):
        return UNHANDLED

    def error_description(self, runtime, error, description):
        return description


@lru_cache(maxsize=1)
def library_support():
    providers = tuple(entry_points(group="plypper.libraries"))
    if not providers:
        return LibrarySupport()
    if len(providers) != 1:
        raise ValueError("Install only one Plypper compatibility library package per Python environment")
    return providers[0].load()()


def library_profile(value):
    profile = value.casefold()
    if profile and profile not in ("extend", *library_support().profiles):
        raise ValueError(f"Unknown or unavailable library profile: {profile}")
    return profile
