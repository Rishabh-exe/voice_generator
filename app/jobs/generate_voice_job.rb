class GenerateVoiceJob
  include Sidekiq::Job

  def perform(voice_generation_id)
    item = VoiceGeneration.find(voice_generation_id)

    item.update(status: :pending)

    audio_data = ::ElevanLabsService.new(item.text).call

    if audio_data.nil?
      item.update(status: :failed, error: "ElevenLabs API error")
      return
    end

    file_path = Rails.root.join("tmp", "voice_#{item.id}.mp3")
    File.open(file_path, "wb") { |f| f.write(audio_data) }

    url = S3UploaderService.upload(file_path, "voice_#{item.id}.mp3")

    item.update(
      status: :completed,
      audio_url: url
    )
  rescue => e
    item.update(status: :failed, error: e.message)
  ensure
    File.delete(file_path) if file_path && File.exist?(file_path)
  end
end
