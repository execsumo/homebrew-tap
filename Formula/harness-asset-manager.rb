class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.7.6"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.6/harness-asset-manager-v0.7.6-darwin-arm64.tar.gz"
      sha256 "144786079efb0ca156282f6e6d16a13bcb9692fcf020cd28aa2e77c350b6f115"
    end

    on_intel do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.6/harness-asset-manager-v0.7.6-darwin-x64.tar.gz"
      sha256 "d2362e7b0156f5a21a1e79c7d98b23d4739dcafdec01c1b42ec2e5aa7bdec718"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.6/harness-asset-manager-v0.7.6-linux-arm64.tar.gz"
      sha256 "213a4cf8296c22efb7817f89afa84e22a14d13734c39d97edb89f67339b73de4"
    end

    on_intel do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.6/harness-asset-manager-v0.7.6-linux-x64.tar.gz"
      sha256 "352acb2fdfcc1c0e92a125ae9071e17f9e3f285322dd6099bea6af0b00ea34e9"
    end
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
      Add that line to your shell profile to make it permanent
      (~/.zprofile or ~/.bash_profile on macOS, ~/.bashrc or ~/.profile on Linux).
    EOS
  end

  test do
    output = shell_output("#{bin}/ham --version")
    assert_match "0.7.6", output
    alias_output = shell_output("#{bin}/harnessam --version")
    assert_match "0.7.6", alias_output
  end
end
