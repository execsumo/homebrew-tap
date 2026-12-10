class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.7.0"
  preserve_rpath

  on_arm do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.0/harness-asset-manager-v0.7.0-darwin-arm64.tar.gz"
    sha256 "4c9cee5cf8ea38b2fa5fbe2279b9203d981cceca645507615a68571af2eba733"
  end

  on_intel do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.0/harness-asset-manager-v0.7.0-darwin-x64.tar.gz"
    sha256 "da6ca44582db851ec969bc9d6baafca3f0facfd1305f0747ceead03cc9048f67"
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
    assert_match "0.7.0", output
    alias_output = shell_output("#{bin}/harnessam --version")
    assert_match "0.7.0", alias_output
  end
end
