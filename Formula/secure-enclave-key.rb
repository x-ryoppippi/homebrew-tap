class SecureEnclaveKey < Formula
  desc "Secure Enclave-backed SSH and Git signing helper for macOS"
  homepage "https://github.com/x-ryoppippi/secure-enclave-key"
  url "https://github.com/x-ryoppippi/secure-enclave-key/releases/download/v0.4.0/secure-enclave-key-v0.4.0-macos-arm64.tar.gz"
  sha256 "26ef48482d05d884f50254082a9230bb653047bc622d426ea8b4b020fa8f0739"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "secure-enclave-key", "secure-enclave-key-git-sign"
    bin.install_symlink "secure-enclave-key" => "sek"
  end

  test do
    assert_match "Secure Enclave", shell_output("#{bin}/secure-enclave-key --help")
  end
end
