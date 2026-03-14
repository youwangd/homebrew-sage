class Sage < Formula
  desc "⚡ Simple Agent Engine — Orchestrate AI coding agents from your terminal"
  homepage "https://github.com/youwangd/SageCLI"
  url "https://github.com/youwangd/SageCLI/archive/refs/heads/main.tar.gz"
  version "1.0.0"
  license "MIT"

  depends_on "jq"
  depends_on "tmux"

  def install
    bin.install "sage"
    # Install runtimes alongside the script
    (share/"sage"/"runtimes").install Dir["runtimes/*"]
  end

  test do
    assert_match "sage", shell_output("#{bin}/sage --help 2>&1", 0)
  end
end
