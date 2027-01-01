cask "omniget" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.6"
  sha256 arm:   "213fdef4c98ef3a413743aae4c59622f22d274531ddd2ff63d473c1210374bd1",
         intel: "48d98481b1b214fe373b78a0395f59fe14484a178199c92f472f005d7802c70c"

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
