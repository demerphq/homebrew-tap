class GitComposeCommit < Formula
  desc "Compose structured Git commit messages"
  homepage "https://github.com/demerphq/git-compose-commit"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.5.0/git-compose-commit-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "f8b4fd5cb6cce0eb0b6ca99031ef407ff8183dd3946e70b5e9530272c3602ec5"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.5.0/git-compose-commit-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "74ae6725a6580b06d7ea46acacf23a4203880ddc465ca691e13f6cdb26d30778"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.5.0/git-compose-commit-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "80853ead9729a0d47fded960387cc3cdc8c43fcf1e5340f4725daaa00781a9a9"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.5.0/git-compose-commit-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b2ca92a0b06ea19bc5673d56553f4d5e3349025e49e5b71c01c4049bc438a033"
    end
  end

  def install
    bin.install "git-compose-commit", "cli-compose-text"
  end

  test do
    assert_match "git-compose-commit", shell_output("#{bin}/git-compose-commit --version")
  end
end
