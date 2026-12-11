cask "hlde" do
  version "0.1.12"
  sha256 "7147217371a533664f4779509ccbc931f9460f2c2bf851a4523f45ee42b26c95"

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
