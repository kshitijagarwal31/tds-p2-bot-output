#!/usr/bin/env python3

import sys
import matplotlib.pyplot as plt
import re

def parse_description(text):
    # Attempt to extract pairs of label and value from the description.
    # Expected format: "Label1: value1, Label2: value2, ..."
    pairs = []
    for part in re.split(r'[;,\n]+', text):
        m = re.search(r'([^:]+):\s*([0-9]+(?:\.[0-9]*)?)', part)
        if m:
            label = m.group(1).strip()
            value = float(m.group(2))
            pairs.append((label, value))
    return pairs

def main():
    if len(sys.argv) != 3:
        print('Usage: generate_chart.py <description.txt> <output.png>')
        sys.exit(1)
    desc_file, out_file = sys.argv[1], sys.argv[2]
    with open(desc_file, 'r') as f:
        desc = f.read()
    data = parse_description(desc)
    if not data:
        # fallback dummy data
        data = [('A', 10), ('B', 15), ('C', 7)]
    labels, values = zip(*data)
    plt.figure(figsize=(6,4))
    plt.bar(labels, values, color='skyblue')
    plt.title('Generated Chart')
    plt.xlabel('Category')
    plt.ylabel('Value')
    plt.tight_layout()
    plt.savefig(out_file)
    plt.close()

if __name__ == '__main__':
    main()
