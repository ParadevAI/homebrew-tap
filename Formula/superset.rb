class Superset < Formula
  desc "CLI and host-service for Paradev"
  homepage "https://paradev.com"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-darwin-arm64.tar.gz"
      sha256 "692592852be0d5e2f0c44e3e313f6382ac56e6d2fa0535dfd8763ba164844769"
    end
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-darwin-x64.tar.gz"
      sha256 "072dc2ce7dd65db2e3633beb445a8f71282cb98961435ca346a756fc121b50d5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-linux-x64.tar.gz"
      sha256 "7de672ebcf1bfefacec5773c4c2dd57d8a1b7d957fdfe4f3d69f11910ae3c2fe"
    end
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-linux-arm64.tar.gz"
      sha256 "b34a7b1b17fc8f7b7601fac1229fcaa5ff3cb4ed804a2bb6c9d9377c29d1e9a1"
    end
  end

  conflicts_with "paradevai/tap/paradev", because: "both install the `superset` and `paradev` commands"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/superset"
    bin.install_symlink libexec/"bin/superset-host"
    bin.install_symlink libexec/"bin/superset" => "paradev"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/superset --version")
    assert_match version.to_s, shell_output("#{bin}/paradev --version")
  end
end
