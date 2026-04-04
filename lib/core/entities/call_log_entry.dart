import 'package:to_let/core/enums/call_outcome.dart';

class CallLogEntry {
  final String id;
  final String propertyId;
  final DateTime calledAt;
  final CallOutcome outcome;
  final String? note;

  const CallLogEntry({
    required this.id,
    required this.propertyId,
    required this.calledAt,
    required this.outcome,
    this.note,
  });
}
