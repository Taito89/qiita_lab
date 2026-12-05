class PagesController < ApplicationController
  def hello
    render plain: "Hello Rails!"
  end
end