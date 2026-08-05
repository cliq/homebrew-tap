# typed: false
# frozen_string_literal: true

class Codexwho < Formula
  desc "Manage multiple Codex CLI account configurations"
  homepage "https://github.com/cliq/codexwho"
  url "https://github.com/cliq/codexwho/archive/refs/tags/1.0.0.tar.gz"
  sha256 "e958bb6510f88763559411eabb028ebc7d629181e79fc2805e411e66943dc1a7"
  license "MIT"
  head "https://github.com/cliq/codexwho.git", branch: "main"

  def install
    bin.install "bin/codexwho"
  end

  def caveats
    <<~EOS
      To enable account aliases, add this line to your shell config:

        For zsh (~/.zshrc):
          eval "$(codexwho shell-init)"

        For bash (~/.bashrc):
          eval "$(codexwho shell-init)"

      Then reload your shell:
        source ~/.zshrc  # or source ~/.bashrc

      Quick start:
        codexwho add work      # Create 'work' account
        codexwho add personal  # Create 'personal' account
        source ~/.zshrc        # Reload shell
        codexwho-work          # Launch Codex with 'work' account

      For more information:
        codexwho help
    EOS
  end

  test do
    assert_match "codexwho #{version}", shell_output("#{bin}/codexwho version")
    assert_match "Configured Codex accounts:", shell_output("#{bin}/codexwho list 2>&1", 0)
  end
end
