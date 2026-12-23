class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.7.5"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.5/harness-asset-manager-v0.7.5-darwin-arm64.tar.gz"
      sha256 "1896f0df2d8172c22f93172c3c0cdfc1f2d9f9fa9d01bf9dcb0d07a592fec14e"
    end

    on_intel do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.5/harness-asset-manager-v0.7.5-darwin-x64.tar.gz"
      sha256 "03c8995c8342a62d01acfdec2e45e780d49fa628b24abdb91d9dde2aa369a27e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.5/harness-asset-manager-v0.7.5-linux-arm64.tar.gz"
      sha256 "f27ca2ce6f02e98bc9c748a0b8308232acc3a81b86d907837253739ad2932cc0"
    end

    on_intel do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.5/harness-asset-manager-v0.7.5-linux-x64.tar.gz"
      sha256 "d2862045ff37c90dfe2059fabd7fab337ad5e3b149c4c85837a138b42b6aab28"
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
    assert_match "0.7.5", output
    alias_output = shell_output("#{bin}/harnessam --version")
    assert_match "0.7.5", alias_output
  end
end
