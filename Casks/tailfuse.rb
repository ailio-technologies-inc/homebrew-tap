cask "tailfuse" do
  version "0.1.43"
  sha256 "72cfc132d50b6528e95e5237ca68936f79a1481197a47a600215ea020a6f02e4"

  url "https://github.com/ailio-technologies-inc/tailfuse/releases/download/v#{version}/tailfuse-app-v#{version}-macos-universal.zip"
  name "Tailfuse"
  desc "Menu bar app for using several Tailscale tailnets at once"
  homepage "https://tailfuse.ailio.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself (Tauri's updater, from the release's latest.json), so Homebrew's record
  # of the installed version falls behind; without this `brew outdated` lists it forever and
  # `brew upgrade` swaps the bundle under the running app, which keeps the old code until it quits.
  auto_updates true
  depends_on macos: :ventura

  app "Tailfuse.app"

  zap trash: [
    "~/.config/tailfuse",
    "~/Library/Application Support/tailfuse",
    "~/Library/Caches/com.ailio.tailfuse",
    "~/Library/Preferences/com.ailio.tailfuse.plist",
  ]
end
