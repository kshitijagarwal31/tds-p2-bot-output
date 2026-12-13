#!/usr/bin/env bash
set -e
# Monitoring script for GA6 chart question
# Checks the GA6 page every 30 seconds for the presence of a chart question.
# When detected, it extracts the description, generates a chart, publishes, and submits answer.

PAGE_URL="https://exam.sanand.workers.dev/tds-2026-09-ga6"
INTERVAL=30

while true; do
  html=$(curl -s "$PAGE_URL")
  # Look for a marker indicating the chart question. Adjust as needed.
  if echo "$html" | grep -q "id=\"chart-question\""; then
    echo "Chart question detected."
    # Extract the description between the marker tags (simple example).
    description=$(echo "$html" | grep -oP '(?<=<div id="chart-question">).*?(?=</div>)' | sed 's/<[^>]*>//g')
    echo "Description: $description"
    # Save description to a file for the Python script.
    echo "$description" > description.txt
    # Run chart generation script.
    python3 generate_chart.py description.txt chart.png
    # Create a simple HTML page to display the chart.
    cat > index.html <<EOF
<!DOCTYPE html>
<html><head><title>GA6 Chart Answer</title></head><body>
<h1>Chart Answer</h1>
<img src="chart.png" alt="Generated chart" />
<pre>$description</pre>
</body></html>
EOF
    # Publish to GitHub Pages.
    # Use the ga6_publish_github function via the tool (cannot be called from within script).
    echo "Please run ga6_publish_github with the generated files and then submit the URL."
    exit 0
  fi
  sleep $INTERVAL
done
