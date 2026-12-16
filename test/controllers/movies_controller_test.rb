require "test_helper"

class MoviesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @mine = movies(:one)
    @other = movies(:two)
  end

  test "redirige vers la connexion quand on n'est pas connecté" do
    get movies_url
    assert_redirected_to new_user_session_url
  end

  test "affiche la liste des films" do
    sign_in @user
    get movies_url
    assert_response :success
  end

  test "affiche un film" do
    sign_in @user
    get movie_url(@other)
    assert_response :success
  end

  test "affiche le formulaire d'ajout" do
    sign_in @user
    get new_movie_url
    assert_response :success
  end

  test "crée un film rattaché à l'utilisateur connecté" do
    sign_in @user
    assert_difference("Movie.count", 1) do
      post movies_url, params: { movie: { title: "Dune", genre: "Science-fiction",
                                          description: "Un jeune héritier sur une planète désertique." } }
    end
    assert_equal @user, Movie.find_by!(title: "Dune").user
  end

  test "refuse un film invalide" do
    sign_in @user
    assert_no_difference("Movie.count") do
      post movies_url, params: { movie: { title: "", genre: "", description: "court" } }
    end
    assert_response :unprocessable_entity
  end

  test "ne permet pas d'attribuer un film à un autre utilisateur" do
    sign_in @user
    post movies_url, params: { movie: { title: "Heat", genre: "Policier", user_id: users(:two).id,
                                        description: "Un braqueur et un policier s'affrontent." } }
    assert_equal @user, Movie.find_by!(title: "Heat").user
  end

  test "permet de modifier son propre film" do
    sign_in @user
    patch movie_url(@mine), params: { movie: { genre: "Horreur" } }
    assert_redirected_to movie_url(@mine)
    assert_equal "Horreur", @mine.reload.genre
  end

  test "interdit de modifier le film d'un autre" do
    sign_in @user
    patch movie_url(@other), params: { movie: { genre: "Horreur" } }
    assert_equal "Comédie", @other.reload.genre
  end

  test "interdit d'ouvrir le formulaire de modification d'un film d'un autre" do
    sign_in @user
    get edit_movie_url(@other)
    assert_response :redirect
  end

  test "permet de supprimer son propre film" do
    sign_in @user
    assert_difference("Movie.count", -1) do
      delete movie_url(@mine)
    end
    assert_redirected_to movies_url
  end

  test "interdit de supprimer le film d'un autre" do
    sign_in @user
    assert_no_difference("Movie.count") do
      delete movie_url(@other)
    end
  end
end
