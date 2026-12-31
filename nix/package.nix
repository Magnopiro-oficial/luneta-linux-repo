{
  lib,
  appimageTools,
  fetchurl,
}:

let
  pname = "luneta";
  version = "0.1.0";

  src = fetchurl {
    url = "https://luneta.online/downloads/luneta-${version}-linux-x86_64.AppImage";
    hash = "sha256-8db8aoACA8zMxKzjdOfbMc6DxBqOKa9FP5Jj4/S5R2k=";
  };

  appimageContents = appimageTools.extractType2 {
    inherit pname version src;
  };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 ${appimageContents}/usr/share/applications/Luneta.desktop \
      $out/share/applications/luneta.desktop
    substituteInPlace $out/share/applications/luneta.desktop \
      --replace-fail 'Exec=luneta-desktop' 'Exec=luneta'
    for size in 32x32 128x128 256x256@2 512x512; do
      if [ -f "${appimageContents}/usr/share/icons/hicolor/$size/apps/luneta-desktop.png" ]; then
        install -Dm444 "${appimageContents}/usr/share/icons/hicolor/$size/apps/luneta-desktop.png" \
          "$out/share/icons/hicolor/$size/apps/luneta-desktop.png"
      fi
    done
  '';

  meta = {
    description = "Desktop reader for independent digital comics, webtoons, and manga";
    homepage = "https://luneta.online";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    mainProgram = "luneta";
  };
}
