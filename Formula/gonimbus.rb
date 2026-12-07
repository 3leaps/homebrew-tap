class Gonimbus < Formula
  desc "Cloud object storage crawl, inspect, and streaming CLI"
  homepage "https://github.com/3leaps/gonimbus"
  license "Apache-2.0"

  # No darwin-amd64 binary is published. The head spec gives unsupported
  # platforms a buildable fallback and keeps tap-wide readall checks valid.
  head "https://github.com/3leaps/gonimbus.git", branch: "main"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/3leaps/gonimbus/releases/download/v0.5.3/gonimbus-darwin-arm64"
      sha256 "3950460648fb6b7c6ac65154250368a9f5d80eaee7a2f7d9bf1076a2ebcc70b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/3leaps/gonimbus/releases/download/v0.5.3/gonimbus-linux-amd64"
      sha256 "ce4cbd46c86f71e4c793374cc4045beea00ffc519d319ad75bce1e15be6dd0dd"
    end

    on_arm do
      url "https://github.com/3leaps/gonimbus/releases/download/v0.5.3/gonimbus-linux-arm64"
      sha256 "ff405d7da09ac8edc74b58eb6438d441d71977740aa1b05a740003916b62958b"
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
