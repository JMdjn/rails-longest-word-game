require 'open-uri'

class GamesController < ApplicationController
  Rails.application.config.session_store

 def new
    @letters = Array.new(10) { ('a'..'z').to_a.sample }
  end


  def score
    @try = []
    @letters = params[:letters].split("")
    @answer = ""
    @word = params[:word].split("")
    @word.each do |letter|
      if @letters.include?(letter)
        @try << letter
        @letters.delete(letter)
      end
    end
      if @word == @try && verify_word(params[:word])
        @answer = "Congradulations ! #{params[:word].upcase} is a valid English word!"
        session[:score] ?  session[:score] += @word.length : session[:score] = @word.length
        @score = "Your score is #{session[:score]}"
      elsif @word == @try
        @answer = "Sorry but #{params[:word].upcase} does not seem to be a valid English word.."
      else
        @answer = "Sorry but #{params[:word].upcase} can't be build out of #{params[:letters].upcase}"
      end
  end

  def verify_word(word)
    url = "https://dictionary.lewagon.com/#{word}"
    parsed = URI.parse(url).read
    data = JSON.parse(parsed)
    data["found"]
  end

end
