class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    @tweet = Tweet.find(params[:tweet_id])

    @like = current_user.likes.build(tweet: @tweet)
    @like.save

    redirect_to tweets_path
  end

  def destroy
    @like = current_user.likes.find(params[:id])
    @like.destroy

    redirect_to tweets_path
  end
end