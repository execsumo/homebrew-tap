class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.7.3"
  preserve_rpath

  on_arm do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.3/harness-asset-manager-v0.7.3-darwin-arm64.tar.gz"
    sha256 "6175cbe647a36d135d894f5537febcee7352117b6629d04047a191a833a0794e"
  end

  on_intel do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.3/harness-asset-manager-v0.7.3-darwin-x64.tar.gz"
    sha256 "ba79377cf196316eadf1f059ae7cc1628484a5755bd2d4ccd30f5cad07f322c1"
  end

  def install
    staged_root = (buildpath/"harness-asset-manager").directory? ? buildpath/"harness-asset-manager" : buildpath
    libexec.install staged_root.children
    bin.install_symlink libexec/"harness-asset-manager" => "ham"
    bin.install_symlink libexec/"harness-asset-manager" => "harnessam"
  end

  def caveats
    <<~EOS
      If `ham: command not found`, Homebrew's bin directory isn't on your PATH yet:
        eval "$(brew shellenv)"
      Add that line to your shell profile (~/.zprofile or ~/.bash_profile) to make it permanent.
    EOS
  end

  test do
    output = shell_output("#{bin}/ham --version")
    assert_match "0.7.3", output
    alias_output = shell_output("#{bin}/harnessam --version")
    assert_match "0.7.3", alias_output
  end
end
