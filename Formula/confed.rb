class Confed < Formula
  desc "Confluence pages as Markdown files on your disk, synced like git"
  homepage "https://github.com/hxmn/confed"

  # Release archives, one per platform. script/update rewrites the version and
  # every sha256 here from the release's .sha256 files; see AGENTS.md.
  # The default is the macOS Apple silicon build; Linux overrides it below.
  url "https://github.com/hxmn/confed/releases/download/v0.24.5/confed-v0.24.5-aarch64-apple-darwin.tar.gz"
  sha256 "f2b16aa96fdabbb867a2c877cc1c860fc4834a8d30e7f06ececb8f8ea032b579"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Apple silicon only: there is no build for Intel Macs. The URL above still
  # applies there, so the formula still loads and brew refuses to install it.
  on_macos do
    depends_on arch: :arm64
  end

  # The static musl builds: nothing to link against, whatever the host's glibc.
  on_linux do
    on_arm do
      url "https://github.com/hxmn/confed/releases/download/v0.24.5/confed-v0.24.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "21387dc7285fe69d20902b73854e72f245015b211ba45e634bcdc14ebfdd0bbb"
    end
    on_intel do
      url "https://github.com/hxmn/confed/releases/download/v0.24.5/confed-v0.24.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "445be8fe65a14303af5499feb075e9cfe195a3a482ab785b7ebc27e4446fb3a1"
    end
  end

  def install
    bin.install "confed"
    generate_completions_from_executable(bin/"confed", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/confed --version")
  end
end
