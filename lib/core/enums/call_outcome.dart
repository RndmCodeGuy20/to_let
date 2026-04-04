enum CallOutcome { connected, voicemail, noAnswer, busy }

extension CallOutcomeX on CallOutcome {
  String get label => switch (this) {
    CallOutcome.connected => 'Connected',
    CallOutcome.voicemail => 'Voicemail',
    CallOutcome.noAnswer  => 'No answer',
    CallOutcome.busy      => 'Busy',
  };
}
