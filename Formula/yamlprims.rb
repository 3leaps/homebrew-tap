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
      url "https://github.com/3leaps/yamlprims/releases/download/v0.5.1/yamlprims-0.5.1-darwin-arm64.tar.gz"
      sha256 "cba2f6740af837447676a238bc4420472db21a79531a568adfea0649512c53aa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/3leaps/yamlprims/releases/download/v0.5.1/yamlprims-0.5.1-linux-amd64.tar.gz"
      sha256 "e18d979b522b728e27715d22d4b1d99b1a96d160d51fef11691577afefab35e3"
    end

    on_arm do
      url "https://github.com/3leaps/yamlprims/releases/download/v0.5.1/yamlprims-0.5.1-linux-arm64.tar.gz"
      sha256 "f7beb6dcf2287bfa6c2ea666000b5dc7b2ea75f0c4dddfa8c24934b3f6187815"
    end
  end

  def install
    bin.install "yamlprims"
  end

  test do
    system bin/"yamlprims", "--version"
  end
end
