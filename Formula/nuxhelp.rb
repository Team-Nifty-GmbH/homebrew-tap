# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.8.6"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.8.6"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "e65d4b03c3bc50cdb60499a09064722c9fc7cf05a6ea4408741bf19f63c92add"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "c2e1ba7f30d9c4f5b4772c396154a0cd8de498188db5381c200fa459ddef02aa"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "fe92f678aed0e55835282866fd1de8f78e39729c1dadd1f2ca3a59f7c44a7dea"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "e927231b5db53cb52ff0e1e5092854c2bd44166c6500749b91454e095d49ca83"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
