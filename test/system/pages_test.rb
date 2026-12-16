require "application_system_test_case"

class PagesTest < ApplicationSystemTestCase
  test "la page d'accueil s'affiche" do
    visit root_path
    assert_selector "body"
    assert_no_text "Exception"
  end

  test "un visiteur est envoyé vers la connexion pour voir les films" do
    visit movies_path
    assert_current_path new_user_session_path
  end
end
