#!/bin/bash
MAX_ALLOWED=15
INPUT=$(cat)
if echo "$INPUT" | grep -q "ralph-loop"; then
    MAX_ITER=$(echo "$INPUT" | grep -oE '\-\-max-iterations[= ]+[0-9]+' | grep -oE '[0-9]+')
    [ -z "$MAX_ITER" ] && echo '{"decision":"block","reason":"Use --max-iterations 15"}' && exit 0
    [ "$MAX_ITER" -gt "$MAX_ALLOWED" ] && echo "{\"decision\":\"block\",\"reason\":\"Max is $MAX_ALLOWED\"}" && exit 0
fi
exit 0
