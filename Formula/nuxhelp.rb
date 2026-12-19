# Template for Team-Nifty-GmbH/homebrew-tap Formula/nuxhelp.rb. The release
# workflow (publish-direct) fills the @...@ placeholders and commits
# it to the tap. Change anything else here, never in the tap.
class Nuxhelp < Formula
  desc "Connect to machines running the nuxhelp app"
  homepage "https://team-nifty.com"
  version "0.8.5"

  base = "https://apt.team-nifty.com/downloads/nuxhelp-cli/nuxhelp-cli-0.8.5"
  on_macos do
    on_arm do
      url "#{base}-darwin-arm64.tar.gz"
      sha256 "3e51e65c80f3231378a6503ebb4fe8c3dc5acdfa8becb6c3606f44de999f9f6d"
    end
    on_intel do
      url "#{base}-darwin-amd64.tar.gz"
      sha256 "ab363e4d6f509b98c4bb63bf7bee073dfeae8217afe0abfdd4f74047fb246a14"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "ef1c578180f78d2291296450d79ee675694337c4bf20ae25930db4bbb5864a50"
    end
    on_intel do
      url "#{base}-linux-amd64.tar.gz"
      sha256 "d272083b786a23755b491c033a6f3215fec333758a8e29804d5c2bad4c597dd5"
    end
  end

  def install
    bin.install "nuxhelp"
  end

  test do
    assert_match "support tool", shell_output("#{bin}/nuxhelp --help 2>&1")
  end
end
