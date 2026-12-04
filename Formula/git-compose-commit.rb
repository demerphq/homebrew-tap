class GitComposeCommit < Formula
  desc "Compose structured Git commit messages"
  homepage "https://github.com/demerphq/git-compose-commit"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.3.0/git-compose-commit-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "d80ffdf28c7a89be1ac8c171e41c1a4a2054ea2d3b6e4432c072b7d7b448e74d"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.3.0/git-compose-commit-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "55ecea0c720d52586ba88056ca8655a2b837c21dd0e8e57203bf19de07ac501e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.3.0/git-compose-commit-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dce878bb139828d44bb8e502ca1808b446d843d802fc8ee333a0f1ea8d621a42"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.3.0/git-compose-commit-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7821660c97267f7a911cca69122de0010b00bc64ce48cf956aa2420131a18560"
    end
  end

  def install
    bin.install "git-compose-commit", "cli-compose-text"
  end

  test do
    assert_match "git-compose-commit", shell_output("#{bin}/git-compose-commit --version")
  end
end
