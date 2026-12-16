class Paradev < Formula
  desc "CLI and host-service for Paradev"
  homepage "https://paradev.com"
  version "2.0.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-arm64.tar.gz"
      sha256 "d468935b34564b3996a8ead46ee92c08f4bdd05197b53890f7ca401898c127c1"
    end
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-darwin-x64.tar.gz"
      sha256 "ed47897ec8794e10fbdf1c8273e0e4008d2851cd0ebb3e34b8cbced063801aa1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-x64.tar.gz"
      sha256 "a4bc8b902aeca7aba4cf1d9f1c1d90c5cc828526c91046e035b324e2ab3bee07"
    end
    on_arm do
      url "https://github.com/paradevai/paradev/releases/download/cli-v#{version}/superset-linux-arm64.tar.gz"
      sha256 "9a77a94dcbaa99996e10fd3c119a44c53a665fbaf47191f86fa9a446a7b9f355"
    end
  end

  conflicts_with "paradevai/tap/superset", because: "both install the `superset` and `paradev` commands"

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
