# dj258255/tap

[깨비(Kkaebi)](https://github.com/dj258255/kkaebi) 터미널의 Homebrew tap입니다.

```sh
brew tap dj258255/tap
brew trust --tap dj258255/tap   # Homebrew 7부터 바깥 tap은 신뢰 등록이 필요합니다
brew install kkaebi
ln -sfn "$(brew --prefix)/opt/kkaebi/Kkaebi.app" ~/Applications/Kkaebi.app
```

- 소스에서 빌드합니다(Xcode 명령줄 도구 필요, 몇 분). 이 Mac에서 빌드하므로 서명·공증 없이도 Gatekeeper에 막히지 않습니다.
- 처음 설치할 때 brew가 빌드용 Rust와 llvm을 받습니다(약 2.2GB). 실행에는 필요 없습니다.
- 올리기: `brew upgrade kkaebi`
