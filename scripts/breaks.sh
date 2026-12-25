#!/usr/bin/env bash
# Breaks the controller in one way at a time and builds it again. Every broken version has to be refused, with an
# open goal and not with some other error. A contract that is too weak would let one through.
set -uo pipefail
file=signal/src/lib.rt
good=$(mktemp); cp "$file" "$good"
trap 'cp "$good" "$file"' EXIT
missed=0

try() { # what is wrong, the sed command that does it
  cp "$good" "$file"
  sed -i "$2" "$file"
  if cmp -s "$good" "$file"; then echo "NOT TRIED  $1: the line to break was not found"; missed=1; return; fi
  if out=$(bazel build --noshow_progress --color=no //signal 2>&1); then
    echo "MISSED     $1"; missed=1
  elif grep -q 'goal' <<< "$out"; then
    echo "refused    $1"; grep -m3 -E '^error|goal' <<< "$out" | cut -c1-200 | sed 's/^/             /'
  else
    echo "UNCLEAR    $1"; tail -25 <<< "$out"; missed=1
  fi
}

try "goes on while somebody is still inside the crossing" 's/} else if empty \&\& self.age/} else if self.age/'
try "all-red one step too short"   's/LEAST_RED: u32 = 60/LEAST_RED: u32 = 59/'
try "yellow one step too short"    's/LEAST_YELLOW: u32 = 90/LEAST_YELLOW: u32 = 89/'
try "green straight to red"        's/self.stage = YELLOW;/self.stage = RED;/'
try "the other groups see green"   's/self.stage } else { RED }/self.stage } else { GREEN }/'
try "a new stage keeps an old time" 's/self.age = 0;/self.age = 500;/'
try "the clock runs double"        's/self.age += 1;/self.age += 2;/'
exit $missed
