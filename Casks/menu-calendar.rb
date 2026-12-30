cask "menu-calendar" do
  version "1.1.0"
  sha256 "fd14a310235743f3a17feb04a028a90e2179488b9043d9ba86fc1e5b01a9574a"

  url "https://github.com/greg12579/menu-calendar/releases/download/v#{version}/Menu-Calendar-#{version}.dmg"
  name "Menu Calendar"
  desc "Menu bar calendar for Outlook with meeting links and availability"
  homepage "https://github.com/greg12579/menu-calendar"

  depends_on macos: ">= :sequoia"

  app "Menu Calendar.app"

  uninstall quit: "io.github.greg12579.menucalendar"

  zap trash: "~/Library/Preferences/io.github.greg12579.menucalendar.plist"

  caveats <<~EOS
    Menu Calendar isn't notarized by Apple. The first time you open it, go to
    System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
