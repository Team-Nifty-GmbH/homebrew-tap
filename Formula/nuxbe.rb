# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxbe.rb. The release
# workflow fills the @...@ placeholders and commits it to the tap. Change
# anything else here, never in the tap.
class Nuxbe < Formula
  desc "Command line for nuxbe / Flux ERP instances"
  homepage "https://github.com/Team-Nifty-GmbH/nuxbe-cli"
  version "0.1.1"
  license "MIT"

  base = "https://github.com/Team-Nifty-GmbH/nuxbe-cli/releases/download/v0.1.1/nuxbe_0.1.1"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "6d19ae0eedde783be691348c9ec931a4a27dac12774d489977747e77133ae331"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "0a7e3e94d975e49959c51e65deeb6f3c31d2f54655b40912e96fa2ba1c7e2867"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "a5458fe47bbba8f74c04e7efce39e75e7947f54891614f83cb7f6e96a5b55505"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "b2653f5d4b73e24ec28010fb48537950bc7543ca44942a4e658e2a837282b87a"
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
