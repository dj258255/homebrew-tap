# dj258255/tap

[깨비(Kkaebi)](https://github.com/dj258255/kkaebi) 터미널의 Homebrew tap입니다.

```sh
brew tap dj258255/tap
brew trust --tap dj258255/tap   # Homebrew 7부터 바깥 tap은 신뢰 등록이 필요합니다
brew install kkaebi
ln -sfn "$(brew --prefix)/opt/kkaebi/Kkaebi.app" ~/Applications/Kkaebi.app
```

- 소스에서 빌드합니다(Rust와 Xcode 명령줄 도구, 1~2분). 이 Mac에서 빌드하므로 서명·공증 없이도 Gatekeeper에 막히지 않습니다.
- 올리기: `brew upgrade kkaebi`
