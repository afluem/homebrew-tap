class Smtpcheck < Formula
  desc "Inspect an SMTP server without sending mail"
  homepage "https://ehloguild.github.io/smtpcheck/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.1.0/smtpcheck_0.1.0_darwin_arm64.tar.gz"
      sha256 "16ad60004e51625d98cdb5951cd705a209066596f0574237cff317b23744944d"
    end
    on_intel do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.1.0/smtpcheck_0.1.0_darwin_amd64.tar.gz"
      sha256 "3f1d2d3c883c66b8f1c4532a2bf9d449bde56abe7a90e2c034e6dc69742b8699"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.1.0/smtpcheck_0.1.0_linux_arm64.tar.gz"
      sha256 "52002a2afaa8f6e1f765fbe5bf7b9ce2b794198efc26e57498e5e3844fdc80c3"
    end
    on_intel do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.1.0/smtpcheck_0.1.0_linux_amd64.tar.gz"
      sha256 "ccfa77fe49ea793803702dfe73a4b57801154ae8593190567f5716675a146961"
    end
  end

  def install
    bin.install "smtpcheck"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/smtpcheck --version")
  end
end
