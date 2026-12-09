cask "kkaebi" do
  version "0.131.0"
  sha256 "45322222447dc684e54eb9490fc9d01c04b4f1bc00f2b8bbc0652afcefc56cbe"

  url "https://github.com/dj258255/kkaebi/releases/download/v#{version}/Kkaebi-#{version}.dmg"
  name "Kkaebi"
  name "깨비"
  desc "Rust terminal for macOS that reads Ghostty config and handles Korean input"
  homepage "https://github.com/dj258255/kkaebi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Kkaebi.app"
  binary "#{appdir}/Kkaebi.app/Contents/MacOS/kkaebi"
  binary "#{appdir}/Kkaebi.app/Contents/MacOS/btctl"

  caveats <<~EOS
    Kkaebi는 아직 Apple 서명·공증이 없습니다. 처음 열 때 macOS가 막으면
    시스템 설정 > 개인정보 보호 및 보안 > "그래도 열기"를 한 번 누르세요.
  EOS
end
