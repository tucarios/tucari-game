#!/usr/bin/env bash
# Aplica a identidade Tucari Game por cima do Bazzite, no momento do build.
set -euo pipefail
echo "::: TUCARI GAME — aplicando identidade :::"

# (1) Identidade do sistema — files/usr/lib/os-release já foi copiado pelo COPY.
#     Garante que o "Sobre" nunca mostre Bazzite/Fedora.
ln -sf ../usr/lib/os-release /etc/os-release 2>/dev/null || true

# (2) Boot: tema Plymouth do Tuka (assets em files/usr/share/plymouth/themes/tucari)
if command -v plymouth-set-default-theme >/dev/null 2>&1; then
  plymouth-set-default-theme tucari || echo "WARN: falha ao setar tema (ok no build)"
fi

# (3) Sessão: ao ligar, abrir a NOSSA UI no Gamescope (não o Steam Big Picture).
#     ⚠ VALIDAR o nome real da sessão do Bazzite atual (muda entre versões):
#        ex.: gamescope-session-plus@steam  ->  trocamos pelo tucari-session.
systemctl enable tucari-game.service || echo "WARN: enable tucari-game.service (ajustar autologin do Bazzite)"

# (4) Marca de arranque do SO (bootc) apontando pro nosso registro (ajustar org):
#     echo 'ghcr.io/SEU-ORG/tucari-game' já vai no bootc; nada a fazer aqui.

echo "::: identidade Tucari aplicada :::"
