{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  makeWrapper,
  python3,
  at-spi2-core,
  cairo,
  gdk-pixbuf,
  glib,
  gobject-introspection,
  graphene,
  gtk3,
  harfbuzz,
  freetype,
  fontconfig,
  libappindicator-gtk3,
  libayatana-appindicator,
  libepoxy,
  pango,
  procps,
  wl-clipboard,
  xclip,
  xdg-utils,
  xsel,
}:

let
  python = python3.withPackages (
    ps: with ps; [
      certifi
      cryptography
      customtkinter
      h2
      httpx
      pillow
      psutil
      pyperclip
      pystray
      tkinter
    ]
  );

  runtimeLibs = [
    at-spi2-core
    cairo
    gdk-pixbuf
    glib
    gobject-introspection
    graphene
    gtk3
    harfbuzz
    freetype
    fontconfig
    libappindicator-gtk3
    libayatana-appindicator
    libepoxy
    pango
  ];

  runtimeLibsLib = map lib.getLib runtimeLibs;

  runtimePath = lib.makeBinPath [
    procps
    wl-clipboard
    xclip
    xdg-utils
    xsel
  ];

  commonArgs = ''
    --set PYTHONPATH "$out/lib/tg-ws-proxy" \
    --prefix PATH : ${runtimePath} \
    --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibsLib} \
    --prefix GI_TYPELIB_PATH : ${lib.makeSearchPath "lib/girepository-1.0" runtimeLibsLib} \
    --prefix XDG_DATA_DIRS : ${lib.makeSearchPath "share" runtimeLibsLib}
  '';
in
stdenvNoCC.mkDerivation {
  pname = "tg-ws-proxy";
  version = "1.12.0";

  src = fetchFromGitHub {
    owner = "Flowseal";
    repo = "tg-ws-proxy";
    rev = "22e3bb111c68856f873bd1514be59afadc07e605";
    hash = "sha256-x1Uj6heW8s5L23YJGHE9BA50vPzjiwni2WagCJbHfV0=";
  };

  dontConfigure = true;
  dontBuild = true;

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/tg-ws-proxy $out/bin $out/share/tg-ws-proxy
    cp -r proxy ui utils docs LICENSE linux.py $out/lib/tg-ws-proxy/
    cp icon.ico $out/share/tg-ws-proxy/

    makeWrapper ${python}/bin/python $out/bin/tg-ws-proxy \
      --add-flags "$out/lib/tg-ws-proxy/proxy/tg_ws_proxy.py" \
      ${commonArgs}

    makeWrapper ${python}/bin/python $out/bin/tg-ws-proxy-tray-linux \
      --add-flags "$out/lib/tg-ws-proxy/linux.py" \
      ${commonArgs}

    runHook postInstall
  '';

  meta = {
    description = "Telegram Desktop WebSocket Bridge Proxy";
    homepage = "https://github.com/Flowseal/tg-ws-proxy";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "tg-ws-proxy-tray-linux";
  };
}
