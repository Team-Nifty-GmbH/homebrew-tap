# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.4.0"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.4.0"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "d9c8811e4b12077def9d6b691e798787a194927f614282ad6fce85c57745db94"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "c63b9d7a948229022c13eff354817686b8f0a09ae8012ae2bff054b5057ff54e"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "ac49204876bd172bdb417d62865faef9c5889db5081904d0d07135decd96b938"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "003d3195e18f2d6e18c69b86480538ffc3e0ad16b9a99ed6a4d644200c963bde"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
