class Smtpcheck < Formula
  desc "Inspect an SMTP server without sending mail"
  homepage "https://afluem.github.io/smtpcheck/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/afluem/smtpcheck/releases/download/v0.4.1/smtpcheck_0.4.1_darwin_arm64.tar.gz"
      sha256 "f16b3e6dd9310cbed3adf6059a92c41268e8930a437fff2e6e0a74543d3e6e1c"
    end
    on_intel do
      url "https://github.com/afluem/smtpcheck/releases/download/v0.4.1/smtpcheck_0.4.1_darwin_amd64.tar.gz"
      sha256 "4307a42176baad46c3ac93dc8da34bb5e81e37a80cf016dc017ce5e449700a8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/afluem/smtpcheck/releases/download/v0.4.1/smtpcheck_0.4.1_linux_arm64.tar.gz"
      sha256 "1ccc3416b4c8f6a08f16dab45118f526fbf00e19bce97fbd8a4640aa8a7cf68c"
    end
    on_intel do
      url "https://github.com/afluem/smtpcheck/releases/download/v0.4.1/smtpcheck_0.4.1_linux_amd64.tar.gz"
      sha256 "6c4c347bce7a5ebb87e88e8d73f41d035f18bbbd0871ba524762b5e4c4ac859c"
    end
  end

  def install
    bin.install "smtpcheck"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/smtpcheck --version")
  end
end
