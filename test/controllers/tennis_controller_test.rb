require "test_helper"

class TennisControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get tennis_index_url
    assert_response :success
  end

  test "should get update_score" do
    get tennis_update_score_url
    assert_response :success
  end

  test "should get reset_match" do
    get tennis_reset_match_url
    assert_response :success
  end

  test "should get new_game" do
    get tennis_new_game_url
    assert_response :success
  end
end
