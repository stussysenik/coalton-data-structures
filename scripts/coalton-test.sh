#!/usr/bin/env bash
# Run the Coalton track's fiasco suite. Exits non-zero on any test failure.
# Usage: ./scripts/coalton-test.sh
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

exec sbcl --non-interactive \
  --eval "(load #p\"$HOME/quicklisp/setup.lisp\")" \
  --eval "(pushnew (truename \"$REPO/\") asdf:*central-registry* :test #'equal)" \
  --eval '(ql:quickload :coalton-ds/test)' \
  --eval '(sb-ext:exit :code (if (coalton-ds/test:run-tests) 0 1))'
