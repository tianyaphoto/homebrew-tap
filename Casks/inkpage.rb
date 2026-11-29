cask "inkpage" do
  version :latest
  sha256 :no_check

  url "https://inkpage.flowdraft.app/Inkpage.dmg"
  name "Inkpage"
  name "墨页"
  desc "Local-first notes that turn scattered clippings into your own ideas"
  homepage "https://inkpage.flowdraft.app/"

  # 下载地址每次发版原地替换，所以不固定版本和校验值；装好后由 App 内置的 Sparkle 自动更新
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Inkpage.app"

  # 只清缓存和偏好设置。笔记库在 ~/Library/Application Support/Inkpage，卸载不动它，要删请手动删
  zap trash: [
    "~/Library/Caches/com.local.inkpage",
    "~/Library/HTTPStorages/com.local.inkpage",
    "~/Library/Preferences/com.local.inkpage.plist",
    "~/Library/WebKit/com.local.inkpage",
  ]
end
