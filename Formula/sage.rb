class Sage < Formula
  desc "⚡ Simple Agent Engine — Orchestrate AI coding agents from your terminal"
  homepage "https://github.com/youwangd/SageCLI"
  url "https://github.com/youwangd/SageCLI/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "85db1eaa01714a715d99b89cf61d3deb90e255d8c32fa0016a2ad9f1e12ec0bc"
  version "1.3.0"
  license "MIT"

  depends_on "jq"
  depends_on "tmux"

  def install
    bin.install "sage"
    (share/"sage"/"runtimes").install Dir["runtimes/*"]
    (share/"sage"/"tasks").install Dir["tasks/*"]
  end

  test do
    assert_match "sage", shell_output("#{bin}/sage --help 2>&1", 0)
  end
end
