# dj258255/tap

[깨비(Kkaebi)](https://github.com/dj258255/kkaebi) 터미널의 Homebrew tap입니다.

## 앱으로 설치(권장)

```sh
brew tap dj258255/tap
brew trust --tap dj258255/tap   # Homebrew 7부터 바깥 tap은 신뢰 등록이 필요합니다
brew install --cask kkaebi
```

- `/Applications/Kkaebi.app`에 들어가고, `kkaebi`·`btctl` 명령도 연결됩니다. Spotlight·Alfred에서 찾을 수 있습니다.
- 아직 Apple 서명·공증이 없습니다. 처음 열 때 macOS가 막으면 시스템 설정 > 개인정보 보호 및 보안 > "그래도 열기"를 한 번 누르세요.
- Apple Silicon(arm64), macOS 14 이상.
- 올리기: `brew upgrade --cask kkaebi`

## 소스에서 빌드

```sh
brew install kkaebi             # formula: 이 Mac에서 빌드(Xcode 명령줄 도구 필요)
```

- 이 Mac에서 빌드하므로 "그래도 열기"가 필요 없습니다. 대신 앱은 Applications에 들어가지 않습니다(`$(brew --prefix)/opt/kkaebi/Kkaebi.app`).
- 처음 설치할 때 brew가 빌드용 Rust와 llvm을 받습니다(약 2.2GB).
- cask와 formula는 둘 다 `kkaebi` 명령을 깔아 함께 둘 수 없습니다. 하나만 고르세요.
