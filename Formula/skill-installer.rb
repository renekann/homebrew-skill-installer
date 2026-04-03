class SkillInstaller < Formula
  desc "Install Claude Code skills from GitHub"
  homepage "https://github.com/renekann/skill-installer"
  url "https://github.com/renekann/skill-installer/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "e916e9571f7a42269731ce47d114d706476da3a5ea468a107ba7cf3e8a61cc82"
  version "0.1.0"
  license "MIT"

  depends_on "python3"

  def install
    bin.install "skill_installer.py" => "skill-install"
  end

  test do
    system "#{bin}/skill-install", "--version"
  end
end
