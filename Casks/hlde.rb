cask "hlde" do
  version "0.1.6"
  sha256 "9cbb1d2a9058f2f8a7ad6f32d99210d2138f1eeeed5d53fbf7e39cc1d1c447ec"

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
