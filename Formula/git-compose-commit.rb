class GitComposeCommit < Formula
  desc "Compose structured Git commit messages"
  homepage "https://github.com/demerphq/git-compose-commit"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.5.1/git-compose-commit-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "c7705e71548633a8a2a4ebe1bd73955b615a531cd0998eb18b289f38d79de124"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.5.1/git-compose-commit-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "81b2401e1e512d5cb6769c48cef9972fd821c45574ed08b521a285d50787e46e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.5.1/git-compose-commit-v0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "59aa6e8b9a8b2a3a0ae6851777be31cefefa95a8b6812b902641adbd3d8e3224"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.5.1/git-compose-commit-v0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a84026286d1265892887f649162a94bdd70ac8a714b578add010f8bcc0fff313"
    end
  end

  def install
    bin.install "git-compose-commit", "cli-compose-text"
  end

  test do
    assert_match "git-compose-commit", shell_output("#{bin}/git-compose-commit --version")
  end
end
