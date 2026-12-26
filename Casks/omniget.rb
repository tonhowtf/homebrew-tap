cask "omniget" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.5"
  sha256 arm:   "90982c46f0ace1203f3652396deca218c53a0bdf9d16290d10a1a2c7f6dd82b2",
         intel: "8c7943f2ca41facd7ec8596e222e3cb6ba6ca9c8dd40afc98f60b2d3dc5b9d5c"

  url "https://getomniget.com/dl/v#{version}/omniget_#{version}_#{arch}.dmg"
  name "OmniGet"
  desc "Local MCP server, desktop tools and download manager"
  homepage "https://getomniget.com/"

  livecheck do
    url "https://getomniget.com/update/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "omniget.app"

  zap trash: "~/Library/Application Support/wtf.tonho.omniget"
end
