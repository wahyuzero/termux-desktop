#!/usr/bin/env bash

# Launch Polybar with the selected style
# Uses default PulseAudio socket (no PULSE_SERVER needed)

STYLE="default"

bash "$HOME"/.config/polybar/"$STYLE"/launch.sh
