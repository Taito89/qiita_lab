class AddYoutubeUrlToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :youtube_url, :string
  end
end
