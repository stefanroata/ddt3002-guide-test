#!/bin/bash
# DDT3002 setup for macOS
# Run it in the Terminal app with:  bash ~/Downloads/DDT3002_setup_mac.sh

echo "============================================================"
echo " DDT3002 setup for macOS"
echo " Installs what is missing: Visual Studio Code, Python 3.12,"
echo " the Python and Jupyter extensions, and the Python packages"
echo " for the course."
echo " Visual Studio Code, Python and the extensions are left as they are when already installed."
echo " When asked for your password, type your Mac password"
echo " (nothing shows while you type) and press Enter."
echo " Keep this window open until it says SETUP FINISHED."
echo "============================================================"
echo

PY_INSTALLER_URL="https://www.python.org/ftp/python/3.12.10/python-3.12.10-macos11.pkg"
VSCODE_URL="https://update.code.visualstudio.com/latest/darwin-universal/stable"

fail() {
    echo "ERROR: $1"
    echo "$2"
    echo
    exit 1
}

# Finds an existing Visual Studio Code and puts its command in CODE
find_code() {
    CODE=""
    for app in "/Applications/Visual Studio Code.app" "$HOME/Applications/Visual Studio Code.app"; do
        if [ -x "$app/Contents/Resources/app/bin/code" ]; then
            CODE="$app/Contents/Resources/app/bin/code"; return
        fi
    done
    if command -v code >/dev/null 2>&1; then CODE="$(command -v code)"; fi
}

# Finds an existing Python 3.12 and puts its path in PY
find_python() {
    PY=""
    for p in /Library/Frameworks/Python.framework/Versions/3.12/bin/python3.12 \
             /opt/homebrew/bin/python3.12 /usr/local/bin/python3.12; do
        if [ -x "$p" ]; then PY="$p"; return; fi
    done
    if command -v python3.12 >/dev/null 2>&1; then PY="$(command -v python3.12)"; fi
}

# Installs Python packages into this Mac user's own folder
pip_user() {
    if ! "$PY" -m pip install --user --no-warn-script-location --disable-pip-version-check "$@" 2>/tmp/ddt3002_pip.err; then
        if grep -q "externally-managed-environment" /tmp/ddt3002_pip.err; then
            "$PY" -m pip install --user --no-warn-script-location --disable-pip-version-check --break-system-packages "$@"
        else
            cat /tmp/ddt3002_pip.err
            return 1
        fi
    fi
}

# ---------- Part 1. Visual Studio Code ----------
P1="COMPLETED"
find_code
if [ -n "$CODE" ]; then
    P1="ALREADY INSTALLED"
    echo "[1/5] Visual Studio Code is already installed. Skipping."
else
    echo "[1/5] Installing Visual Studio Code ..."
    curl -fL -o /tmp/vscode.zip "$VSCODE_URL" \
        || fail "Visual Studio Code could not be downloaded." "Check your internet connection and run this file again."
    DEST="/Applications"
    [ -w "$DEST" ] || { DEST="$HOME/Applications"; mkdir -p "$DEST"; }
    ditto -x -k /tmp/vscode.zip "$DEST" || fail "Visual Studio Code could not be unpacked."
    rm -f /tmp/vscode.zip
    find_code
    [ -n "$CODE" ] || fail "Visual Studio Code was not found after the installation."
fi
echo "      Using: $CODE"
echo "Part 1 - Download VSCode - $P1"
echo

# ---------- Part 2. Python 3.12 ----------
P2="COMPLETED"
find_python
if [ -n "$PY" ]; then
    P2="ALREADY INSTALLED"
    echo "[2/5] Python 3.12 is already installed. Skipping."
else
    echo "[2/5] Installing Python 3.12 from python.org ..."
    curl -fL -o /tmp/python312.pkg "$PY_INSTALLER_URL" \
        || fail "Python 3.12 could not be downloaded." "Check your internet connection and run this file again."
    sudo installer -pkg /tmp/python312.pkg -target / || fail "Python 3.12 could not be installed."
    rm -f /tmp/python312.pkg
    # Lets Python check secure (https) download links
    if [ -f "/Applications/Python 3.12/Install Certificates.command" ]; then
        bash "/Applications/Python 3.12/Install Certificates.command" >/dev/null 2>&1
    fi
    find_python
    [ -n "$PY" ] || fail "Python 3.12 was not found after the installation."
fi
echo "      Using: $PY"
echo "Part 2 - Download Python 3.12 - $P2"
echo

# ---------- Part 3. Extensions (an extension that is already installed is left as it is) ----------
if ls -d "$HOME"/.vscode/extensions/ms-python.python-* >/dev/null 2>&1 && ls -d "$HOME"/.vscode/extensions/ms-toolsai.jupyter-* >/dev/null 2>&1; then
    P3="ALREADY INSTALLED"
    echo "[3/5] The Python and Jupyter extensions are already installed. Skipping."
else
    P3="COMPLETED"
    echo "[3/5] Installing the Python and Jupyter extensions in Visual Studio Code ..."
    "$CODE" --install-extension ms-python.python || fail "A Visual Studio Code extension could not be installed." \
        "Check your internet connection and run this file again."
    "$CODE" --install-extension ms-toolsai.jupyter || fail "A Visual Studio Code extension could not be installed." \
        "Check your internet connection and run this file again."
fi
echo "Part 3 - Install the Python and Jupyter extensions - $P3"
echo

# ---------- Part 4. Python packages for the course, installed into this Mac user's own folder (left as they are when already installed) ----------
# The exact versions installed. Macs with Intel chips get the newest versions that exist for them.
if [ "$("$PY" -c 'import platform; print(platform.machine())')" = "x86_64" ]; then
    MAIN=(ipykernel==7.4.0 numpy==1.26.4 pandas==3.0.6 matplotlib==3.11.2 scipy==1.17.1 scikit-learn==1.10.0 torch==2.2.2 transformers==4.57.6 jinja2==3.1.6 sentence-transformers==5.7.0 google-genai==3.12.0 python-dotenv==1.2.4)
else
    MAIN=(ipykernel==7.4.0 numpy==2.5.5 pandas==3.1.2 matplotlib==3.11.2 scipy==1.18.1 scikit-learn==1.10.0 torch==2.15.0 transformers==5.27.1 jinja2==3.1.6 sentence-transformers==6.3.0 google-genai==3.12.0 python-dotenv==1.2.4)
fi
OTHER=(seaborn==0.13.2 nltk==3.10.4 requests==2.34.2 statsmodels==0.15.0 gensim==4.4.0)
if "$PY" -c "import importlib.metadata as m,sys; d={(x.metadata['Name'] or '').lower():x.version.split('+')[0] for x in m.distributions()}; sys.exit(0 if all(d.get(a.split('==')[0])==a.split('==')[1] for a in sys.argv[1:]) else 1)" "${MAIN[@]}" 2>/dev/null; then
    P4="ALREADY INSTALLED"
    echo "[4/5] The Python packages for the course are already installed. Skipping."
else
    P4="COMPLETED"
    echo "[4/5] Installing the Python packages for the course: ipykernel, numpy, pandas, matplotlib, seaborn,"
    echo "      scipy, scikit-learn, statsmodels, nltk, gensim, requests, torch, transformers,"
    echo "      jinja2, sentence-transformers, google-genai and python-dotenv ..."
    pip_user "${MAIN[@]}" \
        || fail "The Python packages could not be installed." "Check your internet connection and run this file again."
    # The other packages used in the course, one at a time. One that has no version for this Mac is left out.
    for pkg in "${OTHER[@]}"; do
        "$PY" -m pip install --user --no-warn-script-location --disable-pip-version-check --only-binary=:all: "$pkg" "${MAIN[@]}" 2>/dev/null \
            || "$PY" -m pip install --user --no-warn-script-location --disable-pip-version-check --break-system-packages --only-binary=:all: "$pkg" "${MAIN[@]}" 2>/dev/null
    done
fi
echo "Part 4 - Install the Python packages for the course - $P4"
echo

# ---------- Part 5. Check ----------
echo "[5/5] Checking the installation ..."
"$PY" -c "import sys, ipykernel, numpy, pandas, matplotlib, scipy, sklearn, torch, transformers, jinja2, sentence_transformers, google.genai, dotenv; print('Python', sys.version.split()[0]); [print(' ', m.__name__, m.__version__) for m in (ipykernel, numpy, pandas, matplotlib, scipy, sklearn, torch, transformers, jinja2, sentence_transformers)]" \
    || fail "A Python package was installed but does not work."
"$PY" -c "import importlib.metadata as m; d={(x.metadata['Name'] or '').lower():x.version for x in m.distributions()}; [print(' ', n, d[n]) for n in ('google-genai','python-dotenv','seaborn','nltk','requests','statsmodels','gensim') if n in d]"
"$CODE" --list-extensions | grep -i -x -E "ms-python.python|ms-toolsai.jupyter"
echo "Part 5 - Check the installation - COMPLETED"
echo
echo "============================================================"
echo " SETUP FINISHED. You can close this window."
echo "============================================================"
