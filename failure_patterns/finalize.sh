#!/bin/bash
cd /Users/borisdev/workspace/nobsmed-healthbench-failure-patterns
echo "watcher: waiting for sweeps to finish..."
while pgrep -f "failure_patterns.run --model gpt-5.2-chat" >/dev/null || pgrep -f "failure_patterns.run --model claude-opus-4-8" >/dev/null; do
  sleep 30
done
echo "watcher: sweeps done; running analyze"
uv run python -m failure_patterns.analyze --models gpt-5.2-chat claude-opus-4-8 > failure_patterns/results/analyze.final.txt 2>&1
echo "watcher: running cluster"
uv run python -m failure_patterns.cluster --models gpt-5.2-chat claude-opus-4-8 > failure_patterns/results/cluster.final.log 2>&1
echo "watcher: running report"
uv run python -m failure_patterns.report --models gpt-5.2-chat claude-opus-4-8 > failure_patterns/results/report.final.log 2>&1
echo "FINALIZE_DONE"
