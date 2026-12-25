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
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.2/dovy-macos-arm64.tar.gz"
      sha256 "fed5aaa6afd72f03201f6056d5768800cd0a9599f31217192f54a5a6f9be35c0"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.2/dovy-macos-x64.tar.gz"
      sha256 "206507653b93f2a1f71c4995923cd5dddf1c36b5f262dda641a04a914c5ce102"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.2/dovy-linux-arm64.tar.gz"
      sha256 "75bc495c4a320c41b82174a7bf8d1925be1036fa928e36378df83b90ca0fda72"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.5.2/dovy-linux-x64.tar.gz"
      sha256 "050e8a4ac4b4e5a52f967fe130e0846d8616e0a9e0a7f5f58c26950f8556b341"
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
