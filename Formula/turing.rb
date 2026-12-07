class Turing < Formula
  desc "Native Rust + Metal 3 local LLM inference engine for Apple Silicon"
  homepage "https://github.com/automata-hq/homebrew-tap"
  url "https://github.com/automata-hq/homebrew-tap/releases/download/turing-v0.1.1/turing-v0.1.1-aarch64-apple-darwin.tar.gz"
  sha256 "8a6344aec197343d72660f1a44f29fce7c51b9602bd033f6c026ab91b52c23cd"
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
