cask "sudo-unlock" do
  version "0.4.0"
  sha256 "945de5b272e4110881a60f45b93bce756316e68fc9b4bfc7fb425fb81bf9d037"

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

  # A login-time first evaluation can leave a notarized app launch-disabled while
  # LaunchServices is still reseeding. Check the installed bundle, then clear its
  # quarantine so Open at Login does not inherit that stale state. spctl needs the
  # full Code Signing subsystem, which structured install steps sandbox away.
  postflight do
    app = "#{appdir}/sudo-unlock.app"
    system_command "/usr/sbin/spctl", args: ["--assess", "--type", "execute", app]
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", app]
  end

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
