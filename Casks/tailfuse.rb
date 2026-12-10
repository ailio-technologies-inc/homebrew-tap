cask "tailfuse" do
  version "0.1.44"
  sha256 "83442546f028fc62c98db05c6e9d478a977aaa294d2c1b6259d94d744bc2626c"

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
