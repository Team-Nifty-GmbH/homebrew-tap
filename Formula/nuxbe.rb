# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxbe.rb. The release
# workflow fills the @...@ placeholders and commits it to the tap. Change
# anything else here, never in the tap.
class Nuxbe < Formula
  desc "Command line for nuxbe / Flux ERP instances"
  homepage "https://github.com/Team-Nifty-GmbH/nuxbe-cli"
  version "0.1.2"
  license "MIT"

  base = "https://github.com/Team-Nifty-GmbH/nuxbe-cli/releases/download/v0.1.2/nuxbe_0.1.2"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "bc9e96d342cc1551cb80792e8149cd90dddbaea8747601c04a9835ffea927b5b"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "b5aeb5be88280b749b4d92766b2118e92ef60000f9255f3ed5155835c4dff423"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "780d0d6e3920e05e2934da2861ade9da4971d516398273ed00aed22fd4ab77c7"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "92fa5795499404db8708f40d9a45b58a0c9fec8235e72d79b9138bea39cf25f7"
    end
  end

  def install
    bin.install "nuxbe"
    generate_completions_from_executable(bin/"nuxbe", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nuxbe --version")
  end
end
