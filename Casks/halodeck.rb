cask "halodeck" do
  version "0.1.1"
  sha256 "3a58c1da219e693a6d7b6e35fa0ff429e83029e6effaab4bf848fdecd6aaa5e2"

  url "https://github.com/disc/halodeck/releases/download/v#{version}/Halodeck-#{version}.zip"
  name "Halodeck"
  desc "Turns the trackpad's sides into sliders and its corners into buttons"
  homepage "https://github.com/disc/halodeck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Halodeck.app"

  uninstall quit: "io.github.disc.halodeck"

  zap trash: [
    "~/Library/Caches/io.github.disc.halodeck",
    "~/Library/HTTPStorages/io.github.disc.halodeck",
    "~/Library/Preferences/io.github.disc.halodeck.plist",
  ]
end
