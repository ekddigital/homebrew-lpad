class Lpad < Formula
  desc "EKD Digital Launchpad CLI"
  homepage "https://github.com/ekddigital/lpad-cli"
  url "https://raw.githubusercontent.com/ekddigital/lpad-cli/v0.1.1/bin/lpad.js"
  version "0.1.1"
  sha256 "c7090e29a959ea3a5130042f2e627a56aa47262c70e23c5a47702fab14b332c1"

  depends_on "node"

  def install
    bin.install "lpad.js" => "lpad"
    chmod 0755, bin/"lpad"
  end

  test do
    assert_match "lpad v#{version}", shell_output("#{bin}/lpad --version")
  end
end
