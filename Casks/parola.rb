cask "parola" do
  version "1.2.1"
  sha256 "5e58e9e950cbbdfb5ab53ca7b9e5ef2b3a30b63da676ba7cf4b93d6633ddfe57"

  url "https://github.com/stefanovalloncini/Parola/releases/download/v#{version}/Parola-#{version}.dmg"
  name "Parola"
  desc "Offline speech-to-text, dictation and meeting transcription"
  homepage "https://parola.stefanovalloncini.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Parola.app"
  # Wrappers, not links to the helpers: a linked helper keeps a compiled-model cache of its own.
  command_wrapper "parola", executable: "#{appdir}/Parola.app/Contents/Helpers/parola"
  command_wrapper "parola-mcp", executable: "#{appdir}/Parola.app/Contents/Helpers/parola-mcp"

  zap trash: [
    "~/Library/Application Support/Parola/benchmarks",
    "~/Library/Application Support/Parola/CrashReports",
    "~/Library/Application Support/Parola/Models",
    "~/Library/Application Support/Parola/Tools",
    "~/Library/Caches/app.parola.ParolaApp",
    "~/Library/Caches/Parola",
    "~/Library/Containers/app.parola.ParolaApp.QuickLook",
    "~/Library/Containers/app.parola.ParolaApp.Share",
    "~/Library/Containers/app.parola.ParolaApp.Widgets",
    "~/Library/Group Containers/*.app.parola.shared",
    "~/Library/HTTPStorages/app.parola.ParolaApp",
    "~/Library/Preferences/app.parola.ParolaApp.plist",
    "~/Library/Saved Application State/app.parola.ParolaApp.savedState",
  ]
end
