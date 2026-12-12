cask "sudo-unlock" do
  version "0.2.0"
  sha256 "2212d7966944a6e2fd3e901bc02b8c3b281801d737ccde4e727bc0fda226c8fb"

  url "https://github.com/ailio-technologies-inc/sudo-unlock/releases/download/v#{version}/sudo-unlock-mac.zip"
  name "sudo-unlock"
  desc "Menu bar app that unlocks sudo for a set time with one Touch ID"
  homepage "https://sudo-unlock.ailio.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "sudo-unlock.app"
  binary "#{appdir}/sudo-unlock.app/Contents/Resources/sudo-unlock"
  binary "#{appdir}/sudo-unlock.app/Contents/Resources/sudo-unlock", target: "sudo-lock"

  uninstall_preflight do
    system_command "#{appdir}/sudo-unlock.app/Contents/Resources/sudo-unlock", args: ["lock"], print_stderr: false
  end

  caveats <<~EOS
    Run the one-time setup (it asks for Touch ID or your password once):
      sudo-unlock setup
    It installs a sudoers rule and, for the optional admin-prompt approvals, a root-owned guard.
    To remove them before uninstalling: sudo-unlock unsetup
  EOS

  zap trash: [
    "~/.cache/sudo-unlock",
    "~/.config/sudo-unlock",
    "~/Library/Preferences/com.ailio.sudo-unlock.plist",
  ]
end
