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
      url "https://github.com/hxmn/jired/releases/download/v0.41.2/jired-v0.41.2-aarch64-apple-darwin.tar.gz"
      sha256 "4aa2378e4b769a9b0a358dfd7127a2f42235131e0b826703b5fa814461206033"
    end
    on_intel do
      url "https://github.com/hxmn/jired/releases/download/v0.41.2/jired-v0.41.2-x86_64-apple-darwin.tar.gz"
      sha256 "3dd86e3350c62c68cf2485268af016d98bc98958298a34c623a91d43b79c69f5"
    end
  end

  # The static musl builds: nothing to link against, whatever the host's glibc.
  on_linux do
    on_arm do
      url "https://github.com/hxmn/jired/releases/download/v0.41.2/jired-v0.41.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91f773b9ea6d15b3f99b20ded7d89e0b15e8773879d134103a382b5b8544bf7e"
    end
    on_intel do
      url "https://github.com/hxmn/jired/releases/download/v0.41.2/jired-v0.41.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c3464f09dc62309abad6b4518b965943d59f881a812c7212113b42c8f76b65d7"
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
