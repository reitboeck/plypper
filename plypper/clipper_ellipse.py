"""Scan conversion for Light Lib's VGA ellipses and sectors."""

from math import cos, sin


DEGREES = 0.017453292519444445


def ellipse_endpoint(x, y, rx, ry, angle):
    radians = angle * DEGREES
    return x + int(rx * cos(radians)), y - int(ry * sin(radians))


def ellipse_spans(x, y, rx, ry):
    """Return one inclusive horizontal range for each row of the ellipse."""
    x_squared, y_squared = rx * rx, ry * ry
    dx, dy = 0, 2 * x_squared * ry
    decision = 4 * y_squared - 4 * x_squared * ry + x_squared
    column, row = 0, ry
    widths = [0] * (ry + 1)
    while dx < dy:
        widths[row] = column
        if decision > 0:
            row -= 1
            dy -= 2 * x_squared
            decision -= 4 * dy
        column += 1
        dx += 2 * y_squared
        decision += 4 * (dx + y_squared)
    decision += 3 * (x_squared - y_squared) - 2 * (dx + dy)
    while row >= 0:
        widths[row] = column
        if decision < 0:
            column += 1
            dx += 2 * y_squared
            decision += 4 * dx
        row -= 1
        dy -= 2 * x_squared
        decision += 4 * (x_squared - dy)
    return {y + dy: [x - widths[abs(dy)], x + widths[abs(dy)]] for dy in range(-ry, ry + 1)}


def ray_points(x, y, x_end, y_end):
    width, height = abs(x_end - x), abs(y_end - y)
    x_direction = 1 if x_end > x else -1
    y_direction = 1 if y_end > y else -1
    span = max(width, height)
    yield x, y
    # The radial clipping walk advances an axis only after the accumulator exceeds the span.
    for step in range(1, span + 1):
        x_steps, y_steps = ((step * width - 1) // span, (step * height - 1) // span)
        yield x + x_direction * max(0, x_steps), y + y_direction * max(0, y_steps)


def ellipse_ray(spans, x, y, rx, ry, angle):
    """Find the point where a ray from the center reaches the raster boundary."""
    x_end, y_end = ellipse_endpoint(x, y, rx + 10, ry + 10, angle)
    if x == x_end:
        return x, min(spans) if y_end < y else max(spans)
    if y == y_end:
        return spans[y][int(x_end > x)], y
    side = int(x_end > x)
    step = 1 if y_end > y else -1
    for cx, cy in ray_points(x, y, x_end, y_end):
        next_span = spans.get(cy + step)
        if next_span is None:
            return cx, cy
        if side and spans[cy][1] >= cx >= next_span[1]:
            return cx, cy
        if not side and spans[cy][0] <= cx <= next_span[0]:
            return cx, cy
    return cx, cy


def trim_ellipse_ray(spans, x, y, point, side):
    x_end, y_end = point
    if y == y_end:
        return
    if x == x_end:
        for row in range(min(y, y_end), max(y, y_end) + 1):
            spans[row][side] = x
        return
    for cx, cy in ray_points(x, y, x_end, y_end):
        spans[cy][side] = cx
    spans[y_end][side] = x_end


def render_ellipse(raster, x, y, rx, ry, start, end, filled, color, ink, operation, depth):
    spans = ellipse_spans(x, y, rx, ry)
    top, bottom, left, right = y - ry, y + ry, x - rx, x + rx
    extruded = bool(depth)

    def section(first, last, *cuts, height=depth, limits=((right, y), (left, y)), caps=(True, True), offset=0):
        rows = spans
        if cuts:
            rows = {row: bounds.copy() for row, bounds in spans.items()}
            for point, side in cuts:
                trim_ellipse_ray(rows, x, y, point, side)
        if offset:
            rows = {row + offset: bounds for row, bounds in rows.items()}
            first, last = first + offset, last + offset
        if extruded:
            raster.ellipse_extrusion(rows, first, last, color, ink, operation, height, limits, caps)
        else:
            raster.ellipse_rows(rows, first, last, color if filled else ink, operation, filled, caps)

    if (not start and not end) or abs(end - start) == 360:
        section(top, bottom)
        return

    start = (start - 1) % 360 + 1 if start > 360 else start
    end = (end - 1) % 360 + 1 if end > 360 else end
    if end < start:
        end += 360
    start_point = ellipse_ray(spans, x, y, rx, ry, start)
    end_point = ellipse_ray(spans, x, y, rx, ry, end)
    sx, sy = start_point
    ex, ey = end_point

    if 180 <= start <= 360 <= end <= 540:
        if start == 360 or abs(y - sy) <= 1:
            depth = 0
        section(ey if end < 450 else top, sy if start > 270 else bottom,
                (start_point, 0), (end_point, 0), height=depth, limits=((right, sy), (sx, y)))
        ex, ey = right, y
    elif 0 <= start <= 180 <= end <= 360:
        if (start == 0 and end == 180) or (abs(y - ey) <= 1 and 170 < end < 190):
            depth = 0
        section(sy if start >= 90 else top, ey if end <= 270 else bottom,
                (start_point, 1), (end_point, 1), height=depth, limits=((ex, y), (left, ey)))
        sx, sy = left, y
    elif end <= 180:
        first = ey if end < 90 else sy if start > 90 else top
        section(first, y, (start_point, 1), (end_point, 0), height=0)
        return
    elif end <= 360:
        last = sy if start > 270 else ey if end < 270 else bottom
        section(y, last, (start_point, 0), (end_point, 1), limits=((right, sy), (left, ey)))
    elif start <= 180:
        # A long sweep omits an upper wedge. The joined lower half is drawn first.
        section(y, bottom, limits=((right, y + 1), (left, y + 1)), caps=(False, True), offset=1)
        section(sy if start > 90 else top, y - 1, (start_point, 1), height=0, caps=(True, False))
        section(ey if end < 450 else top, y - 1, (end_point, 0), height=0, caps=(True, False))
        sx, sy, ex, ey = left, y, right, y
    else:
        section(top, y, height=0, caps=(True, False))
        section(y + 1, ey if end < 630 else bottom, (end_point, 1),
                limits=((ex, y), (left, ey + 1)), caps=(False, True))
        if depth:
            raster.line(left, y, left, y + depth + 1, color, operation)
            raster.line(ex, ey, ex, ey + depth + 1, color, operation)
        section(y + 1, sy if start > 270 else bottom, (start_point, 0),
                limits=((right, sy), (left, y)), caps=(False, True))
        ex, ey = right, y

    if depth:
        raster.line(sx - 1, sy, sx - 1, sy + depth + 1, ink, operation)
        raster.line(ex + 1, ey, ex + 1, ey + depth + 1, ink, operation)
