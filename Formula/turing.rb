class Turing < Formula
  desc "Native Rust + Metal 3 local LLM inference engine for Apple Silicon"
  homepage "https://github.com/automata-hq/homebrew-tap"
  url "https://github.com/automata-hq/homebrew-tap/releases/download/turing-v0.1.2/turing-v0.1.2-aarch64-apple-darwin.tar.gz"
  sha256 "ed68c7782cfa8266103253878dc407faa9600c61ff98551e8a5713309d46e1bc"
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
