#!/bin/bash

echo "Tạo tất cả file HunterOS trực tiếp trong thư mục hunteros..."

# GUI
cat > run-hunteros-gui <<'EOF'
#!/bin/bash
python3 window_manager.py
EOF

cat > window_manager.py <<'EOF'
import sys
import sdl2
import sdl2.ext

class Dock:
    def __init__(self, window):
        self.window = window
        self.icons = ["Terminal", "FileManager", "Settings"]
    def render(self):
        self.window.refresh()
        for icon in self.icons:
            print(f"Dock icon: {icon}")  # Placeholder

sdl2.ext.init()
window = sdl2.ext.Window("HunterOS Rootless", size=(1024,768))
window.show()
dock = Dock(window)
running = True
while running:
    events = sdl2.ext.get_events()
    for event in events:
        if event.type == sdl2.SDL_QUIT:
            running = False
    dock.render()
sdl2.ext.quit()
sys.exit(0)
EOF

cat > dock.py <<'EOF'
# Placeholder dock file (used inside window_manager.py)
EOF

# VNC
cat > run-vnc.sh <<'EOF'
#!/bin/bash
x11vnc -display :1 -nopw -forever -shared
echo "VNC server running on :1, port 5900"
EOF

# Sandbox
cat > run-app.sh <<'EOF'
#!/bin/bash
APP=$1
firejail --quiet --noprofile $APP &
echo "App $APP is running sandboxed"
EOF

# Monitor
cat > monitor.py <<'EOF'
import time

def monitor_app(app_pid):
    while True:
        print(f"Monitoring app PID {app_pid}")
        time.sleep(2)

if __name__ == "__main__":
    import sys
    pid = int(sys.argv[1])
    monitor_app(pid)
EOF

# Security
cat > scoring.py <<'EOF'
def score_app(app_pid):
    score = 0
    return score

def is_dangerous(score):
    return score > 50
EOF

# Script chính
cat > run-hunteros.sh <<'EOF'
#!/bin/bash
Xvfb :1 -screen 0 1024x768x16 &
export DISPLAY=:1

./run-hunteros-gui &
./run-vnc.sh &

echo "HunterOS Rootless started. Connect via VNC on port 5900."
EOF

# Make scripts executable
chmod +x run-hunteros-gui run-vnc.sh run-app.sh run-hunteros.sh

echo "Hoàn tất! Tất cả file HunterOS đã được tạo trong thư mục hiện tại."
