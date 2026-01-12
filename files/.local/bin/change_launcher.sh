#!/data/data/com.termux/files/usr/bin/bash

# Change Rofi Launcher Style - Openbox Pipe Menu
# Outputs XML for openbox menu compatibility

dir="$HOME/.config/rofi"
launcher="$dir/bin/launcher"

# Get available styles
styles=($(ls "$dir/launchers"/*.rasi 2>/dev/null | xargs -n1 basename 2>/dev/null | sed 's/.rasi//' | sort))

# Get current style
current_style=$(grep "^STYLE=" "$launcher" 2>/dev/null | cut -d'"' -f2)

# Start pipe menu XML
echo '<?xml version="1.0" encoding="UTF-8"?>'
echo '<openbox_pipe_menu>'

# Add separator with current style
echo "  <separator label=\"Current: ${current_style:-default}\"/>"

# Add menu items for each style
for style in "${styles[@]}"; do
    if [[ "$style" == "$current_style" ]]; then
        label="✓ $style"
    else
        label="  $style"
    fi
    # Command to change style
    cmd="bash -c 'cat > $launcher << EOF
#!/usr/bin/env bash
DIR=\"launchers\"
STYLE=\"$style\"
rofi -no-lazy-grab -show drun -theme \"\\\$DIR\"/\"\\\$STYLE\".rasi
EOF
chmod +x $launcher'"
    echo "  <item label=\"$label\">"
    echo "    <action name=\"Execute\"><command><![CDATA[$cmd]]></command></action>"
    echo "  </item>"
done

echo '</openbox_pipe_menu>'
