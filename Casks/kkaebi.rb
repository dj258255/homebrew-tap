cask "kkaebi" do
  version "0.127.1"
  sha256 "50379865295205e49fc9660438a223480301cbada5efffb197923f27360ebdd5"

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
  depends_on macos: ">= :sonoma"

  app "Kkaebi.app"
  binary "#{appdir}/Kkaebi.app/Contents/MacOS/kkaebi"
  binary "#{appdir}/Kkaebi.app/Contents/MacOS/btctl"

  caveats <<~EOS
    Kkaebi는 아직 Apple 서명·공증이 없습니다. 처음 열 때 macOS가 막으면
    시스템 설정 > 개인정보 보호 및 보안 > "그래도 열기"를 한 번 누르세요.
  EOS
end
