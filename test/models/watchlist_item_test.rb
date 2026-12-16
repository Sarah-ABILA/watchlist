require "test_helper"

class WatchlistItemTest < ActiveSupport::TestCase
  test "un élément relie un utilisateur et un film" do
    item = WatchlistItem.new(user: users(:one), movie: movies(:two), status: "à voir")
    assert item.valid?
    assert_not WatchlistItem.new(user: users(:one)).valid?
  end
end
