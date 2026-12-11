# dj258255/tap

[깨비(Kkaebi)](https://github.com/dj258255/kkaebi) 터미널의 Homebrew tap입니다.

## 설치

```sh
brew tap dj258255/tap
brew trust --tap dj258255/tap   # Homebrew 7부터 바깥 tap은 신뢰 등록이 필요합니다
brew install --cask kkaebi      # brew install kkaebi 도 같습니다
```

- `/Applications/Kkaebi.app`에 들어가고, `kkaebi`·`btctl` 명령도 연결됩니다. Spotlight·Alfred에서 찾을 수 있습니다. Ghostty·kitty·WezTerm처럼 cask 하나만 둡니다.
- 아직 Apple 서명·공증이 없습니다. 처음 열 때 macOS가 막으면 시스템 설정 > 개인정보 보호 및 보안 > "그래도 열기"를 한 번 누르세요.
- Apple Silicon(arm64), macOS 14 이상.
- 올리기: `brew upgrade --cask kkaebi`
- 소스에서 빌드하려면 저장소의 `scripts/bundle-macos.sh --install`을 씁니다. 전에 있던 소스 빌드 formula `kkaebi`는 0.136.0 뒤에 없앴습니다(깔아 두었다면 `brew uninstall --formula kkaebi` 뒤 위 명령으로).
