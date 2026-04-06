#!/bin/bash

VIRT=$(systemd-detect-virt)

if [ "$VIRT" = "none" ]; then
    # BARE METAL SETTINGS
    echo "source = ~/.config/hypr/metal.conf" > ~/.config/hypr/env_source.conf
    # No extra environment variables needed for bare metal
else
    # VM SETTINGS
    echo "source = ~/.config/hypr/vm.conf" > ~/.config/hypr/env_source.conf
    # Export the flags that make the VM snappy
    export LIBGL_ALWAYS_SOFTWARE=1
    export WLR_NO_HARDWARE_CURSORS=1
    export WLR_RENDERER=pixman
fi