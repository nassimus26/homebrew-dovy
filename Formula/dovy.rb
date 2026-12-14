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
      url "https://github.com/nassimus26/dovy/releases/download/v0.1.1/dovy-macos-arm64.tar.gz"
      sha256 "44330003853ba94c21de4cf4b5e5ee1b2610d51b7cbd5e43d932298ffca5ecf4"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.1.1/dovy-macos-x64.tar.gz"
      sha256 "0aa46813b666c98fc799861c95a54437019f18c92ec26868dc5d49da5cdc6742"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.1.1/dovy-linux-arm64.tar.gz"
      sha256 "886dedbd09325835d7fb144578d2c7b645cd6d630febe166e29a5fd6a3fac2a2"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.1.1/dovy-linux-x64.tar.gz"
      sha256 "525d9b363b1e900077f2fda01fe6171f6e526e1a4f4432f26f7da42303f39832"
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
