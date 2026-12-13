cask "hlde" do
  version "0.2.5"
  sha256 "b98020d1a2852de02949831dbb2c206d0a7a0c37defcfc66c75163fb21550038"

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
