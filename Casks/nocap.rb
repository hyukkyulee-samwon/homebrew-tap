cask "nocap" do
  version "1.2.7"
  sha256 "16efae36c6e50aae4e84bef233305bb65458a26ad6861b651b6875499a85afe9"

  url "https://github.com/hyukkyulee-samwon/nocap/releases/download/v#{version}/nocap-macos-arm64.zip"
  name "nocap"
  desc "Local-first multi-account AI quota, Banked Reset expiry, and unified sessions app"
  homepage "https://github.com/hyukkyulee-samwon/nocap"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "nocap.app"

  uninstall quit: "local.nocap.app"

  preflight do
    system_command "/usr/bin/pkill",
                   args: ["-f", "nocap-server"],
                   must_succeed: false,
                   sudo: false
  end

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/nocap.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/nocap",
    "~/Library/LaunchAgents/com.nocap.app.plist",
  ]
end
