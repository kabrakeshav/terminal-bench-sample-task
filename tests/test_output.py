import os

def test_flag_exists():
    assert os.path.isfile("output/FLAG"), "Expected file output/FLAG to exist"

def test_flag_content_exact():
    with open("output/FLAG", "r") as f:
        data = f.read()
    # Exact match, no trailing whitespace/newline beyond a single line
    assert data.strip() == "TERMINAL-BENCH-HELLO", f"Unexpected content: {repr(data)}"
