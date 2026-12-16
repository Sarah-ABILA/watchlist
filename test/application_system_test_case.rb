require "test_helper"

# Adresse explicite : évite que le navigateur reçoive "*" comme hôte du serveur de test
Capybara.server_host = "127.0.0.1"
Capybara.always_include_port = true

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [1400, 1400]
end
