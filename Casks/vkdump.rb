cask "vkdump" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7"
  sha256 arm:   "6947aaffc8b77f89a63934b0cf6909133d7fa75657924ca132c09e978ca1e7eb",
         intel: "50da1b8d45f67372c1a363715a0dfbf80dba86e489952fd14cf6ad7f14fccaa9"

  url "https://github.com/akkez/vkdump/releases/download/v#{version}/vkdump-macos-#{arch}.zip"
  name "VKdump"
  desc "Parse and export VK chat archives"
  homepage "https://github.com/akkez/vkdump"

  depends_on macos: :sonoma

  app "vkdump-v#{version}/VKdump.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-rd", "com.apple.quarantine", "{{appdir}}/VKdump.app"]
  end
end
