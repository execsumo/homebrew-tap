class HarnessAssetManager < Formula
  desc "Local app and browser UI for universal skill management across agent harnesses"
  homepage "https://github.com/execsumo/harness-asset-manager"
  license "MIT"
  version "0.6.0"
  preserve_rpath

  on_arm do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.6.0/harness-asset-manager-v0.6.0-darwin-arm64.tar.gz"
    sha256 "c9142c33d2e7810b5379ac4894dad76833c15efbee21e3f59ef186acc5b92716"
  end

  on_intel do
    url "https://github.com/execsumo/harness-asset-manager/releases/download/v0.6.0/harness-asset-manager-v0.6.0-darwin-x64.tar.gz"
    sha256 "5dd4aa319ada8a1d6dddf1a9ad806e5d27ebb7326c16f1ac6fd45d1570f5a93a"
  end

  def install
    staged_root = (buildpath/"harness-asset-manager").directory? ? buildpath/"harness-asset-manager" : buildpath
    libexec.install staged_root.children
    bin.install_symlink libexec/"harness-asset-manager" => "harnessam"
  end

  def caveats
    <<~EOS
      If `harnessam: command not found`, Homebrew's bin directory isn't on your PATH yet:
        eval "$(brew shellenv)"
      Add that line to your shell profile (~/.zprofile or ~/.bash_profile) to make it permanent.
    EOS
  end

  test do
    output = shell_output("#{bin}/harnessam --version")
    assert_match "0.6.0", output
  end
end
