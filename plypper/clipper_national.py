"""English-language NATMSGS behavior from CA-Clipper 5.3."""

from functools import partial

from .numeric import NUMERIC_TYPES


YES, NO = "Y", "N"
MESSAGES = (
    "Database Files    # Records    Last Update     Size",
    "Do you want more samples?",
    "Page No.",
    "** Subtotal **",
    "* Subsubtotal *",
    "*** Total ***",
    "Ins",
    "   ",
    "Invalid date",
    "Range: ",
    " - ",
    f"{YES}/{NO}",
    "INVALID EXPRESSION",
)


def nation_message(_vm, *values):
    if not values:
        return "Invalid argument"
    value = values[0]
    if type(value) not in NUMERIC_TYPES:
        return ""
    index = int(value) & 0xFFFF
    return MESSAGES[index - 1] if 1 <= index <= len(MESSAGES) else ""


def response_matches(_vm, value=None, *_, initial):
    return isinstance(value, str) and value.startswith((initial, initial.lower()))


NATIONAL_FUNCTIONS = {
    "NATIONMSG": nation_message,
    "ISAFFIRM": partial(response_matches, initial=YES),
    "ISNEGATIVE": partial(response_matches, initial=NO),
}
