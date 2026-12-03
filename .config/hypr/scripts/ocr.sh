#!/bin/bash

# command to copy text from images

noctalia msg screenshot-region \
  --no-annotate \
  --no-save-to-file \
  --no-copy-to-clipboard \
  --pipe-to-command \
  --pipe-command 'tesseract stdin stdout -l por+eng | wl-copy && noctalia msg osd-show line-scan OSD Text copied'
