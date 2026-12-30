class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.7.7"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.7/harness-asset-manager-v0.7.7-darwin-arm64.tar.gz"
      sha256 "6695eba22015a8ffd69c2a73124c2fd026e656d3b519f5d69e8918e49a8928ef"
    end

    on_intel do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.7/harness-asset-manager-v0.7.7-darwin-x64.tar.gz"
      sha256 "7db3b1fa8766e06854c765d0d4b24cd6c31e43f374049e443b588831591e6fee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.7/harness-asset-manager-v0.7.7-linux-arm64.tar.gz"
      sha256 "8e666b6193449bbc273d2eebbe7b778df2b806527cdfada156094cb489482b10"
    end

    on_intel do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.7/harness-asset-manager-v0.7.7-linux-x64.tar.gz"
      sha256 "08ec1f6cbfad032493de373282c08160dfb8f74a74f472daf8e6d4b399b0c49a"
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
    assert_match "0.7.7", output
    alias_output = shell_output("#{bin}/harnessam --version")
    assert_match "0.7.7", alias_output
  end
end
