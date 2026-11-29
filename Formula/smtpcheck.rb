class Smtpcheck < Formula
  desc "Inspect an SMTP server without sending mail"
  homepage "https://ehloguild.github.io/smtpcheck/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.3.0/smtpcheck_0.3.0_darwin_arm64.tar.gz"
      sha256 "979321c422ddda340c940f348e298f9e05122261cf9854f1fc599df619e1b483"
    end
    on_intel do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.3.0/smtpcheck_0.3.0_darwin_amd64.tar.gz"
      sha256 "9eedc4ddd0d44e786bc5f228869db47e6de1387e02d7d0cf3cba81c6a6d51c3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.3.0/smtpcheck_0.3.0_linux_arm64.tar.gz"
      sha256 "b5c2bc15b4244b3b1754c91601bdc4aa7b79d13b411d657c0f2457915c21c2f9"
    end
    on_intel do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.3.0/smtpcheck_0.3.0_linux_amd64.tar.gz"
      sha256 "5bb57ba4440ab48cdd1bb22fc2d9bbb4d4f0c87ad93322c391d9e9fefc5762be"
    end
  end

  def install
    bin.install "smtpcheck"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/smtpcheck --version")
  end
end
