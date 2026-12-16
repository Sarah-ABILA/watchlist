require "test_helper"

class MoviePolicyTest < ActiveSupport::TestCase
  setup do
    @owner = users(:one)
    @other = users(:two)
    @movie = movies(:one)
  end

  test "tout utilisateur connecté peut voir et créer" do
    assert MoviePolicy.new(@other, @movie).show?
    assert MoviePolicy.new(@other, @movie).create?
    assert MoviePolicy.new(@other, @movie).new?
  end

  test "le propriétaire peut modifier et supprimer" do
    policy = MoviePolicy.new(@owner, @movie)
    assert policy.edit?
    assert policy.update?
    assert policy.destroy?
  end

  test "un autre utilisateur ne peut ni modifier ni supprimer" do
    policy = MoviePolicy.new(@other, @movie)
    assert_not policy.edit?
    assert_not policy.update?
    assert_not policy.destroy?
  end
end
