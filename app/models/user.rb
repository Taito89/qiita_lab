class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :tweets, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :liked_tweets, through: :likes, source: :tweet

  def already_liked?(tweet)
    likes.exists?(tweet_id: tweet.id)
  end

    # 自分が他のユーザーに共有しているカレンダー
  has_many :calendar_shares_given,
          class_name: "CalendarShare",
          foreign_key: "owner_id",
          dependent: :destroy

  # 他のユーザーから共有されているカレンダー
  has_many :calendar_shares_received,
          class_name: "CalendarShare",
          foreign_key: "shared_with_id",
          dependent: :destroy

  # 自分がカレンダーを共有している相手
  has_many :shared_users,
          through: :calendar_shares_given,
          source: :shared_with

  # 自分にカレンダーを共有している相手
  has_many :calendar_owners,
          through: :calendar_shares_received,
          source: :owner

end
