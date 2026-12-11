class GitComposeCommit < Formula
  desc "Compose structured Git commit messages"
  homepage "https://github.com/demerphq/git-compose-commit"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.6.0/git-compose-commit-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "a07ee7a2d64a32d6fb3f35bbf39869b15c2dd874d1853e21a33a48ef2aef27f7"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.6.0/git-compose-commit-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "4f039cf9181db4632196246899408ddb512f3375060fedf35f77c69a02d8d1ad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.6.0/git-compose-commit-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f7287e16b25d8e3c7766014ee404ea70028ec4d2030f64a7429399636fe1e1f1"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.6.0/git-compose-commit-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2dc8e537e0086883291cfcd71ffc7f89b38815df573ca826ad5cfcd4e82612da"
    end
  end

  def install
    bin.install "git-compose-commit", "cli-compose-text"
  end

  test do
    assert_match "git-compose-commit", shell_output("#{bin}/git-compose-commit --version")
  end
end
