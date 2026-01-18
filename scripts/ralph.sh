#!/bin/bash

# Ralph Wiggum Loop Runner
# Runs Claude Code autonomously until task completion or max iterations

set -e

# Configuration
MAX_ITERATIONS=${1:-20}
PROMPT_FILE="docs/plans/PROMPT.md"
PLAN_FILE="docs/plans/plan.md"
ACTIVITY_FILE="docs/plans/activity.md"
COMPLETION_PHRASE="BUILD_COMPLETE"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print banner
echo -e "${BLUE}"
echo "╔═══════════════════════════════════════╗"
echo "║       Ralph Wiggum Loop Runner        ║"
echo "╚═══════════════════════════════════════╝"
echo -e "${NC}"

# Check prerequisites
if [ ! -f "$PROMPT_FILE" ]; then
    echo -e "${RED}Error: $PROMPT_FILE not found${NC}"
    echo "Create the prompt file first. See docs/plans/PROMPT.md template."
    exit 1
fi

if [ ! -f "$PLAN_FILE" ]; then
    echo -e "${RED}Error: $PLAN_FILE not found${NC}"
    echo "Create a plan file first. See docs/plans/plan.md template."
    exit 1
fi

if ! command -v claude &> /dev/null; then
    echo -e "${RED}Error: 'claude' command not found${NC}"
    echo "Install Claude Code: https://claude.ai/code"
    exit 1
fi

echo -e "${YELLOW}Starting Ralph loop with max $MAX_ITERATIONS iterations${NC}"
echo "Prompt: $PROMPT_FILE"
echo "Plan: $PLAN_FILE"
echo ""

# Run the loop
for i in $(seq 1 $MAX_ITERATIONS); do
    echo -e "${BLUE}═══════════════════════════════════════${NC}"
    echo -e "${BLUE}Iteration $i of $MAX_ITERATIONS${NC}"
    echo -e "${BLUE}═══════════════════════════════════════${NC}"
    echo ""

    # Check if all tasks are already complete
    if ! grep -q '"passes": false' "$PLAN_FILE" 2>/dev/null; then
        echo -e "${GREEN}All tasks in plan.md are complete!${NC}"
        echo -e "${GREEN}Build finished successfully.${NC}"
        exit 0
    fi

    # Run Claude with the prompt
    output=$(claude -p "$(cat $PROMPT_FILE)" 2>&1) || true

    echo "$output"
    echo ""

    # Check for completion signal
    if echo "$output" | grep -q "$COMPLETION_PHRASE"; then
        echo ""
        echo -e "${GREEN}╔═══════════════════════════════════════╗${NC}"
        echo -e "${GREEN}║         BUILD COMPLETE!               ║${NC}"
        echo -e "${GREEN}╚═══════════════════════════════════════╝${NC}"
        echo ""
        echo "Completed in $i iteration(s)"
        echo "Check $ACTIVITY_FILE for full history"
        exit 0
    fi

    # Check if task was marked complete
    if grep -q '"passes": true' "$PLAN_FILE"; then
        echo -e "${GREEN}✓ Task completed in this iteration${NC}"
    else
        echo -e "${YELLOW}⚠ No task was marked complete${NC}"
    fi

    echo ""
    sleep 2  # Brief pause between iterations
done

echo ""
echo -e "${YELLOW}╔═══════════════════════════════════════╗${NC}"
echo -e "${YELLOW}║    Max iterations reached ($MAX_ITERATIONS)       ║${NC}"
echo -e "${YELLOW}╚═══════════════════════════════════════╝${NC}"
echo ""
echo "The build did not complete within $MAX_ITERATIONS iterations."
echo "Check $ACTIVITY_FILE for progress."
echo "You can resume by running: ./scripts/ralph.sh $MAX_ITERATIONS"
exit 1
