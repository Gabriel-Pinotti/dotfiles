#!/bin/bash
if hyprctl clients -j | grep -q '"class": "nm-connection-editor"'; then
    hyprctl dispatch closewindow "class:nm-connection-editor"
else
    nm-connection-editor
fi
