class GitComposeCommit < Formula
  desc "Compose structured Git commit messages"
  homepage "https://github.com/demerphq/git-compose-commit"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.6.1/git-compose-commit-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "57aaa7c0b897774122a497f743d96e3898bf0379766cf7f940488d6f8a884133"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.6.1/git-compose-commit-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "86e8de7f4cb6e97019cdc382aab59fa1449ea6da5d841fcdd36e8713d458bca5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.6.1/git-compose-commit-v0.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3027602ec4af385b56c12ac9bf23d8c947966e74b63a58959d085337a6bb0218"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.6.1/git-compose-commit-v0.6.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f0cab8774f683145517ccd1c65acaaf36ebc33d2ed26bdcc6a7d901f9c0ea95"
    end
  end

  def install
    bin.install "git-compose-commit", "cli-compose-text"
  end

  test do
    assert_match "git-compose-commit", shell_output("#{bin}/git-compose-commit --version")
  end
end
