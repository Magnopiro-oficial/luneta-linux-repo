# Luneta — Repositórios Oficiais Linux (APT, RPM, AUR, Nix, AppImage e OBS)

Pacotes e repositórios oficiais do aplicativo desktop **Luneta** para Linux (`x86_64` / `amd64`), leitor de quadrinhos digitais, webtoons e mangás independentes.

- **Site oficial:** https://luneta.online
- **Leitor web:** https://app.luneta.online
- **GitHub Releases (`.deb`, `.rpm`, `.AppImage`, `SHA256SUMS.txt`):** https://github.com/Magnopiro-oficial/luneta-linux-repo/releases
- **Downloads diretos:** https://luneta.online/downloads/
- **Fingerprint GPG (APT):** `53A7840FF71637237D02F1BC31EC4C21AC092624`

---

## 1. Debian, Ubuntu, Linux Mint, Pop!_OS (APT — assinado com GPG)

```bash
curl -fsSL https://raw.githubusercontent.com/Magnopiro-oficial/luneta-linux-repo/main/luneta-archive-keyring.gpg \
  | sudo tee /usr/share/keyrings/luneta-archive-keyring.gpg >/dev/null

echo "deb [arch=amd64 signed-by=/usr/share/keyrings/luneta-archive-keyring.gpg] https://raw.githubusercontent.com/Magnopiro-oficial/luneta-linux-repo/main/apt stable main" \
  | sudo tee /etc/apt/sources.list.d/luneta.list

sudo apt update
sudo apt install luneta
```

---

## 2. Fedora, RHEL, Rocky, AlmaLinux, openSUSE (RPM / DNF)

```bash
sudo curl -fsSL https://raw.githubusercontent.com/Magnopiro-oficial/luneta-linux-repo/main/rpm/luneta.repo \
  -o /etc/yum.repos.d/luneta.repo

sudo dnf install luneta
```

---

## 3. Arch Linux, Manjaro, EndeavourOS, SteamOS (AUR / `makepkg`)

Com `yay` ou `paru` (após publicação no AUR):

```bash
yay -S luneta-bin
```

Ou instalando diretamente deste repositório com `makepkg`:

```bash
git clone https://github.com/Magnopiro-oficial/luneta-linux-repo.git
cd luneta-linux-repo/aur/luneta-bin
makepkg -si
```

> Os arquivos `PKGBUILD` e `.SRCINFO` em `aur/luneta-bin/` são validados automaticamente em container `archlinux:base-devel` e seguem o formato pronto para `aur.archlinux.org/luneta-bin.git`.

---

## 4. AppImage (qualquer distribuição Linux `x86_64`)

Baixe `luneta-0.1.0-linux-x86_64.AppImage` nas [GitHub Releases](https://github.com/Magnopiro-oficial/luneta-linux-repo/releases) ou em https://luneta.online/downloads/:

```bash
chmod +x luneta-0.1.0-linux-x86_64.AppImage
./luneta-0.1.0-linux-x86_64.AppImage
```

---

## 5. NixOS / Nix Flake

```bash
nix run github:Magnopiro-oficial/luneta-linux-repo
```

> A definição `nix/package.nix` segue o padrão `pkgs/by-name/lu/luneta/package.nix` para submissão ao `NixOS/nixpkgs`.

---

## 6. openSUSE Build Service (OBS)

O manifesto RPM spec para importação no openSUSE OBS está em `obs/luneta.spec`.
