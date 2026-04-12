class SkillInstaller < Formula
  desc "Install Claude Code skills from GitHub"
  homepage "https://github.com/renekann/skill-installer"
  url "https://github.com/renekann/skill-installer/archive/refs/tags/v0.1.9.tar.gz"
  sha256 "0d7e9a1965d2323d7a2e7a5c64cab4be19429b4c3707eefc999963ca4c5529e7"
  version "0.1.9"
  license "MIT"

  depends_on "python3"

  def install
    libexec.install "skill_installer.py"
    ["skill-install", "ski"].each do |cmd|
      (bin/cmd).write <<~EOS
        #!/usr/bin/env bash
        export SKILL_INSTALLER_VERSION="#{version}"
        exec python3 "#{libexec}/skill_installer.py" "$@"
      EOS
      chmod "+x", bin/cmd
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ski --version")
  end
end

