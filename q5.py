import re
import sys

pattern = re.compile(r"^(\S+):(\d+)\s+(\d+)\s+\S+")

for line in sys.stdin:
    match = pattern.match(line)
    if match:
        name, alice, total = match.groups()
        try:
            proportion = int(alice) / int(total)
        except ZeroDivisionError:
            print(f"{name}\tZero's a number, but it's got one rule: don't divide by it, or you're a fool.")
        else:
            print(f"{name}\t{proportion:.3f}")