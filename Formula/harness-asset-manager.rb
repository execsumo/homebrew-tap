class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.7.2"
  preserve_rpath

  on_arm do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.2/harness-asset-manager-v0.7.2-darwin-arm64.tar.gz"
    sha256 "1406139128ae797170afe285812fe444fd232e0a26f4f43c7e2d39999dfd6eca"
  end

  on_intel do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.2/harness-asset-manager-v0.7.2-darwin-x64.tar.gz"
    sha256 "a37e78f3c7c2967a9d60ad1cdae419b2f2a1eb15ea6f14412d5b085b4b533842"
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
    assert_match "0.7.2", output
    alias_output = shell_output("#{bin}/harnessam --version")
    assert_match "0.7.2", alias_output
  end
end
