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
      url "https://github.com/3leaps/yamlprims/releases/download/v0.5.2/yamlprims-0.5.2-darwin-arm64.tar.gz"
      sha256 "69af651ae55e5c3c39864ec8fe390cce987a82fefe585249a6c818462be982d7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/3leaps/yamlprims/releases/download/v0.5.2/yamlprims-0.5.2-linux-amd64.tar.gz"
      sha256 "4607159e977b1d7e86ff8854cf6fda90eb1feea1af36c8d5ccc0d3aee88e4d60"
    end

    on_arm do
      url "https://github.com/3leaps/yamlprims/releases/download/v0.5.2/yamlprims-0.5.2-linux-arm64.tar.gz"
      sha256 "4a8d76e1491b4e1e7e623c58fbc2983afa69dd0b2836f0e75e645e7a868326dd"
    end
  end

  def install
    bin.install "yamlprims"
  end

  test do
    system bin/"yamlprims", "--version"
  end
end
