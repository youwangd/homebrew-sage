class Sage < Formula
  desc "⚡ Simple Agent Engine — Orchestrate AI coding agents from your terminal"
  homepage "https://github.com/youwangd/SageCLI"
  url "https://github.com/youwangd/SageCLI/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "e8269bfcd1c8ed721007204e3bbf60fac5897c17458f4f46b918b70bbd6b55d6"
  version "1.4.0"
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
