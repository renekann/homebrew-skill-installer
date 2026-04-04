class SkillInstaller < Formula
  desc "Install Claude Code skills from GitHub"
  homepage "https://github.com/renekann/skill-installer"
  url "https://github.com/renekann/skill-installer/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "e1668fcf4f1a57d1b2e3c18e8350b812156dccca19c8008e8ed9a14a18265f45"
  version "0.1.4"
  license "MIT"

  depends_on "python3"

  def install
    venv = virtualenv_create(libexec, "python3")
    venv.pip_install buildpath
    bin.install_symlink libexec/"bin/skill-install"
  end

  test do
    system "#{bin}/skill-install", "--version"
  end
end

