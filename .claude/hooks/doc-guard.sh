#!/bin/sh
# Hook: PostToolUse (Edit|Write). Prints one reminder when an edited file carries a documentation
# duty. Prints nothing for any other file.
f=$(sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)
say() {
  printf '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"[doc-guard] %s"}}\n' "$1"
}
case "$f" in
  *oracles-api/src/Controller/*Controller.php)
    say "Controller edited: update the OpenAPI annotation. Swagger (/api/doc, /admin/api/doc) is the source of truth for endpoints; no README lists them." ;;
  *compose*.yaml|*/docker/*)
    say "Infrastructure file edited: check the root README.md and docs/despliegue-fly-io.md." ;;
  *thelibrary/src/router/*|*thelibrary/vite.config.*|*thelibrary/package.json)
    say "Frontend structure edited: check thelibrary/README.md and thelibrary/AGENTS.md." ;;
esac
exit 0
