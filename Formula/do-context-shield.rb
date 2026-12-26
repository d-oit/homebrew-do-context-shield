# Generated from the upstream GitHub Release SHA256SUMS file.
class DoContextShield < Formula
  desc "Local privacy boundary for coding agents"
  homepage "https://github.com/d-oit/do-context-shield"
  license "PolyForm-Noncommercial-1.0.0"
  version "0.5.0"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/d-oit/do-context-shield/releases/download/v0.5.0/do-context-shield-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "d6cb7c80d5e224304e28bbd62309589d33a8b31f75343e6c60e9febacb6855a6"
    end
    on_intel do
      url "https://github.com/d-oit/do-context-shield/releases/download/v0.5.0/do-context-shield-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "b77184fdad3d1b8acb00ba5c014590286bf12f2e65a12af272ae4c6eb8d205e5"
    end
  end

  def install
    bin.install "do-context-shield"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/do-context-shield --version")
  end
end
