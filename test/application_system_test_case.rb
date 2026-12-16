require "test_helper"

# Capybara 3.40 vide les données du navigateur avec Storage.clearDataForOrigin(origin: "*"),
# que Chrome 158 refuse ("* is not a valid URL"). Les cookies sont déjà vidés juste avant ;
# on ignore donc uniquement ce refus, le temps qu'une version corrigée de Capybara sorte.
module IgnoreChromeStorageClearRefusal
  private

  def execute_cdp(cmd, params = {})
    super
  rescue Selenium::WebDriver::Error::InvalidArgumentError
    raise unless cmd == "Storage.clearDataForOrigin"
  end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(IgnoreChromeStorageClearRefusal)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [1400, 1400]
end
