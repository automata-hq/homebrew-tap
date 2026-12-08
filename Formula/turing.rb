class Turing < Formula
  desc "Native Rust + Metal 3 local LLM inference engine for Apple Silicon"
  homepage "https://github.com/automata-hq/homebrew-tap"
  url "https://github.com/automata-hq/homebrew-tap/releases/download/turing-v0.1.4/turing-v0.1.4-aarch64-apple-darwin.tar.gz"
  sha256 "e4655f6fd44b2cd034c2243b2b555218077d2329126c9f7bf9158e147f849f13"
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
