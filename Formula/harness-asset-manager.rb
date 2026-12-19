class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.7.4"
  preserve_rpath

  on_arm do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.4/harness-asset-manager-v0.7.4-darwin-arm64.tar.gz"
    sha256 "9df7ce238ae085d6264ab34e775784fd497378972ad15d58658f4be566cf85b6"
  end

  on_intel do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.4/harness-asset-manager-v0.7.4-darwin-x64.tar.gz"
    sha256 "5cd8bc598a00374e4534cdc5210a21641faea2c6dee9031e1fa52305a2657614"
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
    assert_match "0.7.4", output
    alias_output = shell_output("#{bin}/harnessam --version")
    assert_match "0.7.4", alias_output
  end
end
