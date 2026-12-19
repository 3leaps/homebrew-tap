class Canondocs < Formula
  desc "RFC 8785 canonical JSON from JSON, YAML and NDJSON"
  homepage "https://github.com/3leaps/canondocs"
  license any_of: ["MIT", "Apache-2.0"]

  # No darwin-amd64 binary is published. The head spec gives unsupported
  # platforms a buildable fallback and keeps tap-wide readall checks valid.
  head "https://github.com/3leaps/canondocs.git", branch: "main"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/3leaps/canondocs/releases/download/v0.1.2/canondocs-darwin-arm64"
      sha256 "620f44e4e8eb7ea3b5e77530f53ab195934238ca6cb8a1974b0dca38a374a707"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/3leaps/canondocs/releases/download/v0.1.2/canondocs-linux-amd64"
      sha256 "292dd3f4d1283de2076b5b2d2b2539e16d38a8ce3efccb48687a4b1b0918d2c1"
    end
    on_arm do
      url "https://github.com/3leaps/canondocs/releases/download/v0.1.2/canondocs-linux-arm64"
      sha256 "b6a761420b14c16a68aa9ec8d79c36ec96bc537d3a6630849f9799d9acee8ff1"
    end
  end

  def install
    if OS.mac?
      bin.install "canondocs-darwin-arm64" => "canondocs"
    elsif Hardware::CPU.arm?
      bin.install "canondocs-linux-arm64" => "canondocs"
    else
      bin.install "canondocs-linux-amd64" => "canondocs"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canondocs version")
  end
end
