# frozen_string_literal: true

module Haiku
  class NoticeThankyou < Interaction
    handle :message

    THANKS_RE = Regexp.new(
      Regexp.union(
        "dankje", "dankjewel", "danke",
        "thank you", "thanks", "tanx", "tanks", "thx",
        "tysm", "ty",
        "love you",
        "good job", "great job"
      ).source,
      Regexp::IGNORECASE
    ).freeze
    NAME_RE = /orph|orpheus|opreus|morpheus/i

    checklist do
      message_text_matches THANKS_RE
      message_text_matches NAME_RE
      check do |event|
        event[:thread_ts].present? && cache.read("haikued_#{event[:thread_ts]}").present?
      end
    end

    def call
      thread_ts = event[:thread_ts]

      begin
        react_to_message t[:love_emoji]
        reply_in_thread t["thank_you.response", { user: }]
        cache.delete "haikued_#{thread_ts}"
      rescue Slack::Web::Api::Errors::NotInChannel
        logger.info "[thankyou] not in channel: #{event[:channel]}"
      rescue StandardError => e
        logger.error "[thankyou] error: #{e.message}"
      end
    end
  end
end
