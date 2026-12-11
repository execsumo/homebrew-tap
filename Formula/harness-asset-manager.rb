class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.7.1"
  preserve_rpath

  on_arm do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.1/harness-asset-manager-v0.7.1-darwin-arm64.tar.gz"
    sha256 "8f7b68eea85f800f1c719bffb3f88ba79a0cfe2fc28e5c46c4ea822b1bb55331"
  end

  on_intel do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.1/harness-asset-manager-v0.7.1-darwin-x64.tar.gz"
    sha256 "3c7d5373619b225e57d11df347359061080573af1b877e25116f4861730825a0"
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
    assert_match "0.7.1", output
    alias_output = shell_output("#{bin}/harnessam --version")
    assert_match "0.7.1", alias_output
  end
end
