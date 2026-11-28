class Smtpcheck < Formula
  desc "Inspect an SMTP server without sending mail"
  homepage "https://ehloguild.github.io/smtpcheck/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.2.0/smtpcheck_0.2.0_darwin_arm64.tar.gz"
      sha256 "63074284ac8fa91a7db1b07d26ddc964cba9c04645e919da7ba0e43b51b4c8ea"
    end
    on_intel do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.2.0/smtpcheck_0.2.0_darwin_amd64.tar.gz"
      sha256 "f34339093cd2fdb893268ff1e12f36e877a2b2a7cdd1223ec1b278484bb6811c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.2.0/smtpcheck_0.2.0_linux_arm64.tar.gz"
      sha256 "2ec83fb7cdcae277a682ec71c9b9ec779b048501934e77fa5dec34fe9ea13a8b"
    end
    on_intel do
      url "https://github.com/ehloguild/smtpcheck/releases/download/v0.2.0/smtpcheck_0.2.0_linux_amd64.tar.gz"
      sha256 "6a32801898daa15bad172326063b313a132c3c42257efe75bd82090760e16153"
    end
  end

  def install
    bin.install "smtpcheck"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/smtpcheck --version")
  end
end
