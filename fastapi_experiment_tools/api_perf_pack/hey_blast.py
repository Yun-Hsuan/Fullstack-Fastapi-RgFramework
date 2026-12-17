"""hey is the only concurrent client. A missing binary fails this phase."""

import subprocess


class HeyError(Exception):
    def __init__(self):
        super().__init__("hey")


def hey_argv(method, url, headers, body):
    argv = ["hey", "-z", "10s", "-c", "20", "-m", method, "-o", "csv"]
    for header in headers:
        argv.extend(["-H", header])
    if body:
        argv.extend(["-d", body.decode("utf-8")])
    argv.append(url)
    return argv


def _parse_csv(text):
    samples = []
    for line in text.splitlines():
        parts = line.split(",")
        if len(parts) != 8:
            continue
        try:
            duration_s = float(parts[0])
            status = int(float(parts[6]))
        except ValueError:
            continue
        samples.append((round(duration_s * 1000, 3), status))
    return samples


def run_hey(argv, runner=subprocess.run):
    try:
        completed = runner(argv, capture_output=True, text=True)
    except FileNotFoundError as exc:
        raise HeyError() from exc
    text = getattr(completed, "stdout", "") or ""
    samples = _parse_csv(text)
    if not samples:
        raise HeyError()
    return samples
