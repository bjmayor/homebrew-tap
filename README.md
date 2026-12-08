# bjmayor/homebrew-tap

Homebrew 安装源。

```sh
# Homebrew 7 及以上要先信任：brew trust --cask bjmayor/tap/<名字>
brew install --cask bjmayor/tap/novel-reader   # 小说阅读器（https://apps.dailygearpicks.com/novelreader/）
brew install --cask bjmayor/tap/mojipad        # Mojipad 文本编辑器（https://github.com/bjmayor/mojipad）
```

发新版：改 `Casks/novel-reader.rb` 的 `version` 和 `sha256`（`shasum -a 256 novel-reader-<版本>-macos-universal.dmg`），提交推送。
