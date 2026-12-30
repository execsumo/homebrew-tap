class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.7.8"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.8/harness-asset-manager-v0.7.8-darwin-arm64.tar.gz"
      sha256 "d7662e0b8bcce4bc80081602568d4baa88b10f11127694e48ce8e718af5f12f1"
    end

    on_intel do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.8/harness-asset-manager-v0.7.8-darwin-x64.tar.gz"
      sha256 "c09ac371fc2b8528f2493a83753028278c68fd86eb19a8149f7c2f05e8ea6eb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.8/harness-asset-manager-v0.7.8-linux-arm64.tar.gz"
      sha256 "e88cbedec0523387034d633c9bce6019c7166b7e69d7bb7a7e934af03f932c14"
    end

    on_intel do
      url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.7.8/harness-asset-manager-v0.7.8-linux-x64.tar.gz"
      sha256 "d0ec61d9f75f4b56f2ec1e5d0a815d80adaa35187ba07131c881d8d22547b7e8"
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
    assert_match "0.7.8", output
    alias_output = shell_output("#{bin}/harnessam --version")
    assert_match "0.7.8", alias_output
  end
end
