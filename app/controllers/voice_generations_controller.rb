class VoiceGenerationsController < ApplicationController
  def index
    @voice_generation = VoiceGeneration.new
    @items = VoiceGeneration.order(created_at: :desc).limit(10)
  end

  def create
    item = VoiceGeneration.create!(
      text: params[:text],
      status: :pending
    )

    GenerateVoiceJob.perform_async(item.id)

    redirect_to voice_generations_path, notice: "Voice generation started!"
  end

  def show
    @item = VoiceGeneration.find(params[:id])
  end
end
