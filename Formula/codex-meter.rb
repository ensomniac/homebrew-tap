class CodexMeter < Formula
  desc "Weekly Codex allowance in the macOS menu bar"
  homepage "https://ensomniac.github.io/codex-meter/"
  url "https://github.com/ensomniac/codex-meter/releases/download/v1.3.0/Codex-Meter-1.3.0-source.tar.gz"
  version "1.3.0"
  sha256 "6ad44f7e1195c6f03ab56eb2399e43922096535c1ba81a1bda6cd4b04bd20fc2"
  license "MIT"

  depends_on :macos
  on_macos do
    depends_on macos: :ventura
  end

  def install
    system "./scripts/build.sh", buildpath/"Codex Meter.app"
    libexec.install "Codex Meter.app"
  end

  service do
    run [opt_libexec/"Codex Meter.app/Contents/MacOS/CodexMeter", "--managed-login"]
    keep_alive successful_exit: false
    run_at_load true
  end

  def caveats
    <<~EOS
      Sign in to Codex, then start the meter in your macOS login session:
        brew services start codex-meter
    EOS
  end

  test do
    binary = libexec/"Codex Meter.app/Contents/MacOS/CodexMeter"
    assert_equal version.to_s, shell_output("#{binary.to_s.shellescape} --version").strip
  end
end
