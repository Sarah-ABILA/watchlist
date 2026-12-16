require "test_helper"

class MovieTest < ActiveSupport::TestCase
  def build(attrs = {})
    Movie.new({ title: "Nouveau", genre: "Drame", user: users(:one),
                description: "Une description assez longue." }.merge(attrs))
  end

  test "un film complet est valide" do
    assert build.valid?
  end

  test "le titre est obligatoire et unique" do
    assert_not build(title: "").valid?
    assert_not build(title: movies(:one).title).valid?
  end

  test "le genre est obligatoire" do
    assert_not build(genre: "").valid?
  end

  test "la description doit faire au moins 10 caractères" do
    assert_not build(description: "court").valid?
  end
end
