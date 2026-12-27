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
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.3/dovy-macos-arm64.tar.gz"
      sha256 "1798484731a687c3160b1cead5c703e90a4c21f52a1a2bd62b73f591e63ec0f3"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.3/dovy-macos-x64.tar.gz"
      sha256 "22267c1b0d93a8cbb295ebaf861f389f9b6dd6b4927251bea7e98534477b5a8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.3/dovy-linux-arm64.tar.gz"
      sha256 "00b44d0e1a5e538f2bbe51ef9855c91c36a5eaba97c235c0d304cd838d4f56d4"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.3/dovy-linux-x64.tar.gz"
      sha256 "b7b147700e098142aca80fe510e5c2ba44fc9e715e9f5152f4950e8f7d102d1c"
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
