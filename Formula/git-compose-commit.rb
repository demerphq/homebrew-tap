class GitComposeCommit < Formula
  desc "Compose structured Git commit messages"
  homepage "https://github.com/demerphq/git-compose-commit"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.1/git-compose-commit-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "80cf11579123505195cf406a63db61aed58cb130291aed7e337fd508aac57875"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.1/git-compose-commit-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "cdb69cfe524927d3c91397ffe21ea6c2f874186ed4ad95411d5349911e5787ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.1/git-compose-commit-v0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "495cc740746df33121830802ecf7447536b9db95e3f79710df2b572578014170"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.1/git-compose-commit-v0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3c0cf4fcd5e817781fe2cbc4a3f2c60e6187abf0cc624cee3e01f1657a3dd374"
    end
  end

  def install
    bin.install "git-compose-commit", "cli-compose-text"
  end

  test do
    assert_match "git-compose-commit", shell_output("#{bin}/git-compose-commit --version")
  end
end
