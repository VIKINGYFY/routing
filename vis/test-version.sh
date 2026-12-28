#!/bin/sh

# shellcheck shell=busybox

case "$PKG_NAME" in
vis)
	# The binary reports the full Git revision independently of the package date.
	output="$(vis -v 2>&1)"
	echo "$output"
	echo "$output" | grep -Eq '^B[.]A[.]T[.]M[.]A[.]N[.] visualisation server [0-9a-f]{40}$'
	;;

*)
	echo "Untested package: $PKG_NAME" >&2
	exit 1
	;;
esac
