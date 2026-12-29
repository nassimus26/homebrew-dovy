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
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.4/dovy-macos-arm64.tar.gz"
      sha256 "0310d23d27a6183148c924580c05461a9a906af2e524b4fb1c7b8b4830d4d139"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.4/dovy-macos-x64.tar.gz"
      sha256 "cd5ec7ed24c35273e7ebfff498174e4cb8e84176a958dd52226464d64c24ae32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.4/dovy-linux-arm64.tar.gz"
      sha256 "5ef62063f54ffaaaaf2ddb73c5ec70fe7d379d578ff1b8573a90b52e7b52a9c9"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.4/dovy-linux-x64.tar.gz"
      sha256 "a28a62f4ca260bed0f771f620d5ae8e8224acbac2b044034cbaad548c0232f62"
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
