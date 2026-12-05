module TweetsHelper
  def find_youtube_url(youtube_url)
    return nil if youtube_url.blank?

    match = youtube_url.match(
      %r{(?:youtu\.be/|youtube\.com/watch\?v=)([a-zA-Z0-9_-]{11})}
    )

    match ? match[1] : nil
  end
end