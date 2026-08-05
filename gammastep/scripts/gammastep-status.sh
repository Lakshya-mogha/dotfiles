#!/bin/bash

#if pgrep gammastep >/dev/null; then
#    if xrandr --verbose | grep -A5 Gamma | grep -q "1.000000:1.000000:1.000000"; then
#        echo ""
#    else
#        echo ""
#    fi
#else
#    echo "✗"
#fi
#!/bin/bash

#!/bin/bash
#!/bin/bash

STATE="$HOME/.cache/gammastep.state"

if [[ -f "$STATE" ]]; then
    if grep -q "enabled" "$STATE"; then
        echo "  "
    else
        echo "  "
    fi
else
    echo "✗"
fi
