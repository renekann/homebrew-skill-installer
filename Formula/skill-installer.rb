class SkillInstaller < Formula
  desc "Install Claude Code skills from GitHub"
  homepage "https://github.com/renekann/skill-installer"
  url "https://github.com/renekann/skill-installer/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "540e8447f9ad7e7fc84fc2da9a27c669739411f1e7f1f49aa7c66e6fe9fb0d4a"
  version "0.1.5"
  license "MIT"

  depends_on "python3"

  def install
    libexec.install "skill_installer.py"
    (bin/"skill-install").write <<~EOS
      #!/usr/bin/env bash
      export SKILL_INSTALLER_VERSION="#{version}"
      exec python3 "#{libexec}/skill_installer.py" "$@"
    EOS
    chmod "+x", bin/"skill-install"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skill-install --version")
  end
end

