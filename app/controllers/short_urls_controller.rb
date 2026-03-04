class ShortUrlsController < ApplicationController
  # POST /short_urls
  def create
    if existing_short_url = ShortUrl.find_by(original_url: params[:original_url])
      return render json: {
        short_url: "#{request.base_url}/#{existing_short_url.short_code}"
      }, status: :ok
    end

    code = CodeGenerator.generate

    short_url = ShortUrl.new(
      original_url: params[:original_url],
      short_code: code,
      expires_at: params[:expires_at]
    )

    if short_url.save
      render json: {
        short_url: "#{request.base_url}/#{code}"
      }, status: :created
    else
      render json: { errors: short_url.errors.full_messages }, status: :unprocessable_entity
    end
  end
  # GET /:code
  def redirect_to_original
    short_url = Rails.cache.fetch("short_#{params[:code]}", expires_in: 10.minutes) do
      ShortUrl.find_by(short_code: params[:code])
    end

    return render json: { error: "Not found" }, status: :not_found unless short_url
    return render json: { error: "Expired" }, status: :gone if short_url.expires_at&.<(Time.current)

    short_url.increment!(:clicks)

    redirect_to short_url.original_url, allow_other_host: true
  end
end
