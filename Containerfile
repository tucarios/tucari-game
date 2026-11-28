# ════════════════════════════════════════════════════════════════════════════
#  TUCARI GAME — imagem de SO (OCI / bootc) sobre Bazzite (Fedora Atomic / uBlue)
#
#  A base é IMUTÁVEL/read-only NO CLIENTE (update atômico + rollback = nunca brica).
#  Aqui no BUILD ela é 100% editável: a gente troca boot, sessão e marca.
#
#  Build local:   podman build -t tucari-game .
#  (No cliente a atualização chega via `bootc upgrade` / `rpm-ostree update`.)
# ════════════════════════════════════════════════════════════════════════════

# Base. Variantes do Bazzite p/ cada hardware (validar no mini PC alvo):
#   ghcr.io/ublue-os/bazzite          -> AMD/Intel (desktop/HTPC)
#   ghcr.io/ublue-os/bazzite-nvidia   -> Nvidia
ARG BASE_IMAGE="ghcr.io/ublue-os/bazzite"
ARG BASE_TAG="stable"
FROM ${BASE_IMAGE}:${BASE_TAG}

# 1) copia nossos arquivos (marca, sessão, boot) pra dentro da imagem
COPY files /

# 2) aplica a identidade Tucari no build
COPY build.sh /tmp/build.sh
RUN chmod +x /tmp/build.sh && /tmp/build.sh && rm -f /tmp/build.sh

# (imagem derivada já é válida — sem passo de commit ostree, que é deprecado)
