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
      url "https://github.com/hxmn/jired/releases/download/v0.43.1/jired-v0.43.1-aarch64-apple-darwin.tar.gz"
      sha256 "93454cc726c6c6513e503f49b46ad70533c1831341d47fcf1ff3826919f9831f"
    end
    on_intel do
      url "https://github.com/hxmn/jired/releases/download/v0.43.1/jired-v0.43.1-x86_64-apple-darwin.tar.gz"
      sha256 "3a4ba8446b403a644e367646287de0aba60c1b45a0bfc868436312748712821b"
    end
  end

  # The static musl builds: nothing to link against, whatever the host's glibc.
  on_linux do
    on_arm do
      url "https://github.com/hxmn/jired/releases/download/v0.43.1/jired-v0.43.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f8a0cb4ac44220cc8965090ebbb2907d1cc46f29a2f22678336513d1889ce67"
    end
    on_intel do
      url "https://github.com/hxmn/jired/releases/download/v0.43.1/jired-v0.43.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b9a8c8406babb7466a1706da1e39b41598b68ee814f78773f0673ee18b9130a"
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
