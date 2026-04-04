// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PropertiesTable extends Properties
    with TableInfo<$PropertiesTable, PropertyRow> {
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
  static const VerificationMeta _brokerIdMeta = const VerificationMeta(
    'brokerId',
  );
  @override
  late final GeneratedColumn<String> brokerId = GeneratedColumn<String>(
    'broker_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resolvedAddressMeta = const VerificationMeta(
    'resolvedAddress',
  );
  @override
  late final GeneratedColumn<String> resolvedAddress = GeneratedColumn<String>(
    'resolved_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _neighborhoodMeta = const VerificationMeta(
    'neighborhood',
  );
  @override
  late final GeneratedColumn<String> neighborhood = GeneratedColumn<String>(
    'neighborhood',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PropertyType, int> type =
      GeneratedColumn<int>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<PropertyType>($PropertiesTable.$convertertype);
  @override
  late final GeneratedColumnWithTypeConverter<PropertySource, int> source =
      GeneratedColumn<int>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<PropertySource>($PropertiesTable.$convertersource);
  static const VerificationMeta _photoUrisMeta = const VerificationMeta(
    'photoUris',
  );
  @override
  late final GeneratedColumn<String> photoUris = GeneratedColumn<String>(
    'photo_uris',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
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
  static const VerificationMeta _rentMonthlyMeta = const VerificationMeta(
    'rentMonthly',
  );
  @override
  late final GeneratedColumn<int> rentMonthly = GeneratedColumn<int>(
    'rent_monthly',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _depositMeta = const VerificationMeta(
    'deposit',
  );
  @override
  late final GeneratedColumn<int> deposit = GeneratedColumn<int>(
    'deposit',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maintenanceMeta = const VerificationMeta(
    'maintenance',
  );
  @override
  late final GeneratedColumn<int> maintenance = GeneratedColumn<int>(
    'maintenance',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _miscellaneousMeta = const VerificationMeta(
    'miscellaneous',
  );
  @override
  late final GeneratedColumn<int> miscellaneous = GeneratedColumn<int>(
    'miscellaneous',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasParkingMeta = const VerificationMeta(
    'hasParking',
  );
  @override
  late final GeneratedColumn<bool> hasParking = GeneratedColumn<bool>(
    'has_parking',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_parking" IN (0, 1))',
    ),
  );
  static const VerificationMeta _hasPowerBackupMeta = const VerificationMeta(
    'hasPowerBackup',
  );
  @override
  late final GeneratedColumn<bool> hasPowerBackup = GeneratedColumn<bool>(
    'has_power_backup',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_power_backup" IN (0, 1))',
    ),
  );
  static const VerificationMeta _hasCctvMeta = const VerificationMeta(
    'hasCctv',
  );
  @override
  late final GeneratedColumn<bool> hasCctv = GeneratedColumn<bool>(
    'has_cctv',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_cctv" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isPetFriendlyMeta = const VerificationMeta(
    'isPetFriendly',
  );
  @override
  late final GeneratedColumn<bool> isPetFriendly = GeneratedColumn<bool>(
    'is_pet_friendly',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_pet_friendly" IN (0, 1))',
    ),
  );
  static const VerificationMeta _facingMeta = const VerificationMeta('facing');
  @override
  late final GeneratedColumn<String> facing = GeneratedColumn<String>(
    'facing',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _furnishingMeta = const VerificationMeta(
    'furnishing',
  );
  @override
  late final GeneratedColumn<String> furnishing = GeneratedColumn<String>(
    'furnishing',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _balconiesMeta = const VerificationMeta(
    'balconies',
  );
  @override
  late final GeneratedColumn<int> balconies = GeneratedColumn<int>(
    'balconies',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<KanbanStatus, int> status =
      GeneratedColumn<int>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<KanbanStatus>($PropertiesTable.$converterstatus);
  static const VerificationMeta _floorNumberMeta = const VerificationMeta(
    'floorNumber',
  );
  @override
  late final GeneratedColumn<int> floorNumber = GeneratedColumn<int>(
    'floor_number',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressResolvedMeta = const VerificationMeta(
    'addressResolved',
  );
  @override
  late final GeneratedColumn<bool> addressResolved = GeneratedColumn<bool>(
    'address_resolved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("address_resolved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _phoneExtractedMeta = const VerificationMeta(
    'phoneExtracted',
  );
  @override
  late final GeneratedColumn<bool> phoneExtracted = GeneratedColumn<bool>(
    'phone_extracted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("phone_extracted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _rentExtractedMeta = const VerificationMeta(
    'rentExtracted',
  );
  @override
  late final GeneratedColumn<bool> rentExtracted = GeneratedColumn<bool>(
    'rent_extracted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("rent_extracted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _capturedAtMeta = const VerificationMeta(
    'capturedAt',
  );
  @override
  late final GeneratedColumn<DateTime> capturedAt = GeneratedColumn<DateTime>(
    'captured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastContactedAtMeta = const VerificationMeta(
    'lastContactedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastContactedAt =
      GeneratedColumn<DateTime>(
        'last_contacted_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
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
  static const VerificationMeta _distanceKmMeta = const VerificationMeta(
    'distanceKm',
  );
  @override
  late final GeneratedColumn<double> distanceKm = GeneratedColumn<double>(
    'distance_km',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    brokerId,
    latitude,
    longitude,
    resolvedAddress,
    neighborhood,
    type,
    source,
    photoUris,
    ownerName,
    ownerPhone,
    rentMonthly,
    deposit,
    maintenance,
    miscellaneous,
    hasParking,
    hasPowerBackup,
    hasCctv,
    isPetFriendly,
    facing,
    furnishing,
    balconies,
    status,
    floorNumber,
    addressResolved,
    phoneExtracted,
    rentExtracted,
    capturedAt,
    lastContactedAt,
    notes,
    distanceKm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'properties';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('broker_id')) {
      context.handle(
        _brokerIdMeta,
        brokerId.isAcceptableOrUnknown(data['broker_id']!, _brokerIdMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('resolved_address')) {
      context.handle(
        _resolvedAddressMeta,
        resolvedAddress.isAcceptableOrUnknown(
          data['resolved_address']!,
          _resolvedAddressMeta,
        ),
      );
    }
    if (data.containsKey('neighborhood')) {
      context.handle(
        _neighborhoodMeta,
        neighborhood.isAcceptableOrUnknown(
          data['neighborhood']!,
          _neighborhoodMeta,
        ),
      );
    }
    if (data.containsKey('photo_uris')) {
      context.handle(
        _photoUrisMeta,
        photoUris.isAcceptableOrUnknown(data['photo_uris']!, _photoUrisMeta),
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
    if (data.containsKey('rent_monthly')) {
      context.handle(
        _rentMonthlyMeta,
        rentMonthly.isAcceptableOrUnknown(
          data['rent_monthly']!,
          _rentMonthlyMeta,
        ),
      );
    }
    if (data.containsKey('deposit')) {
      context.handle(
        _depositMeta,
        deposit.isAcceptableOrUnknown(data['deposit']!, _depositMeta),
      );
    }
    if (data.containsKey('maintenance')) {
      context.handle(
        _maintenanceMeta,
        maintenance.isAcceptableOrUnknown(
          data['maintenance']!,
          _maintenanceMeta,
        ),
      );
    }
    if (data.containsKey('miscellaneous')) {
      context.handle(
        _miscellaneousMeta,
        miscellaneous.isAcceptableOrUnknown(
          data['miscellaneous']!,
          _miscellaneousMeta,
        ),
      );
    }
    if (data.containsKey('has_parking')) {
      context.handle(
        _hasParkingMeta,
        hasParking.isAcceptableOrUnknown(data['has_parking']!, _hasParkingMeta),
      );
    }
    if (data.containsKey('has_power_backup')) {
      context.handle(
        _hasPowerBackupMeta,
        hasPowerBackup.isAcceptableOrUnknown(
          data['has_power_backup']!,
          _hasPowerBackupMeta,
        ),
      );
    }
    if (data.containsKey('has_cctv')) {
      context.handle(
        _hasCctvMeta,
        hasCctv.isAcceptableOrUnknown(data['has_cctv']!, _hasCctvMeta),
      );
    }
    if (data.containsKey('is_pet_friendly')) {
      context.handle(
        _isPetFriendlyMeta,
        isPetFriendly.isAcceptableOrUnknown(
          data['is_pet_friendly']!,
          _isPetFriendlyMeta,
        ),
      );
    }
    if (data.containsKey('facing')) {
      context.handle(
        _facingMeta,
        facing.isAcceptableOrUnknown(data['facing']!, _facingMeta),
      );
    }
    if (data.containsKey('furnishing')) {
      context.handle(
        _furnishingMeta,
        furnishing.isAcceptableOrUnknown(data['furnishing']!, _furnishingMeta),
      );
    }
    if (data.containsKey('balconies')) {
      context.handle(
        _balconiesMeta,
        balconies.isAcceptableOrUnknown(data['balconies']!, _balconiesMeta),
      );
    }
    if (data.containsKey('floor_number')) {
      context.handle(
        _floorNumberMeta,
        floorNumber.isAcceptableOrUnknown(
          data['floor_number']!,
          _floorNumberMeta,
        ),
      );
    }
    if (data.containsKey('address_resolved')) {
      context.handle(
        _addressResolvedMeta,
        addressResolved.isAcceptableOrUnknown(
          data['address_resolved']!,
          _addressResolvedMeta,
        ),
      );
    }
    if (data.containsKey('phone_extracted')) {
      context.handle(
        _phoneExtractedMeta,
        phoneExtracted.isAcceptableOrUnknown(
          data['phone_extracted']!,
          _phoneExtractedMeta,
        ),
      );
    }
    if (data.containsKey('rent_extracted')) {
      context.handle(
        _rentExtractedMeta,
        rentExtracted.isAcceptableOrUnknown(
          data['rent_extracted']!,
          _rentExtractedMeta,
        ),
      );
    }
    if (data.containsKey('captured_at')) {
      context.handle(
        _capturedAtMeta,
        capturedAt.isAcceptableOrUnknown(data['captured_at']!, _capturedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_capturedAtMeta);
    }
    if (data.containsKey('last_contacted_at')) {
      context.handle(
        _lastContactedAtMeta,
        lastContactedAt.isAcceptableOrUnknown(
          data['last_contacted_at']!,
          _lastContactedAtMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('distance_km')) {
      context.handle(
        _distanceKmMeta,
        distanceKm.isAcceptableOrUnknown(data['distance_km']!, _distanceKmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropertyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      brokerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}broker_id'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      resolvedAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resolved_address'],
      ),
      neighborhood: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}neighborhood'],
      ),
      type: $PropertiesTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}type'],
        )!,
      ),
      source: $PropertiesTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}source'],
        )!,
      ),
      photoUris: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_uris'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      ),
      ownerPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_phone'],
      ),
      rentMonthly: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rent_monthly'],
      ),
      deposit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deposit'],
      ),
      maintenance: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}maintenance'],
      ),
      miscellaneous: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}miscellaneous'],
      ),
      hasParking: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_parking'],
      ),
      hasPowerBackup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_power_backup'],
      ),
      hasCctv: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_cctv'],
      ),
      isPetFriendly: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_pet_friendly'],
      ),
      facing: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}facing'],
      ),
      furnishing: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}furnishing'],
      ),
      balconies: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}balconies'],
      ),
      status: $PropertiesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}status'],
        )!,
      ),
      floorNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}floor_number'],
      ),
      addressResolved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}address_resolved'],
      )!,
      phoneExtracted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}phone_extracted'],
      )!,
      rentExtracted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}rent_extracted'],
      )!,
      capturedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}captured_at'],
      )!,
      lastContactedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_contacted_at'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      distanceKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_km'],
      ),
    );
  }

  @override
  $PropertiesTable createAlias(String alias) {
    return $PropertiesTable(attachedDatabase, alias);
  }

  static TypeConverter<PropertyType, int> $convertertype =
      const PropertyTypeConverter();
  static TypeConverter<PropertySource, int> $convertersource =
      const PropertySourceConverter();
  static TypeConverter<KanbanStatus, int> $converterstatus =
      const KanbanStatusConverter();
}

class PropertyRow extends DataClass implements Insertable<PropertyRow> {
  final String id;
  final String? brokerId;
  final double latitude;
  final double longitude;
  final String? resolvedAddress;
  final String? neighborhood;
  final PropertyType type;
  final PropertySource source;
  final String photoUris;
  final String? ownerName;
  final String? ownerPhone;
  final int? rentMonthly;
  final int? deposit;
  final int? maintenance;
  final int? miscellaneous;
  final bool? hasParking;
  final bool? hasPowerBackup;
  final bool? hasCctv;
  final bool? isPetFriendly;
  final String? facing;
  final String? furnishing;
  final int? balconies;
  final KanbanStatus status;
  final int? floorNumber;
  final bool addressResolved;
  final bool phoneExtracted;
  final bool rentExtracted;
  final DateTime capturedAt;
  final DateTime? lastContactedAt;
  final String? notes;
  final double? distanceKm;
  const PropertyRow({
    required this.id,
    this.brokerId,
    required this.latitude,
    required this.longitude,
    this.resolvedAddress,
    this.neighborhood,
    required this.type,
    required this.source,
    required this.photoUris,
    this.ownerName,
    this.ownerPhone,
    this.rentMonthly,
    this.deposit,
    this.maintenance,
    this.miscellaneous,
    this.hasParking,
    this.hasPowerBackup,
    this.hasCctv,
    this.isPetFriendly,
    this.facing,
    this.furnishing,
    this.balconies,
    required this.status,
    this.floorNumber,
    required this.addressResolved,
    required this.phoneExtracted,
    required this.rentExtracted,
    required this.capturedAt,
    this.lastContactedAt,
    this.notes,
    this.distanceKm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || brokerId != null) {
      map['broker_id'] = Variable<String>(brokerId);
    }
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    if (!nullToAbsent || resolvedAddress != null) {
      map['resolved_address'] = Variable<String>(resolvedAddress);
    }
    if (!nullToAbsent || neighborhood != null) {
      map['neighborhood'] = Variable<String>(neighborhood);
    }
    {
      map['type'] = Variable<int>($PropertiesTable.$convertertype.toSql(type));
    }
    {
      map['source'] = Variable<int>(
        $PropertiesTable.$convertersource.toSql(source),
      );
    }
    map['photo_uris'] = Variable<String>(photoUris);
    if (!nullToAbsent || ownerName != null) {
      map['owner_name'] = Variable<String>(ownerName);
    }
    if (!nullToAbsent || ownerPhone != null) {
      map['owner_phone'] = Variable<String>(ownerPhone);
    }
    if (!nullToAbsent || rentMonthly != null) {
      map['rent_monthly'] = Variable<int>(rentMonthly);
    }
    if (!nullToAbsent || deposit != null) {
      map['deposit'] = Variable<int>(deposit);
    }
    if (!nullToAbsent || maintenance != null) {
      map['maintenance'] = Variable<int>(maintenance);
    }
    if (!nullToAbsent || miscellaneous != null) {
      map['miscellaneous'] = Variable<int>(miscellaneous);
    }
    if (!nullToAbsent || hasParking != null) {
      map['has_parking'] = Variable<bool>(hasParking);
    }
    if (!nullToAbsent || hasPowerBackup != null) {
      map['has_power_backup'] = Variable<bool>(hasPowerBackup);
    }
    if (!nullToAbsent || hasCctv != null) {
      map['has_cctv'] = Variable<bool>(hasCctv);
    }
    if (!nullToAbsent || isPetFriendly != null) {
      map['is_pet_friendly'] = Variable<bool>(isPetFriendly);
    }
    if (!nullToAbsent || facing != null) {
      map['facing'] = Variable<String>(facing);
    }
    if (!nullToAbsent || furnishing != null) {
      map['furnishing'] = Variable<String>(furnishing);
    }
    if (!nullToAbsent || balconies != null) {
      map['balconies'] = Variable<int>(balconies);
    }
    {
      map['status'] = Variable<int>(
        $PropertiesTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || floorNumber != null) {
      map['floor_number'] = Variable<int>(floorNumber);
    }
    map['address_resolved'] = Variable<bool>(addressResolved);
    map['phone_extracted'] = Variable<bool>(phoneExtracted);
    map['rent_extracted'] = Variable<bool>(rentExtracted);
    map['captured_at'] = Variable<DateTime>(capturedAt);
    if (!nullToAbsent || lastContactedAt != null) {
      map['last_contacted_at'] = Variable<DateTime>(lastContactedAt);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || distanceKm != null) {
      map['distance_km'] = Variable<double>(distanceKm);
    }
    return map;
  }

  PropertiesCompanion toCompanion(bool nullToAbsent) {
    return PropertiesCompanion(
      id: Value(id),
      brokerId: brokerId == null && nullToAbsent
          ? const Value.absent()
          : Value(brokerId),
      latitude: Value(latitude),
      longitude: Value(longitude),
      resolvedAddress: resolvedAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedAddress),
      neighborhood: neighborhood == null && nullToAbsent
          ? const Value.absent()
          : Value(neighborhood),
      type: Value(type),
      source: Value(source),
      photoUris: Value(photoUris),
      ownerName: ownerName == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerName),
      ownerPhone: ownerPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerPhone),
      rentMonthly: rentMonthly == null && nullToAbsent
          ? const Value.absent()
          : Value(rentMonthly),
      deposit: deposit == null && nullToAbsent
          ? const Value.absent()
          : Value(deposit),
      maintenance: maintenance == null && nullToAbsent
          ? const Value.absent()
          : Value(maintenance),
      miscellaneous: miscellaneous == null && nullToAbsent
          ? const Value.absent()
          : Value(miscellaneous),
      hasParking: hasParking == null && nullToAbsent
          ? const Value.absent()
          : Value(hasParking),
      hasPowerBackup: hasPowerBackup == null && nullToAbsent
          ? const Value.absent()
          : Value(hasPowerBackup),
      hasCctv: hasCctv == null && nullToAbsent
          ? const Value.absent()
          : Value(hasCctv),
      isPetFriendly: isPetFriendly == null && nullToAbsent
          ? const Value.absent()
          : Value(isPetFriendly),
      facing: facing == null && nullToAbsent
          ? const Value.absent()
          : Value(facing),
      furnishing: furnishing == null && nullToAbsent
          ? const Value.absent()
          : Value(furnishing),
      balconies: balconies == null && nullToAbsent
          ? const Value.absent()
          : Value(balconies),
      status: Value(status),
      floorNumber: floorNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(floorNumber),
      addressResolved: Value(addressResolved),
      phoneExtracted: Value(phoneExtracted),
      rentExtracted: Value(rentExtracted),
      capturedAt: Value(capturedAt),
      lastContactedAt: lastContactedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastContactedAt),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      distanceKm: distanceKm == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceKm),
    );
  }

  factory PropertyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyRow(
      id: serializer.fromJson<String>(json['id']),
      brokerId: serializer.fromJson<String?>(json['brokerId']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      resolvedAddress: serializer.fromJson<String?>(json['resolvedAddress']),
      neighborhood: serializer.fromJson<String?>(json['neighborhood']),
      type: serializer.fromJson<PropertyType>(json['type']),
      source: serializer.fromJson<PropertySource>(json['source']),
      photoUris: serializer.fromJson<String>(json['photoUris']),
      ownerName: serializer.fromJson<String?>(json['ownerName']),
      ownerPhone: serializer.fromJson<String?>(json['ownerPhone']),
      rentMonthly: serializer.fromJson<int?>(json['rentMonthly']),
      deposit: serializer.fromJson<int?>(json['deposit']),
      maintenance: serializer.fromJson<int?>(json['maintenance']),
      miscellaneous: serializer.fromJson<int?>(json['miscellaneous']),
      hasParking: serializer.fromJson<bool?>(json['hasParking']),
      hasPowerBackup: serializer.fromJson<bool?>(json['hasPowerBackup']),
      hasCctv: serializer.fromJson<bool?>(json['hasCctv']),
      isPetFriendly: serializer.fromJson<bool?>(json['isPetFriendly']),
      facing: serializer.fromJson<String?>(json['facing']),
      furnishing: serializer.fromJson<String?>(json['furnishing']),
      balconies: serializer.fromJson<int?>(json['balconies']),
      status: serializer.fromJson<KanbanStatus>(json['status']),
      floorNumber: serializer.fromJson<int?>(json['floorNumber']),
      addressResolved: serializer.fromJson<bool>(json['addressResolved']),
      phoneExtracted: serializer.fromJson<bool>(json['phoneExtracted']),
      rentExtracted: serializer.fromJson<bool>(json['rentExtracted']),
      capturedAt: serializer.fromJson<DateTime>(json['capturedAt']),
      lastContactedAt: serializer.fromJson<DateTime?>(json['lastContactedAt']),
      notes: serializer.fromJson<String?>(json['notes']),
      distanceKm: serializer.fromJson<double?>(json['distanceKm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'brokerId': serializer.toJson<String?>(brokerId),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'resolvedAddress': serializer.toJson<String?>(resolvedAddress),
      'neighborhood': serializer.toJson<String?>(neighborhood),
      'type': serializer.toJson<PropertyType>(type),
      'source': serializer.toJson<PropertySource>(source),
      'photoUris': serializer.toJson<String>(photoUris),
      'ownerName': serializer.toJson<String?>(ownerName),
      'ownerPhone': serializer.toJson<String?>(ownerPhone),
      'rentMonthly': serializer.toJson<int?>(rentMonthly),
      'deposit': serializer.toJson<int?>(deposit),
      'maintenance': serializer.toJson<int?>(maintenance),
      'miscellaneous': serializer.toJson<int?>(miscellaneous),
      'hasParking': serializer.toJson<bool?>(hasParking),
      'hasPowerBackup': serializer.toJson<bool?>(hasPowerBackup),
      'hasCctv': serializer.toJson<bool?>(hasCctv),
      'isPetFriendly': serializer.toJson<bool?>(isPetFriendly),
      'facing': serializer.toJson<String?>(facing),
      'furnishing': serializer.toJson<String?>(furnishing),
      'balconies': serializer.toJson<int?>(balconies),
      'status': serializer.toJson<KanbanStatus>(status),
      'floorNumber': serializer.toJson<int?>(floorNumber),
      'addressResolved': serializer.toJson<bool>(addressResolved),
      'phoneExtracted': serializer.toJson<bool>(phoneExtracted),
      'rentExtracted': serializer.toJson<bool>(rentExtracted),
      'capturedAt': serializer.toJson<DateTime>(capturedAt),
      'lastContactedAt': serializer.toJson<DateTime?>(lastContactedAt),
      'notes': serializer.toJson<String?>(notes),
      'distanceKm': serializer.toJson<double?>(distanceKm),
    };
  }

  PropertyRow copyWith({
    String? id,
    Value<String?> brokerId = const Value.absent(),
    double? latitude,
    double? longitude,
    Value<String?> resolvedAddress = const Value.absent(),
    Value<String?> neighborhood = const Value.absent(),
    PropertyType? type,
    PropertySource? source,
    String? photoUris,
    Value<String?> ownerName = const Value.absent(),
    Value<String?> ownerPhone = const Value.absent(),
    Value<int?> rentMonthly = const Value.absent(),
    Value<int?> deposit = const Value.absent(),
    Value<int?> maintenance = const Value.absent(),
    Value<int?> miscellaneous = const Value.absent(),
    Value<bool?> hasParking = const Value.absent(),
    Value<bool?> hasPowerBackup = const Value.absent(),
    Value<bool?> hasCctv = const Value.absent(),
    Value<bool?> isPetFriendly = const Value.absent(),
    Value<String?> facing = const Value.absent(),
    Value<String?> furnishing = const Value.absent(),
    Value<int?> balconies = const Value.absent(),
    KanbanStatus? status,
    Value<int?> floorNumber = const Value.absent(),
    bool? addressResolved,
    bool? phoneExtracted,
    bool? rentExtracted,
    DateTime? capturedAt,
    Value<DateTime?> lastContactedAt = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<double?> distanceKm = const Value.absent(),
  }) => PropertyRow(
    id: id ?? this.id,
    brokerId: brokerId.present ? brokerId.value : this.brokerId,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    resolvedAddress: resolvedAddress.present
        ? resolvedAddress.value
        : this.resolvedAddress,
    neighborhood: neighborhood.present ? neighborhood.value : this.neighborhood,
    type: type ?? this.type,
    source: source ?? this.source,
    photoUris: photoUris ?? this.photoUris,
    ownerName: ownerName.present ? ownerName.value : this.ownerName,
    ownerPhone: ownerPhone.present ? ownerPhone.value : this.ownerPhone,
    rentMonthly: rentMonthly.present ? rentMonthly.value : this.rentMonthly,
    deposit: deposit.present ? deposit.value : this.deposit,
    maintenance: maintenance.present ? maintenance.value : this.maintenance,
    miscellaneous: miscellaneous.present
        ? miscellaneous.value
        : this.miscellaneous,
    hasParking: hasParking.present ? hasParking.value : this.hasParking,
    hasPowerBackup: hasPowerBackup.present
        ? hasPowerBackup.value
        : this.hasPowerBackup,
    hasCctv: hasCctv.present ? hasCctv.value : this.hasCctv,
    isPetFriendly: isPetFriendly.present
        ? isPetFriendly.value
        : this.isPetFriendly,
    facing: facing.present ? facing.value : this.facing,
    furnishing: furnishing.present ? furnishing.value : this.furnishing,
    balconies: balconies.present ? balconies.value : this.balconies,
    status: status ?? this.status,
    floorNumber: floorNumber.present ? floorNumber.value : this.floorNumber,
    addressResolved: addressResolved ?? this.addressResolved,
    phoneExtracted: phoneExtracted ?? this.phoneExtracted,
    rentExtracted: rentExtracted ?? this.rentExtracted,
    capturedAt: capturedAt ?? this.capturedAt,
    lastContactedAt: lastContactedAt.present
        ? lastContactedAt.value
        : this.lastContactedAt,
    notes: notes.present ? notes.value : this.notes,
    distanceKm: distanceKm.present ? distanceKm.value : this.distanceKm,
  );
  PropertyRow copyWithCompanion(PropertiesCompanion data) {
    return PropertyRow(
      id: data.id.present ? data.id.value : this.id,
      brokerId: data.brokerId.present ? data.brokerId.value : this.brokerId,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      resolvedAddress: data.resolvedAddress.present
          ? data.resolvedAddress.value
          : this.resolvedAddress,
      neighborhood: data.neighborhood.present
          ? data.neighborhood.value
          : this.neighborhood,
      type: data.type.present ? data.type.value : this.type,
      source: data.source.present ? data.source.value : this.source,
      photoUris: data.photoUris.present ? data.photoUris.value : this.photoUris,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      ownerPhone: data.ownerPhone.present
          ? data.ownerPhone.value
          : this.ownerPhone,
      rentMonthly: data.rentMonthly.present
          ? data.rentMonthly.value
          : this.rentMonthly,
      deposit: data.deposit.present ? data.deposit.value : this.deposit,
      maintenance: data.maintenance.present
          ? data.maintenance.value
          : this.maintenance,
      miscellaneous: data.miscellaneous.present
          ? data.miscellaneous.value
          : this.miscellaneous,
      hasParking: data.hasParking.present
          ? data.hasParking.value
          : this.hasParking,
      hasPowerBackup: data.hasPowerBackup.present
          ? data.hasPowerBackup.value
          : this.hasPowerBackup,
      hasCctv: data.hasCctv.present ? data.hasCctv.value : this.hasCctv,
      isPetFriendly: data.isPetFriendly.present
          ? data.isPetFriendly.value
          : this.isPetFriendly,
      facing: data.facing.present ? data.facing.value : this.facing,
      furnishing: data.furnishing.present
          ? data.furnishing.value
          : this.furnishing,
      balconies: data.balconies.present ? data.balconies.value : this.balconies,
      status: data.status.present ? data.status.value : this.status,
      floorNumber: data.floorNumber.present
          ? data.floorNumber.value
          : this.floorNumber,
      addressResolved: data.addressResolved.present
          ? data.addressResolved.value
          : this.addressResolved,
      phoneExtracted: data.phoneExtracted.present
          ? data.phoneExtracted.value
          : this.phoneExtracted,
      rentExtracted: data.rentExtracted.present
          ? data.rentExtracted.value
          : this.rentExtracted,
      capturedAt: data.capturedAt.present
          ? data.capturedAt.value
          : this.capturedAt,
      lastContactedAt: data.lastContactedAt.present
          ? data.lastContactedAt.value
          : this.lastContactedAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      distanceKm: data.distanceKm.present
          ? data.distanceKm.value
          : this.distanceKm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyRow(')
          ..write('id: $id, ')
          ..write('brokerId: $brokerId, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('resolvedAddress: $resolvedAddress, ')
          ..write('neighborhood: $neighborhood, ')
          ..write('type: $type, ')
          ..write('source: $source, ')
          ..write('photoUris: $photoUris, ')
          ..write('ownerName: $ownerName, ')
          ..write('ownerPhone: $ownerPhone, ')
          ..write('rentMonthly: $rentMonthly, ')
          ..write('deposit: $deposit, ')
          ..write('maintenance: $maintenance, ')
          ..write('miscellaneous: $miscellaneous, ')
          ..write('hasParking: $hasParking, ')
          ..write('hasPowerBackup: $hasPowerBackup, ')
          ..write('hasCctv: $hasCctv, ')
          ..write('isPetFriendly: $isPetFriendly, ')
          ..write('facing: $facing, ')
          ..write('furnishing: $furnishing, ')
          ..write('balconies: $balconies, ')
          ..write('status: $status, ')
          ..write('floorNumber: $floorNumber, ')
          ..write('addressResolved: $addressResolved, ')
          ..write('phoneExtracted: $phoneExtracted, ')
          ..write('rentExtracted: $rentExtracted, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('lastContactedAt: $lastContactedAt, ')
          ..write('notes: $notes, ')
          ..write('distanceKm: $distanceKm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    brokerId,
    latitude,
    longitude,
    resolvedAddress,
    neighborhood,
    type,
    source,
    photoUris,
    ownerName,
    ownerPhone,
    rentMonthly,
    deposit,
    maintenance,
    miscellaneous,
    hasParking,
    hasPowerBackup,
    hasCctv,
    isPetFriendly,
    facing,
    furnishing,
    balconies,
    status,
    floorNumber,
    addressResolved,
    phoneExtracted,
    rentExtracted,
    capturedAt,
    lastContactedAt,
    notes,
    distanceKm,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyRow &&
          other.id == this.id &&
          other.brokerId == this.brokerId &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.resolvedAddress == this.resolvedAddress &&
          other.neighborhood == this.neighborhood &&
          other.type == this.type &&
          other.source == this.source &&
          other.photoUris == this.photoUris &&
          other.ownerName == this.ownerName &&
          other.ownerPhone == this.ownerPhone &&
          other.rentMonthly == this.rentMonthly &&
          other.deposit == this.deposit &&
          other.maintenance == this.maintenance &&
          other.miscellaneous == this.miscellaneous &&
          other.hasParking == this.hasParking &&
          other.hasPowerBackup == this.hasPowerBackup &&
          other.hasCctv == this.hasCctv &&
          other.isPetFriendly == this.isPetFriendly &&
          other.facing == this.facing &&
          other.furnishing == this.furnishing &&
          other.balconies == this.balconies &&
          other.status == this.status &&
          other.floorNumber == this.floorNumber &&
          other.addressResolved == this.addressResolved &&
          other.phoneExtracted == this.phoneExtracted &&
          other.rentExtracted == this.rentExtracted &&
          other.capturedAt == this.capturedAt &&
          other.lastContactedAt == this.lastContactedAt &&
          other.notes == this.notes &&
          other.distanceKm == this.distanceKm);
}

class PropertiesCompanion extends UpdateCompanion<PropertyRow> {
  final Value<String> id;
  final Value<String?> brokerId;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<String?> resolvedAddress;
  final Value<String?> neighborhood;
  final Value<PropertyType> type;
  final Value<PropertySource> source;
  final Value<String> photoUris;
  final Value<String?> ownerName;
  final Value<String?> ownerPhone;
  final Value<int?> rentMonthly;
  final Value<int?> deposit;
  final Value<int?> maintenance;
  final Value<int?> miscellaneous;
  final Value<bool?> hasParking;
  final Value<bool?> hasPowerBackup;
  final Value<bool?> hasCctv;
  final Value<bool?> isPetFriendly;
  final Value<String?> facing;
  final Value<String?> furnishing;
  final Value<int?> balconies;
  final Value<KanbanStatus> status;
  final Value<int?> floorNumber;
  final Value<bool> addressResolved;
  final Value<bool> phoneExtracted;
  final Value<bool> rentExtracted;
  final Value<DateTime> capturedAt;
  final Value<DateTime?> lastContactedAt;
  final Value<String?> notes;
  final Value<double?> distanceKm;
  final Value<int> rowid;
  const PropertiesCompanion({
    this.id = const Value.absent(),
    this.brokerId = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.resolvedAddress = const Value.absent(),
    this.neighborhood = const Value.absent(),
    this.type = const Value.absent(),
    this.source = const Value.absent(),
    this.photoUris = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.ownerPhone = const Value.absent(),
    this.rentMonthly = const Value.absent(),
    this.deposit = const Value.absent(),
    this.maintenance = const Value.absent(),
    this.miscellaneous = const Value.absent(),
    this.hasParking = const Value.absent(),
    this.hasPowerBackup = const Value.absent(),
    this.hasCctv = const Value.absent(),
    this.isPetFriendly = const Value.absent(),
    this.facing = const Value.absent(),
    this.furnishing = const Value.absent(),
    this.balconies = const Value.absent(),
    this.status = const Value.absent(),
    this.floorNumber = const Value.absent(),
    this.addressResolved = const Value.absent(),
    this.phoneExtracted = const Value.absent(),
    this.rentExtracted = const Value.absent(),
    this.capturedAt = const Value.absent(),
    this.lastContactedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertiesCompanion.insert({
    required String id,
    this.brokerId = const Value.absent(),
    required double latitude,
    required double longitude,
    this.resolvedAddress = const Value.absent(),
    this.neighborhood = const Value.absent(),
    required PropertyType type,
    required PropertySource source,
    this.photoUris = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.ownerPhone = const Value.absent(),
    this.rentMonthly = const Value.absent(),
    this.deposit = const Value.absent(),
    this.maintenance = const Value.absent(),
    this.miscellaneous = const Value.absent(),
    this.hasParking = const Value.absent(),
    this.hasPowerBackup = const Value.absent(),
    this.hasCctv = const Value.absent(),
    this.isPetFriendly = const Value.absent(),
    this.facing = const Value.absent(),
    this.furnishing = const Value.absent(),
    this.balconies = const Value.absent(),
    required KanbanStatus status,
    this.floorNumber = const Value.absent(),
    this.addressResolved = const Value.absent(),
    this.phoneExtracted = const Value.absent(),
    this.rentExtracted = const Value.absent(),
    required DateTime capturedAt,
    this.lastContactedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       latitude = Value(latitude),
       longitude = Value(longitude),
       type = Value(type),
       source = Value(source),
       status = Value(status),
       capturedAt = Value(capturedAt);
  static Insertable<PropertyRow> custom({
    Expression<String>? id,
    Expression<String>? brokerId,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? resolvedAddress,
    Expression<String>? neighborhood,
    Expression<int>? type,
    Expression<int>? source,
    Expression<String>? photoUris,
    Expression<String>? ownerName,
    Expression<String>? ownerPhone,
    Expression<int>? rentMonthly,
    Expression<int>? deposit,
    Expression<int>? maintenance,
    Expression<int>? miscellaneous,
    Expression<bool>? hasParking,
    Expression<bool>? hasPowerBackup,
    Expression<bool>? hasCctv,
    Expression<bool>? isPetFriendly,
    Expression<String>? facing,
    Expression<String>? furnishing,
    Expression<int>? balconies,
    Expression<int>? status,
    Expression<int>? floorNumber,
    Expression<bool>? addressResolved,
    Expression<bool>? phoneExtracted,
    Expression<bool>? rentExtracted,
    Expression<DateTime>? capturedAt,
    Expression<DateTime>? lastContactedAt,
    Expression<String>? notes,
    Expression<double>? distanceKm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brokerId != null) 'broker_id': brokerId,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (resolvedAddress != null) 'resolved_address': resolvedAddress,
      if (neighborhood != null) 'neighborhood': neighborhood,
      if (type != null) 'type': type,
      if (source != null) 'source': source,
      if (photoUris != null) 'photo_uris': photoUris,
      if (ownerName != null) 'owner_name': ownerName,
      if (ownerPhone != null) 'owner_phone': ownerPhone,
      if (rentMonthly != null) 'rent_monthly': rentMonthly,
      if (deposit != null) 'deposit': deposit,
      if (maintenance != null) 'maintenance': maintenance,
      if (miscellaneous != null) 'miscellaneous': miscellaneous,
      if (hasParking != null) 'has_parking': hasParking,
      if (hasPowerBackup != null) 'has_power_backup': hasPowerBackup,
      if (hasCctv != null) 'has_cctv': hasCctv,
      if (isPetFriendly != null) 'is_pet_friendly': isPetFriendly,
      if (facing != null) 'facing': facing,
      if (furnishing != null) 'furnishing': furnishing,
      if (balconies != null) 'balconies': balconies,
      if (status != null) 'status': status,
      if (floorNumber != null) 'floor_number': floorNumber,
      if (addressResolved != null) 'address_resolved': addressResolved,
      if (phoneExtracted != null) 'phone_extracted': phoneExtracted,
      if (rentExtracted != null) 'rent_extracted': rentExtracted,
      if (capturedAt != null) 'captured_at': capturedAt,
      if (lastContactedAt != null) 'last_contacted_at': lastContactedAt,
      if (notes != null) 'notes': notes,
      if (distanceKm != null) 'distance_km': distanceKm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertiesCompanion copyWith({
    Value<String>? id,
    Value<String?>? brokerId,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<String?>? resolvedAddress,
    Value<String?>? neighborhood,
    Value<PropertyType>? type,
    Value<PropertySource>? source,
    Value<String>? photoUris,
    Value<String?>? ownerName,
    Value<String?>? ownerPhone,
    Value<int?>? rentMonthly,
    Value<int?>? deposit,
    Value<int?>? maintenance,
    Value<int?>? miscellaneous,
    Value<bool?>? hasParking,
    Value<bool?>? hasPowerBackup,
    Value<bool?>? hasCctv,
    Value<bool?>? isPetFriendly,
    Value<String?>? facing,
    Value<String?>? furnishing,
    Value<int?>? balconies,
    Value<KanbanStatus>? status,
    Value<int?>? floorNumber,
    Value<bool>? addressResolved,
    Value<bool>? phoneExtracted,
    Value<bool>? rentExtracted,
    Value<DateTime>? capturedAt,
    Value<DateTime?>? lastContactedAt,
    Value<String?>? notes,
    Value<double?>? distanceKm,
    Value<int>? rowid,
  }) {
    return PropertiesCompanion(
      id: id ?? this.id,
      brokerId: brokerId ?? this.brokerId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      resolvedAddress: resolvedAddress ?? this.resolvedAddress,
      neighborhood: neighborhood ?? this.neighborhood,
      type: type ?? this.type,
      source: source ?? this.source,
      photoUris: photoUris ?? this.photoUris,
      ownerName: ownerName ?? this.ownerName,
      ownerPhone: ownerPhone ?? this.ownerPhone,
      rentMonthly: rentMonthly ?? this.rentMonthly,
      deposit: deposit ?? this.deposit,
      maintenance: maintenance ?? this.maintenance,
      miscellaneous: miscellaneous ?? this.miscellaneous,
      hasParking: hasParking ?? this.hasParking,
      hasPowerBackup: hasPowerBackup ?? this.hasPowerBackup,
      hasCctv: hasCctv ?? this.hasCctv,
      isPetFriendly: isPetFriendly ?? this.isPetFriendly,
      facing: facing ?? this.facing,
      furnishing: furnishing ?? this.furnishing,
      balconies: balconies ?? this.balconies,
      status: status ?? this.status,
      floorNumber: floorNumber ?? this.floorNumber,
      addressResolved: addressResolved ?? this.addressResolved,
      phoneExtracted: phoneExtracted ?? this.phoneExtracted,
      rentExtracted: rentExtracted ?? this.rentExtracted,
      capturedAt: capturedAt ?? this.capturedAt,
      lastContactedAt: lastContactedAt ?? this.lastContactedAt,
      notes: notes ?? this.notes,
      distanceKm: distanceKm ?? this.distanceKm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (brokerId.present) {
      map['broker_id'] = Variable<String>(brokerId.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (resolvedAddress.present) {
      map['resolved_address'] = Variable<String>(resolvedAddress.value);
    }
    if (neighborhood.present) {
      map['neighborhood'] = Variable<String>(neighborhood.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(
        $PropertiesTable.$convertertype.toSql(type.value),
      );
    }
    if (source.present) {
      map['source'] = Variable<int>(
        $PropertiesTable.$convertersource.toSql(source.value),
      );
    }
    if (photoUris.present) {
      map['photo_uris'] = Variable<String>(photoUris.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (ownerPhone.present) {
      map['owner_phone'] = Variable<String>(ownerPhone.value);
    }
    if (rentMonthly.present) {
      map['rent_monthly'] = Variable<int>(rentMonthly.value);
    }
    if (deposit.present) {
      map['deposit'] = Variable<int>(deposit.value);
    }
    if (maintenance.present) {
      map['maintenance'] = Variable<int>(maintenance.value);
    }
    if (miscellaneous.present) {
      map['miscellaneous'] = Variable<int>(miscellaneous.value);
    }
    if (hasParking.present) {
      map['has_parking'] = Variable<bool>(hasParking.value);
    }
    if (hasPowerBackup.present) {
      map['has_power_backup'] = Variable<bool>(hasPowerBackup.value);
    }
    if (hasCctv.present) {
      map['has_cctv'] = Variable<bool>(hasCctv.value);
    }
    if (isPetFriendly.present) {
      map['is_pet_friendly'] = Variable<bool>(isPetFriendly.value);
    }
    if (facing.present) {
      map['facing'] = Variable<String>(facing.value);
    }
    if (furnishing.present) {
      map['furnishing'] = Variable<String>(furnishing.value);
    }
    if (balconies.present) {
      map['balconies'] = Variable<int>(balconies.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(
        $PropertiesTable.$converterstatus.toSql(status.value),
      );
    }
    if (floorNumber.present) {
      map['floor_number'] = Variable<int>(floorNumber.value);
    }
    if (addressResolved.present) {
      map['address_resolved'] = Variable<bool>(addressResolved.value);
    }
    if (phoneExtracted.present) {
      map['phone_extracted'] = Variable<bool>(phoneExtracted.value);
    }
    if (rentExtracted.present) {
      map['rent_extracted'] = Variable<bool>(rentExtracted.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<DateTime>(capturedAt.value);
    }
    if (lastContactedAt.present) {
      map['last_contacted_at'] = Variable<DateTime>(lastContactedAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (distanceKm.present) {
      map['distance_km'] = Variable<double>(distanceKm.value);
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
          ..write('brokerId: $brokerId, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('resolvedAddress: $resolvedAddress, ')
          ..write('neighborhood: $neighborhood, ')
          ..write('type: $type, ')
          ..write('source: $source, ')
          ..write('photoUris: $photoUris, ')
          ..write('ownerName: $ownerName, ')
          ..write('ownerPhone: $ownerPhone, ')
          ..write('rentMonthly: $rentMonthly, ')
          ..write('deposit: $deposit, ')
          ..write('maintenance: $maintenance, ')
          ..write('miscellaneous: $miscellaneous, ')
          ..write('hasParking: $hasParking, ')
          ..write('hasPowerBackup: $hasPowerBackup, ')
          ..write('hasCctv: $hasCctv, ')
          ..write('isPetFriendly: $isPetFriendly, ')
          ..write('facing: $facing, ')
          ..write('furnishing: $furnishing, ')
          ..write('balconies: $balconies, ')
          ..write('status: $status, ')
          ..write('floorNumber: $floorNumber, ')
          ..write('addressResolved: $addressResolved, ')
          ..write('phoneExtracted: $phoneExtracted, ')
          ..write('rentExtracted: $rentExtracted, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('lastContactedAt: $lastContactedAt, ')
          ..write('notes: $notes, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BrokersTable extends Brokers with TableInfo<$BrokersTable, BrokerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BrokersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<BrokerReliability, int>
  reliability = GeneratedColumn<int>(
    'reliability',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  ).withConverter<BrokerReliability>($BrokersTable.$converterreliability);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    phone,
    reliability,
    notes,
    addedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'brokers';
  @override
  VerificationContext validateIntegrity(
    Insertable<BrokerRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BrokerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BrokerRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      reliability: $BrokersTable.$converterreliability.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}reliability'],
        )!,
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $BrokersTable createAlias(String alias) {
    return $BrokersTable(attachedDatabase, alias);
  }

  static TypeConverter<BrokerReliability, int> $converterreliability =
      const BrokerReliabilityConverter();
}

class BrokerRow extends DataClass implements Insertable<BrokerRow> {
  final String id;
  final String? name;
  final String phone;
  final BrokerReliability reliability;
  final String? notes;
  final DateTime addedAt;
  const BrokerRow({
    required this.id,
    this.name,
    required this.phone,
    required this.reliability,
    this.notes,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    map['phone'] = Variable<String>(phone);
    {
      map['reliability'] = Variable<int>(
        $BrokersTable.$converterreliability.toSql(reliability),
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  BrokersCompanion toCompanion(bool nullToAbsent) {
    return BrokersCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      phone: Value(phone),
      reliability: Value(reliability),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      addedAt: Value(addedAt),
    );
  }

  factory BrokerRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BrokerRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      phone: serializer.fromJson<String>(json['phone']),
      reliability: serializer.fromJson<BrokerReliability>(json['reliability']),
      notes: serializer.fromJson<String?>(json['notes']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String?>(name),
      'phone': serializer.toJson<String>(phone),
      'reliability': serializer.toJson<BrokerReliability>(reliability),
      'notes': serializer.toJson<String?>(notes),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  BrokerRow copyWith({
    String? id,
    Value<String?> name = const Value.absent(),
    String? phone,
    BrokerReliability? reliability,
    Value<String?> notes = const Value.absent(),
    DateTime? addedAt,
  }) => BrokerRow(
    id: id ?? this.id,
    name: name.present ? name.value : this.name,
    phone: phone ?? this.phone,
    reliability: reliability ?? this.reliability,
    notes: notes.present ? notes.value : this.notes,
    addedAt: addedAt ?? this.addedAt,
  );
  BrokerRow copyWithCompanion(BrokersCompanion data) {
    return BrokerRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      reliability: data.reliability.present
          ? data.reliability.value
          : this.reliability,
      notes: data.notes.present ? data.notes.value : this.notes,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BrokerRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('reliability: $reliability, ')
          ..write('notes: $notes, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, phone, reliability, notes, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BrokerRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.reliability == this.reliability &&
          other.notes == this.notes &&
          other.addedAt == this.addedAt);
}

class BrokersCompanion extends UpdateCompanion<BrokerRow> {
  final Value<String> id;
  final Value<String?> name;
  final Value<String> phone;
  final Value<BrokerReliability> reliability;
  final Value<String?> notes;
  final Value<DateTime> addedAt;
  final Value<int> rowid;
  const BrokersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.reliability = const Value.absent(),
    this.notes = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BrokersCompanion.insert({
    required String id,
    this.name = const Value.absent(),
    required String phone,
    required BrokerReliability reliability,
    this.notes = const Value.absent(),
    required DateTime addedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       phone = Value(phone),
       reliability = Value(reliability),
       addedAt = Value(addedAt);
  static Insertable<BrokerRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<int>? reliability,
    Expression<String>? notes,
    Expression<DateTime>? addedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (reliability != null) 'reliability': reliability,
      if (notes != null) 'notes': notes,
      if (addedAt != null) 'added_at': addedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BrokersCompanion copyWith({
    Value<String>? id,
    Value<String?>? name,
    Value<String>? phone,
    Value<BrokerReliability>? reliability,
    Value<String?>? notes,
    Value<DateTime>? addedAt,
    Value<int>? rowid,
  }) {
    return BrokersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      reliability: reliability ?? this.reliability,
      notes: notes ?? this.notes,
      addedAt: addedAt ?? this.addedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (reliability.present) {
      map['reliability'] = Variable<int>(
        $BrokersTable.$converterreliability.toSql(reliability.value),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BrokersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('reliability: $reliability, ')
          ..write('notes: $notes, ')
          ..write('addedAt: $addedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CallLogsTable extends CallLogs
    with TableInfo<$CallLogsTable, CallLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CallLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<CallOutcome, int> outcome =
      GeneratedColumn<int>(
        'outcome',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<CallOutcome>($CallLogsTable.$converteroutcome);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _calledAtMeta = const VerificationMeta(
    'calledAt',
  );
  @override
  late final GeneratedColumn<DateTime> calledAt = GeneratedColumn<DateTime>(
    'called_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    outcome,
    note,
    calledAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'call_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<CallLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('called_at')) {
      context.handle(
        _calledAtMeta,
        calledAt.isAcceptableOrUnknown(data['called_at']!, _calledAtMeta),
      );
    } else if (isInserting) {
      context.missing(_calledAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CallLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CallLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      outcome: $CallLogsTable.$converteroutcome.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}outcome'],
        )!,
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      calledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}called_at'],
      )!,
    );
  }

  @override
  $CallLogsTable createAlias(String alias) {
    return $CallLogsTable(attachedDatabase, alias);
  }

  static TypeConverter<CallOutcome, int> $converteroutcome =
      const CallOutcomeConverter();
}

class CallLogRow extends DataClass implements Insertable<CallLogRow> {
  final String id;
  final String propertyId;
  final CallOutcome outcome;
  final String? note;
  final DateTime calledAt;
  const CallLogRow({
    required this.id,
    required this.propertyId,
    required this.outcome,
    this.note,
    required this.calledAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    {
      map['outcome'] = Variable<int>(
        $CallLogsTable.$converteroutcome.toSql(outcome),
      );
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['called_at'] = Variable<DateTime>(calledAt);
    return map;
  }

  CallLogsCompanion toCompanion(bool nullToAbsent) {
    return CallLogsCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      outcome: Value(outcome),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      calledAt: Value(calledAt),
    );
  }

  factory CallLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CallLogRow(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      outcome: serializer.fromJson<CallOutcome>(json['outcome']),
      note: serializer.fromJson<String?>(json['note']),
      calledAt: serializer.fromJson<DateTime>(json['calledAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'outcome': serializer.toJson<CallOutcome>(outcome),
      'note': serializer.toJson<String?>(note),
      'calledAt': serializer.toJson<DateTime>(calledAt),
    };
  }

  CallLogRow copyWith({
    String? id,
    String? propertyId,
    CallOutcome? outcome,
    Value<String?> note = const Value.absent(),
    DateTime? calledAt,
  }) => CallLogRow(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    outcome: outcome ?? this.outcome,
    note: note.present ? note.value : this.note,
    calledAt: calledAt ?? this.calledAt,
  );
  CallLogRow copyWithCompanion(CallLogsCompanion data) {
    return CallLogRow(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      note: data.note.present ? data.note.value : this.note,
      calledAt: data.calledAt.present ? data.calledAt.value : this.calledAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CallLogRow(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('outcome: $outcome, ')
          ..write('note: $note, ')
          ..write('calledAt: $calledAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, propertyId, outcome, note, calledAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CallLogRow &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.outcome == this.outcome &&
          other.note == this.note &&
          other.calledAt == this.calledAt);
}

class CallLogsCompanion extends UpdateCompanion<CallLogRow> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<CallOutcome> outcome;
  final Value<String?> note;
  final Value<DateTime> calledAt;
  final Value<int> rowid;
  const CallLogsCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.outcome = const Value.absent(),
    this.note = const Value.absent(),
    this.calledAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CallLogsCompanion.insert({
    required String id,
    required String propertyId,
    required CallOutcome outcome,
    this.note = const Value.absent(),
    required DateTime calledAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId),
       outcome = Value(outcome),
       calledAt = Value(calledAt);
  static Insertable<CallLogRow> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<int>? outcome,
    Expression<String>? note,
    Expression<DateTime>? calledAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (outcome != null) 'outcome': outcome,
      if (note != null) 'note': note,
      if (calledAt != null) 'called_at': calledAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CallLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<CallOutcome>? outcome,
    Value<String?>? note,
    Value<DateTime>? calledAt,
    Value<int>? rowid,
  }) {
    return CallLogsCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      outcome: outcome ?? this.outcome,
      note: note ?? this.note,
      calledAt: calledAt ?? this.calledAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<int>(
        $CallLogsTable.$converteroutcome.toSql(outcome.value),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (calledAt.present) {
      map['called_at'] = Variable<DateTime>(calledAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CallLogsCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('outcome: $outcome, ')
          ..write('note: $note, ')
          ..write('calledAt: $calledAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ComparisonsTable extends Comparisons
    with TableInfo<$ComparisonsTable, ComparisonRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComparisonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyAIdMeta = const VerificationMeta(
    'propertyAId',
  );
  @override
  late final GeneratedColumn<String> propertyAId = GeneratedColumn<String>(
    'property_a_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id)',
    ),
  );
  static const VerificationMeta _propertyBIdMeta = const VerificationMeta(
    'propertyBId',
  );
  @override
  late final GeneratedColumn<String> propertyBId = GeneratedColumn<String>(
    'property_b_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<ComparisonVerdict?, int> verdict =
      GeneratedColumn<int>(
        'verdict',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<ComparisonVerdict?>($ComparisonsTable.$converterverdict);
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyAId,
    propertyBId,
    verdict,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'comparisons';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComparisonRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_a_id')) {
      context.handle(
        _propertyAIdMeta,
        propertyAId.isAcceptableOrUnknown(
          data['property_a_id']!,
          _propertyAIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_propertyAIdMeta);
    }
    if (data.containsKey('property_b_id')) {
      context.handle(
        _propertyBIdMeta,
        propertyBId.isAcceptableOrUnknown(
          data['property_b_id']!,
          _propertyBIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_propertyBIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComparisonRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComparisonRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyAId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_a_id'],
      )!,
      propertyBId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_b_id'],
      )!,
      verdict: $ComparisonsTable.$converterverdict.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}verdict'],
        ),
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ComparisonsTable createAlias(String alias) {
    return $ComparisonsTable(attachedDatabase, alias);
  }

  static TypeConverter<ComparisonVerdict?, int?> $converterverdict =
      const NullableComparisonVerdictConverter();
}

class ComparisonRow extends DataClass implements Insertable<ComparisonRow> {
  final String id;
  final String propertyAId;
  final String propertyBId;
  final ComparisonVerdict? verdict;
  final DateTime createdAt;
  const ComparisonRow({
    required this.id,
    required this.propertyAId,
    required this.propertyBId,
    this.verdict,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_a_id'] = Variable<String>(propertyAId);
    map['property_b_id'] = Variable<String>(propertyBId);
    if (!nullToAbsent || verdict != null) {
      map['verdict'] = Variable<int>(
        $ComparisonsTable.$converterverdict.toSql(verdict),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ComparisonsCompanion toCompanion(bool nullToAbsent) {
    return ComparisonsCompanion(
      id: Value(id),
      propertyAId: Value(propertyAId),
      propertyBId: Value(propertyBId),
      verdict: verdict == null && nullToAbsent
          ? const Value.absent()
          : Value(verdict),
      createdAt: Value(createdAt),
    );
  }

  factory ComparisonRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComparisonRow(
      id: serializer.fromJson<String>(json['id']),
      propertyAId: serializer.fromJson<String>(json['propertyAId']),
      propertyBId: serializer.fromJson<String>(json['propertyBId']),
      verdict: serializer.fromJson<ComparisonVerdict?>(json['verdict']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyAId': serializer.toJson<String>(propertyAId),
      'propertyBId': serializer.toJson<String>(propertyBId),
      'verdict': serializer.toJson<ComparisonVerdict?>(verdict),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ComparisonRow copyWith({
    String? id,
    String? propertyAId,
    String? propertyBId,
    Value<ComparisonVerdict?> verdict = const Value.absent(),
    DateTime? createdAt,
  }) => ComparisonRow(
    id: id ?? this.id,
    propertyAId: propertyAId ?? this.propertyAId,
    propertyBId: propertyBId ?? this.propertyBId,
    verdict: verdict.present ? verdict.value : this.verdict,
    createdAt: createdAt ?? this.createdAt,
  );
  ComparisonRow copyWithCompanion(ComparisonsCompanion data) {
    return ComparisonRow(
      id: data.id.present ? data.id.value : this.id,
      propertyAId: data.propertyAId.present
          ? data.propertyAId.value
          : this.propertyAId,
      propertyBId: data.propertyBId.present
          ? data.propertyBId.value
          : this.propertyBId,
      verdict: data.verdict.present ? data.verdict.value : this.verdict,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComparisonRow(')
          ..write('id: $id, ')
          ..write('propertyAId: $propertyAId, ')
          ..write('propertyBId: $propertyBId, ')
          ..write('verdict: $verdict, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, propertyAId, propertyBId, verdict, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComparisonRow &&
          other.id == this.id &&
          other.propertyAId == this.propertyAId &&
          other.propertyBId == this.propertyBId &&
          other.verdict == this.verdict &&
          other.createdAt == this.createdAt);
}

class ComparisonsCompanion extends UpdateCompanion<ComparisonRow> {
  final Value<String> id;
  final Value<String> propertyAId;
  final Value<String> propertyBId;
  final Value<ComparisonVerdict?> verdict;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ComparisonsCompanion({
    this.id = const Value.absent(),
    this.propertyAId = const Value.absent(),
    this.propertyBId = const Value.absent(),
    this.verdict = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ComparisonsCompanion.insert({
    required String id,
    required String propertyAId,
    required String propertyBId,
    this.verdict = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyAId = Value(propertyAId),
       propertyBId = Value(propertyBId),
       createdAt = Value(createdAt);
  static Insertable<ComparisonRow> custom({
    Expression<String>? id,
    Expression<String>? propertyAId,
    Expression<String>? propertyBId,
    Expression<int>? verdict,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyAId != null) 'property_a_id': propertyAId,
      if (propertyBId != null) 'property_b_id': propertyBId,
      if (verdict != null) 'verdict': verdict,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ComparisonsCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyAId,
    Value<String>? propertyBId,
    Value<ComparisonVerdict?>? verdict,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ComparisonsCompanion(
      id: id ?? this.id,
      propertyAId: propertyAId ?? this.propertyAId,
      propertyBId: propertyBId ?? this.propertyBId,
      verdict: verdict ?? this.verdict,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyAId.present) {
      map['property_a_id'] = Variable<String>(propertyAId.value);
    }
    if (propertyBId.present) {
      map['property_b_id'] = Variable<String>(propertyBId.value);
    }
    if (verdict.present) {
      map['verdict'] = Variable<int>(
        $ComparisonsTable.$converterverdict.toSql(verdict.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComparisonsCompanion(')
          ..write('id: $id, ')
          ..write('propertyAId: $propertyAId, ')
          ..write('propertyBId: $propertyBId, ')
          ..write('verdict: $verdict, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ComparisonNotesTable extends ComparisonNotes
    with TableInfo<$ComparisonNotesTable, ComparisonNoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComparisonNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _comparisonIdMeta = const VerificationMeta(
    'comparisonId',
  );
  @override
  late final GeneratedColumn<String> comparisonId = GeneratedColumn<String>(
    'comparison_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES comparisons (id)',
    ),
  );
  static const VerificationMeta _noteTextMeta = const VerificationMeta(
    'noteText',
  );
  @override
  late final GeneratedColumn<String> noteText = GeneratedColumn<String>(
    'text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<NoteTarget, int> target =
      GeneratedColumn<int>(
        'target',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<NoteTarget>($ComparisonNotesTable.$convertertarget);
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    comparisonId,
    noteText,
    target,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'comparison_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComparisonNoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('comparison_id')) {
      context.handle(
        _comparisonIdMeta,
        comparisonId.isAcceptableOrUnknown(
          data['comparison_id']!,
          _comparisonIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_comparisonIdMeta);
    }
    if (data.containsKey('text')) {
      context.handle(
        _noteTextMeta,
        noteText.isAcceptableOrUnknown(data['text']!, _noteTextMeta),
      );
    } else if (isInserting) {
      context.missing(_noteTextMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComparisonNoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComparisonNoteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      comparisonId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comparison_id'],
      )!,
      noteText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      )!,
      target: $ComparisonNotesTable.$convertertarget.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}target'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ComparisonNotesTable createAlias(String alias) {
    return $ComparisonNotesTable(attachedDatabase, alias);
  }

  static TypeConverter<NoteTarget, int> $convertertarget =
      const NoteTargetConverter();
}

class ComparisonNoteRow extends DataClass
    implements Insertable<ComparisonNoteRow> {
  final String id;
  final String comparisonId;
  final String noteText;
  final NoteTarget target;
  final DateTime createdAt;
  const ComparisonNoteRow({
    required this.id,
    required this.comparisonId,
    required this.noteText,
    required this.target,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['comparison_id'] = Variable<String>(comparisonId);
    map['text'] = Variable<String>(noteText);
    {
      map['target'] = Variable<int>(
        $ComparisonNotesTable.$convertertarget.toSql(target),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ComparisonNotesCompanion toCompanion(bool nullToAbsent) {
    return ComparisonNotesCompanion(
      id: Value(id),
      comparisonId: Value(comparisonId),
      noteText: Value(noteText),
      target: Value(target),
      createdAt: Value(createdAt),
    );
  }

  factory ComparisonNoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComparisonNoteRow(
      id: serializer.fromJson<String>(json['id']),
      comparisonId: serializer.fromJson<String>(json['comparisonId']),
      noteText: serializer.fromJson<String>(json['noteText']),
      target: serializer.fromJson<NoteTarget>(json['target']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'comparisonId': serializer.toJson<String>(comparisonId),
      'noteText': serializer.toJson<String>(noteText),
      'target': serializer.toJson<NoteTarget>(target),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ComparisonNoteRow copyWith({
    String? id,
    String? comparisonId,
    String? noteText,
    NoteTarget? target,
    DateTime? createdAt,
  }) => ComparisonNoteRow(
    id: id ?? this.id,
    comparisonId: comparisonId ?? this.comparisonId,
    noteText: noteText ?? this.noteText,
    target: target ?? this.target,
    createdAt: createdAt ?? this.createdAt,
  );
  ComparisonNoteRow copyWithCompanion(ComparisonNotesCompanion data) {
    return ComparisonNoteRow(
      id: data.id.present ? data.id.value : this.id,
      comparisonId: data.comparisonId.present
          ? data.comparisonId.value
          : this.comparisonId,
      noteText: data.noteText.present ? data.noteText.value : this.noteText,
      target: data.target.present ? data.target.value : this.target,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComparisonNoteRow(')
          ..write('id: $id, ')
          ..write('comparisonId: $comparisonId, ')
          ..write('noteText: $noteText, ')
          ..write('target: $target, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, comparisonId, noteText, target, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComparisonNoteRow &&
          other.id == this.id &&
          other.comparisonId == this.comparisonId &&
          other.noteText == this.noteText &&
          other.target == this.target &&
          other.createdAt == this.createdAt);
}

class ComparisonNotesCompanion extends UpdateCompanion<ComparisonNoteRow> {
  final Value<String> id;
  final Value<String> comparisonId;
  final Value<String> noteText;
  final Value<NoteTarget> target;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ComparisonNotesCompanion({
    this.id = const Value.absent(),
    this.comparisonId = const Value.absent(),
    this.noteText = const Value.absent(),
    this.target = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ComparisonNotesCompanion.insert({
    required String id,
    required String comparisonId,
    required String noteText,
    required NoteTarget target,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       comparisonId = Value(comparisonId),
       noteText = Value(noteText),
       target = Value(target),
       createdAt = Value(createdAt);
  static Insertable<ComparisonNoteRow> custom({
    Expression<String>? id,
    Expression<String>? comparisonId,
    Expression<String>? noteText,
    Expression<int>? target,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (comparisonId != null) 'comparison_id': comparisonId,
      if (noteText != null) 'text': noteText,
      if (target != null) 'target': target,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ComparisonNotesCompanion copyWith({
    Value<String>? id,
    Value<String>? comparisonId,
    Value<String>? noteText,
    Value<NoteTarget>? target,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ComparisonNotesCompanion(
      id: id ?? this.id,
      comparisonId: comparisonId ?? this.comparisonId,
      noteText: noteText ?? this.noteText,
      target: target ?? this.target,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (comparisonId.present) {
      map['comparison_id'] = Variable<String>(comparisonId.value);
    }
    if (noteText.present) {
      map['text'] = Variable<String>(noteText.value);
    }
    if (target.present) {
      map['target'] = Variable<int>(
        $ComparisonNotesTable.$convertertarget.toSql(target.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComparisonNotesCompanion(')
          ..write('id: $id, ')
          ..write('comparisonId: $comparisonId, ')
          ..write('noteText: $noteText, ')
          ..write('target: $target, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PropertiesTable properties = $PropertiesTable(this);
  late final $BrokersTable brokers = $BrokersTable(this);
  late final $CallLogsTable callLogs = $CallLogsTable(this);
  late final $ComparisonsTable comparisons = $ComparisonsTable(this);
  late final $ComparisonNotesTable comparisonNotes = $ComparisonNotesTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    properties,
    brokers,
    callLogs,
    comparisons,
    comparisonNotes,
  ];
}

typedef $$PropertiesTableCreateCompanionBuilder =
    PropertiesCompanion Function({
      required String id,
      Value<String?> brokerId,
      required double latitude,
      required double longitude,
      Value<String?> resolvedAddress,
      Value<String?> neighborhood,
      required PropertyType type,
      required PropertySource source,
      Value<String> photoUris,
      Value<String?> ownerName,
      Value<String?> ownerPhone,
      Value<int?> rentMonthly,
      Value<int?> deposit,
      Value<int?> maintenance,
      Value<int?> miscellaneous,
      Value<bool?> hasParking,
      Value<bool?> hasPowerBackup,
      Value<bool?> hasCctv,
      Value<bool?> isPetFriendly,
      Value<String?> facing,
      Value<String?> furnishing,
      Value<int?> balconies,
      required KanbanStatus status,
      Value<int?> floorNumber,
      Value<bool> addressResolved,
      Value<bool> phoneExtracted,
      Value<bool> rentExtracted,
      required DateTime capturedAt,
      Value<DateTime?> lastContactedAt,
      Value<String?> notes,
      Value<double?> distanceKm,
      Value<int> rowid,
    });
typedef $$PropertiesTableUpdateCompanionBuilder =
    PropertiesCompanion Function({
      Value<String> id,
      Value<String?> brokerId,
      Value<double> latitude,
      Value<double> longitude,
      Value<String?> resolvedAddress,
      Value<String?> neighborhood,
      Value<PropertyType> type,
      Value<PropertySource> source,
      Value<String> photoUris,
      Value<String?> ownerName,
      Value<String?> ownerPhone,
      Value<int?> rentMonthly,
      Value<int?> deposit,
      Value<int?> maintenance,
      Value<int?> miscellaneous,
      Value<bool?> hasParking,
      Value<bool?> hasPowerBackup,
      Value<bool?> hasCctv,
      Value<bool?> isPetFriendly,
      Value<String?> facing,
      Value<String?> furnishing,
      Value<int?> balconies,
      Value<KanbanStatus> status,
      Value<int?> floorNumber,
      Value<bool> addressResolved,
      Value<bool> phoneExtracted,
      Value<bool> rentExtracted,
      Value<DateTime> capturedAt,
      Value<DateTime?> lastContactedAt,
      Value<String?> notes,
      Value<double?> distanceKm,
      Value<int> rowid,
    });

final class $$PropertiesTableReferences
    extends BaseReferences<_$AppDatabase, $PropertiesTable, PropertyRow> {
  $$PropertiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CallLogsTable, List<CallLogRow>>
  _callLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.callLogs,
    aliasName: $_aliasNameGenerator(db.properties.id, db.callLogs.propertyId),
  );

  $$CallLogsTableProcessedTableManager get callLogsRefs {
    final manager = $$CallLogsTableTableManager(
      $_db,
      $_db.callLogs,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_callLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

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

  ColumnFilters<String> get brokerId => $composableBuilder(
    column: $table.brokerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resolvedAddress => $composableBuilder(
    column: $table.resolvedAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get neighborhood => $composableBuilder(
    column: $table.neighborhood,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PropertyType, PropertyType, int> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<PropertySource, PropertySource, int>
  get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get photoUris => $composableBuilder(
    column: $table.photoUris,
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

  ColumnFilters<int> get rentMonthly => $composableBuilder(
    column: $table.rentMonthly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deposit => $composableBuilder(
    column: $table.deposit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maintenance => $composableBuilder(
    column: $table.maintenance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get miscellaneous => $composableBuilder(
    column: $table.miscellaneous,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasParking => $composableBuilder(
    column: $table.hasParking,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasPowerBackup => $composableBuilder(
    column: $table.hasPowerBackup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasCctv => $composableBuilder(
    column: $table.hasCctv,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPetFriendly => $composableBuilder(
    column: $table.isPetFriendly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facing => $composableBuilder(
    column: $table.facing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get furnishing => $composableBuilder(
    column: $table.furnishing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get balconies => $composableBuilder(
    column: $table.balconies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<KanbanStatus, KanbanStatus, int> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get floorNumber => $composableBuilder(
    column: $table.floorNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get addressResolved => $composableBuilder(
    column: $table.addressResolved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get phoneExtracted => $composableBuilder(
    column: $table.phoneExtracted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get rentExtracted => $composableBuilder(
    column: $table.rentExtracted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastContactedAt => $composableBuilder(
    column: $table.lastContactedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> callLogsRefs(
    Expression<bool> Function($$CallLogsTableFilterComposer f) f,
  ) {
    final $$CallLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.callLogs,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CallLogsTableFilterComposer(
            $db: $db,
            $table: $db.callLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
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

  ColumnOrderings<String> get brokerId => $composableBuilder(
    column: $table.brokerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resolvedAddress => $composableBuilder(
    column: $table.resolvedAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get neighborhood => $composableBuilder(
    column: $table.neighborhood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoUris => $composableBuilder(
    column: $table.photoUris,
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

  ColumnOrderings<int> get rentMonthly => $composableBuilder(
    column: $table.rentMonthly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deposit => $composableBuilder(
    column: $table.deposit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maintenance => $composableBuilder(
    column: $table.maintenance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get miscellaneous => $composableBuilder(
    column: $table.miscellaneous,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasParking => $composableBuilder(
    column: $table.hasParking,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasPowerBackup => $composableBuilder(
    column: $table.hasPowerBackup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasCctv => $composableBuilder(
    column: $table.hasCctv,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPetFriendly => $composableBuilder(
    column: $table.isPetFriendly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facing => $composableBuilder(
    column: $table.facing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get furnishing => $composableBuilder(
    column: $table.furnishing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get balconies => $composableBuilder(
    column: $table.balconies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get floorNumber => $composableBuilder(
    column: $table.floorNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get addressResolved => $composableBuilder(
    column: $table.addressResolved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get phoneExtracted => $composableBuilder(
    column: $table.phoneExtracted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get rentExtracted => $composableBuilder(
    column: $table.rentExtracted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastContactedAt => $composableBuilder(
    column: $table.lastContactedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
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

  GeneratedColumn<String> get brokerId =>
      $composableBuilder(column: $table.brokerId, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get resolvedAddress => $composableBuilder(
    column: $table.resolvedAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get neighborhood => $composableBuilder(
    column: $table.neighborhood,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<PropertyType, int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PropertySource, int> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get photoUris =>
      $composableBuilder(column: $table.photoUris, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get ownerPhone => $composableBuilder(
    column: $table.ownerPhone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rentMonthly => $composableBuilder(
    column: $table.rentMonthly,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deposit =>
      $composableBuilder(column: $table.deposit, builder: (column) => column);

  GeneratedColumn<int> get maintenance => $composableBuilder(
    column: $table.maintenance,
    builder: (column) => column,
  );

  GeneratedColumn<int> get miscellaneous => $composableBuilder(
    column: $table.miscellaneous,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasParking => $composableBuilder(
    column: $table.hasParking,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasPowerBackup => $composableBuilder(
    column: $table.hasPowerBackup,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasCctv =>
      $composableBuilder(column: $table.hasCctv, builder: (column) => column);

  GeneratedColumn<bool> get isPetFriendly => $composableBuilder(
    column: $table.isPetFriendly,
    builder: (column) => column,
  );

  GeneratedColumn<String> get facing =>
      $composableBuilder(column: $table.facing, builder: (column) => column);

  GeneratedColumn<String> get furnishing => $composableBuilder(
    column: $table.furnishing,
    builder: (column) => column,
  );

  GeneratedColumn<int> get balconies =>
      $composableBuilder(column: $table.balconies, builder: (column) => column);

  GeneratedColumnWithTypeConverter<KanbanStatus, int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get floorNumber => $composableBuilder(
    column: $table.floorNumber,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get addressResolved => $composableBuilder(
    column: $table.addressResolved,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get phoneExtracted => $composableBuilder(
    column: $table.phoneExtracted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get rentExtracted => $composableBuilder(
    column: $table.rentExtracted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastContactedAt => $composableBuilder(
    column: $table.lastContactedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => column,
  );

  Expression<T> callLogsRefs<T extends Object>(
    Expression<T> Function($$CallLogsTableAnnotationComposer a) f,
  ) {
    final $$CallLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.callLogs,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CallLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.callLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PropertiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertiesTable,
          PropertyRow,
          $$PropertiesTableFilterComposer,
          $$PropertiesTableOrderingComposer,
          $$PropertiesTableAnnotationComposer,
          $$PropertiesTableCreateCompanionBuilder,
          $$PropertiesTableUpdateCompanionBuilder,
          (PropertyRow, $$PropertiesTableReferences),
          PropertyRow,
          PrefetchHooks Function({bool callLogsRefs})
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
                Value<String?> brokerId = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<String?> resolvedAddress = const Value.absent(),
                Value<String?> neighborhood = const Value.absent(),
                Value<PropertyType> type = const Value.absent(),
                Value<PropertySource> source = const Value.absent(),
                Value<String> photoUris = const Value.absent(),
                Value<String?> ownerName = const Value.absent(),
                Value<String?> ownerPhone = const Value.absent(),
                Value<int?> rentMonthly = const Value.absent(),
                Value<int?> deposit = const Value.absent(),
                Value<int?> maintenance = const Value.absent(),
                Value<int?> miscellaneous = const Value.absent(),
                Value<bool?> hasParking = const Value.absent(),
                Value<bool?> hasPowerBackup = const Value.absent(),
                Value<bool?> hasCctv = const Value.absent(),
                Value<bool?> isPetFriendly = const Value.absent(),
                Value<String?> facing = const Value.absent(),
                Value<String?> furnishing = const Value.absent(),
                Value<int?> balconies = const Value.absent(),
                Value<KanbanStatus> status = const Value.absent(),
                Value<int?> floorNumber = const Value.absent(),
                Value<bool> addressResolved = const Value.absent(),
                Value<bool> phoneExtracted = const Value.absent(),
                Value<bool> rentExtracted = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
                Value<DateTime?> lastContactedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<double?> distanceKm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertiesCompanion(
                id: id,
                brokerId: brokerId,
                latitude: latitude,
                longitude: longitude,
                resolvedAddress: resolvedAddress,
                neighborhood: neighborhood,
                type: type,
                source: source,
                photoUris: photoUris,
                ownerName: ownerName,
                ownerPhone: ownerPhone,
                rentMonthly: rentMonthly,
                deposit: deposit,
                maintenance: maintenance,
                miscellaneous: miscellaneous,
                hasParking: hasParking,
                hasPowerBackup: hasPowerBackup,
                hasCctv: hasCctv,
                isPetFriendly: isPetFriendly,
                facing: facing,
                furnishing: furnishing,
                balconies: balconies,
                status: status,
                floorNumber: floorNumber,
                addressResolved: addressResolved,
                phoneExtracted: phoneExtracted,
                rentExtracted: rentExtracted,
                capturedAt: capturedAt,
                lastContactedAt: lastContactedAt,
                notes: notes,
                distanceKm: distanceKm,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> brokerId = const Value.absent(),
                required double latitude,
                required double longitude,
                Value<String?> resolvedAddress = const Value.absent(),
                Value<String?> neighborhood = const Value.absent(),
                required PropertyType type,
                required PropertySource source,
                Value<String> photoUris = const Value.absent(),
                Value<String?> ownerName = const Value.absent(),
                Value<String?> ownerPhone = const Value.absent(),
                Value<int?> rentMonthly = const Value.absent(),
                Value<int?> deposit = const Value.absent(),
                Value<int?> maintenance = const Value.absent(),
                Value<int?> miscellaneous = const Value.absent(),
                Value<bool?> hasParking = const Value.absent(),
                Value<bool?> hasPowerBackup = const Value.absent(),
                Value<bool?> hasCctv = const Value.absent(),
                Value<bool?> isPetFriendly = const Value.absent(),
                Value<String?> facing = const Value.absent(),
                Value<String?> furnishing = const Value.absent(),
                Value<int?> balconies = const Value.absent(),
                required KanbanStatus status,
                Value<int?> floorNumber = const Value.absent(),
                Value<bool> addressResolved = const Value.absent(),
                Value<bool> phoneExtracted = const Value.absent(),
                Value<bool> rentExtracted = const Value.absent(),
                required DateTime capturedAt,
                Value<DateTime?> lastContactedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<double?> distanceKm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertiesCompanion.insert(
                id: id,
                brokerId: brokerId,
                latitude: latitude,
                longitude: longitude,
                resolvedAddress: resolvedAddress,
                neighborhood: neighborhood,
                type: type,
                source: source,
                photoUris: photoUris,
                ownerName: ownerName,
                ownerPhone: ownerPhone,
                rentMonthly: rentMonthly,
                deposit: deposit,
                maintenance: maintenance,
                miscellaneous: miscellaneous,
                hasParking: hasParking,
                hasPowerBackup: hasPowerBackup,
                hasCctv: hasCctv,
                isPetFriendly: isPetFriendly,
                facing: facing,
                furnishing: furnishing,
                balconies: balconies,
                status: status,
                floorNumber: floorNumber,
                addressResolved: addressResolved,
                phoneExtracted: phoneExtracted,
                rentExtracted: rentExtracted,
                capturedAt: capturedAt,
                lastContactedAt: lastContactedAt,
                notes: notes,
                distanceKm: distanceKm,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PropertiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({callLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (callLogsRefs) db.callLogs],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (callLogsRefs)
                    await $_getPrefetchedData<
                      PropertyRow,
                      $PropertiesTable,
                      CallLogRow
                    >(
                      currentTable: table,
                      referencedTable: $$PropertiesTableReferences
                          ._callLogsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PropertiesTableReferences(
                            db,
                            table,
                            p0,
                          ).callLogsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.propertyId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PropertiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertiesTable,
      PropertyRow,
      $$PropertiesTableFilterComposer,
      $$PropertiesTableOrderingComposer,
      $$PropertiesTableAnnotationComposer,
      $$PropertiesTableCreateCompanionBuilder,
      $$PropertiesTableUpdateCompanionBuilder,
      (PropertyRow, $$PropertiesTableReferences),
      PropertyRow,
      PrefetchHooks Function({bool callLogsRefs})
    >;
typedef $$BrokersTableCreateCompanionBuilder =
    BrokersCompanion Function({
      required String id,
      Value<String?> name,
      required String phone,
      required BrokerReliability reliability,
      Value<String?> notes,
      required DateTime addedAt,
      Value<int> rowid,
    });
typedef $$BrokersTableUpdateCompanionBuilder =
    BrokersCompanion Function({
      Value<String> id,
      Value<String?> name,
      Value<String> phone,
      Value<BrokerReliability> reliability,
      Value<String?> notes,
      Value<DateTime> addedAt,
      Value<int> rowid,
    });

class $$BrokersTableFilterComposer
    extends Composer<_$AppDatabase, $BrokersTable> {
  $$BrokersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<BrokerReliability, BrokerReliability, int>
  get reliability => $composableBuilder(
    column: $table.reliability,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BrokersTableOrderingComposer
    extends Composer<_$AppDatabase, $BrokersTable> {
  $$BrokersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reliability => $composableBuilder(
    column: $table.reliability,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BrokersTableAnnotationComposer
    extends Composer<_$AppDatabase, $BrokersTable> {
  $$BrokersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumnWithTypeConverter<BrokerReliability, int> get reliability =>
      $composableBuilder(
        column: $table.reliability,
        builder: (column) => column,
      );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);
}

class $$BrokersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BrokersTable,
          BrokerRow,
          $$BrokersTableFilterComposer,
          $$BrokersTableOrderingComposer,
          $$BrokersTableAnnotationComposer,
          $$BrokersTableCreateCompanionBuilder,
          $$BrokersTableUpdateCompanionBuilder,
          (BrokerRow, BaseReferences<_$AppDatabase, $BrokersTable, BrokerRow>),
          BrokerRow,
          PrefetchHooks Function()
        > {
  $$BrokersTableTableManager(_$AppDatabase db, $BrokersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BrokersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BrokersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BrokersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<BrokerReliability> reliability = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BrokersCompanion(
                id: id,
                name: name,
                phone: phone,
                reliability: reliability,
                notes: notes,
                addedAt: addedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> name = const Value.absent(),
                required String phone,
                required BrokerReliability reliability,
                Value<String?> notes = const Value.absent(),
                required DateTime addedAt,
                Value<int> rowid = const Value.absent(),
              }) => BrokersCompanion.insert(
                id: id,
                name: name,
                phone: phone,
                reliability: reliability,
                notes: notes,
                addedAt: addedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BrokersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BrokersTable,
      BrokerRow,
      $$BrokersTableFilterComposer,
      $$BrokersTableOrderingComposer,
      $$BrokersTableAnnotationComposer,
      $$BrokersTableCreateCompanionBuilder,
      $$BrokersTableUpdateCompanionBuilder,
      (BrokerRow, BaseReferences<_$AppDatabase, $BrokersTable, BrokerRow>),
      BrokerRow,
      PrefetchHooks Function()
    >;
typedef $$CallLogsTableCreateCompanionBuilder =
    CallLogsCompanion Function({
      required String id,
      required String propertyId,
      required CallOutcome outcome,
      Value<String?> note,
      required DateTime calledAt,
      Value<int> rowid,
    });
typedef $$CallLogsTableUpdateCompanionBuilder =
    CallLogsCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<CallOutcome> outcome,
      Value<String?> note,
      Value<DateTime> calledAt,
      Value<int> rowid,
    });

final class $$CallLogsTableReferences
    extends BaseReferences<_$AppDatabase, $CallLogsTable, CallLogRow> {
  $$CallLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) =>
      db.properties.createAlias(
        $_aliasNameGenerator(db.callLogs.propertyId, db.properties.id),
      );

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CallLogsTableFilterComposer
    extends Composer<_$AppDatabase, $CallLogsTable> {
  $$CallLogsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<CallOutcome, CallOutcome, int> get outcome =>
      $composableBuilder(
        column: $table.outcome,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get calledAt => $composableBuilder(
    column: $table.calledAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CallLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $CallLogsTable> {
  $$CallLogsTableOrderingComposer({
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

  ColumnOrderings<int> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get calledAt => $composableBuilder(
    column: $table.calledAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CallLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CallLogsTable> {
  $$CallLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CallOutcome, int> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get calledAt =>
      $composableBuilder(column: $table.calledAt, builder: (column) => column);

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CallLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CallLogsTable,
          CallLogRow,
          $$CallLogsTableFilterComposer,
          $$CallLogsTableOrderingComposer,
          $$CallLogsTableAnnotationComposer,
          $$CallLogsTableCreateCompanionBuilder,
          $$CallLogsTableUpdateCompanionBuilder,
          (CallLogRow, $$CallLogsTableReferences),
          CallLogRow,
          PrefetchHooks Function({bool propertyId})
        > {
  $$CallLogsTableTableManager(_$AppDatabase db, $CallLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CallLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CallLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CallLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<CallOutcome> outcome = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> calledAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CallLogsCompanion(
                id: id,
                propertyId: propertyId,
                outcome: outcome,
                note: note,
                calledAt: calledAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                required CallOutcome outcome,
                Value<String?> note = const Value.absent(),
                required DateTime calledAt,
                Value<int> rowid = const Value.absent(),
              }) => CallLogsCompanion.insert(
                id: id,
                propertyId: propertyId,
                outcome: outcome,
                note: note,
                calledAt: calledAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CallLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.propertyId,
                                referencedTable: $$CallLogsTableReferences
                                    ._propertyIdTable(db),
                                referencedColumn: $$CallLogsTableReferences
                                    ._propertyIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CallLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CallLogsTable,
      CallLogRow,
      $$CallLogsTableFilterComposer,
      $$CallLogsTableOrderingComposer,
      $$CallLogsTableAnnotationComposer,
      $$CallLogsTableCreateCompanionBuilder,
      $$CallLogsTableUpdateCompanionBuilder,
      (CallLogRow, $$CallLogsTableReferences),
      CallLogRow,
      PrefetchHooks Function({bool propertyId})
    >;
typedef $$ComparisonsTableCreateCompanionBuilder =
    ComparisonsCompanion Function({
      required String id,
      required String propertyAId,
      required String propertyBId,
      Value<ComparisonVerdict?> verdict,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ComparisonsTableUpdateCompanionBuilder =
    ComparisonsCompanion Function({
      Value<String> id,
      Value<String> propertyAId,
      Value<String> propertyBId,
      Value<ComparisonVerdict?> verdict,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ComparisonsTableReferences
    extends BaseReferences<_$AppDatabase, $ComparisonsTable, ComparisonRow> {
  $$ComparisonsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PropertiesTable _propertyAIdTable(_$AppDatabase db) =>
      db.properties.createAlias(
        $_aliasNameGenerator(db.comparisons.propertyAId, db.properties.id),
      );

  $$PropertiesTableProcessedTableManager get propertyAId {
    final $_column = $_itemColumn<String>('property_a_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyAIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PropertiesTable _propertyBIdTable(_$AppDatabase db) =>
      db.properties.createAlias(
        $_aliasNameGenerator(db.comparisons.propertyBId, db.properties.id),
      );

  $$PropertiesTableProcessedTableManager get propertyBId {
    final $_column = $_itemColumn<String>('property_b_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyBIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ComparisonNotesTable, List<ComparisonNoteRow>>
  _comparisonNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.comparisonNotes,
    aliasName: $_aliasNameGenerator(
      db.comparisons.id,
      db.comparisonNotes.comparisonId,
    ),
  );

  $$ComparisonNotesTableProcessedTableManager get comparisonNotesRefs {
    final manager = $$ComparisonNotesTableTableManager(
      $_db,
      $_db.comparisonNotes,
    ).filter((f) => f.comparisonId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _comparisonNotesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ComparisonsTableFilterComposer
    extends Composer<_$AppDatabase, $ComparisonsTable> {
  $$ComparisonsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<ComparisonVerdict?, ComparisonVerdict, int>
  get verdict => $composableBuilder(
    column: $table.verdict,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyAId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyAId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PropertiesTableFilterComposer get propertyBId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyBId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> comparisonNotesRefs(
    Expression<bool> Function($$ComparisonNotesTableFilterComposer f) f,
  ) {
    final $$ComparisonNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.comparisonNotes,
      getReferencedColumn: (t) => t.comparisonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComparisonNotesTableFilterComposer(
            $db: $db,
            $table: $db.comparisonNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ComparisonsTableOrderingComposer
    extends Composer<_$AppDatabase, $ComparisonsTable> {
  $$ComparisonsTableOrderingComposer({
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

  ColumnOrderings<int> get verdict => $composableBuilder(
    column: $table.verdict,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyAId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyAId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PropertiesTableOrderingComposer get propertyBId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyBId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComparisonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComparisonsTable> {
  $$ComparisonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ComparisonVerdict?, int> get verdict =>
      $composableBuilder(column: $table.verdict, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PropertiesTableAnnotationComposer get propertyAId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyAId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PropertiesTableAnnotationComposer get propertyBId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyBId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> comparisonNotesRefs<T extends Object>(
    Expression<T> Function($$ComparisonNotesTableAnnotationComposer a) f,
  ) {
    final $$ComparisonNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.comparisonNotes,
      getReferencedColumn: (t) => t.comparisonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComparisonNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.comparisonNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ComparisonsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComparisonsTable,
          ComparisonRow,
          $$ComparisonsTableFilterComposer,
          $$ComparisonsTableOrderingComposer,
          $$ComparisonsTableAnnotationComposer,
          $$ComparisonsTableCreateCompanionBuilder,
          $$ComparisonsTableUpdateCompanionBuilder,
          (ComparisonRow, $$ComparisonsTableReferences),
          ComparisonRow,
          PrefetchHooks Function({
            bool propertyAId,
            bool propertyBId,
            bool comparisonNotesRefs,
          })
        > {
  $$ComparisonsTableTableManager(_$AppDatabase db, $ComparisonsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComparisonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComparisonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ComparisonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyAId = const Value.absent(),
                Value<String> propertyBId = const Value.absent(),
                Value<ComparisonVerdict?> verdict = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComparisonsCompanion(
                id: id,
                propertyAId: propertyAId,
                propertyBId: propertyBId,
                verdict: verdict,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyAId,
                required String propertyBId,
                Value<ComparisonVerdict?> verdict = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ComparisonsCompanion.insert(
                id: id,
                propertyAId: propertyAId,
                propertyBId: propertyBId,
                verdict: verdict,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ComparisonsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                propertyAId = false,
                propertyBId = false,
                comparisonNotesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (comparisonNotesRefs) db.comparisonNotes,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (propertyAId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.propertyAId,
                                    referencedTable:
                                        $$ComparisonsTableReferences
                                            ._propertyAIdTable(db),
                                    referencedColumn:
                                        $$ComparisonsTableReferences
                                            ._propertyAIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (propertyBId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.propertyBId,
                                    referencedTable:
                                        $$ComparisonsTableReferences
                                            ._propertyBIdTable(db),
                                    referencedColumn:
                                        $$ComparisonsTableReferences
                                            ._propertyBIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (comparisonNotesRefs)
                        await $_getPrefetchedData<
                          ComparisonRow,
                          $ComparisonsTable,
                          ComparisonNoteRow
                        >(
                          currentTable: table,
                          referencedTable: $$ComparisonsTableReferences
                              ._comparisonNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ComparisonsTableReferences(
                                db,
                                table,
                                p0,
                              ).comparisonNotesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.comparisonId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ComparisonsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComparisonsTable,
      ComparisonRow,
      $$ComparisonsTableFilterComposer,
      $$ComparisonsTableOrderingComposer,
      $$ComparisonsTableAnnotationComposer,
      $$ComparisonsTableCreateCompanionBuilder,
      $$ComparisonsTableUpdateCompanionBuilder,
      (ComparisonRow, $$ComparisonsTableReferences),
      ComparisonRow,
      PrefetchHooks Function({
        bool propertyAId,
        bool propertyBId,
        bool comparisonNotesRefs,
      })
    >;
typedef $$ComparisonNotesTableCreateCompanionBuilder =
    ComparisonNotesCompanion Function({
      required String id,
      required String comparisonId,
      required String noteText,
      required NoteTarget target,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ComparisonNotesTableUpdateCompanionBuilder =
    ComparisonNotesCompanion Function({
      Value<String> id,
      Value<String> comparisonId,
      Value<String> noteText,
      Value<NoteTarget> target,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ComparisonNotesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ComparisonNotesTable,
          ComparisonNoteRow
        > {
  $$ComparisonNotesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ComparisonsTable _comparisonIdTable(_$AppDatabase db) =>
      db.comparisons.createAlias(
        $_aliasNameGenerator(
          db.comparisonNotes.comparisonId,
          db.comparisons.id,
        ),
      );

  $$ComparisonsTableProcessedTableManager get comparisonId {
    final $_column = $_itemColumn<String>('comparison_id')!;

    final manager = $$ComparisonsTableTableManager(
      $_db,
      $_db.comparisons,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_comparisonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ComparisonNotesTableFilterComposer
    extends Composer<_$AppDatabase, $ComparisonNotesTable> {
  $$ComparisonNotesTableFilterComposer({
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

  ColumnFilters<String> get noteText => $composableBuilder(
    column: $table.noteText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<NoteTarget, NoteTarget, int> get target =>
      $composableBuilder(
        column: $table.target,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ComparisonsTableFilterComposer get comparisonId {
    final $$ComparisonsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.comparisonId,
      referencedTable: $db.comparisons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComparisonsTableFilterComposer(
            $db: $db,
            $table: $db.comparisons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComparisonNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $ComparisonNotesTable> {
  $$ComparisonNotesTableOrderingComposer({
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

  ColumnOrderings<String> get noteText => $composableBuilder(
    column: $table.noteText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ComparisonsTableOrderingComposer get comparisonId {
    final $$ComparisonsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.comparisonId,
      referencedTable: $db.comparisons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComparisonsTableOrderingComposer(
            $db: $db,
            $table: $db.comparisons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComparisonNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComparisonNotesTable> {
  $$ComparisonNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get noteText =>
      $composableBuilder(column: $table.noteText, builder: (column) => column);

  GeneratedColumnWithTypeConverter<NoteTarget, int> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ComparisonsTableAnnotationComposer get comparisonId {
    final $$ComparisonsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.comparisonId,
      referencedTable: $db.comparisons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComparisonsTableAnnotationComposer(
            $db: $db,
            $table: $db.comparisons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComparisonNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComparisonNotesTable,
          ComparisonNoteRow,
          $$ComparisonNotesTableFilterComposer,
          $$ComparisonNotesTableOrderingComposer,
          $$ComparisonNotesTableAnnotationComposer,
          $$ComparisonNotesTableCreateCompanionBuilder,
          $$ComparisonNotesTableUpdateCompanionBuilder,
          (ComparisonNoteRow, $$ComparisonNotesTableReferences),
          ComparisonNoteRow,
          PrefetchHooks Function({bool comparisonId})
        > {
  $$ComparisonNotesTableTableManager(
    _$AppDatabase db,
    $ComparisonNotesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComparisonNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComparisonNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ComparisonNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> comparisonId = const Value.absent(),
                Value<String> noteText = const Value.absent(),
                Value<NoteTarget> target = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComparisonNotesCompanion(
                id: id,
                comparisonId: comparisonId,
                noteText: noteText,
                target: target,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String comparisonId,
                required String noteText,
                required NoteTarget target,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ComparisonNotesCompanion.insert(
                id: id,
                comparisonId: comparisonId,
                noteText: noteText,
                target: target,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ComparisonNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({comparisonId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (comparisonId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.comparisonId,
                                referencedTable:
                                    $$ComparisonNotesTableReferences
                                        ._comparisonIdTable(db),
                                referencedColumn:
                                    $$ComparisonNotesTableReferences
                                        ._comparisonIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ComparisonNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComparisonNotesTable,
      ComparisonNoteRow,
      $$ComparisonNotesTableFilterComposer,
      $$ComparisonNotesTableOrderingComposer,
      $$ComparisonNotesTableAnnotationComposer,
      $$ComparisonNotesTableCreateCompanionBuilder,
      $$ComparisonNotesTableUpdateCompanionBuilder,
      (ComparisonNoteRow, $$ComparisonNotesTableReferences),
      ComparisonNoteRow,
      PrefetchHooks Function({bool comparisonId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PropertiesTableTableManager get properties =>
      $$PropertiesTableTableManager(_db, _db.properties);
  $$BrokersTableTableManager get brokers =>
      $$BrokersTableTableManager(_db, _db.brokers);
  $$CallLogsTableTableManager get callLogs =>
      $$CallLogsTableTableManager(_db, _db.callLogs);
  $$ComparisonsTableTableManager get comparisons =>
      $$ComparisonsTableTableManager(_db, _db.comparisons);
  $$ComparisonNotesTableTableManager get comparisonNotes =>
      $$ComparisonNotesTableTableManager(_db, _db.comparisonNotes);
}
