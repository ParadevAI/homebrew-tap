class Superset < Formula
  desc "CLI and host-service for Paradev"
  homepage "https://paradev.com"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-darwin-arm64.tar.gz"
      sha256 "0c30d58b8cf6a4fd6180810cbdba0d2226d7327fd8467fcd8dd81aa377988d7e"
    end
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-darwin-x64.tar.gz"
      sha256 "74625c6f01f3838af3cf951bf21db70ee24b33addab17ee64604092d62da149e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-linux-x64.tar.gz"
      sha256 "329806fa9bf2a62fa8916d3701659d5b30f32a3e30934d04917bdd6b43e5a27b"
    end
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/paradev-linux-arm64.tar.gz"
      sha256 "102599a8f2228d961f7de76c339c9ae78502ca8aa04126757c6aadd353aa2b0d"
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
