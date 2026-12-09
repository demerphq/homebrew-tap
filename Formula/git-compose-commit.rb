class GitComposeCommit < Formula
  desc "Compose structured Git commit messages"
  homepage "https://github.com/demerphq/git-compose-commit"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.0/git-compose-commit-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "da293b4ebac432b5762bc7f813c3f644cf4a69786f1cbc1c767a765bf7655534"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.0/git-compose-commit-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "941587e15e1c0daac9acf712ebac92c29521d2a30ce68677e737fca3255cefb3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.0/git-compose-commit-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "47b76e513e9995ba92fc0467a112d9b8eecf400c4ce20a26aabf37fb69f89718"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.4.0/git-compose-commit-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c809d60594497d19c1193c23d7a8266e07fb2db4c1460ac8ec897ccf2874aeba"
    end
  end

  def install
    bin.install "git-compose-commit", "cli-compose-text"
  end

  test do
    assert_match "git-compose-commit", shell_output("#{bin}/git-compose-commit --version")
  end
end
