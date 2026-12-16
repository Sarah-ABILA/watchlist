require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "supprimer un utilisateur supprime ses films" do
    assert_difference("Movie.count", -1) { users(:one).destroy }
  end

  test "l'e-mail est obligatoire" do
    assert_not User.new(password: "password123").valid?
  end
end
