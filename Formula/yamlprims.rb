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
      url "https://github.com/3leaps/yamlprims/releases/download/v0.4.0/yamlprims-0.4.0-darwin-arm64.tar.gz"
      sha256 "fccee5bf21c475021befc5e2a2d20cf1eafadbdb8e0d4129c0ce4cf7d7713461"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/3leaps/yamlprims/releases/download/v0.4.0/yamlprims-0.4.0-linux-amd64.tar.gz"
      sha256 "01dc79c3560c05ab6ae2c9abce7ea795248f221f225486f166dab00e78d5d09d"
    end

    on_arm do
      url "https://github.com/3leaps/yamlprims/releases/download/v0.4.0/yamlprims-0.4.0-linux-arm64.tar.gz"
      sha256 "053c610a6e413e386c7627805f71eb16e7258d37b041d6f7e4fba4356279e123"
    end
  end

  def install
    bin.install "yamlprims"
  end

  test do
    system bin/"yamlprims", "--version"
  end
end
