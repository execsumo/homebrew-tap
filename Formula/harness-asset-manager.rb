class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.7.9"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.9/harness-asset-manager-v0.7.9-darwin-arm64.tar.gz"
      sha256 "2a1de13e084e266c427b800c5fa61bfe6ebe7b1dc6f406bd10361ad490efd8c8"
    end

    on_intel do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.9/harness-asset-manager-v0.7.9-darwin-x64.tar.gz"
      sha256 "0b4f2b9872d42547fb3aa2e9334d998c177dacab34ec0d3ea0fac39af35a76ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.9/harness-asset-manager-v0.7.9-linux-arm64.tar.gz"
      sha256 "19b8bf7cb88f2bed640bec2e1d1fa5e81224583bc2026355e1eb9147efb96007"
    end

    on_intel do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.9/harness-asset-manager-v0.7.9-linux-x64.tar.gz"
      sha256 "6faa6112bb908dbe2dbab014a67463c36c2f1271abcc19e06cae47c57261de13"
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
    assert_match "0.7.9", output
    alias_output = shell_output("#{bin}/harnessam --version")
    assert_match "0.7.9", alias_output
  end
end
