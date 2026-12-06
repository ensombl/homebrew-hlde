cask "hlde" do
  version "0.1.8"
  sha256 "9060a337b20a30b5842cfe391c2096c5034e9f39828abd8f9ceb02d521224dbf"

  url "https://downloads.hlde.io/releases/#{version}/hlde-macos-universal.dmg"
  name "HLDE"
  desc "High Level Development Environment for directing coding agents"
  homepage "https://hlde.io/"

  livecheck do
    url "https://downloads.hlde.io/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "HLDE.app"

  zap trash: [
    "~/Library/Application Support/io.hlde.app",
    "~/Library/Caches/io.hlde.app",
    "~/Library/Preferences/io.hlde.app.plist",
    "~/Library/WebKit/io.hlde.app",
  ]
end
