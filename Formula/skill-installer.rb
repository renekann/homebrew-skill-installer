class SkillInstaller < Formula
  desc "Install Claude Code skills from GitHub"
  homepage "https://github.com/renekann/skill-installer"
  url "https://github.com/renekann/skill-installer/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  version "0.1.5"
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

