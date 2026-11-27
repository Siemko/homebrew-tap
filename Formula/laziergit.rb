class Laziergit < Formula
  desc "Native macOS app with lazygit's functionality"
  homepage "https://github.com/Siemko/laziergit"
  version "0.5.1"
  license "MIT"

  on_arm do
    url "https://github.com/Siemko/laziergit/releases/download/v0.5.1/laziergit-0.5.1-darwin-arm64.tar.gz"
    sha256 "a656676d61fb351fe7ad4ece871489e9ec52557af9aa883af3108ebce644528e"
  end
  on_intel do
    url "https://github.com/Siemko/laziergit/releases/download/v0.5.1/laziergit-0.5.1-darwin-amd64.tar.gz"
    sha256 "6129552367535e35f9364810f204c62f0637e1d0dcd80d2d34f796fd037cb85c"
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
