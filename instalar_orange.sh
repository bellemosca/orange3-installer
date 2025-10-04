#!/usr/bin/env bash
set -euo pipefail

METHOD="${1:-conda}"   # valores: conda | --method pip
if [[ "$METHOD" == "--method" ]]; then
  METHOD="${2:-conda}"
fi

echo "[*] Método escolhido: $METHOD"

# ---------- Funções utilitárias ----------
have() { command -v "$1" >/dev/null 2>&1; }

ensure_local_bin() {
  mkdir -p "$HOME/.local/bin"
  if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc" 2>/dev/null || true
    export PATH="$HOME/.local/bin:$PATH"
    echo "[i] Adicionado ~/.local/bin ao PATH (reinicie o shell para tornar permanente)."
  fi
}

create_orange_launcher() {
  ensure_local_bin
  local WRAP="$HOME/.local/bin/orange3"
  local SRC_CONDA="$1"   # caminho para conda.sh
  cat > "$WRAP" <<EOF
#!/usr/bin/env bash
set -e
source "$SRC_CONDA"
conda activate orange3
exec orange-canvas "\$@"
EOF
  chmod +x "$WRAP"
  echo "[✓] Atalho de execução criado: $WRAP (use: orange3)"

  # Desktop entry opcional
  mkdir -p "$HOME/.local/share/applications"
  cat > "$HOME/.local/share/applications/orange3.desktop" <<'EOF'
[Desktop Entry]
Name=Orange Data Mining
Comment=Data Mining Toolbox
Type=Application
Terminal=false
Exec=orange3
Icon=orange
Categories=Education;Science;Development;
EOF
  echo "[i] Atalho de menu criado (~/.local/share/applications/orange3.desktop)."
}

# ---------- Instalação via CONDA (recomendado) ----------
install_conda_way() {
  echo "[*] Verificando conda/miniforge…"
  local CONDA_SH
  if have conda; then
    # tenta descobrir onde está o conda.sh
    CONDA_SH="$(conda info --base)/etc/profile.d/conda.sh"
  else
    echo "[i] Miniforge não encontrado; baixando e instalando no seu home…"
    local URL="https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Linux-x86_64.sh"
    local INST="/tmp/miniforge.sh"
    curl -L "$URL" -o "$INST"
    bash "$INST" -b -p "$HOME/miniforge3"
    CONDA_SH="$HOME/miniforge3/etc/profile.d/conda.sh"
  fi

  # habilita conda no shell atual
  # shellcheck disable=SC1090
  source "$CONDA_SH"

  echo "[*] Criando ambiente 'orange3' com Python 3.10…"
  conda create -y -n orange3 python=3.10

  echo "[*] Ajustando canais conda-forge (prioridade estrita)…"
  conda config --add channels conda-forge || true
  conda config --set channel_priority strict

  echo "[*] Instalando Orange3…"
  conda activate orange3
  conda install -y orange3

  create_orange_launcher "$CONDA_SH"

  echo
  echo "[✓] Pronto! Inicie com:  orange3"
  echo "    (ou atalho no menu de aplicativos)."
}

# ---------- Instalação via PIP (alternativa) ----------
install_pip_way() {
  echo "[*] Instalando dependências de sistema (sudo será solicitado)…"
  sudo dnf install -y python3 python3-pip python3-devel gcc \
      python3-qt5 python3-qt5-webengine qt5-qtbase qt5-qtwebengine

  echo "[*] Instalando Orange3 via pip (no usuário atual)…"
  python3 -m pip install --upgrade --user pip
  python3 -m pip install --user orange3

  ensure_local_bin

  # cria um wrapper simples chamando orange-canvas do pip-user bin
  local WRAP="$HOME/.local/bin/orange3"
  cat > "$WRAP" <<'EOF'
#!/usr/bin/env bash
set -e
exec orange-canvas "$@"
EOF
  chmod +x "$WRAP"

  echo
  echo "[✓] Pronto! Inicie com:  orange3"
  echo "    (se o comando não aparecer, reabra o terminal para atualizar o PATH)."
}

# ---------- Dispatcher ----------
case "$METHOD" in
  conda) install_conda_way ;;
  pip)   install_pip_way ;;
  *)     echo "Uso: $0 [--method conda|pip]"; exit 1 ;;
esac
