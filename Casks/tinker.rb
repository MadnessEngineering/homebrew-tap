cask "tinker" do
  version "0.3.0"
  sha256 "e826fd05744948733a489925e5253c46244531366d2bcfbda0e8171aca78a56c"

  url "https://github.com/MadnessEngineering/Tinker/releases/download/v#{version}/Tinker-#{version}-darwin-arm64.zip"
  name "Tinker"
  desc "Browser that AI agents drive, test with, and share as lab displays"
  homepage "https://github.com/MadnessEngineering/Tinker"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Tinker.app"
  binary "#{appdir}/Tinker.app/Contents/MacOS/tinker"

  # Ad-hoc signed, not notarized: clear the quarantine flag so it opens.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Tinker.app"],
        writable_paths: ["Tinker.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/.tinker",
    "~/Library/Caches/cc.madnessinteractive.tinker",
    "~/Library/HTTPStorages/cc.madnessinteractive.tinker",
    "~/Library/HTTPStorages/cc.madnessinteractive.tinker.binarycookies",
    "~/Library/WebKit/cc.madnessinteractive.tinker",
  ]

  caveats <<~EOS
    Tinker is not notarized. This cask clears its quarantine flag on install
    so macOS opens it without a warning. If you still see "Not Opened", click
    Done (NOT "Move to Trash") and run:

      xattr -dr com.apple.quarantine "#{appdir}/Tinker.app"

    The app starts with its local API on (127.0.0.1:3003), and `tinker ctl`
    starts the app when a command needs it: `tinker ctl tab new URL`.
    Cookie jars per tab, settings and shared displays live in ~/.tinker.
  EOS
end
