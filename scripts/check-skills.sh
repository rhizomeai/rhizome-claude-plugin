#!/usr/bin/env bash
# Checks every skills/*/SKILL.md against the Claude and ChatGPT skill limits,
# the Rhizome MCP tool names, and the directories' content rules.
set -euo pipefail
cd "$(dirname "$0")/.."
export LC_ALL=en_US.UTF-8

# Tool names served at https://rhizomeai.com/api/mcp. Update when the server renames a tool.
TOOLS=" rhizome_alert_create rhizome_alert_delete rhizome_alert_event_list rhizome_alert_event_update rhizome_alert_list rhizome_alert_update rhizome_citation_display rhizome_conversation_display rhizome_conversation_list rhizome_conversation_message rhizome_conversation_read rhizome_conversation_stop rhizome_conversation_wait rhizome_dataset_list rhizome_document_list rhizome_document_read rhizome_document_upload rhizome_feedback_submit rhizome_search "
# ChatGPT caps "<plugin name>:<skill name>" at 64 characters; our ChatGPT plugin name is 36.
CHATGPT_MAX_NAME=27
DESCRIPTION_MAX=1024
MAX_LINES=500
ONE_QUOTED_LINE='^"([^"\\]|\\.)*"$'

errors=0
fail() { echo "ERROR $1"; errors=$((errors + 1)); }

for file in skills/*/SKILL.md; do
  dir=$(basename "$(dirname "$file")")
  name=$(sed -n '2,/^---$/s/^name: *//p' "$file")
  quoted_description=$(sed -n '2,/^---$/s/^description: *//p' "$file")
  description=$(sed -e 's/^"//' -e 's/"$//' -e 's/\\"/"/g' <<< "$quoted_description")

  [[ "$quoted_description" =~ $ONE_QUOTED_LINE ]] || fail "$file: description must be one double-quoted line, with inner quotes written \\\""
  [[ "$name" == "$dir" ]] || fail "$file: name '$name' differs from its folder '$dir'"
  [[ "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ && ${#name} -le 64 ]] || fail "$file: name must be lowercase words joined by single hyphens, 64 characters at most"
  (( ${#name} <= CHATGPT_MAX_NAME )) || echo "WARN  $file: name is ${#name} characters; ChatGPT plugins allow $CHATGPT_MAX_NAME"
  [[ -n "$description" ]] || fail "$file: no description"
  (( ${#description} <= DESCRIPTION_MAX )) || fail "$file: description is ${#description} characters, over $DESCRIPTION_MAX"
  (( $(wc -l < "$file") < MAX_LINES )) || fail "$file: $MAX_LINES lines or more"

  if grep -niE 'upgrade|pricing|paid plan' "$file"; then
    fail "$file: plan or pricing wording, which the directories reject"
  fi
  for tool in $(sed 's/rhizome_alert_\*//g' "$file" | grep -oE 'rhizome_[a-z_]+' | sort -u); do
    [[ "$TOOLS" == *" $tool "* ]] || fail "$file: unknown tool $tool"
  done
done

if (( errors > 0 )); then
  echo "$errors problem(s)"
  exit 1
fi
echo "skills OK"
