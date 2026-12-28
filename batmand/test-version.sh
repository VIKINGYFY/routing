#!/bin/sh

# shellcheck shell=busybox

case "$PKG_NAME" in
batmand)
	# The binary reports the full Git revision independently of the package date.
	output="$(batmand -v 2>&1)"
	echo "$output"
	echo "$output" | grep -Eq '^B[.]A[.]T[.]M[.]A[.]N[.] [0-9a-f]{40} [(]compatibility version [0-9]+[)]$'
	;;

*)
	echo "Untested package: $PKG_NAME" >&2
	exit 1
	;;
esac
