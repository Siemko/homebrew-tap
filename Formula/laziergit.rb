class Laziergit < Formula
  desc "Native macOS app with lazygit's functionality"
  homepage "https://github.com/Siemko/laziergit"
  version "0.6.0"
  license "MIT"

  on_arm do
    url "https://github.com/Siemko/laziergit/releases/download/v0.6.0/laziergit-0.6.0-darwin-arm64.tar.gz"
    sha256 "2d4f4340e9b7a21fac75674cbdbdc56db76f55547410e3424ccd428a913a3fe5"
  end
  on_intel do
    url "https://github.com/Siemko/laziergit/releases/download/v0.6.0/laziergit-0.6.0-darwin-amd64.tar.gz"
    sha256 "ff69ce2f26f38adb97aa821c676e5fe6005f48411a5258efce0142d12f80ed6e"
  end

  depends_on macos: :monterey

  def install
    # Homebrew unpacks into the tarball's one top-level directory, the app.
    (prefix/"laziergit.app").install "Contents"
    bin.write_exec_script prefix/"laziergit.app/Contents/MacOS/laziergit"
  end

  def caveats
    <<~EOS
      Run laziergit in a repository, or put the app in Applications:
        ln -sf #{opt_prefix}/laziergit.app /Applications/laziergit.app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/laziergit --version")
  end
end
