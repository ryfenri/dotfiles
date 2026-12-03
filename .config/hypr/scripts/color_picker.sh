#!/usr/bin/env sh

color=$(hyprpicker --autocopy)

if [ -z ${color} ]; then
  exit 0
fi

noctalia msg osd-show color-picker "Color copied"
