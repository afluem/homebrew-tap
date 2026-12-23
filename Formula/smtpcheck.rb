class Smtpcheck < Formula
  desc "Inspect an SMTP server without sending mail"
  homepage "https://afluem.github.io/smtpcheck/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/afluem/smtpcheck/releases/download/v0.5.0/smtpcheck_0.5.0_darwin_arm64.tar.gz"
      sha256 "f23685cd5b0f847c9b695da3782b9fc16f1e9e7b1a3e29885514552a578d67ab"
    end
    on_intel do
      url "https://github.com/afluem/smtpcheck/releases/download/v0.5.0/smtpcheck_0.5.0_darwin_amd64.tar.gz"
      sha256 "6c1608a6bc783d663f5a319fee29e260078f3f57d1805bfd76a58ff12934fd7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/afluem/smtpcheck/releases/download/v0.5.0/smtpcheck_0.5.0_linux_arm64.tar.gz"
      sha256 "fc0c3d066bd3e9b77bb3624b11de3cadb685783dc286ee00a44c984cb78eee54"
    end
    on_intel do
      url "https://github.com/afluem/smtpcheck/releases/download/v0.5.0/smtpcheck_0.5.0_linux_amd64.tar.gz"
      sha256 "6b2b1192a391c11c0594df413aadf6389f3e337780738201f8a6dcec2e676da4"
    end
  end

  def install
    bin.install "smtpcheck"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/smtpcheck --version")
  end
end
