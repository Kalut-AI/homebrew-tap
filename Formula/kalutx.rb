class Kalutx < Formula
  desc "Run policy-governed, multi-agent code reviews with Codex"
  homepage "https://github.com/Kalut-AI/KalutX"
  url "https://github.com/Kalut-AI/KalutX/releases/download/v1.0.2/kalutx-1.0.2.tgz"
  sha256 "c3287da396f1c75ae18a406bdcf3d18fb693a9948e7c1bf8b4715ba955bcad9c"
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
