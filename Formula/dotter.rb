class Dotter < Formula
  desc "Deliberately boring dotfiles manager: plain bash, git, and symlinks"
  homepage "https://github.com/execsumo/dotter"
  url "https://github.com/execsumo/dotter/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "d4c6a9d5287f7719cf301a069eaac3cdcad4b6ca0634411f106f44e418ab0d0f"
  license "MIT"

  depends_on "git"

  def install
    bin.install "bin/dotfiles"
  end

  test do
    assert_match "dotfiles #{version}", shell_output("#{bin}/dotfiles version")
  end
end
