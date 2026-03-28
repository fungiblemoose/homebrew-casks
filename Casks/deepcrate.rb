cask "deepcrate" do
  version "0.1.0"
  sha256 "48ca803585c0663bc84dc52b99b862c4f944a59e95400bda350a441ef3c5a10f"

  url "https://github.com/fungiblemoose/DeepCrate/releases/download/v#{version}/DeepCrate-#{version}-macOS-arm64.dmg"
  name "DeepCrate"
  desc "DJ set builder with AI planning and harmonic analysis"
  homepage "https://github.com/fungiblemoose/DeepCrate"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "DeepCrate.app"

  zap trash: [
    "~/Library/Application Support/DeepCrate",
    "~/Library/Preferences/com.fungiblemoose.deepcrate.plist",
  ]
end
