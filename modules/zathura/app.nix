{ pkgs, package }:
let
  launcher = pkgs.writeText "zathura.applescript" ''
    on run
      launchZathura("")
    end run

    on open openedItems
      repeat with openedItem in openedItems
        launchZathura(quoted form of (POSIX path of openedItem))
      end repeat
    end open

    on launchZathura(arguments)
      set executablePath to (POSIX path of (path to me)) & "Contents/MacOS/zathura-launcher"
      do shell script "/bin/mkdir -p \"$HOME/Library/Logs\"; " & quoted form of executablePath & " " & arguments & " >> \"$HOME/Library/Logs/Zathura.log\" 2>&1 < /dev/null &"
    end launchZathura
  '';
in
pkgs.runCommand "zathura-macos-app" {
  nativeBuildInputs = [ pkgs.python3 pkgs.librsvg pkgs.makeBinaryWrapper ];
} ''
  app="$out/Applications/Zathura.app"
  mkdir -p "$out/Applications" Zathura.iconset
  /usr/bin/osacompile -o "$app" ${launcher}

  # Keep both layers of Nix's environment setup, but run the actual executable
  # inside the bundle so Cocoa sees its name and icon, not .zathura-wrapped.
  python3 - "$app" <<'PY'
  import pathlib
  import re
  import shlex
  import shutil
  import subprocess
  import sys

  macos = pathlib.Path(sys.argv[1]) / "Contents/MacOS"
  outer = pathlib.Path("${package}/bin/zathura").read_text()
  core = re.search(r'^exec "([^"]+)"', outer, re.MULTILINE).group(1)
  command = subprocess.check_output(
      ["${pkgs.makeBinaryWrapper.extractCmd}", core], text=True
  )
  args = shlex.split(command.replace("\\\n", ""))
  assert args[0] == "makeCWrapper", "Unexpected Zathura wrapper format"
  executable = macos / "Zathura"
  shutil.copy2(args[1], executable)
  executable.chmod(0o755)
  wrapper = macos / "zathura-env"
  pathlib.Path("rebuild-wrapper.sh").write_text(
      shlex.join(["makeWrapper", str(executable), str(wrapper), *args[2:]]) + "\n"
  )
  launcher = macos / "zathura-launcher"
  launcher.write_text(outer.replace(core, str(wrapper)))
  launcher.chmod(0o755)
  PY
  source rebuild-wrapper.sh
  test -x "$app/Contents/MacOS/zathura-env"
  "$app/Contents/MacOS/zathura-launcher" --version

  for size in 16 32 128 256 512; do
    rsvg-convert -w "$size" -h "$size" \
      ${package}/share/icons/hicolor/scalable/apps/org.pwmt.zathura.svg \
      -o "Zathura.iconset/icon_''${size}x''${size}.png"
    double=$((size * 2))
    rsvg-convert -w "$double" -h "$double" \
      ${package}/share/icons/hicolor/scalable/apps/org.pwmt.zathura.svg \
      -o "Zathura.iconset/icon_''${size}x''${size}@2x.png"
  done
  /usr/bin/iconutil -c icns Zathura.iconset -o "$app/Contents/Resources/Zathura.icns"

  python3 - "$app/Contents/Info.plist" <<'PY'
  import plistlib
  import sys

  path = sys.argv[1]
  with open(path, "rb") as file:
      info = plistlib.load(file)

  info.update({
      "CFBundleName": "Zathura",
      "CFBundleDisplayName": "Zathura",
      "CFBundleIconFile": "Zathura.icns",
      "CFBundleIdentifier": "org.pwmt.zathura.macos",
      "CFBundleShortVersionString": "${package.version}",
      "CFBundleVersion": "3",
      "CFBundleDocumentTypes": [{
          "CFBundleTypeName": "PDF document",
          "CFBundleTypeRole": "Viewer",
          "LSHandlerRank": "Alternate",
          "LSItemContentTypes": ["com.adobe.pdf"],
          "CFBundleTypeExtensions": ["pdf"],
      }],
  })

  with open(path, "wb") as file:
      plistlib.dump(info, file)
  PY
''
