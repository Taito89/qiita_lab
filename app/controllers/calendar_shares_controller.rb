class CalendarSharesController < ApplicationController
  before_action :authenticate_user!

  def create
    email = params.require(:calendar_share).permit(:email)[:email]
    shared_user = User.find_by(email: email)

    if shared_user.nil?
      redirect_to tweets_path, alert: "指定したユーザーが見つかりません"
      return
    end

    calendar_share = current_user.calendar_shares_given.build(
      shared_with: shared_user
    )

    if calendar_share.save
      redirect_to tweets_path, notice: "カレンダーを共有しました"
    else
      redirect_to tweets_path, alert: calendar_share.errors.full_messages.join(", ")
    end
  end

  def show
    @owner = User.find(params[:user_id])

    unless current_user.calendar_owners.exists?(id: @owner.id)
      redirect_to tweets_path, alert: "このカレンダーを閲覧する権限がありません"
      return
    end

    @calendar_tweets = @owner.tweets.where.not(start_time: nil)
  end

  def destroy
    calendar_share = current_user.calendar_shares_given.find(params[:id])
    calendar_share.destroy

    redirect_to tweets_path, notice: "カレンダーの共有を解除しました"
  end
end
