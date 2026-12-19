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
      url "https://github.com/3leaps/canondocs/releases/download/v0.2.0/canondocs-darwin-arm64"
      sha256 "22ce312badea2d7f4d262e4f8a69f482503ebe6a8b7e7c95ce50725a0090b691"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/3leaps/canondocs/releases/download/v0.2.0/canondocs-linux-amd64"
      sha256 "534521c118840c00cbe33e3c866b88e053827ba87fb7b8e4efa8b00b24fb105d"
    end
    on_arm do
      url "https://github.com/3leaps/canondocs/releases/download/v0.2.0/canondocs-linux-arm64"
      sha256 "e13478810281d36913af2024bff97bf5ffcecbf14218192e52b65f124c8b69fa"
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
