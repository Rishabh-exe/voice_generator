require "net/http"
require "uri"
require "json"

class ElevanLabsService
  API_URL = "https://api.elevenlabs.io/v1/text-to-speech/JBFqnCBsd6RMkjVDRZzb?output_format=mp3_44100_128"
  MODEL_ID = "eleven_multilingual_v2"

  def initialize(text)
    @text = text
  end

  def call
    uri = URI(API_URL)

    request = Net::HTTP::Post.new(uri)
    request["xi-api-key"] = ENV["ELEVAN_LABS_API_KEY"]
    request["Content-Type"] = "application/json"
    request.body = {
      text: @text,
      model_id: MODEL_ID
    }.to_json

    response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(request)
    end

    if response.is_a?(Net::HTTPSuccess)
      response.body
    else
      Rails.logger.error "ElevenLabsService Error: #{response.code} #{response.body}"
      nil
    end
  rescue => e
    Rails.logger.error "ElevenLabsService Exception: #{e.message}"
    nil
  end
end
