#!/usr/bin/env bash
cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 2

failed=()
step() {
  local name=$1
  shift
  echo "==> $name"
  "$@" || failed+=("$name")
}

for dir in frontend; do
  if [ ! -d "$dir/node_modules" ] || [ "$dir/package-lock.json" -nt "$dir/node_modules/.package-lock.json" ]; then
    echo "==> install $dir"
    npm --prefix "$dir" ci --no-audit --no-fund || exit 1
  fi
done

if [ ! -d backend/.venv ] || [ backend/requirements-dev.txt -nt backend/.venv/.installed ]; then
  echo "==> install python"
  python3 -m venv backend/.venv && backend/.venv/bin/pip install -q -r backend/requirements-dev.txt && touch backend/.venv/.installed || exit 1
fi

backend_test() {
  (cd backend && .venv/bin/python -m pytest -q)
}

step "backend test" backend_test
step "frontend test" npm --prefix frontend test
step "build" npm --prefix frontend run build

if [ "${#failed[@]}" -gt 0 ]; then
  printf 'FAILED: %s\n' "${failed[@]}"
  exit 1
fi
echo "All checks passed"
