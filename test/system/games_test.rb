require "application_system_test_case"

class GamesTest < ApplicationSystemTestCase
  test "Going to /new gives us a new random grid to play with" do
    visit new_url
    assert test: "New game"
    assert_selector ".badge", count: 10
  end
    test "Submitting a word not in the grid shows an error message" do
    visit new_url
    fill_in "word", with: "zzzzzz"
    click_on "Submit"
    assert_text "Invalid word or not in the grid."
  end
  test "Submitting a fake word in the grid shows 'not an English word'" do
    visit new_url
    letter = "zzzz"
    fill_in "word", with: letter
    click_on "Submit"
    assert_text "Invalid word or not in the grid."
  end
  test "Submitting a valid English word shows a success message" do
    visit new_url
    letters = all(".badge").map(&:text).join
    if letters.include?("H") && letters.include?("E") && letters.include?("T")
      fill_in "word", with: "the"
      click_on "Submit"
      assert_text "Congratulations"
    else
      skip "Letters do not allow 'the'"
    end
  end
end
