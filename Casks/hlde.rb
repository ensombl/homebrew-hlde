cask "hlde" do
  version "0.2.1"
  sha256 "7a9d230158b9c3baf2482c112aa2bb825135b61c76d035d69b9120f2dd0d2512"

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
