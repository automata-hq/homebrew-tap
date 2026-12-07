class Turing < Formula
  desc "Native Rust + Metal 3 local LLM inference engine for Apple Silicon"
  homepage "https://github.com/automata-hq/homebrew-tap"
  url "https://github.com/automata-hq/homebrew-tap/releases/download/turing-v0.1.3/turing-v0.1.3-aarch64-apple-darwin.tar.gz"
  sha256 "27644e571fc664936b72639cc03fdacdc3fcb682070db24180671a8c4e2ea42a"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "turing"
  end

  test do
    assert_match "turing #{version}", shell_output("#{bin}/turing --version")
    assert_match "serve", shell_output("#{bin}/turing --help")
    assert_match '"native_backend": "rust-metal"', shell_output("#{bin}/turing capabilities --json")
  end
end
