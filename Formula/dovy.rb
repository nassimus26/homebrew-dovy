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
      url "https://github.com/nassimus26/dovy/releases/download/v0.3.0/dovy-macos-arm64.tar.gz"
      sha256 "ed1b33e8ad12c276f3d5c098f5344aac692400f399dc171a7dfdb867918bcd9e"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.3.0/dovy-macos-x64.tar.gz"
      sha256 "2a11cc3c93b0fa4c188bffb8ac64532e1e8b4fb5e7d14b9abf752b82f04aeefd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nassimus26/dovy/releases/download/v0.3.0/dovy-linux-arm64.tar.gz"
      sha256 "89ff3ea70012efcd23eb7ceca8b158bd7032a5a27e7eb66a779026a73a01a275"
    end
    on_intel do
      url "https://github.com/nassimus26/dovy/releases/download/v0.3.0/dovy-linux-x64.tar.gz"
      sha256 "08bd4e2441b428e9871966d680ac4dd9a2202a18dd97a5a395a3d4fe8339f136"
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
