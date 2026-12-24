class Lpad < Formula
  desc "EKD Digital Launchpad CLI"
  homepage "https://github.com/ekddigital/lpad-cli"
  url "https://raw.githubusercontent.com/ekddigital/lpad-cli/v0.4.0/bin/lpad.js"
  version "0.4.0"
  sha256 "c71fc4fbf3f4a6a69cd2df2d6f0d049d84c107d624ddf7942d046e03e616db3b"

  depends_on "node"

  def install
    # Keep the .mjs name so every supported Node version loads it as ES modules.
    libexec.install "lpad.js" => "lpad.mjs"
    chmod 0755, libexec/"lpad.mjs"
    bin.install_symlink libexec/"lpad.mjs" => "lpad"
  end

  test do
    assert_match "lpad v#{version}", shell_output("#{bin}/lpad --version")
  end
end
