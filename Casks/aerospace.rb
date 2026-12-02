cask "aerospace" do
  # script/update rewrites the version and sha256 from the release's .sha256
  # file; see AGENTS.md.
  version "0.21.3-Beta-hxmn.1"
  sha256 "434758557f0b2e8a4c9b7e5f60dd4a308df6f5b1f9d6a85466eb834db06b2e1d"

  url "https://github.com/hxmn/AeroSpace/releases/download/v#{version}/AeroSpace-v#{version}.zip"
  name "AeroSpace"
  desc "Tiling window manager in the style of i3"
  homepage "https://github.com/hxmn/AeroSpace"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "AeroSpace-v#{version}/AeroSpace.app"
  binary "AeroSpace-v#{version}/bin/aerospace"
  binary "AeroSpace-v#{version}/shell-completion/zsh/_aerospace",
         target: "#{HOMEBREW_PREFIX}/share/zsh/site-functions/_aerospace"
  binary "AeroSpace-v#{version}/shell-completion/bash/aerospace",
         target: "#{HOMEBREW_PREFIX}/etc/bash_completion.d/aerospace"
  binary "AeroSpace-v#{version}/shell-completion/fish/aerospace.fish",
         target: "#{HOMEBREW_PREFIX}/share/fish/vendor_completions.d/aerospace.fish"

  Dir["#{staged_path}/AeroSpace-v#{version}/manpage/*"].each { |man| manpage man }

  # The release is signed ad hoc, not notarized: without this Gatekeeper
  # refuses to open the app.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/AeroSpace-v#{version}/bin/aerospace"],
        must_succeed: false
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{appdir}}/AeroSpace.app"],
        must_succeed: false
  end

  caveats <<~EOS
    The app is signed ad hoc, so macOS treats every upgrade as a new app:
    grant AeroSpace the Accessibility permission again after installing or
    upgrading (System Settings > Privacy & Security > Accessibility).
  EOS
end
