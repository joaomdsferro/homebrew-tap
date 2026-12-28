cask "omega-notch" do
  version "0.0.9"
  sha256 "3db5849a32df39a813cd75c407294b7c1aefd719bf157f4bc693df040b100b5f"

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
