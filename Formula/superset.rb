class Superset < Formula
  desc "CLI and host-service for Paradev"
  homepage "https://paradev.com"
  version "2.0.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-arm64.tar.gz"
      sha256 "ded04c0f0adb208bbba67e4881f61558b7356268945026dc619d1d6b96c1e381"
    end
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-x64.tar.gz"
      sha256 "dfbc16d67f6359fde06cc4e42ecdd40568bb89a650ab59946f5aef6adee5b096"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-x64.tar.gz"
      sha256 "efb6045b41393555b7fc8506acef7a4e66395c12e27b9dd8ecc0c5ccc3ca05dd"
    end
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-arm64.tar.gz"
      sha256 "5320dcd21c7e6bbd2ba76fcf8a231f78f037d604b3fad836e51bba4fdd0450a3"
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
