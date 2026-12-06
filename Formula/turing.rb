class Turing < Formula
  desc "Native Rust + Metal 3 local LLM inference engine for Apple Silicon"
  homepage "https://github.com/automata-hq/homebrew-tap"
  url "https://github.com/automata-hq/homebrew-tap/releases/download/turing-v0.1.0/turing-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "8633683f3991c17dddd797db667f555c8d28324aa0c489047a2d54c6dab29032"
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
