cask "omniget" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.4"
  sha256 arm:   "422bdcc1a7791f6c313f0c783c8c11745fc4aa009639f420d4ae0fdec1e7d412",
         intel: "fb7bdce9fcf55e52b5256e9e1496d31ce87d3db4ec6d5b92101d8dccd97aeb0c"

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
