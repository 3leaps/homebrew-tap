class Yamlprims < Formula
  desc "Memory-safe YAML 1.2 Core reader, writer and I-JSON projection"
  homepage "https://github.com/3leaps/yamlprims"
  license any_of: ["MIT", "Apache-2.0"]

  # No darwin-amd64 binary is published. The head spec gives unsupported
  # platforms a buildable fallback and keeps tap-wide readall checks valid.
  head "https://github.com/3leaps/yamlprims.git", branch: "main"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/3leaps/yamlprims/releases/download/v0.5.0/yamlprims-0.5.0-darwin-arm64.tar.gz"
      sha256 "b0261fe6dbd0c6d63de70391dc1dad06c48f63b5ebfdeda327c779e3b097cb0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/3leaps/yamlprims/releases/download/v0.5.0/yamlprims-0.5.0-linux-amd64.tar.gz"
      sha256 "124743d2186b61fea2b5a3ad61e895ef743a655489bbd345c279adc3402678f2"
    end

    on_arm do
      url "https://github.com/3leaps/yamlprims/releases/download/v0.5.0/yamlprims-0.5.0-linux-arm64.tar.gz"
      sha256 "e2090b9ee7fbf823978d29f515aebe9a5d6a25cb674917b86d305c1a4a24e5e6"
    end
  end

  def install
    bin.install "yamlprims"
  end

  test do
    system bin/"yamlprims", "--version"
  end
end
