#!/usr/bin/env bash

peek=$(noctalia msg config-get widget.media.peek || true)
[[ "$peek" == true ]] && peek=false || peek=true
noctalia msg config-set widget.media.peek "$peek"
