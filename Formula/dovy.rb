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
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.1/dovy-macos-arm64.tar.gz"
      sha256 "4e89b5e9087c6b1cac6d7481e1e35dd3f905069d6e92538a64d40ae248d1dea6"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.1/dovy-macos-x64.tar.gz"
      sha256 "f29bd22cefa0d6f06791dade662afd132725433a8aa629c757df072d08106de3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.1/dovy-linux-arm64.tar.gz"
      sha256 "fb1b4b0d0f51fe3af76917aade7290c64e1040298158559b8fb0ed5ae417dfa0"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.1/dovy-linux-x64.tar.gz"
      sha256 "cd5e6691e0d220f251a6cb749583b9f608d2f23f963359e7aaf1d2cd463cead3"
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
