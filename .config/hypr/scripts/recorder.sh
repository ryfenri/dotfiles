#!/usr/bin/env bash

case "$1" in
	start)
		command noctalia msg plugin noctalia/screen_recorder:service all start 
		;;
	stop)
		command noctalia msg plugin noctalia/screen_recorder:service all stop
		;;
	toggle)
		command noctalia msg plugin noctalia/screen_recorder:service all toggle
		;;
esac
