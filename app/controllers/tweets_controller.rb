class TweetsController < ApplicationController

  before_action :authenticate_user!

  def index
    @tweets = current_user.tweets

    search = params[:search]

    if search.present?
      @tweets = @tweets.where("body LIKE ?", "%#{search}%")
    end

    @tweets = @tweets.page(params[:page]).per(3)

    @calendar_tweets = current_user.tweets.where.not(start_time: nil)

    @calendar_shares_given = current_user.calendar_shares_given.includes(:shared_with)
    @calendar_owners = current_user.calendar_owners
  end

  def new
    @tweet = Tweet.new(start_time: params[:start_time])
  end

  def create
    @tweet = current_user.tweets.build(tweet_params)


    if @tweet.save
      redirect_to @tweet, notice: "投稿しました！"
    else
      render :new, status: :unprocessable_entity
    end

  end

  def show
    @tweet = Tweet.find(params[:id])
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    @tweet = Tweet.find(params[:id])

    if @tweet.update(tweet_params)
      redirect_to @tweet, notice: "投稿を更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @tweet = Tweet.find(params[:id])
    @tweet.destroy

    redirect_to tweets_path, notice: "投稿を削除しました！"
  end

  private

  def tweet_params
    params.require(:tweet).permit(:body, :image, :start_time, :youtube_url)
  end
end