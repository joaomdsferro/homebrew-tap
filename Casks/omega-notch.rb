cask "omega-notch" do
  version "0.0.5"
  sha256 "be093f2e1e23ed16dae0289fdab27800e0af2e7a4038b9ebba05d4dc96f53cf7"

  url "https://github.com/joaomdsferro/omega-notch/releases/download/v#{version}/omega-notch-#{version}-macos-universal.dmg"
  name "Omega Notch"
  desc "AI coding tools' usage limits and live sessions, in a notch"
  homepage "https://github.com/joaomdsferro/omega-notch"

  # Releases are GitHub pre-releases, which the release strategies skip.
  livecheck do
    url :url
    strategy :git
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sonoma

  app "Omega Notch.app"

  uninstall quit: "app.wisething.omeganotch"

  zap trash: [
    "~/Library/Application Support/omega-notch",
    "~/Library/Preferences/app.wisething.omeganotch.plist",
  ]
end
