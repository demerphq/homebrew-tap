class GitComposeCommit < Formula
  desc "Compose structured Git commit messages"
  homepage "https://github.com/demerphq/git-compose-commit"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.2/git-compose-commit-v0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "bb01bd55a152c7a9bdb6af4b49f8f9624178f7ce173ee8b09d7b880a7efb8351"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.2/git-compose-commit-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "58e92543c48fbf57020fab1898490feb94d893feec00acfd73f4a09f92f0cb10"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.2/git-compose-commit-v0.4.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7cb15572abdc4571a6c2e5880ccdfc748f22f82605828cf172ae781532972155"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.2/git-compose-commit-v0.4.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "71ce92b1b631a3157dd76405a469489241e75a8dd20caadfdc31cb4067ce129b"
    end
  end

  def install
    bin.install "git-compose-commit", "cli-compose-text"
  end

  test do
    assert_match "git-compose-commit", shell_output("#{bin}/git-compose-commit --version")
  end
end
