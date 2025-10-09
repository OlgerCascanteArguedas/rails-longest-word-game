class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ('A'..'Z').to_a.sample };
  end
  require "open-uri"
  require "json"

  def score
    session[:total_score] ||= 0
    @letters = params[:letters].split
    @word = params[:word].upcase

    if included_in_grid?(@word, @letters) && english_word?(@word)
      score = @word.length
      session[:total_score] += score
      @result = "✅ Great! #{@word} is worth #{score} points. Total: #{session[:total_score]}."
    else
      @result = "❌ Invalid word or not in the grid."
    end
  end

  private

  def included_in_grid?(word, letters)
    word.chars.all? { |letter| word.count(letter) <= letters.count(letter) }
  end

  def english_word?(word)
    url = "https://dictionary.lewagon.com/#{word.downcase}"
    response = URI.open(url).read
    json = JSON.parse(response)
    json["found"]
  end
end
