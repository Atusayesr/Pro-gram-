#!/data/data/com.termux/files/usr/bin/bash
# Pro-gram first-run setup. Run once inside the Pro-gram terminal:
#   bash pro-gram-setup.sh
# Needs internet. Downloads about 1 GB of tools.
set -e

echo "== Pro-gram 1.0.0 setup =="

echo "[1/5] Updating package lists"
pkg update -y
pkg upgrade -y

echo "[2/5] Installing languages"
# Java: try 21 first, fall back to 17
pkg install -y openjdk-21 || pkg install -y openjdk-17
pkg install -y python php nodejs

echo "[3/5] Installing developer tools"
pkg install -y git clang make cmake binutils nano vim curl wget openssh zip unzip tar
pkg install -y gradle maven || echo "gradle/maven skipped (optional)"

echo "[4/5] Creating sample projects in ~/projects"
mkdir -p "$HOME/projects"
cd "$HOME/projects"

cat > Hello.java <<'EOF'
public class Hello {
    public static void main(String[] args) {
        System.out.println("Hello from Java " + System.getProperty("java.version"));
    }
}
EOF
cat > hello.py <<'EOF'
import sys
print("Hello from Python", sys.version.split()[0])
EOF
cat > hello.php <<'EOF'
<?php
echo "Hello from PHP " . PHP_VERSION . "\n";
EOF
cat > hello.js <<'EOF'
console.log("Hello from Node.js " + process.version);
EOF

echo "[5/5] Installing the pg command"
cat > "$PREFIX/bin/pg" <<'EOF'
#!/data/data/com.termux/files/usr/bin/bash
# pg: run a program by its file type, or check the tools.
#   pg hello.py        run a file (.java .py .php .js)
#   pg check           show installed versions
if [ "$1" = "check" ] || [ -z "$1" ]; then
  echo "Java:   $(java -version 2>&1 | head -n 1)"
  echo "Python: $(python --version 2>&1)"
  echo "PHP:    $(php -v 2>&1 | head -n 1)"
  echo "Node:   $(node --version 2>&1)"
  echo "Git:    $(git --version 2>&1)"
  exit 0
fi
f="$1"; shift
case "$f" in
  *.java) java "$f" "$@" ;;
  *.py)   python "$f" "$@" ;;
  *.php)  php "$f" "$@" ;;
  *.js)   node "$f" "$@" ;;
  *) echo "pg: unknown file type: $f"; exit 1 ;;
esac
EOF
chmod +x "$PREFIX/bin/pg"

echo
echo "Setup finished. Try:"
echo "  pg check"
echo "  cd ~/projects && pg Hello.java && pg hello.py && pg hello.php && pg hello.js"
echo "Tip: run termux-setup-storage to reach your phone's files."
