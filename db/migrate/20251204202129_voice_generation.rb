class VoiceGeneration < ActiveRecord::Migration[8.0]
  def change
    create_table :voice_generations do |t|
      t.text :text, null: false
      t.string :audio_url
      t.integer :status, default: 1, null: false
      t.text :error

      t.timestamps
    end
  end
end
