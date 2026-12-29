# This file is written by scripts/render-formula.sh on each release of
# nassimus26/dovy; edit the script, not this file.
class Dovy < Formula
  desc "Compiler, build tool and language server for the Dovy language"
  homepage "https://dovy.cc"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.5/dovy-macos-arm64.tar.gz"
      sha256 "971a55d685dec143422c0fee07e2de8ecf7d846d6c1793bcabe0408154a3de5b"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.5/dovy-macos-x64.tar.gz"
      sha256 "4bada421b794f5a0348bea0bb6b65412d74464fb01b024ad5e73cc24864c2ab7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.5/dovy-linux-arm64.tar.gz"
      sha256 "2da292c1b841e20a0c098ea95232f23822f3c655da0d9e521bbd1ba6eca2f081"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.5/dovy-linux-x64.tar.gz"
      sha256 "d6ee398ce654b0a8a43f405c32f6207a04a052dc48962d0eb3bab2aceca21e09"
    end
  end

  def install
    bin.install "dovy"
    prefix.install "LICENSE-MIT", "LICENSE-APACHE", "NOTICE"
  end

  def caveats
    <<~EOS
      dovy links native programs with the system C toolchain.
      On macOS that is Xcode's command line tools: xcode-select --install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dovy --version")

    system bin/"dovy", "new", "hello"
    cd "hello" do
      system bin/"dovy", "check"
      assert_match "Hello, Dovy", shell_output("#{bin}/dovy run")
    end

    (testpath/"sum.dovy").write <<~DOVY
      fun main() {
          let xs = [1, 2, 3, 4]
          print("sum: ${xs.fold(0) { acc, x -> acc + x }}")
      }
    DOVY
    assert_equal "sum: 10\n", shell_output("#{bin}/dovy run #{testpath}/sum.dovy")
  end
end
