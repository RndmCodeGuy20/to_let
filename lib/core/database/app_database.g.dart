// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PropertiesTable extends Properties
    with TableInfo<$PropertiesTable, Property> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PropertyStatus, int> status =
      GeneratedColumn<int>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<PropertyStatus>($PropertiesTable.$converterstatus);
  static const VerificationMeta _primaryImagePathMeta = const VerificationMeta(
    'primaryImagePath',
  );
  @override
  late final GeneratedColumn<String> primaryImagePath = GeneratedColumn<String>(
    'primary_image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ownerPhoneMeta = const VerificationMeta(
    'ownerPhone',
  );
  @override
  late final GeneratedColumn<String> ownerPhone = GeneratedColumn<String>(
    'owner_phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rentMeta = const VerificationMeta('rent');
  @override
  late final GeneratedColumn<double> rent = GeneratedColumn<double>(
    'rent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _financialDetailsMeta = const VerificationMeta(
    'financialDetails',
  );
  @override
  late final GeneratedColumn<String> financialDetails = GeneratedColumn<String>(
    'financial_details',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _additionalPhotosMeta = const VerificationMeta(
    'additionalPhotos',
  );
  @override
  late final GeneratedColumn<String> additionalPhotos = GeneratedColumn<String>(
    'additional_photos',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    status,
    primaryImagePath,
    title,
    address,
    ownerName,
    ownerPhone,
    rent,
    financialDetails,
    notes,
    additionalPhotos,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'properties';
  @override
  VerificationContext validateIntegrity(
    Insertable<Property> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('primary_image_path')) {
      context.handle(
        _primaryImagePathMeta,
        primaryImagePath.isAcceptableOrUnknown(
          data['primary_image_path']!,
          _primaryImagePathMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    }
    if (data.containsKey('owner_phone')) {
      context.handle(
        _ownerPhoneMeta,
        ownerPhone.isAcceptableOrUnknown(data['owner_phone']!, _ownerPhoneMeta),
      );
    }
    if (data.containsKey('rent')) {
      context.handle(
        _rentMeta,
        rent.isAcceptableOrUnknown(data['rent']!, _rentMeta),
      );
    }
    if (data.containsKey('financial_details')) {
      context.handle(
        _financialDetailsMeta,
        financialDetails.isAcceptableOrUnknown(
          data['financial_details']!,
          _financialDetailsMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('additional_photos')) {
      context.handle(
        _additionalPhotosMeta,
        additionalPhotos.isAcceptableOrUnknown(
          data['additional_photos']!,
          _additionalPhotosMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Property map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Property(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      status: $PropertiesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}status'],
        )!,
      ),
      primaryImagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_image_path'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      ),
      ownerPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_phone'],
      ),
      rent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rent'],
      ),
      financialDetails: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}financial_details'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      additionalPhotos: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}additional_photos'],
      ),
    );
  }

  @override
  $PropertiesTable createAlias(String alias) {
    return $PropertiesTable(attachedDatabase, alias);
  }

  static TypeConverter<PropertyStatus, int> $converterstatus =
      const PropertyStatusConverter();
}

class Property extends DataClass implements Insertable<Property> {
  /// Unique identifier (UUID)
  final String id;

  /// Creation timestamp
  final DateTime createdAt;

  /// Last update timestamp (nullable)
  final DateTime? updatedAt;

  /// Property status (using enum converter)
  final PropertyStatus status;

  /// Path to primary image (nullable)
  final String? primaryImagePath;

  /// Property title (nullable)
  final String? title;

  /// Property address (nullable)
  final String? address;

  /// Owner name (nullable)
  final String? ownerName;

  /// Owner phone number (nullable)
  final String? ownerPhone;

  /// Monthly rent (nullable)
  final double? rent;

  /// Financial details (nullable, stored as JSON string)
  final String? financialDetails;

  /// Additional notes (nullable)
  final String? notes;

  /// Additional property photos (nullable, stored as JSON array of paths)
  final String? additionalPhotos;
  const Property({
    required this.id,
    required this.createdAt,
    this.updatedAt,
    required this.status,
    this.primaryImagePath,
    this.title,
    this.address,
    this.ownerName,
    this.ownerPhone,
    this.rent,
    this.financialDetails,
    this.notes,
    this.additionalPhotos,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    {
      map['status'] = Variable<int>(
        $PropertiesTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || primaryImagePath != null) {
      map['primary_image_path'] = Variable<String>(primaryImagePath);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || ownerName != null) {
      map['owner_name'] = Variable<String>(ownerName);
    }
    if (!nullToAbsent || ownerPhone != null) {
      map['owner_phone'] = Variable<String>(ownerPhone);
    }
    if (!nullToAbsent || rent != null) {
      map['rent'] = Variable<double>(rent);
    }
    if (!nullToAbsent || financialDetails != null) {
      map['financial_details'] = Variable<String>(financialDetails);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || additionalPhotos != null) {
      map['additional_photos'] = Variable<String>(additionalPhotos);
    }
    return map;
  }

  PropertiesCompanion toCompanion(bool nullToAbsent) {
    return PropertiesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      status: Value(status),
      primaryImagePath: primaryImagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryImagePath),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      ownerName: ownerName == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerName),
      ownerPhone: ownerPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerPhone),
      rent: rent == null && nullToAbsent ? const Value.absent() : Value(rent),
      financialDetails: financialDetails == null && nullToAbsent
          ? const Value.absent()
          : Value(financialDetails),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      additionalPhotos: additionalPhotos == null && nullToAbsent
          ? const Value.absent()
          : Value(additionalPhotos),
    );
  }

  factory Property.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Property(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      status: serializer.fromJson<PropertyStatus>(json['status']),
      primaryImagePath: serializer.fromJson<String?>(json['primaryImagePath']),
      title: serializer.fromJson<String?>(json['title']),
      address: serializer.fromJson<String?>(json['address']),
      ownerName: serializer.fromJson<String?>(json['ownerName']),
      ownerPhone: serializer.fromJson<String?>(json['ownerPhone']),
      rent: serializer.fromJson<double?>(json['rent']),
      financialDetails: serializer.fromJson<String?>(json['financialDetails']),
      notes: serializer.fromJson<String?>(json['notes']),
      additionalPhotos: serializer.fromJson<String?>(json['additionalPhotos']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'status': serializer.toJson<PropertyStatus>(status),
      'primaryImagePath': serializer.toJson<String?>(primaryImagePath),
      'title': serializer.toJson<String?>(title),
      'address': serializer.toJson<String?>(address),
      'ownerName': serializer.toJson<String?>(ownerName),
      'ownerPhone': serializer.toJson<String?>(ownerPhone),
      'rent': serializer.toJson<double?>(rent),
      'financialDetails': serializer.toJson<String?>(financialDetails),
      'notes': serializer.toJson<String?>(notes),
      'additionalPhotos': serializer.toJson<String?>(additionalPhotos),
    };
  }

  Property copyWith({
    String? id,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    PropertyStatus? status,
    Value<String?> primaryImagePath = const Value.absent(),
    Value<String?> title = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> ownerName = const Value.absent(),
    Value<String?> ownerPhone = const Value.absent(),
    Value<double?> rent = const Value.absent(),
    Value<String?> financialDetails = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> additionalPhotos = const Value.absent(),
  }) => Property(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    status: status ?? this.status,
    primaryImagePath: primaryImagePath.present
        ? primaryImagePath.value
        : this.primaryImagePath,
    title: title.present ? title.value : this.title,
    address: address.present ? address.value : this.address,
    ownerName: ownerName.present ? ownerName.value : this.ownerName,
    ownerPhone: ownerPhone.present ? ownerPhone.value : this.ownerPhone,
    rent: rent.present ? rent.value : this.rent,
    financialDetails: financialDetails.present
        ? financialDetails.value
        : this.financialDetails,
    notes: notes.present ? notes.value : this.notes,
    additionalPhotos: additionalPhotos.present
        ? additionalPhotos.value
        : this.additionalPhotos,
  );
  Property copyWithCompanion(PropertiesCompanion data) {
    return Property(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      status: data.status.present ? data.status.value : this.status,
      primaryImagePath: data.primaryImagePath.present
          ? data.primaryImagePath.value
          : this.primaryImagePath,
      title: data.title.present ? data.title.value : this.title,
      address: data.address.present ? data.address.value : this.address,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      ownerPhone: data.ownerPhone.present
          ? data.ownerPhone.value
          : this.ownerPhone,
      rent: data.rent.present ? data.rent.value : this.rent,
      financialDetails: data.financialDetails.present
          ? data.financialDetails.value
          : this.financialDetails,
      notes: data.notes.present ? data.notes.value : this.notes,
      additionalPhotos: data.additionalPhotos.present
          ? data.additionalPhotos.value
          : this.additionalPhotos,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Property(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('status: $status, ')
          ..write('primaryImagePath: $primaryImagePath, ')
          ..write('title: $title, ')
          ..write('address: $address, ')
          ..write('ownerName: $ownerName, ')
          ..write('ownerPhone: $ownerPhone, ')
          ..write('rent: $rent, ')
          ..write('financialDetails: $financialDetails, ')
          ..write('notes: $notes, ')
          ..write('additionalPhotos: $additionalPhotos')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    status,
    primaryImagePath,
    title,
    address,
    ownerName,
    ownerPhone,
    rent,
    financialDetails,
    notes,
    additionalPhotos,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Property &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.status == this.status &&
          other.primaryImagePath == this.primaryImagePath &&
          other.title == this.title &&
          other.address == this.address &&
          other.ownerName == this.ownerName &&
          other.ownerPhone == this.ownerPhone &&
          other.rent == this.rent &&
          other.financialDetails == this.financialDetails &&
          other.notes == this.notes &&
          other.additionalPhotos == this.additionalPhotos);
}

class PropertiesCompanion extends UpdateCompanion<Property> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<PropertyStatus> status;
  final Value<String?> primaryImagePath;
  final Value<String?> title;
  final Value<String?> address;
  final Value<String?> ownerName;
  final Value<String?> ownerPhone;
  final Value<double?> rent;
  final Value<String?> financialDetails;
  final Value<String?> notes;
  final Value<String?> additionalPhotos;
  final Value<int> rowid;
  const PropertiesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.primaryImagePath = const Value.absent(),
    this.title = const Value.absent(),
    this.address = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.ownerPhone = const Value.absent(),
    this.rent = const Value.absent(),
    this.financialDetails = const Value.absent(),
    this.notes = const Value.absent(),
    this.additionalPhotos = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertiesCompanion.insert({
    required String id,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required PropertyStatus status,
    this.primaryImagePath = const Value.absent(),
    this.title = const Value.absent(),
    this.address = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.ownerPhone = const Value.absent(),
    this.rent = const Value.absent(),
    this.financialDetails = const Value.absent(),
    this.notes = const Value.absent(),
    this.additionalPhotos = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       status = Value(status);
  static Insertable<Property> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? status,
    Expression<String>? primaryImagePath,
    Expression<String>? title,
    Expression<String>? address,
    Expression<String>? ownerName,
    Expression<String>? ownerPhone,
    Expression<double>? rent,
    Expression<String>? financialDetails,
    Expression<String>? notes,
    Expression<String>? additionalPhotos,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (status != null) 'status': status,
      if (primaryImagePath != null) 'primary_image_path': primaryImagePath,
      if (title != null) 'title': title,
      if (address != null) 'address': address,
      if (ownerName != null) 'owner_name': ownerName,
      if (ownerPhone != null) 'owner_phone': ownerPhone,
      if (rent != null) 'rent': rent,
      if (financialDetails != null) 'financial_details': financialDetails,
      if (notes != null) 'notes': notes,
      if (additionalPhotos != null) 'additional_photos': additionalPhotos,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertiesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<PropertyStatus>? status,
    Value<String?>? primaryImagePath,
    Value<String?>? title,
    Value<String?>? address,
    Value<String?>? ownerName,
    Value<String?>? ownerPhone,
    Value<double?>? rent,
    Value<String?>? financialDetails,
    Value<String?>? notes,
    Value<String?>? additionalPhotos,
    Value<int>? rowid,
  }) {
    return PropertiesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      status: status ?? this.status,
      primaryImagePath: primaryImagePath ?? this.primaryImagePath,
      title: title ?? this.title,
      address: address ?? this.address,
      ownerName: ownerName ?? this.ownerName,
      ownerPhone: ownerPhone ?? this.ownerPhone,
      rent: rent ?? this.rent,
      financialDetails: financialDetails ?? this.financialDetails,
      notes: notes ?? this.notes,
      additionalPhotos: additionalPhotos ?? this.additionalPhotos,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(
        $PropertiesTable.$converterstatus.toSql(status.value),
      );
    }
    if (primaryImagePath.present) {
      map['primary_image_path'] = Variable<String>(primaryImagePath.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (ownerPhone.present) {
      map['owner_phone'] = Variable<String>(ownerPhone.value);
    }
    if (rent.present) {
      map['rent'] = Variable<double>(rent.value);
    }
    if (financialDetails.present) {
      map['financial_details'] = Variable<String>(financialDetails.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (additionalPhotos.present) {
      map['additional_photos'] = Variable<String>(additionalPhotos.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertiesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('status: $status, ')
          ..write('primaryImagePath: $primaryImagePath, ')
          ..write('title: $title, ')
          ..write('address: $address, ')
          ..write('ownerName: $ownerName, ')
          ..write('ownerPhone: $ownerPhone, ')
          ..write('rent: $rent, ')
          ..write('financialDetails: $financialDetails, ')
          ..write('notes: $notes, ')
          ..write('additionalPhotos: $additionalPhotos, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PropertiesTable properties = $PropertiesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [properties];
}

typedef $$PropertiesTableCreateCompanionBuilder =
    PropertiesCompanion Function({
      required String id,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required PropertyStatus status,
      Value<String?> primaryImagePath,
      Value<String?> title,
      Value<String?> address,
      Value<String?> ownerName,
      Value<String?> ownerPhone,
      Value<double?> rent,
      Value<String?> financialDetails,
      Value<String?> notes,
      Value<String?> additionalPhotos,
      Value<int> rowid,
    });
typedef $$PropertiesTableUpdateCompanionBuilder =
    PropertiesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<PropertyStatus> status,
      Value<String?> primaryImagePath,
      Value<String?> title,
      Value<String?> address,
      Value<String?> ownerName,
      Value<String?> ownerPhone,
      Value<double?> rent,
      Value<String?> financialDetails,
      Value<String?> notes,
      Value<String?> additionalPhotos,
      Value<int> rowid,
    });

class $$PropertiesTableFilterComposer
    extends Composer<_$AppDatabase, $PropertiesTable> {
  $$PropertiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PropertyStatus, PropertyStatus, int>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get primaryImagePath => $composableBuilder(
    column: $table.primaryImagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerPhone => $composableBuilder(
    column: $table.ownerPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rent => $composableBuilder(
    column: $table.rent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get financialDetails => $composableBuilder(
    column: $table.financialDetails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get additionalPhotos => $composableBuilder(
    column: $table.additionalPhotos,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PropertiesTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertiesTable> {
  $$PropertiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryImagePath => $composableBuilder(
    column: $table.primaryImagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerPhone => $composableBuilder(
    column: $table.ownerPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rent => $composableBuilder(
    column: $table.rent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get financialDetails => $composableBuilder(
    column: $table.financialDetails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get additionalPhotos => $composableBuilder(
    column: $table.additionalPhotos,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PropertiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertiesTable> {
  $$PropertiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PropertyStatus, int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get primaryImagePath => $composableBuilder(
    column: $table.primaryImagePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get ownerPhone => $composableBuilder(
    column: $table.ownerPhone,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rent =>
      $composableBuilder(column: $table.rent, builder: (column) => column);

  GeneratedColumn<String> get financialDetails => $composableBuilder(
    column: $table.financialDetails,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get additionalPhotos => $composableBuilder(
    column: $table.additionalPhotos,
    builder: (column) => column,
  );
}

class $$PropertiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertiesTable,
          Property,
          $$PropertiesTableFilterComposer,
          $$PropertiesTableOrderingComposer,
          $$PropertiesTableAnnotationComposer,
          $$PropertiesTableCreateCompanionBuilder,
          $$PropertiesTableUpdateCompanionBuilder,
          (Property, BaseReferences<_$AppDatabase, $PropertiesTable, Property>),
          Property,
          PrefetchHooks Function()
        > {
  $$PropertiesTableTableManager(_$AppDatabase db, $PropertiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<PropertyStatus> status = const Value.absent(),
                Value<String?> primaryImagePath = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> ownerName = const Value.absent(),
                Value<String?> ownerPhone = const Value.absent(),
                Value<double?> rent = const Value.absent(),
                Value<String?> financialDetails = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> additionalPhotos = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertiesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                status: status,
                primaryImagePath: primaryImagePath,
                title: title,
                address: address,
                ownerName: ownerName,
                ownerPhone: ownerPhone,
                rent: rent,
                financialDetails: financialDetails,
                notes: notes,
                additionalPhotos: additionalPhotos,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required PropertyStatus status,
                Value<String?> primaryImagePath = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> ownerName = const Value.absent(),
                Value<String?> ownerPhone = const Value.absent(),
                Value<double?> rent = const Value.absent(),
                Value<String?> financialDetails = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> additionalPhotos = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertiesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                status: status,
                primaryImagePath: primaryImagePath,
                title: title,
                address: address,
                ownerName: ownerName,
                ownerPhone: ownerPhone,
                rent: rent,
                financialDetails: financialDetails,
                notes: notes,
                additionalPhotos: additionalPhotos,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PropertiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertiesTable,
      Property,
      $$PropertiesTableFilterComposer,
      $$PropertiesTableOrderingComposer,
      $$PropertiesTableAnnotationComposer,
      $$PropertiesTableCreateCompanionBuilder,
      $$PropertiesTableUpdateCompanionBuilder,
      (Property, BaseReferences<_$AppDatabase, $PropertiesTable, Property>),
      Property,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PropertiesTableTableManager get properties =>
      $$PropertiesTableTableManager(_db, _db.properties);
}
