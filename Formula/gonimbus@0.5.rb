class GonimbusAT05 < Formula
  desc "Cloud object storage crawl, inspect, and streaming CLI (0.5.x series)"
  homepage "https://github.com/3leaps/gonimbus"
  license "Apache-2.0"

  # No darwin-amd64 binary is published. The head spec gives unsupported
  # platforms a buildable fallback and keeps tap-wide readall checks valid.
  head "https://github.com/3leaps/gonimbus.git", branch: "main"

  keg_only :versioned_formula

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/3leaps/gonimbus/releases/download/v0.5.4/gonimbus-darwin-arm64"
      sha256 "3e130880192a1d642e3883305f94f609aecd5798d3aa72be1beb590228262ddf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/3leaps/gonimbus/releases/download/v0.5.4/gonimbus-linux-amd64"
      sha256 "c6551e721717fdb2558466bad1092299330950fc5e93e6e30beaa3a6dcea9a46"
    end

    on_arm do
      url "https://github.com/3leaps/gonimbus/releases/download/v0.5.4/gonimbus-linux-arm64"
      sha256 "04435946720ce656a9a2bb1816b13724fb64e05e57bed4d3996a6043835a49cc"
    end
  end

  def install
    bin.install "gonimbus-#{platform_suffix}" => "gonimbus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gonimbus version")
    assert_match "\"version\":\"#{version}\"", shell_output("#{bin}/gonimbus version --json").gsub(/\s+/, "")
    unless build.head?
      assert_equal stable.checksum.hexdigest, Digest::SHA256.file((bin/"gonimbus").realpath).hexdigest
    end
  end

  private

  def platform_suffix
    return "darwin-arm64" if OS.mac? && Hardware::CPU.arm?

    odie "prebuilt macOS Intel binary is not published for gonimbus #{version}" if OS.mac?
    return "linux-arm64" if Hardware::CPU.arm?

    "linux-amd64"
  end
end
