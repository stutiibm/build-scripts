#!/usr/bin/env python3

import subprocess
import sys


def generate_inventory(output_file):
    cmd = [
        "syft",
        "dir:/",
        "-o",
        f"syft-json={output_file}"
    ]

    result = subprocess.run(
        cmd,
        capture_output=True,
        text=True
    )

    if result.returncode != 0:
        raise Exception(
            f"Failed to generate inventory:\n{result.stderr}"
        )

    print(f"[INFO] Generated inventory: {output_file}")


if __name__ == "__main__":

    if len(sys.argv) != 2:
        raise Exception(
            "Usage: dependency_analysis.py <output_file>"
        )

    generate_inventory(sys.argv[1])
