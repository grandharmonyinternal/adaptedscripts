#!/bin/bash
# Writes Blood Tax Tamil episodes FIRST..LAST with Claude Fable 5.2 (low effort) via the claude CLI.
cd "$(dirname "$0")"
printf '%s' "Write Tamil audio-drama episodes $1 to $2 of THE BLOOD TAX into files epN.txt in this folder (one file per episode, N=$1..$2; create only these). Read GUIDE.md first and follow it exactly. Copy the narration and dialogue style of SAMPLE_style.txt closely (single Tamil narrator, dialogue in double quotes woven into narration paragraphs with என்றான்/என்றாள் tags, scene-change lines). Story: BRIEF_eps1-50.txt — each episode covers only its own numbered outline, in order; read the outlines just before $1 for continuity. File format: first line 'Episode N: <Tamil title>', then paragraphs, one per line. 550–650 Tamil words each, each ending on a hook. Use the fixed cast names from GUIDE.md only. Reply with a one-line word count per file." \
| claude -p --model claude-fable-5-2 --effort low --allowedTools "Read,Write,Bash(wc *)"
