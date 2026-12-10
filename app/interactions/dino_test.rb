class DinoTest < SlashCommand
  command "/dino_test2"

  def call
    reply_in_thread transcript(:dino_test2), metadata: {
      event_type: "dino_test2_triggered",
      event_payload: {
        user_id: user,
        user_name: event[:user_name],
      },
    }.to_json
  end
end
