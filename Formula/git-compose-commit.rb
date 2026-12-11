class GitComposeCommit < Formula
  desc "Compose structured Git commit messages"
  homepage "https://github.com/demerphq/git-compose-commit"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.7.0/git-compose-commit-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "80d2e96915ffe7802d8816900d2f34e592f769ee15ea6488a729d30d720d0fff"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.7.0/git-compose-commit-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "7a5415605850ae90b6d313d116974197f8e5b4045c4d667f08543d0ba1dbbc80"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.7.0/git-compose-commit-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0b9e18715e3e0df1b4376ea5a37b459e586d5f2d69d4badcb76dddace0e1d9f2"
    end
    on_arm do
      url "https://github.com/demerphq/git-compose-commit/releases/download/v0.7.0/git-compose-commit-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b16642d17278b4a9965fde25aa3ea89c3501afaafac5e49746f3c898b27ee8ca"
    end
  end

  def install
    bin.install "git-compose-commit", "cli-compose-text"
  end

  test do
    assert_match "git-compose-commit", shell_output("#{bin}/git-compose-commit --version")
  end
end
