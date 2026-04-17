class Lpad < Formula
  desc "EKD Digital Launchpad CLI"
  homepage "https://github.com/ekddigital/lpad-cli"
  url "https://raw.githubusercontent.com/ekddigital/lpad-cli/v0.1.0/bin/lpad.js"
  version "0.1.0"
  sha256 "100fd765e0d89969c827e9e8779bfb86fafb108cc31dd78c5ad6d30e06d1f96a"

  depends_on "node"

  def install
    bin.install "lpad.js" => "lpad"
    chmod 0755, bin/"lpad"
  end

  test do
    assert_match "lpad v#{version}", shell_output("#{bin}/lpad --version")
  end
end
