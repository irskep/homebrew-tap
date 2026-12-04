# homebrew-tap

```sh
brew tap irskep/tap
brew trust irskep/tap
```

## autowt

Better git worktree experience. https://steveasleep.com/autowt/

```sh
brew install autowt
```

## localci

Local post-commit validation runner. https://steveasleep.com/localci/

```sh
brew install localci
```

## squeezelite

Squeezebox player for Lyrion Music Server or Music Assistant, built from source against
Homebrew's codec libraries.

```sh
brew install squeezelite
$EDITOR $(brew --prefix)/etc/squeezelite.conf   # server address, player name
brew services start squeezelite
```
