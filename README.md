# homebrew-tap

Install `autowt`:

```sh
brew tap irskep/tap
brew trust irskep/tap
brew install autowt
```

Install `squeezelite`, a Squeezebox player for Lyrion Music Server or Music Assistant, built from
source against Homebrew's codec libraries:

```sh
brew install irskep/tap/squeezelite
$EDITOR $(brew --prefix)/etc/squeezelite.conf   # server address, player name
brew services start squeezelite
```
