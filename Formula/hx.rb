class Hx < Formula
  desc "Reclaim disk space: build artifacts, macOS app leftovers, duplicate files"
  homepage "https://github.com/hxmn/hx"

  # Release archives, one per platform. script/update rewrites the version and
  # every sha256 here from the release's .sha256 files; see AGENTS.md.
  # The default is the macOS Apple silicon build; Linux overrides it below.
  url "https://github.com/hxmn/hx/releases/download/v0.4.0/hx-v0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "4ecabad346ba582f573a63ea3ac567fc0e5fe65c10b41084f36ae7805ae09313"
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
      url "https://github.com/hxmn/hx/releases/download/v0.4.0/hx-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bb6148e84d22ec6a190e5199c48a9f6dbc054f170e34941201194f26e2b31d14"
    end
    on_intel do
      url "https://github.com/hxmn/hx/releases/download/v0.4.0/hx-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38934ed5b663ec553f5ebfb523ed1f7c2f9f46d44b3d9eb7697648dd63c92272"
    end
  end

  conflicts_with "evil-helix", because: "both install `hx` binaries"
  conflicts_with "helix", because: "both install `hx` binaries"
  conflicts_with "hex", because: "both install `hx` binaries"

  def install
    bin.install "hx"
    generate_completions_from_executable(bin/"hx", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hx --version")
  end
end
