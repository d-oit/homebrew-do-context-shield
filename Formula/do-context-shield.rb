# Generated from the upstream GitHub Release SHA256SUMS file.
class DoContextShield < Formula
  desc "Local privacy boundary for coding agents"
  homepage "https://github.com/d-oit/do-context-shield"
  license "PolyForm-Noncommercial-1.0.0"
  version "0.6.0"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/d-oit/do-context-shield/releases/download/v0.6.0/do-context-shield-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "c039fbf374107ec533c6fde177e0758a8e528aea3d40d741a6ed2da1871319cd"
    end
    on_intel do
      url "https://github.com/d-oit/do-context-shield/releases/download/v0.6.0/do-context-shield-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "ef40cf561f4da3eb2f841dbfb7257cc42d6e2657cd39b94fe1188b2f3575cd2b"
    end
  end

  def install
    bin.install "do-context-shield"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/do-context-shield --version")
  end
end
