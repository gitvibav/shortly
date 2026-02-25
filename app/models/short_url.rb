class ShortUrl < ApplicationRecord
  validates :original_url, presence: true
  validates :short_code, presence: true, uniqueness: true

  validate :valid_url_format

  private

  def valid_url_format
    uri = URI.parse(original_url)
    errors.add(:original_url, "invalid URL") unless uri.is_a?(URI::HTTP)
  rescue URI::InvalidURIError
    errors.add(:original_url, "invalid URL")
  end
end
