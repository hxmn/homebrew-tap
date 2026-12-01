class Gled < Formula
  desc "Mirror GitLab projects locally and edit merge requests and issues as files"
  homepage "https://github.com/hxmn/gled"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Release archives, one per platform. script/update rewrites the version and
  # every sha256 here from the release's .sha256 files; see AGENTS.md.
  on_macos do
    on_arm do
      url "https://github.com/hxmn/gled/releases/download/v0.19.2/gled-v0.19.2-aarch64-apple-darwin.tar.gz"
      sha256 "ba9c7ea7940a0ccd300e0b327a76d844f89827874dae45eb2ed8fbed43f3a5bd"
    end
    on_intel do
      url "https://github.com/hxmn/gled/releases/download/v0.19.2/gled-v0.19.2-x86_64-apple-darwin.tar.gz"
      sha256 "e4f8cdc1de279c52ba7a6a398ea0e81324bb7f77d637b488e82242a48338b1f8"
    end
  end

  # The static musl builds: nothing to link against, whatever the host's glibc.
  on_linux do
    on_arm do
      url "https://github.com/hxmn/gled/releases/download/v0.19.2/gled-v0.19.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e2e96402a432772a092a64d9b840b1a7ab1d0fb0f5b39d21b5263780cbc1fb2"
    end
    on_intel do
      url "https://github.com/hxmn/gled/releases/download/v0.19.2/gled-v0.19.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "71d8cbfb34521a92ac6f6eb8d410ff6681edd45fa6bb6e4870d6edb681740e65"
    end
  end

  def install
    bin.install "gled"
    generate_completions_from_executable(bin/"gled", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gled --version")
  end
end
