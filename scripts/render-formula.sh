#!/bin/bash
# Writes Formula/dovy.rb for a release of nassimus26/dovy.
#
#   scripts/render-formula.sh TAG SHA256SUMS > Formula/dovy.rb
#
# TAG is the release tag (v0.1.1); SHA256SUMS is that release's checksum
# file. Fails if the file does not list one of the four archives the formula
# needs, so a release whose builds are still running is never published.
set -eu
[[ $# -eq 2 ]] || {
  echo "usage: $0 TAG SHA256SUMS" >&2; exit 2
}
tag="$1" sums="$2"
case "${tag}" in v[0-9]*) ;; *)
  echo "tag must look like v0.1.1, got ${tag}" >&2; exit 2
  ;;
esac

macos_arm64="$(awk -v f="dovy-macos-arm64.tar.gz" '$2 == f || $2 == "*" f { print $1 }' "${sums}")"
printf '%s' "${macos_arm64}" | grep -Eq '^[0-9a-f]{64}$' || {
  echo "${sums} has no checksum for dovy-macos-arm64.tar.gz" >&2
  exit 1
}
macos_x64="$(awk -v f="dovy-macos-x64.tar.gz" '$2 == f || $2 == "*" f { print $1 }' "${sums}")"
printf '%s' "${macos_x64}" | grep -Eq '^[0-9a-f]{64}$' || {
  echo "${sums} has no checksum for dovy-macos-x64.tar.gz" >&2
  exit 1
}
linux_arm64="$(awk -v f="dovy-linux-arm64.tar.gz" '$2 == f || $2 == "*" f { print $1 }' "${sums}")"
printf '%s' "${linux_arm64}" | grep -Eq '^[0-9a-f]{64}$' || {
  echo "${sums} has no checksum for dovy-linux-arm64.tar.gz" >&2
  exit 1
}
linux_x64="$(awk -v f="dovy-linux-x64.tar.gz" '$2 == f || $2 == "*" f { print $1 }' "${sums}")"
printf '%s' "${linux_x64}" | grep -Eq '^[0-9a-f]{64}$' || {
  echo "${sums} has no checksum for dovy-linux-x64.tar.gz" >&2
  exit 1
}
base="https://github.com/nassimus26/dovy/releases/download/${tag}"

cat <<RUBY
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
      url "${base}/dovy-macos-arm64.tar.gz"
      sha256 "${macos_arm64}"
    end
    on_intel do
      url "${base}/dovy-macos-x64.tar.gz"
      sha256 "${macos_x64}"
    end
  end

  on_linux do
    on_arm do
      url "${base}/dovy-linux-arm64.tar.gz"
      sha256 "${linux_arm64}"
    end
    on_intel do
      url "${base}/dovy-linux-x64.tar.gz"
      sha256 "${linux_x64}"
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
          print("sum: \${xs.fold(0) { acc, x -> acc + x }}")
      }
    DOVY
    assert_equal "sum: 10\\n", shell_output("#{bin}/dovy run #{testpath}/sum.dovy")
  end
end
RUBY
