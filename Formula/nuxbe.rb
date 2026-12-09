# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxbe.rb. The release
# workflow fills the @...@ placeholders and commits it to the tap. Change
# anything else here, never in the tap.
class Nuxbe < Formula
  desc "Command line for nuxbe / Flux ERP instances"
  homepage "https://github.com/Team-Nifty-GmbH/nuxbe-cli"
  version "0.1.0"
  license "MIT"

  base = "https://github.com/Team-Nifty-GmbH/nuxbe-cli/releases/download/v0.1.0/nuxbe_0.1.0"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "5007d65b12e72386053500e7d5046770b1f5498a3829004440c73f109b636908"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "dd524ef2c3370a900803dd4c0e79aff6b81d24d3a4fa37f6871cdff14f229325"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "8539191076d5ef5d7d2736e33d9548afbdcb8741a4fc116a63f2917d5df67e03"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "3bad3b4d1b4ef3c3f5d004ea590b665f3c35b1ba76ef889e15188323fe815077"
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
