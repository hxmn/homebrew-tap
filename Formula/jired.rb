class Jired < Formula
  desc "Offline-first CLI for working with Jira issues as Markdown files"
  homepage "https://github.com/hxmn/jired"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Release archives, one per platform. script/update rewrites the version and
  # every sha256 here from the release's .sha256 files; see AGENTS.md.
  on_macos do
    on_arm do
      url "https://github.com/hxmn/jired/releases/download/v0.43.0/jired-v0.43.0-aarch64-apple-darwin.tar.gz"
      sha256 "23f096425757d06838645449664f78c99727c00d6f58497231c684abbe4ce34a"
    end
    on_intel do
      url "https://github.com/hxmn/jired/releases/download/v0.43.0/jired-v0.43.0-x86_64-apple-darwin.tar.gz"
      sha256 "652c8ad0cf18e004e5b369f77a7074073c2f847c3f526fe95fa7745fd8b62e73"
    end
  end

  # The static musl builds: nothing to link against, whatever the host's glibc.
  on_linux do
    on_arm do
      url "https://github.com/hxmn/jired/releases/download/v0.43.0/jired-v0.43.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d04d17e1237fe58cb7462a82786ecaeaa58a19cb862c3c5e38c9d0de44a2fa25"
    end
    on_intel do
      url "https://github.com/hxmn/jired/releases/download/v0.43.0/jired-v0.43.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "78da3b88417cefea6645f036197122d520e570a699ca19d7f78a93ac6fe0cdb4"
    end
  end

  def install
    bin.install "jired"
    generate_completions_from_executable(bin/"jired", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jired --version")
  end
end
