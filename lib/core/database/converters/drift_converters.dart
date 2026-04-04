import 'package:drift/drift.dart';
import 'package:to_let/core/enums/kanban_status.dart';
import 'package:to_let/core/enums/property_type.dart';
import 'package:to_let/core/enums/property_source.dart';
import 'package:to_let/core/enums/call_outcome.dart';
import 'package:to_let/core/enums/comparison_verdict.dart';
import 'package:to_let/core/enums/broker_reliability.dart';
import 'package:to_let/core/entities/property_comparison.dart';

class KanbanStatusConverter extends TypeConverter<KanbanStatus, int> {
  const KanbanStatusConverter();
  @override
  KanbanStatus fromSql(int fromDb) =>
      KanbanStatus.values[fromDb.clamp(0, KanbanStatus.values.length - 1)];
  @override
  int toSql(KanbanStatus value) => value.index;
}

class PropertyTypeConverter extends TypeConverter<PropertyType, int> {
  const PropertyTypeConverter();
  @override
  PropertyType fromSql(int fromDb) =>
      PropertyType.values[fromDb.clamp(0, PropertyType.values.length - 1)];
  @override
  int toSql(PropertyType value) => value.index;
}

class PropertySourceConverter extends TypeConverter<PropertySource, int> {
  const PropertySourceConverter();
  @override
  PropertySource fromSql(int fromDb) =>
      PropertySource.values[fromDb.clamp(0, PropertySource.values.length - 1)];
  @override
  int toSql(PropertySource value) => value.index;
}

class CallOutcomeConverter extends TypeConverter<CallOutcome, int> {
  const CallOutcomeConverter();
  @override
  CallOutcome fromSql(int fromDb) =>
      CallOutcome.values[fromDb.clamp(0, CallOutcome.values.length - 1)];
  @override
  int toSql(CallOutcome value) => value.index;
}

class NullableComparisonVerdictConverter
    extends TypeConverter<ComparisonVerdict?, int?> {
  const NullableComparisonVerdictConverter();
  @override
  ComparisonVerdict? fromSql(int? fromDb) {
    if (fromDb == null) return null;
    return ComparisonVerdict
        .values[fromDb.clamp(0, ComparisonVerdict.values.length - 1)];
  }
  @override
  int? toSql(ComparisonVerdict? value) => value?.index;
}

class BrokerReliabilityConverter extends TypeConverter<BrokerReliability, int> {
  const BrokerReliabilityConverter();
  @override
  BrokerReliability fromSql(int fromDb) => BrokerReliability
      .values[fromDb.clamp(0, BrokerReliability.values.length - 1)];
  @override
  int toSql(BrokerReliability value) => value.index;
}

class NoteTargetConverter extends TypeConverter<NoteTarget, int> {
  const NoteTargetConverter();
  @override
  NoteTarget fromSql(int fromDb) =>
      NoteTarget.values[fromDb.clamp(0, NoteTarget.values.length - 1)];
  @override
  int toSql(NoteTarget value) => value.index;
}
