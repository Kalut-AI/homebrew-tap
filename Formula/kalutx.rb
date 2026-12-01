class Kalutx < Formula
  desc "Run policy-governed, multi-agent code reviews with Codex"
  homepage "https://github.com/Kalut-AI/KalutX"
  url "https://github.com/Kalut-AI/KalutX/releases/download/v1.0.1/kalutx-1.0.1.tgz"
  sha256 "4faa4caf09ab2521a83752f6666dfa05d7eb5ff84301d4f22b396f34dd134924"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/kalutx"
  end

  test do
    assert_match "KalutX #{version}", shell_output("#{bin}/kalutx review-mr --help")
    assert_match "codex-cli", shell_output("#{bin}/kalutx --version")
  end
end
