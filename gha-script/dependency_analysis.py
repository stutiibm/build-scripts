#!/usr/bin/env python3

import json
import subprocess
import sys


def run_cmd(cmd):
    result = subprocess.run(
        cmd,
        shell=True,
        capture_output=True,
        text=True
    )

    if result.returncode != 0:
        raise RuntimeError(
            f"Command failed: {cmd}\n{result.stderr}"
        )

    return result.stdout


def generate_inventory(output_file):
    """
    Generate Syft inventory of entire container filesystem.
    """

    print(f"[INFO] Generating inventory: {output_file}")

    cmd = f"syft dir:/ -o syft-json={output_file}"

    run_cmd(cmd)

    print(f"[INFO] Inventory saved: {output_file}")


if __name__ == "__main__":

    if len(sys.argv) != 2:
        print(
            "Usage: python dependency_analysis.py <output_file>"
        )
        sys.exit(1)

    output_file = sys.argv[1]

    generate_inventory(output_file)
