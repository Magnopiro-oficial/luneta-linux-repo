Name:           luneta
Version:        0.1.1
Release:        1%{?dist}
Summary:        Leitor desktop de quadrinhos digitais, webtoons e mangás da Luneta

License:        Proprietary
URL:            https://luneta.online
Source0:        https://luneta.online/downloads/luneta-%{version}-linux-amd64.deb

ExclusiveArch:  x86_64
AutoReqProv:    no
Requires:       gtk3
Requires:       webkit2gtk4.1
Requires:       libayatana-appindicator-gtk3

%description
A Luneta é o aplicativo de leitura de quadrinhos digitais, webtoons e mangás
de criadores independentes, com catálogo organizado por gênero, biblioteca
sincronizada, perfil Kids com controle parental e leitura offline.

%prep
rm -rf %{name}-%{version}
mkdir -p %{name}-%{version}
cd %{name}-%{version}
ar x %{SOURCE0}
tar xf data.tar.*

%build
# Pre-built signed desktop binary

%install
rm -rf %{buildroot}
cp -a %{name}-%{version}/usr %{buildroot}/usr

%files
%attr(0755,root,root) /usr/bin/luneta-desktop
/usr/share/applications/Luneta.desktop
/usr/share/icons/hicolor/*/apps/luneta-desktop.png

%changelog
* Thu Dec 31 2026 Lucas Cardeal <lunetacomics@gmail.com> - 0.1.1-1
- Release 0.1.1: leitura autenticada obrigatória e correção de sessão no leitor

* Wed Dec 30 2026 Lucas Cardeal <lunetacomics@gmail.com> - 0.1.0-1
- Initial Linux release 0.1.0
