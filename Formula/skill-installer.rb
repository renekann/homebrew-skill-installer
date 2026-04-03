class SkillInstaller < Formula
  desc "Install Claude Code skills from GitHub"
  homepage "https://github.com/renekann/skill-installer"
  url "https://github.com/renekann/skill-installer/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "68264c123fe0f2d3c51ddaf8730d308763fee60dfbf42a5840386300378bef54"
  version "0.1.2"
  license "MIT"

  depends_on "python3"

  def install
    bin.install "skill_installer.py" => "skill-install"
  end

  test do
    system "#{bin}/skill-install", "--version"
  end
end
