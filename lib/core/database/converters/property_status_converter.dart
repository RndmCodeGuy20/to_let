import 'package:drift/drift.dart';
import '../../enums/property_status.dart';

/// Type converter for PropertyStatus enum to integer
/// Maps enum values to integers for database storage
class PropertyStatusConverter extends TypeConverter<PropertyStatus, int> {
  const PropertyStatusConverter();

  @override
  PropertyStatus fromSql(int fromDb) {
    // Map integer back to enum value
    return PropertyStatus.values[fromDb];
  }

  @override
  int toSql(PropertyStatus value) {
    // Map enum to its index for storage
    return value.index;
  }
}
