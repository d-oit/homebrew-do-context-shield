# Generated from the upstream GitHub Release SHA256SUMS file.
class DoContextShield < Formula
  desc "Local privacy boundary for coding agents"
  homepage "https://github.com/d-oit/do-context-shield"
  license "PolyForm-Noncommercial-1.0.0"
  version "0.2.0"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/d-oit/do-context-shield/releases/download/v0.2.0/do-context-shield-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "57459781816e67bf33a495ad2bf4efb4b4ff2fb06af3a0c6f5189080569165d5"
    end
    on_intel do
      url "https://github.com/d-oit/do-context-shield/releases/download/v0.2.0/do-context-shield-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "d6fecb4158e8448aed921bee13393cf48f5224690270b7ebcb7e9c91bf6b011f"
    end
  end

  def install
    bin.install "do-context-shield"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/do-context-shield --version")
  end
end
