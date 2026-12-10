#!/usr/bin/env python3
"""Replace this starter with a policy that returns one assistant message."""

import json
import sys


def respond(request):
    return {"role": "assistant", "content": "Policy not implemented.", "tool_calls": []}


if __name__ == "__main__":
    print(json.dumps(respond(json.load(sys.stdin))))
