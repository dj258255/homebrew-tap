class Kkaebi < Formula
  desc "Rust terminal for macOS that reads Ghostty config and handles Korean input"
  homepage "https://github.com/dj258255/kkaebi"
  url "https://github.com/dj258255/kkaebi/archive/refs/tags/v0.135.0.tar.gz"
  sha256 "44e49ad1d55d3fcbff0f35076395733ae1901981ab5b998318b1a7b971dae92b"
  license "MIT"
  head "https://github.com/dj258255/kkaebi.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    # 앱 묶음을 만들고(임시 서명, 이 Mac에서 빌드하므로 Gatekeeper에 걸리지 않음) prefix에 둔다
    system "scripts/bundle-macos.sh"
    prefix.install "dist/Kkaebi.app"
    bin.write_exec_script prefix/"Kkaebi.app/Contents/MacOS/kkaebi"
    bin.write_exec_script prefix/"Kkaebi.app/Contents/MacOS/btctl"
  end

  def caveats
    <<~EOS
      Kkaebi.app은 다음 자리에 있습니다:
        #{opt_prefix}/Kkaebi.app

      Launchpad·Spotlight에서 열려면 Applications에 링크하세요:
        ln -sfn #{opt_prefix}/Kkaebi.app ~/Applications/Kkaebi.app

      설정: ~/.config/kkaebi/config (없으면 옛 ~/.config/b-terminal/config를 읽음)
    EOS
  end

  test do
    assert_match "kkaebi #{version}", shell_output("#{bin}/kkaebi --version")
    assert_match "btctl", shell_output("#{bin}/btctl --help 2>&1", 0)
  end
end
