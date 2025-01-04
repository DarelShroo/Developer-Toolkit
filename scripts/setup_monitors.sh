#!/bin/bash
xrandr --output eDP-1 --mode 1920x1200 --rate 165 --left-of DP-1-5
xrandr --output DP-1-5 --mode 3440x1440 --rate 160 --right-of eDP-1
