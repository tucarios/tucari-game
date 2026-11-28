# Tucari Game — imagem de SO (console Linux)

Console Linux que **boota direto na interface de videogame** (sem desktop, sem
terminal), construído **sobre o Bazzite** (Fedora Atomic / Universal Blue).

> **Por que esta base:** update **atômico com rollback automático** = o console
> **nunca brica**, mesmo se cair a luz no meio da atualização. Suporta AMD/Intel/
> Nvidia. Decisão de fundação (parecer): base atômica vence "liga e joga, nunca quebra".

## Como funciona (camadas)
1. **Base** — Bazzite (kernel, drivers, Gamescope, Proton, imutável).
2. **Tucari por cima (este repo):** identidade (os-release), **boot do Tuka**
   (Plymouth), e a **sessão** que abre a NOSSA UI no Gamescope em vez do Steam
   Big Picture (`/usr/bin/tucari-session` → `/usr/bin/tucari-ui`).
3. **Nossa UI** chama Steam/Proton/emuladores por baixo. O usuário **só vê Tucari**.

## Build (local)
```bash
podman build -t tucari-game .
```

## Publicar (automático)
`.github/workflows/build.yml` compila e publica em `ghcr.io/SEU-ORG/tucari-game`
a cada push + diariamente (pega patches de segurança da base). **De graça.**

## Instalar / atualizar no cliente
Numa máquina Bazzite/Fedora Atomic, "rebase" pra nossa imagem:
```bash
sudo bootc switch ghcr.io/SEU-ORG/tucari-game:latest   # ou rpm-ostree rebase
```
Updates depois chegam sozinhos (`bootc upgrade`) — atômicos, com rollback.

## ⚠ A VALIDAR (antes de produto) — honesto
- [ ] Nome real da **sessão do Bazzite atual** (pra substituir pela `tucari-session`).
      O mecanismo de **autologin** da sessão de console muda entre versões — alinhar.
- [ ] Assets do **Plymouth** (tuka.png etc.) e o wiring da barra de progresso.
- [ ] Definir a **UI**: app nativo vs webview/kiosk (hoje há um placeholder que
      carrega `/usr/share/tucari-game/ui/index.html` — a nossa tela de console).
- [ ] Rodar num **mini PC alvo** → montar a **lista de hardware certificado**
      (atenção a Gamescope + Nvidia antiga).
- [ ] Decidir: **derivar do Bazzite** (rápido) vs **imagem uBlue própria**.

Marca única: tudo que é "Bazzite/Fedora" vira "Tucari Game" no cliente final.
