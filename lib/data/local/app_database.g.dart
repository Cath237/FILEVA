// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProfilesTable extends Profiles with TableInfo<$ProfilesTable, Profile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopIdMeta = const VerificationMeta(
    'workshopId',
  );
  @override
  late final GeneratedColumn<String> workshopId = GeneratedColumn<String>(
    'workshop_id',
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
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingCreate'),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopNameMeta = const VerificationMeta(
    'workshopName',
  );
  @override
  late final GeneratedColumn<String> workshopName = GeneratedColumn<String>(
    'workshop_name',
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
  static const VerificationMeta _logoLocalPathMeta = const VerificationMeta(
    'logoLocalPath',
  );
  @override
  late final GeneratedColumn<String> logoLocalPath = GeneratedColumn<String>(
    'logo_local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoRemotePathMeta = const VerificationMeta(
    'logoRemotePath',
  );
  @override
  late final GeneratedColumn<String> logoRemotePath = GeneratedColumn<String>(
    'logo_remote_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('XAF'),
  );
  static const VerificationMeta _defaultUnitMeta = const VerificationMeta(
    'defaultUnit',
  );
  @override
  late final GeneratedColumn<String> defaultUnit = GeneratedColumn<String>(
    'default_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cm'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    ownerName,
    workshopName,
    phone,
    address,
    logoLocalPath,
    logoRemotePath,
    currency,
    defaultUnit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Profile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workshop_id')) {
      context.handle(
        _workshopIdMeta,
        workshopId.isAcceptableOrUnknown(data['workshop_id']!, _workshopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workshopIdMeta);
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
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localUpdatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('workshop_name')) {
      context.handle(
        _workshopNameMeta,
        workshopName.isAcceptableOrUnknown(
          data['workshop_name']!,
          _workshopNameMeta,
        ),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('logo_local_path')) {
      context.handle(
        _logoLocalPathMeta,
        logoLocalPath.isAcceptableOrUnknown(
          data['logo_local_path']!,
          _logoLocalPathMeta,
        ),
      );
    }
    if (data.containsKey('logo_remote_path')) {
      context.handle(
        _logoRemotePathMeta,
        logoRemotePath.isAcceptableOrUnknown(
          data['logo_remote_path']!,
          _logoRemotePathMeta,
        ),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('default_unit')) {
      context.handle(
        _defaultUnitMeta,
        defaultUnit.isAcceptableOrUnknown(
          data['default_unit']!,
          _defaultUnitMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workshopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      workshopName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_name'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      logoLocalPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_local_path'],
      ),
      logoRemotePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_remote_path'],
      ),
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      defaultUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_unit'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class Profile extends DataClass implements Insertable<Profile> {
  /// UUID v4 généré sur l'appareil.
  final String id;

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  final String workshopId;
  final DateTime createdAt;

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  final DateTime? updatedAt;

  /// Dernière modification locale (aide à la résolution de conflits).
  final DateTime localUpdatedAt;

  /// null = actif ; date = dans la corbeille (suppression douce).
  final DateTime? deletedAt;
  final int version;

  /// Appareil auteur de la dernière modification.
  final String deviceId;

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  final String syncStatus;
  final String ownerName;
  final String? workshopName;
  final String? phone;
  final String? address;
  final String? logoLocalPath;
  final String? logoRemotePath;
  final String currency;
  final String defaultUnit;
  const Profile({
    required this.id,
    required this.workshopId,
    required this.createdAt,
    this.updatedAt,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.version,
    required this.deviceId,
    required this.syncStatus,
    required this.ownerName,
    this.workshopName,
    this.phone,
    this.address,
    this.logoLocalPath,
    this.logoRemotePath,
    required this.currency,
    required this.defaultUnit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workshop_id'] = Variable<String>(workshopId);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_status'] = Variable<String>(syncStatus);
    map['owner_name'] = Variable<String>(ownerName);
    if (!nullToAbsent || workshopName != null) {
      map['workshop_name'] = Variable<String>(workshopName);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || logoLocalPath != null) {
      map['logo_local_path'] = Variable<String>(logoLocalPath);
    }
    if (!nullToAbsent || logoRemotePath != null) {
      map['logo_remote_path'] = Variable<String>(logoRemotePath);
    }
    map['currency'] = Variable<String>(currency);
    map['default_unit'] = Variable<String>(defaultUnit);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      workshopId: Value(workshopId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      deviceId: Value(deviceId),
      syncStatus: Value(syncStatus),
      ownerName: Value(ownerName),
      workshopName: workshopName == null && nullToAbsent
          ? const Value.absent()
          : Value(workshopName),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      logoLocalPath: logoLocalPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoLocalPath),
      logoRemotePath: logoRemotePath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoRemotePath),
      currency: Value(currency),
      defaultUnit: Value(defaultUnit),
    );
  }

  factory Profile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profile(
      id: serializer.fromJson<String>(json['id']),
      workshopId: serializer.fromJson<String>(json['workshopId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      workshopName: serializer.fromJson<String?>(json['workshopName']),
      phone: serializer.fromJson<String?>(json['phone']),
      address: serializer.fromJson<String?>(json['address']),
      logoLocalPath: serializer.fromJson<String?>(json['logoLocalPath']),
      logoRemotePath: serializer.fromJson<String?>(json['logoRemotePath']),
      currency: serializer.fromJson<String>(json['currency']),
      defaultUnit: serializer.fromJson<String>(json['defaultUnit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workshopId': serializer.toJson<String>(workshopId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'ownerName': serializer.toJson<String>(ownerName),
      'workshopName': serializer.toJson<String?>(workshopName),
      'phone': serializer.toJson<String?>(phone),
      'address': serializer.toJson<String?>(address),
      'logoLocalPath': serializer.toJson<String?>(logoLocalPath),
      'logoRemotePath': serializer.toJson<String?>(logoRemotePath),
      'currency': serializer.toJson<String>(currency),
      'defaultUnit': serializer.toJson<String>(defaultUnit),
    };
  }

  Profile copyWith({
    String? id,
    String? workshopId,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? deviceId,
    String? syncStatus,
    String? ownerName,
    Value<String?> workshopName = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> logoLocalPath = const Value.absent(),
    Value<String?> logoRemotePath = const Value.absent(),
    String? currency,
    String? defaultUnit,
  }) => Profile(
    id: id ?? this.id,
    workshopId: workshopId ?? this.workshopId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    deviceId: deviceId ?? this.deviceId,
    syncStatus: syncStatus ?? this.syncStatus,
    ownerName: ownerName ?? this.ownerName,
    workshopName: workshopName.present ? workshopName.value : this.workshopName,
    phone: phone.present ? phone.value : this.phone,
    address: address.present ? address.value : this.address,
    logoLocalPath: logoLocalPath.present
        ? logoLocalPath.value
        : this.logoLocalPath,
    logoRemotePath: logoRemotePath.present
        ? logoRemotePath.value
        : this.logoRemotePath,
    currency: currency ?? this.currency,
    defaultUnit: defaultUnit ?? this.defaultUnit,
  );
  Profile copyWithCompanion(ProfilesCompanion data) {
    return Profile(
      id: data.id.present ? data.id.value : this.id,
      workshopId: data.workshopId.present
          ? data.workshopId.value
          : this.workshopId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      workshopName: data.workshopName.present
          ? data.workshopName.value
          : this.workshopName,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      logoLocalPath: data.logoLocalPath.present
          ? data.logoLocalPath.value
          : this.logoLocalPath,
      logoRemotePath: data.logoRemotePath.present
          ? data.logoRemotePath.value
          : this.logoRemotePath,
      currency: data.currency.present ? data.currency.value : this.currency,
      defaultUnit: data.defaultUnit.present
          ? data.defaultUnit.value
          : this.defaultUnit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profile(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('ownerName: $ownerName, ')
          ..write('workshopName: $workshopName, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('logoLocalPath: $logoLocalPath, ')
          ..write('logoRemotePath: $logoRemotePath, ')
          ..write('currency: $currency, ')
          ..write('defaultUnit: $defaultUnit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    ownerName,
    workshopName,
    phone,
    address,
    logoLocalPath,
    logoRemotePath,
    currency,
    defaultUnit,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profile &&
          other.id == this.id &&
          other.workshopId == this.workshopId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.deviceId == this.deviceId &&
          other.syncStatus == this.syncStatus &&
          other.ownerName == this.ownerName &&
          other.workshopName == this.workshopName &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.logoLocalPath == this.logoLocalPath &&
          other.logoRemotePath == this.logoRemotePath &&
          other.currency == this.currency &&
          other.defaultUnit == this.defaultUnit);
}

class ProfilesCompanion extends UpdateCompanion<Profile> {
  final Value<String> id;
  final Value<String> workshopId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> deviceId;
  final Value<String> syncStatus;
  final Value<String> ownerName;
  final Value<String?> workshopName;
  final Value<String?> phone;
  final Value<String?> address;
  final Value<String?> logoLocalPath;
  final Value<String?> logoRemotePath;
  final Value<String> currency;
  final Value<String> defaultUnit;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.workshopId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.workshopName = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.logoLocalPath = const Value.absent(),
    this.logoRemotePath = const Value.absent(),
    this.currency = const Value.absent(),
    this.defaultUnit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    required String workshopId,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required DateTime localUpdatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String deviceId,
    this.syncStatus = const Value.absent(),
    required String ownerName,
    this.workshopName = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.logoLocalPath = const Value.absent(),
    this.logoRemotePath = const Value.absent(),
    this.currency = const Value.absent(),
    this.defaultUnit = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workshopId = Value(workshopId),
       createdAt = Value(createdAt),
       localUpdatedAt = Value(localUpdatedAt),
       deviceId = Value(deviceId),
       ownerName = Value(ownerName);
  static Insertable<Profile> custom({
    Expression<String>? id,
    Expression<String>? workshopId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? deviceId,
    Expression<String>? syncStatus,
    Expression<String>? ownerName,
    Expression<String>? workshopName,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? logoLocalPath,
    Expression<String>? logoRemotePath,
    Expression<String>? currency,
    Expression<String>? defaultUnit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workshopId != null) 'workshop_id': workshopId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (deviceId != null) 'device_id': deviceId,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (ownerName != null) 'owner_name': ownerName,
      if (workshopName != null) 'workshop_name': workshopName,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (logoLocalPath != null) 'logo_local_path': logoLocalPath,
      if (logoRemotePath != null) 'logo_remote_path': logoRemotePath,
      if (currency != null) 'currency': currency,
      if (defaultUnit != null) 'default_unit': defaultUnit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? workshopId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? deviceId,
    Value<String>? syncStatus,
    Value<String>? ownerName,
    Value<String?>? workshopName,
    Value<String?>? phone,
    Value<String?>? address,
    Value<String?>? logoLocalPath,
    Value<String?>? logoRemotePath,
    Value<String>? currency,
    Value<String>? defaultUnit,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      workshopId: workshopId ?? this.workshopId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      deviceId: deviceId ?? this.deviceId,
      syncStatus: syncStatus ?? this.syncStatus,
      ownerName: ownerName ?? this.ownerName,
      workshopName: workshopName ?? this.workshopName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      logoLocalPath: logoLocalPath ?? this.logoLocalPath,
      logoRemotePath: logoRemotePath ?? this.logoRemotePath,
      currency: currency ?? this.currency,
      defaultUnit: defaultUnit ?? this.defaultUnit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workshopId.present) {
      map['workshop_id'] = Variable<String>(workshopId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (workshopName.present) {
      map['workshop_name'] = Variable<String>(workshopName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (logoLocalPath.present) {
      map['logo_local_path'] = Variable<String>(logoLocalPath.value);
    }
    if (logoRemotePath.present) {
      map['logo_remote_path'] = Variable<String>(logoRemotePath.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (defaultUnit.present) {
      map['default_unit'] = Variable<String>(defaultUnit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('ownerName: $ownerName, ')
          ..write('workshopName: $workshopName, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('logoLocalPath: $logoLocalPath, ')
          ..write('logoRemotePath: $logoRemotePath, ')
          ..write('currency: $currency, ')
          ..write('defaultUnit: $defaultUnit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClientsTable extends Clients with TableInfo<$ClientsTable, Client> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopIdMeta = const VerificationMeta(
    'workshopId',
  );
  @override
  late final GeneratedColumn<String> workshopId = GeneratedColumn<String>(
    'workshop_id',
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
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingCreate'),
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _whatsappMeta = const VerificationMeta(
    'whatsapp',
  );
  @override
  late final GeneratedColumn<String> whatsapp = GeneratedColumn<String>(
    'whatsapp',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    fullName,
    phone,
    whatsapp,
    email,
    address,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clients';
  @override
  VerificationContext validateIntegrity(
    Insertable<Client> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workshop_id')) {
      context.handle(
        _workshopIdMeta,
        workshopId.isAcceptableOrUnknown(data['workshop_id']!, _workshopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workshopIdMeta);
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
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localUpdatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('whatsapp')) {
      context.handle(
        _whatsappMeta,
        whatsapp.isAcceptableOrUnknown(data['whatsapp']!, _whatsappMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Client map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Client(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workshopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      whatsapp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}whatsapp'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $ClientsTable createAlias(String alias) {
    return $ClientsTable(attachedDatabase, alias);
  }
}

class Client extends DataClass implements Insertable<Client> {
  /// UUID v4 généré sur l'appareil.
  final String id;

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  final String workshopId;
  final DateTime createdAt;

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  final DateTime? updatedAt;

  /// Dernière modification locale (aide à la résolution de conflits).
  final DateTime localUpdatedAt;

  /// null = actif ; date = dans la corbeille (suppression douce).
  final DateTime? deletedAt;
  final int version;

  /// Appareil auteur de la dernière modification.
  final String deviceId;

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  final String syncStatus;
  final String fullName;
  final String? phone;
  final String? whatsapp;
  final String? email;
  final String? address;
  final String? notes;
  const Client({
    required this.id,
    required this.workshopId,
    required this.createdAt,
    this.updatedAt,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.version,
    required this.deviceId,
    required this.syncStatus,
    required this.fullName,
    this.phone,
    this.whatsapp,
    this.email,
    this.address,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workshop_id'] = Variable<String>(workshopId);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_status'] = Variable<String>(syncStatus);
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || whatsapp != null) {
      map['whatsapp'] = Variable<String>(whatsapp);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  ClientsCompanion toCompanion(bool nullToAbsent) {
    return ClientsCompanion(
      id: Value(id),
      workshopId: Value(workshopId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      deviceId: Value(deviceId),
      syncStatus: Value(syncStatus),
      fullName: Value(fullName),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      whatsapp: whatsapp == null && nullToAbsent
          ? const Value.absent()
          : Value(whatsapp),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Client.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Client(
      id: serializer.fromJson<String>(json['id']),
      workshopId: serializer.fromJson<String>(json['workshopId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      fullName: serializer.fromJson<String>(json['fullName']),
      phone: serializer.fromJson<String?>(json['phone']),
      whatsapp: serializer.fromJson<String?>(json['whatsapp']),
      email: serializer.fromJson<String?>(json['email']),
      address: serializer.fromJson<String?>(json['address']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workshopId': serializer.toJson<String>(workshopId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'fullName': serializer.toJson<String>(fullName),
      'phone': serializer.toJson<String?>(phone),
      'whatsapp': serializer.toJson<String?>(whatsapp),
      'email': serializer.toJson<String?>(email),
      'address': serializer.toJson<String?>(address),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Client copyWith({
    String? id,
    String? workshopId,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? deviceId,
    String? syncStatus,
    String? fullName,
    Value<String?> phone = const Value.absent(),
    Value<String?> whatsapp = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => Client(
    id: id ?? this.id,
    workshopId: workshopId ?? this.workshopId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    deviceId: deviceId ?? this.deviceId,
    syncStatus: syncStatus ?? this.syncStatus,
    fullName: fullName ?? this.fullName,
    phone: phone.present ? phone.value : this.phone,
    whatsapp: whatsapp.present ? whatsapp.value : this.whatsapp,
    email: email.present ? email.value : this.email,
    address: address.present ? address.value : this.address,
    notes: notes.present ? notes.value : this.notes,
  );
  Client copyWithCompanion(ClientsCompanion data) {
    return Client(
      id: data.id.present ? data.id.value : this.id,
      workshopId: data.workshopId.present
          ? data.workshopId.value
          : this.workshopId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      phone: data.phone.present ? data.phone.value : this.phone,
      whatsapp: data.whatsapp.present ? data.whatsapp.value : this.whatsapp,
      email: data.email.present ? data.email.value : this.email,
      address: data.address.present ? data.address.value : this.address,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Client(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('whatsapp: $whatsapp, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    fullName,
    phone,
    whatsapp,
    email,
    address,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Client &&
          other.id == this.id &&
          other.workshopId == this.workshopId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.deviceId == this.deviceId &&
          other.syncStatus == this.syncStatus &&
          other.fullName == this.fullName &&
          other.phone == this.phone &&
          other.whatsapp == this.whatsapp &&
          other.email == this.email &&
          other.address == this.address &&
          other.notes == this.notes);
}

class ClientsCompanion extends UpdateCompanion<Client> {
  final Value<String> id;
  final Value<String> workshopId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> deviceId;
  final Value<String> syncStatus;
  final Value<String> fullName;
  final Value<String?> phone;
  final Value<String?> whatsapp;
  final Value<String?> email;
  final Value<String?> address;
  final Value<String?> notes;
  final Value<int> rowid;
  const ClientsCompanion({
    this.id = const Value.absent(),
    this.workshopId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.fullName = const Value.absent(),
    this.phone = const Value.absent(),
    this.whatsapp = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClientsCompanion.insert({
    required String id,
    required String workshopId,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required DateTime localUpdatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String deviceId,
    this.syncStatus = const Value.absent(),
    required String fullName,
    this.phone = const Value.absent(),
    this.whatsapp = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workshopId = Value(workshopId),
       createdAt = Value(createdAt),
       localUpdatedAt = Value(localUpdatedAt),
       deviceId = Value(deviceId),
       fullName = Value(fullName);
  static Insertable<Client> custom({
    Expression<String>? id,
    Expression<String>? workshopId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? deviceId,
    Expression<String>? syncStatus,
    Expression<String>? fullName,
    Expression<String>? phone,
    Expression<String>? whatsapp,
    Expression<String>? email,
    Expression<String>? address,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workshopId != null) 'workshop_id': workshopId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (deviceId != null) 'device_id': deviceId,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (fullName != null) 'full_name': fullName,
      if (phone != null) 'phone': phone,
      if (whatsapp != null) 'whatsapp': whatsapp,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClientsCompanion copyWith({
    Value<String>? id,
    Value<String>? workshopId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? deviceId,
    Value<String>? syncStatus,
    Value<String>? fullName,
    Value<String?>? phone,
    Value<String?>? whatsapp,
    Value<String?>? email,
    Value<String?>? address,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return ClientsCompanion(
      id: id ?? this.id,
      workshopId: workshopId ?? this.workshopId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      deviceId: deviceId ?? this.deviceId,
      syncStatus: syncStatus ?? this.syncStatus,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      whatsapp: whatsapp ?? this.whatsapp,
      email: email ?? this.email,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workshopId.present) {
      map['workshop_id'] = Variable<String>(workshopId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (whatsapp.present) {
      map['whatsapp'] = Variable<String>(whatsapp.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientsCompanion(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('whatsapp: $whatsapp, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GarmentCategoriesTable extends GarmentCategories
    with TableInfo<$GarmentCategoriesTable, GarmentCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GarmentCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopIdMeta = const VerificationMeta(
    'workshopId',
  );
  @override
  late final GeneratedColumn<String> workshopId = GeneratedColumn<String>(
    'workshop_id',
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
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingCreate'),
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    key,
    label,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'garment_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<GarmentCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workshop_id')) {
      context.handle(
        _workshopIdMeta,
        workshopId.isAcceptableOrUnknown(data['workshop_id']!, _workshopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workshopIdMeta);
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
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localUpdatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GarmentCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GarmentCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workshopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $GarmentCategoriesTable createAlias(String alias) {
    return $GarmentCategoriesTable(attachedDatabase, alias);
  }
}

class GarmentCategory extends DataClass implements Insertable<GarmentCategory> {
  /// UUID v4 généré sur l'appareil.
  final String id;

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  final String workshopId;
  final DateTime createdAt;

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  final DateTime? updatedAt;

  /// Dernière modification locale (aide à la résolution de conflits).
  final DateTime localUpdatedAt;

  /// null = actif ; date = dans la corbeille (suppression douce).
  final DateTime? deletedAt;
  final int version;

  /// Appareil auteur de la dernière modification.
  final String deviceId;

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  final String syncStatus;
  final String key;
  final String label;
  final int sortOrder;
  const GarmentCategory({
    required this.id,
    required this.workshopId,
    required this.createdAt,
    this.updatedAt,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.version,
    required this.deviceId,
    required this.syncStatus,
    required this.key,
    required this.label,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workshop_id'] = Variable<String>(workshopId);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_status'] = Variable<String>(syncStatus);
    map['key'] = Variable<String>(key);
    map['label'] = Variable<String>(label);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  GarmentCategoriesCompanion toCompanion(bool nullToAbsent) {
    return GarmentCategoriesCompanion(
      id: Value(id),
      workshopId: Value(workshopId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      deviceId: Value(deviceId),
      syncStatus: Value(syncStatus),
      key: Value(key),
      label: Value(label),
      sortOrder: Value(sortOrder),
    );
  }

  factory GarmentCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GarmentCategory(
      id: serializer.fromJson<String>(json['id']),
      workshopId: serializer.fromJson<String>(json['workshopId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      key: serializer.fromJson<String>(json['key']),
      label: serializer.fromJson<String>(json['label']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workshopId': serializer.toJson<String>(workshopId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'key': serializer.toJson<String>(key),
      'label': serializer.toJson<String>(label),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  GarmentCategory copyWith({
    String? id,
    String? workshopId,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? deviceId,
    String? syncStatus,
    String? key,
    String? label,
    int? sortOrder,
  }) => GarmentCategory(
    id: id ?? this.id,
    workshopId: workshopId ?? this.workshopId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    deviceId: deviceId ?? this.deviceId,
    syncStatus: syncStatus ?? this.syncStatus,
    key: key ?? this.key,
    label: label ?? this.label,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  GarmentCategory copyWithCompanion(GarmentCategoriesCompanion data) {
    return GarmentCategory(
      id: data.id.present ? data.id.value : this.id,
      workshopId: data.workshopId.present
          ? data.workshopId.value
          : this.workshopId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      key: data.key.present ? data.key.value : this.key,
      label: data.label.present ? data.label.value : this.label,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GarmentCategory(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('key: $key, ')
          ..write('label: $label, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    key,
    label,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GarmentCategory &&
          other.id == this.id &&
          other.workshopId == this.workshopId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.deviceId == this.deviceId &&
          other.syncStatus == this.syncStatus &&
          other.key == this.key &&
          other.label == this.label &&
          other.sortOrder == this.sortOrder);
}

class GarmentCategoriesCompanion extends UpdateCompanion<GarmentCategory> {
  final Value<String> id;
  final Value<String> workshopId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> deviceId;
  final Value<String> syncStatus;
  final Value<String> key;
  final Value<String> label;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const GarmentCategoriesCompanion({
    this.id = const Value.absent(),
    this.workshopId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.key = const Value.absent(),
    this.label = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GarmentCategoriesCompanion.insert({
    required String id,
    required String workshopId,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required DateTime localUpdatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String deviceId,
    this.syncStatus = const Value.absent(),
    required String key,
    required String label,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workshopId = Value(workshopId),
       createdAt = Value(createdAt),
       localUpdatedAt = Value(localUpdatedAt),
       deviceId = Value(deviceId),
       key = Value(key),
       label = Value(label);
  static Insertable<GarmentCategory> custom({
    Expression<String>? id,
    Expression<String>? workshopId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? deviceId,
    Expression<String>? syncStatus,
    Expression<String>? key,
    Expression<String>? label,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workshopId != null) 'workshop_id': workshopId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (deviceId != null) 'device_id': deviceId,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (key != null) 'key': key,
      if (label != null) 'label': label,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GarmentCategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? workshopId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? deviceId,
    Value<String>? syncStatus,
    Value<String>? key,
    Value<String>? label,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return GarmentCategoriesCompanion(
      id: id ?? this.id,
      workshopId: workshopId ?? this.workshopId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      deviceId: deviceId ?? this.deviceId,
      syncStatus: syncStatus ?? this.syncStatus,
      key: key ?? this.key,
      label: label ?? this.label,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workshopId.present) {
      map['workshop_id'] = Variable<String>(workshopId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GarmentCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('key: $key, ')
          ..write('label: $label, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GarmentTypesTable extends GarmentTypes
    with TableInfo<$GarmentTypesTable, GarmentType> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GarmentTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopIdMeta = const VerificationMeta(
    'workshopId',
  );
  @override
  late final GeneratedColumn<String> workshopId = GeneratedColumn<String>(
    'workshop_id',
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
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingCreate'),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _childGenderMeta = const VerificationMeta(
    'childGender',
  );
  @override
  late final GeneratedColumn<String> childGender = GeneratedColumn<String>(
    'child_gender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    categoryId,
    name,
    childGender,
    isCustom,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'garment_types';
  @override
  VerificationContext validateIntegrity(
    Insertable<GarmentType> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workshop_id')) {
      context.handle(
        _workshopIdMeta,
        workshopId.isAcceptableOrUnknown(data['workshop_id']!, _workshopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workshopIdMeta);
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
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localUpdatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('child_gender')) {
      context.handle(
        _childGenderMeta,
        childGender.isAcceptableOrUnknown(
          data['child_gender']!,
          _childGenderMeta,
        ),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GarmentType map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GarmentType(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workshopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      childGender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_gender'],
      ),
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $GarmentTypesTable createAlias(String alias) {
    return $GarmentTypesTable(attachedDatabase, alias);
  }
}

class GarmentType extends DataClass implements Insertable<GarmentType> {
  /// UUID v4 généré sur l'appareil.
  final String id;

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  final String workshopId;
  final DateTime createdAt;

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  final DateTime? updatedAt;

  /// Dernière modification locale (aide à la résolution de conflits).
  final DateTime localUpdatedAt;

  /// null = actif ; date = dans la corbeille (suppression douce).
  final DateTime? deletedAt;
  final int version;

  /// Appareil auteur de la dernière modification.
  final String deviceId;

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  final String syncStatus;
  final String categoryId;
  final String name;
  final String? childGender;
  final bool isCustom;
  final int sortOrder;
  const GarmentType({
    required this.id,
    required this.workshopId,
    required this.createdAt,
    this.updatedAt,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.version,
    required this.deviceId,
    required this.syncStatus,
    required this.categoryId,
    required this.name,
    this.childGender,
    required this.isCustom,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workshop_id'] = Variable<String>(workshopId);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_status'] = Variable<String>(syncStatus);
    map['category_id'] = Variable<String>(categoryId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || childGender != null) {
      map['child_gender'] = Variable<String>(childGender);
    }
    map['is_custom'] = Variable<bool>(isCustom);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  GarmentTypesCompanion toCompanion(bool nullToAbsent) {
    return GarmentTypesCompanion(
      id: Value(id),
      workshopId: Value(workshopId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      deviceId: Value(deviceId),
      syncStatus: Value(syncStatus),
      categoryId: Value(categoryId),
      name: Value(name),
      childGender: childGender == null && nullToAbsent
          ? const Value.absent()
          : Value(childGender),
      isCustom: Value(isCustom),
      sortOrder: Value(sortOrder),
    );
  }

  factory GarmentType.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GarmentType(
      id: serializer.fromJson<String>(json['id']),
      workshopId: serializer.fromJson<String>(json['workshopId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      name: serializer.fromJson<String>(json['name']),
      childGender: serializer.fromJson<String?>(json['childGender']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workshopId': serializer.toJson<String>(workshopId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'categoryId': serializer.toJson<String>(categoryId),
      'name': serializer.toJson<String>(name),
      'childGender': serializer.toJson<String?>(childGender),
      'isCustom': serializer.toJson<bool>(isCustom),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  GarmentType copyWith({
    String? id,
    String? workshopId,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? deviceId,
    String? syncStatus,
    String? categoryId,
    String? name,
    Value<String?> childGender = const Value.absent(),
    bool? isCustom,
    int? sortOrder,
  }) => GarmentType(
    id: id ?? this.id,
    workshopId: workshopId ?? this.workshopId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    deviceId: deviceId ?? this.deviceId,
    syncStatus: syncStatus ?? this.syncStatus,
    categoryId: categoryId ?? this.categoryId,
    name: name ?? this.name,
    childGender: childGender.present ? childGender.value : this.childGender,
    isCustom: isCustom ?? this.isCustom,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  GarmentType copyWithCompanion(GarmentTypesCompanion data) {
    return GarmentType(
      id: data.id.present ? data.id.value : this.id,
      workshopId: data.workshopId.present
          ? data.workshopId.value
          : this.workshopId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      name: data.name.present ? data.name.value : this.name,
      childGender: data.childGender.present
          ? data.childGender.value
          : this.childGender,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GarmentType(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('childGender: $childGender, ')
          ..write('isCustom: $isCustom, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    categoryId,
    name,
    childGender,
    isCustom,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GarmentType &&
          other.id == this.id &&
          other.workshopId == this.workshopId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.deviceId == this.deviceId &&
          other.syncStatus == this.syncStatus &&
          other.categoryId == this.categoryId &&
          other.name == this.name &&
          other.childGender == this.childGender &&
          other.isCustom == this.isCustom &&
          other.sortOrder == this.sortOrder);
}

class GarmentTypesCompanion extends UpdateCompanion<GarmentType> {
  final Value<String> id;
  final Value<String> workshopId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> deviceId;
  final Value<String> syncStatus;
  final Value<String> categoryId;
  final Value<String> name;
  final Value<String?> childGender;
  final Value<bool> isCustom;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const GarmentTypesCompanion({
    this.id = const Value.absent(),
    this.workshopId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.name = const Value.absent(),
    this.childGender = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GarmentTypesCompanion.insert({
    required String id,
    required String workshopId,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required DateTime localUpdatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String deviceId,
    this.syncStatus = const Value.absent(),
    required String categoryId,
    required String name,
    this.childGender = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workshopId = Value(workshopId),
       createdAt = Value(createdAt),
       localUpdatedAt = Value(localUpdatedAt),
       deviceId = Value(deviceId),
       categoryId = Value(categoryId),
       name = Value(name);
  static Insertable<GarmentType> custom({
    Expression<String>? id,
    Expression<String>? workshopId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? deviceId,
    Expression<String>? syncStatus,
    Expression<String>? categoryId,
    Expression<String>? name,
    Expression<String>? childGender,
    Expression<bool>? isCustom,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workshopId != null) 'workshop_id': workshopId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (deviceId != null) 'device_id': deviceId,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (categoryId != null) 'category_id': categoryId,
      if (name != null) 'name': name,
      if (childGender != null) 'child_gender': childGender,
      if (isCustom != null) 'is_custom': isCustom,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GarmentTypesCompanion copyWith({
    Value<String>? id,
    Value<String>? workshopId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? deviceId,
    Value<String>? syncStatus,
    Value<String>? categoryId,
    Value<String>? name,
    Value<String?>? childGender,
    Value<bool>? isCustom,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return GarmentTypesCompanion(
      id: id ?? this.id,
      workshopId: workshopId ?? this.workshopId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      deviceId: deviceId ?? this.deviceId,
      syncStatus: syncStatus ?? this.syncStatus,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      childGender: childGender ?? this.childGender,
      isCustom: isCustom ?? this.isCustom,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workshopId.present) {
      map['workshop_id'] = Variable<String>(workshopId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (childGender.present) {
      map['child_gender'] = Variable<String>(childGender.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GarmentTypesCompanion(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('childGender: $childGender, ')
          ..write('isCustom: $isCustom, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeasurementTemplatesTable extends MeasurementTemplates
    with TableInfo<$MeasurementTemplatesTable, MeasurementTemplate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeasurementTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopIdMeta = const VerificationMeta(
    'workshopId',
  );
  @override
  late final GeneratedColumn<String> workshopId = GeneratedColumn<String>(
    'workshop_id',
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
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingCreate'),
  );
  static const VerificationMeta _garmentTypeIdMeta = const VerificationMeta(
    'garmentTypeId',
  );
  @override
  late final GeneratedColumn<String> garmentTypeId = GeneratedColumn<String>(
    'garment_type_id',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cm'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _schemaImageLocalPathMeta =
      const VerificationMeta('schemaImageLocalPath');
  @override
  late final GeneratedColumn<String> schemaImageLocalPath =
      GeneratedColumn<String>(
        'schema_image_local_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _schemaImageRemotePathMeta =
      const VerificationMeta('schemaImageRemotePath');
  @override
  late final GeneratedColumn<String> schemaImageRemotePath =
      GeneratedColumn<String>(
        'schema_image_remote_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isReusableModelMeta = const VerificationMeta(
    'isReusableModel',
  );
  @override
  late final GeneratedColumn<bool> isReusableModel = GeneratedColumn<bool>(
    'is_reusable_model',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_reusable_model" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _duplicatedFromIdMeta = const VerificationMeta(
    'duplicatedFromId',
  );
  @override
  late final GeneratedColumn<String> duplicatedFromId = GeneratedColumn<String>(
    'duplicated_from_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    garmentTypeId,
    name,
    unit,
    note,
    schemaImageLocalPath,
    schemaImageRemotePath,
    isReusableModel,
    duplicatedFromId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'measurement_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<MeasurementTemplate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workshop_id')) {
      context.handle(
        _workshopIdMeta,
        workshopId.isAcceptableOrUnknown(data['workshop_id']!, _workshopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workshopIdMeta);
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
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localUpdatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('garment_type_id')) {
      context.handle(
        _garmentTypeIdMeta,
        garmentTypeId.isAcceptableOrUnknown(
          data['garment_type_id']!,
          _garmentTypeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_garmentTypeIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('schema_image_local_path')) {
      context.handle(
        _schemaImageLocalPathMeta,
        schemaImageLocalPath.isAcceptableOrUnknown(
          data['schema_image_local_path']!,
          _schemaImageLocalPathMeta,
        ),
      );
    }
    if (data.containsKey('schema_image_remote_path')) {
      context.handle(
        _schemaImageRemotePathMeta,
        schemaImageRemotePath.isAcceptableOrUnknown(
          data['schema_image_remote_path']!,
          _schemaImageRemotePathMeta,
        ),
      );
    }
    if (data.containsKey('is_reusable_model')) {
      context.handle(
        _isReusableModelMeta,
        isReusableModel.isAcceptableOrUnknown(
          data['is_reusable_model']!,
          _isReusableModelMeta,
        ),
      );
    }
    if (data.containsKey('duplicated_from_id')) {
      context.handle(
        _duplicatedFromIdMeta,
        duplicatedFromId.isAcceptableOrUnknown(
          data['duplicated_from_id']!,
          _duplicatedFromIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MeasurementTemplate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MeasurementTemplate(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workshopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      garmentTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_type_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      schemaImageLocalPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schema_image_local_path'],
      ),
      schemaImageRemotePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schema_image_remote_path'],
      ),
      isReusableModel: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reusable_model'],
      )!,
      duplicatedFromId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}duplicated_from_id'],
      ),
    );
  }

  @override
  $MeasurementTemplatesTable createAlias(String alias) {
    return $MeasurementTemplatesTable(attachedDatabase, alias);
  }
}

class MeasurementTemplate extends DataClass
    implements Insertable<MeasurementTemplate> {
  /// UUID v4 généré sur l'appareil.
  final String id;

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  final String workshopId;
  final DateTime createdAt;

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  final DateTime? updatedAt;

  /// Dernière modification locale (aide à la résolution de conflits).
  final DateTime localUpdatedAt;

  /// null = actif ; date = dans la corbeille (suppression douce).
  final DateTime? deletedAt;
  final int version;

  /// Appareil auteur de la dernière modification.
  final String deviceId;

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  final String syncStatus;
  final String garmentTypeId;
  final String name;
  final String unit;
  final String? note;
  final String? schemaImageLocalPath;
  final String? schemaImageRemotePath;
  final bool isReusableModel;
  final String? duplicatedFromId;
  const MeasurementTemplate({
    required this.id,
    required this.workshopId,
    required this.createdAt,
    this.updatedAt,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.version,
    required this.deviceId,
    required this.syncStatus,
    required this.garmentTypeId,
    required this.name,
    required this.unit,
    this.note,
    this.schemaImageLocalPath,
    this.schemaImageRemotePath,
    required this.isReusableModel,
    this.duplicatedFromId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workshop_id'] = Variable<String>(workshopId);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_status'] = Variable<String>(syncStatus);
    map['garment_type_id'] = Variable<String>(garmentTypeId);
    map['name'] = Variable<String>(name);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || schemaImageLocalPath != null) {
      map['schema_image_local_path'] = Variable<String>(schemaImageLocalPath);
    }
    if (!nullToAbsent || schemaImageRemotePath != null) {
      map['schema_image_remote_path'] = Variable<String>(schemaImageRemotePath);
    }
    map['is_reusable_model'] = Variable<bool>(isReusableModel);
    if (!nullToAbsent || duplicatedFromId != null) {
      map['duplicated_from_id'] = Variable<String>(duplicatedFromId);
    }
    return map;
  }

  MeasurementTemplatesCompanion toCompanion(bool nullToAbsent) {
    return MeasurementTemplatesCompanion(
      id: Value(id),
      workshopId: Value(workshopId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      deviceId: Value(deviceId),
      syncStatus: Value(syncStatus),
      garmentTypeId: Value(garmentTypeId),
      name: Value(name),
      unit: Value(unit),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      schemaImageLocalPath: schemaImageLocalPath == null && nullToAbsent
          ? const Value.absent()
          : Value(schemaImageLocalPath),
      schemaImageRemotePath: schemaImageRemotePath == null && nullToAbsent
          ? const Value.absent()
          : Value(schemaImageRemotePath),
      isReusableModel: Value(isReusableModel),
      duplicatedFromId: duplicatedFromId == null && nullToAbsent
          ? const Value.absent()
          : Value(duplicatedFromId),
    );
  }

  factory MeasurementTemplate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MeasurementTemplate(
      id: serializer.fromJson<String>(json['id']),
      workshopId: serializer.fromJson<String>(json['workshopId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      garmentTypeId: serializer.fromJson<String>(json['garmentTypeId']),
      name: serializer.fromJson<String>(json['name']),
      unit: serializer.fromJson<String>(json['unit']),
      note: serializer.fromJson<String?>(json['note']),
      schemaImageLocalPath: serializer.fromJson<String?>(
        json['schemaImageLocalPath'],
      ),
      schemaImageRemotePath: serializer.fromJson<String?>(
        json['schemaImageRemotePath'],
      ),
      isReusableModel: serializer.fromJson<bool>(json['isReusableModel']),
      duplicatedFromId: serializer.fromJson<String?>(json['duplicatedFromId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workshopId': serializer.toJson<String>(workshopId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'garmentTypeId': serializer.toJson<String>(garmentTypeId),
      'name': serializer.toJson<String>(name),
      'unit': serializer.toJson<String>(unit),
      'note': serializer.toJson<String?>(note),
      'schemaImageLocalPath': serializer.toJson<String?>(schemaImageLocalPath),
      'schemaImageRemotePath': serializer.toJson<String?>(
        schemaImageRemotePath,
      ),
      'isReusableModel': serializer.toJson<bool>(isReusableModel),
      'duplicatedFromId': serializer.toJson<String?>(duplicatedFromId),
    };
  }

  MeasurementTemplate copyWith({
    String? id,
    String? workshopId,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? deviceId,
    String? syncStatus,
    String? garmentTypeId,
    String? name,
    String? unit,
    Value<String?> note = const Value.absent(),
    Value<String?> schemaImageLocalPath = const Value.absent(),
    Value<String?> schemaImageRemotePath = const Value.absent(),
    bool? isReusableModel,
    Value<String?> duplicatedFromId = const Value.absent(),
  }) => MeasurementTemplate(
    id: id ?? this.id,
    workshopId: workshopId ?? this.workshopId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    deviceId: deviceId ?? this.deviceId,
    syncStatus: syncStatus ?? this.syncStatus,
    garmentTypeId: garmentTypeId ?? this.garmentTypeId,
    name: name ?? this.name,
    unit: unit ?? this.unit,
    note: note.present ? note.value : this.note,
    schemaImageLocalPath: schemaImageLocalPath.present
        ? schemaImageLocalPath.value
        : this.schemaImageLocalPath,
    schemaImageRemotePath: schemaImageRemotePath.present
        ? schemaImageRemotePath.value
        : this.schemaImageRemotePath,
    isReusableModel: isReusableModel ?? this.isReusableModel,
    duplicatedFromId: duplicatedFromId.present
        ? duplicatedFromId.value
        : this.duplicatedFromId,
  );
  MeasurementTemplate copyWithCompanion(MeasurementTemplatesCompanion data) {
    return MeasurementTemplate(
      id: data.id.present ? data.id.value : this.id,
      workshopId: data.workshopId.present
          ? data.workshopId.value
          : this.workshopId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      garmentTypeId: data.garmentTypeId.present
          ? data.garmentTypeId.value
          : this.garmentTypeId,
      name: data.name.present ? data.name.value : this.name,
      unit: data.unit.present ? data.unit.value : this.unit,
      note: data.note.present ? data.note.value : this.note,
      schemaImageLocalPath: data.schemaImageLocalPath.present
          ? data.schemaImageLocalPath.value
          : this.schemaImageLocalPath,
      schemaImageRemotePath: data.schemaImageRemotePath.present
          ? data.schemaImageRemotePath.value
          : this.schemaImageRemotePath,
      isReusableModel: data.isReusableModel.present
          ? data.isReusableModel.value
          : this.isReusableModel,
      duplicatedFromId: data.duplicatedFromId.present
          ? data.duplicatedFromId.value
          : this.duplicatedFromId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementTemplate(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('garmentTypeId: $garmentTypeId, ')
          ..write('name: $name, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('schemaImageLocalPath: $schemaImageLocalPath, ')
          ..write('schemaImageRemotePath: $schemaImageRemotePath, ')
          ..write('isReusableModel: $isReusableModel, ')
          ..write('duplicatedFromId: $duplicatedFromId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    garmentTypeId,
    name,
    unit,
    note,
    schemaImageLocalPath,
    schemaImageRemotePath,
    isReusableModel,
    duplicatedFromId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MeasurementTemplate &&
          other.id == this.id &&
          other.workshopId == this.workshopId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.deviceId == this.deviceId &&
          other.syncStatus == this.syncStatus &&
          other.garmentTypeId == this.garmentTypeId &&
          other.name == this.name &&
          other.unit == this.unit &&
          other.note == this.note &&
          other.schemaImageLocalPath == this.schemaImageLocalPath &&
          other.schemaImageRemotePath == this.schemaImageRemotePath &&
          other.isReusableModel == this.isReusableModel &&
          other.duplicatedFromId == this.duplicatedFromId);
}

class MeasurementTemplatesCompanion
    extends UpdateCompanion<MeasurementTemplate> {
  final Value<String> id;
  final Value<String> workshopId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> deviceId;
  final Value<String> syncStatus;
  final Value<String> garmentTypeId;
  final Value<String> name;
  final Value<String> unit;
  final Value<String?> note;
  final Value<String?> schemaImageLocalPath;
  final Value<String?> schemaImageRemotePath;
  final Value<bool> isReusableModel;
  final Value<String?> duplicatedFromId;
  final Value<int> rowid;
  const MeasurementTemplatesCompanion({
    this.id = const Value.absent(),
    this.workshopId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.garmentTypeId = const Value.absent(),
    this.name = const Value.absent(),
    this.unit = const Value.absent(),
    this.note = const Value.absent(),
    this.schemaImageLocalPath = const Value.absent(),
    this.schemaImageRemotePath = const Value.absent(),
    this.isReusableModel = const Value.absent(),
    this.duplicatedFromId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeasurementTemplatesCompanion.insert({
    required String id,
    required String workshopId,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required DateTime localUpdatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String deviceId,
    this.syncStatus = const Value.absent(),
    required String garmentTypeId,
    required String name,
    this.unit = const Value.absent(),
    this.note = const Value.absent(),
    this.schemaImageLocalPath = const Value.absent(),
    this.schemaImageRemotePath = const Value.absent(),
    this.isReusableModel = const Value.absent(),
    this.duplicatedFromId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workshopId = Value(workshopId),
       createdAt = Value(createdAt),
       localUpdatedAt = Value(localUpdatedAt),
       deviceId = Value(deviceId),
       garmentTypeId = Value(garmentTypeId),
       name = Value(name);
  static Insertable<MeasurementTemplate> custom({
    Expression<String>? id,
    Expression<String>? workshopId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? deviceId,
    Expression<String>? syncStatus,
    Expression<String>? garmentTypeId,
    Expression<String>? name,
    Expression<String>? unit,
    Expression<String>? note,
    Expression<String>? schemaImageLocalPath,
    Expression<String>? schemaImageRemotePath,
    Expression<bool>? isReusableModel,
    Expression<String>? duplicatedFromId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workshopId != null) 'workshop_id': workshopId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (deviceId != null) 'device_id': deviceId,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (garmentTypeId != null) 'garment_type_id': garmentTypeId,
      if (name != null) 'name': name,
      if (unit != null) 'unit': unit,
      if (note != null) 'note': note,
      if (schemaImageLocalPath != null)
        'schema_image_local_path': schemaImageLocalPath,
      if (schemaImageRemotePath != null)
        'schema_image_remote_path': schemaImageRemotePath,
      if (isReusableModel != null) 'is_reusable_model': isReusableModel,
      if (duplicatedFromId != null) 'duplicated_from_id': duplicatedFromId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeasurementTemplatesCompanion copyWith({
    Value<String>? id,
    Value<String>? workshopId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? deviceId,
    Value<String>? syncStatus,
    Value<String>? garmentTypeId,
    Value<String>? name,
    Value<String>? unit,
    Value<String?>? note,
    Value<String?>? schemaImageLocalPath,
    Value<String?>? schemaImageRemotePath,
    Value<bool>? isReusableModel,
    Value<String?>? duplicatedFromId,
    Value<int>? rowid,
  }) {
    return MeasurementTemplatesCompanion(
      id: id ?? this.id,
      workshopId: workshopId ?? this.workshopId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      deviceId: deviceId ?? this.deviceId,
      syncStatus: syncStatus ?? this.syncStatus,
      garmentTypeId: garmentTypeId ?? this.garmentTypeId,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      note: note ?? this.note,
      schemaImageLocalPath: schemaImageLocalPath ?? this.schemaImageLocalPath,
      schemaImageRemotePath:
          schemaImageRemotePath ?? this.schemaImageRemotePath,
      isReusableModel: isReusableModel ?? this.isReusableModel,
      duplicatedFromId: duplicatedFromId ?? this.duplicatedFromId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workshopId.present) {
      map['workshop_id'] = Variable<String>(workshopId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (garmentTypeId.present) {
      map['garment_type_id'] = Variable<String>(garmentTypeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (schemaImageLocalPath.present) {
      map['schema_image_local_path'] = Variable<String>(
        schemaImageLocalPath.value,
      );
    }
    if (schemaImageRemotePath.present) {
      map['schema_image_remote_path'] = Variable<String>(
        schemaImageRemotePath.value,
      );
    }
    if (isReusableModel.present) {
      map['is_reusable_model'] = Variable<bool>(isReusableModel.value);
    }
    if (duplicatedFromId.present) {
      map['duplicated_from_id'] = Variable<String>(duplicatedFromId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('garmentTypeId: $garmentTypeId, ')
          ..write('name: $name, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('schemaImageLocalPath: $schemaImageLocalPath, ')
          ..write('schemaImageRemotePath: $schemaImageRemotePath, ')
          ..write('isReusableModel: $isReusableModel, ')
          ..write('duplicatedFromId: $duplicatedFromId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeasurementTemplateFieldsTable extends MeasurementTemplateFields
    with TableInfo<$MeasurementTemplateFieldsTable, MeasurementTemplateField> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeasurementTemplateFieldsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES measurement_templates (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _abbreviationMeta = const VerificationMeta(
    'abbreviation',
  );
  @override
  late final GeneratedColumn<String> abbreviation = GeneratedColumn<String>(
    'abbreviation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _symbolMeta = const VerificationMeta('symbol');
  @override
  late final GeneratedColumn<String> symbol = GeneratedColumn<String>(
    'symbol',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    templateId,
    label,
    abbreviation,
    symbol,
    unit,
    note,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'measurement_template_fields';
  @override
  VerificationContext validateIntegrity(
    Insertable<MeasurementTemplateField> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('abbreviation')) {
      context.handle(
        _abbreviationMeta,
        abbreviation.isAcceptableOrUnknown(
          data['abbreviation']!,
          _abbreviationMeta,
        ),
      );
    }
    if (data.containsKey('symbol')) {
      context.handle(
        _symbolMeta,
        symbol.isAcceptableOrUnknown(data['symbol']!, _symbolMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MeasurementTemplateField map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MeasurementTemplateField(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      abbreviation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}abbreviation'],
      ),
      symbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $MeasurementTemplateFieldsTable createAlias(String alias) {
    return $MeasurementTemplateFieldsTable(attachedDatabase, alias);
  }
}

class MeasurementTemplateField extends DataClass
    implements Insertable<MeasurementTemplateField> {
  final String id;
  final String templateId;
  final String label;
  final String? abbreviation;
  final String? symbol;
  final String? unit;
  final String? note;
  final int sortOrder;
  const MeasurementTemplateField({
    required this.id,
    required this.templateId,
    required this.label,
    this.abbreviation,
    this.symbol,
    this.unit,
    this.note,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['template_id'] = Variable<String>(templateId);
    map['label'] = Variable<String>(label);
    if (!nullToAbsent || abbreviation != null) {
      map['abbreviation'] = Variable<String>(abbreviation);
    }
    if (!nullToAbsent || symbol != null) {
      map['symbol'] = Variable<String>(symbol);
    }
    if (!nullToAbsent || unit != null) {
      map['unit'] = Variable<String>(unit);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  MeasurementTemplateFieldsCompanion toCompanion(bool nullToAbsent) {
    return MeasurementTemplateFieldsCompanion(
      id: Value(id),
      templateId: Value(templateId),
      label: Value(label),
      abbreviation: abbreviation == null && nullToAbsent
          ? const Value.absent()
          : Value(abbreviation),
      symbol: symbol == null && nullToAbsent
          ? const Value.absent()
          : Value(symbol),
      unit: unit == null && nullToAbsent ? const Value.absent() : Value(unit),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      sortOrder: Value(sortOrder),
    );
  }

  factory MeasurementTemplateField.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MeasurementTemplateField(
      id: serializer.fromJson<String>(json['id']),
      templateId: serializer.fromJson<String>(json['templateId']),
      label: serializer.fromJson<String>(json['label']),
      abbreviation: serializer.fromJson<String?>(json['abbreviation']),
      symbol: serializer.fromJson<String?>(json['symbol']),
      unit: serializer.fromJson<String?>(json['unit']),
      note: serializer.fromJson<String?>(json['note']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'templateId': serializer.toJson<String>(templateId),
      'label': serializer.toJson<String>(label),
      'abbreviation': serializer.toJson<String?>(abbreviation),
      'symbol': serializer.toJson<String?>(symbol),
      'unit': serializer.toJson<String?>(unit),
      'note': serializer.toJson<String?>(note),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  MeasurementTemplateField copyWith({
    String? id,
    String? templateId,
    String? label,
    Value<String?> abbreviation = const Value.absent(),
    Value<String?> symbol = const Value.absent(),
    Value<String?> unit = const Value.absent(),
    Value<String?> note = const Value.absent(),
    int? sortOrder,
  }) => MeasurementTemplateField(
    id: id ?? this.id,
    templateId: templateId ?? this.templateId,
    label: label ?? this.label,
    abbreviation: abbreviation.present ? abbreviation.value : this.abbreviation,
    symbol: symbol.present ? symbol.value : this.symbol,
    unit: unit.present ? unit.value : this.unit,
    note: note.present ? note.value : this.note,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  MeasurementTemplateField copyWithCompanion(
    MeasurementTemplateFieldsCompanion data,
  ) {
    return MeasurementTemplateField(
      id: data.id.present ? data.id.value : this.id,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      label: data.label.present ? data.label.value : this.label,
      abbreviation: data.abbreviation.present
          ? data.abbreviation.value
          : this.abbreviation,
      symbol: data.symbol.present ? data.symbol.value : this.symbol,
      unit: data.unit.present ? data.unit.value : this.unit,
      note: data.note.present ? data.note.value : this.note,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementTemplateField(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('label: $label, ')
          ..write('abbreviation: $abbreviation, ')
          ..write('symbol: $symbol, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    templateId,
    label,
    abbreviation,
    symbol,
    unit,
    note,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MeasurementTemplateField &&
          other.id == this.id &&
          other.templateId == this.templateId &&
          other.label == this.label &&
          other.abbreviation == this.abbreviation &&
          other.symbol == this.symbol &&
          other.unit == this.unit &&
          other.note == this.note &&
          other.sortOrder == this.sortOrder);
}

class MeasurementTemplateFieldsCompanion
    extends UpdateCompanion<MeasurementTemplateField> {
  final Value<String> id;
  final Value<String> templateId;
  final Value<String> label;
  final Value<String?> abbreviation;
  final Value<String?> symbol;
  final Value<String?> unit;
  final Value<String?> note;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const MeasurementTemplateFieldsCompanion({
    this.id = const Value.absent(),
    this.templateId = const Value.absent(),
    this.label = const Value.absent(),
    this.abbreviation = const Value.absent(),
    this.symbol = const Value.absent(),
    this.unit = const Value.absent(),
    this.note = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeasurementTemplateFieldsCompanion.insert({
    required String id,
    required String templateId,
    required String label,
    this.abbreviation = const Value.absent(),
    this.symbol = const Value.absent(),
    this.unit = const Value.absent(),
    this.note = const Value.absent(),
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       templateId = Value(templateId),
       label = Value(label),
       sortOrder = Value(sortOrder);
  static Insertable<MeasurementTemplateField> custom({
    Expression<String>? id,
    Expression<String>? templateId,
    Expression<String>? label,
    Expression<String>? abbreviation,
    Expression<String>? symbol,
    Expression<String>? unit,
    Expression<String>? note,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateId != null) 'template_id': templateId,
      if (label != null) 'label': label,
      if (abbreviation != null) 'abbreviation': abbreviation,
      if (symbol != null) 'symbol': symbol,
      if (unit != null) 'unit': unit,
      if (note != null) 'note': note,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeasurementTemplateFieldsCompanion copyWith({
    Value<String>? id,
    Value<String>? templateId,
    Value<String>? label,
    Value<String?>? abbreviation,
    Value<String?>? symbol,
    Value<String?>? unit,
    Value<String?>? note,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return MeasurementTemplateFieldsCompanion(
      id: id ?? this.id,
      templateId: templateId ?? this.templateId,
      label: label ?? this.label,
      abbreviation: abbreviation ?? this.abbreviation,
      symbol: symbol ?? this.symbol,
      unit: unit ?? this.unit,
      note: note ?? this.note,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (abbreviation.present) {
      map['abbreviation'] = Variable<String>(abbreviation.value);
    }
    if (symbol.present) {
      map['symbol'] = Variable<String>(symbol.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementTemplateFieldsCompanion(')
          ..write('id: $id, ')
          ..write('templateId: $templateId, ')
          ..write('label: $label, ')
          ..write('abbreviation: $abbreviation, ')
          ..write('symbol: $symbol, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClientMeasurementsTable extends ClientMeasurements
    with TableInfo<$ClientMeasurementsTable, ClientMeasurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientMeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopIdMeta = const VerificationMeta(
    'workshopId',
  );
  @override
  late final GeneratedColumn<String> workshopId = GeneratedColumn<String>(
    'workshop_id',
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
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingCreate'),
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _garmentTypeIdMeta = const VerificationMeta(
    'garmentTypeId',
  );
  @override
  late final GeneratedColumn<String> garmentTypeId = GeneratedColumn<String>(
    'garment_type_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateNameSnapshotMeta =
      const VerificationMeta('templateNameSnapshot');
  @override
  late final GeneratedColumn<String> templateNameSnapshot =
      GeneratedColumn<String>(
        'template_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _garmentLabelSnapshotMeta =
      const VerificationMeta('garmentLabelSnapshot');
  @override
  late final GeneratedColumn<String> garmentLabelSnapshot =
      GeneratedColumn<String>(
        'garment_label_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _unitSnapshotMeta = const VerificationMeta(
    'unitSnapshot',
  );
  @override
  late final GeneratedColumn<String> unitSnapshot = GeneratedColumn<String>(
    'unit_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _conflictOfIdMeta = const VerificationMeta(
    'conflictOfId',
  );
  @override
  late final GeneratedColumn<String> conflictOfId = GeneratedColumn<String>(
    'conflict_of_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    clientId,
    garmentTypeId,
    templateId,
    orderId,
    takenAt,
    templateNameSnapshot,
    garmentLabelSnapshot,
    unitSnapshot,
    notes,
    conflictOfId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'client_measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClientMeasurement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workshop_id')) {
      context.handle(
        _workshopIdMeta,
        workshopId.isAcceptableOrUnknown(data['workshop_id']!, _workshopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workshopIdMeta);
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
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localUpdatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('garment_type_id')) {
      context.handle(
        _garmentTypeIdMeta,
        garmentTypeId.isAcceptableOrUnknown(
          data['garment_type_id']!,
          _garmentTypeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_garmentTypeIdMeta);
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('template_name_snapshot')) {
      context.handle(
        _templateNameSnapshotMeta,
        templateNameSnapshot.isAcceptableOrUnknown(
          data['template_name_snapshot']!,
          _templateNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateNameSnapshotMeta);
    }
    if (data.containsKey('garment_label_snapshot')) {
      context.handle(
        _garmentLabelSnapshotMeta,
        garmentLabelSnapshot.isAcceptableOrUnknown(
          data['garment_label_snapshot']!,
          _garmentLabelSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_garmentLabelSnapshotMeta);
    }
    if (data.containsKey('unit_snapshot')) {
      context.handle(
        _unitSnapshotMeta,
        unitSnapshot.isAcceptableOrUnknown(
          data['unit_snapshot']!,
          _unitSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitSnapshotMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('conflict_of_id')) {
      context.handle(
        _conflictOfIdMeta,
        conflictOfId.isAcceptableOrUnknown(
          data['conflict_of_id']!,
          _conflictOfIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientMeasurement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientMeasurement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workshopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      )!,
      garmentTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_type_id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      ),
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      ),
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      templateNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_name_snapshot'],
      )!,
      garmentLabelSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_label_snapshot'],
      )!,
      unitSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_snapshot'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      conflictOfId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conflict_of_id'],
      ),
    );
  }

  @override
  $ClientMeasurementsTable createAlias(String alias) {
    return $ClientMeasurementsTable(attachedDatabase, alias);
  }
}

class ClientMeasurement extends DataClass
    implements Insertable<ClientMeasurement> {
  /// UUID v4 généré sur l'appareil.
  final String id;

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  final String workshopId;
  final DateTime createdAt;

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  final DateTime? updatedAt;

  /// Dernière modification locale (aide à la résolution de conflits).
  final DateTime localUpdatedAt;

  /// null = actif ; date = dans la corbeille (suppression douce).
  final DateTime? deletedAt;
  final int version;

  /// Appareil auteur de la dernière modification.
  final String deviceId;

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  final String syncStatus;
  final String clientId;
  final String garmentTypeId;
  final String? templateId;
  final String? orderId;
  final DateTime takenAt;
  final String templateNameSnapshot;
  final String garmentLabelSnapshot;
  final String unitSnapshot;
  final String? notes;

  /// En cas de vrai conflit : la copie « perdante » est conservée et pointe
  /// vers la mesure d'origine (l'utilisateur est averti, rien n'est écrasé).
  final String? conflictOfId;
  const ClientMeasurement({
    required this.id,
    required this.workshopId,
    required this.createdAt,
    this.updatedAt,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.version,
    required this.deviceId,
    required this.syncStatus,
    required this.clientId,
    required this.garmentTypeId,
    this.templateId,
    this.orderId,
    required this.takenAt,
    required this.templateNameSnapshot,
    required this.garmentLabelSnapshot,
    required this.unitSnapshot,
    this.notes,
    this.conflictOfId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workshop_id'] = Variable<String>(workshopId);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_status'] = Variable<String>(syncStatus);
    map['client_id'] = Variable<String>(clientId);
    map['garment_type_id'] = Variable<String>(garmentTypeId);
    if (!nullToAbsent || templateId != null) {
      map['template_id'] = Variable<String>(templateId);
    }
    if (!nullToAbsent || orderId != null) {
      map['order_id'] = Variable<String>(orderId);
    }
    map['taken_at'] = Variable<DateTime>(takenAt);
    map['template_name_snapshot'] = Variable<String>(templateNameSnapshot);
    map['garment_label_snapshot'] = Variable<String>(garmentLabelSnapshot);
    map['unit_snapshot'] = Variable<String>(unitSnapshot);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || conflictOfId != null) {
      map['conflict_of_id'] = Variable<String>(conflictOfId);
    }
    return map;
  }

  ClientMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return ClientMeasurementsCompanion(
      id: Value(id),
      workshopId: Value(workshopId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      deviceId: Value(deviceId),
      syncStatus: Value(syncStatus),
      clientId: Value(clientId),
      garmentTypeId: Value(garmentTypeId),
      templateId: templateId == null && nullToAbsent
          ? const Value.absent()
          : Value(templateId),
      orderId: orderId == null && nullToAbsent
          ? const Value.absent()
          : Value(orderId),
      takenAt: Value(takenAt),
      templateNameSnapshot: Value(templateNameSnapshot),
      garmentLabelSnapshot: Value(garmentLabelSnapshot),
      unitSnapshot: Value(unitSnapshot),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      conflictOfId: conflictOfId == null && nullToAbsent
          ? const Value.absent()
          : Value(conflictOfId),
    );
  }

  factory ClientMeasurement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientMeasurement(
      id: serializer.fromJson<String>(json['id']),
      workshopId: serializer.fromJson<String>(json['workshopId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      clientId: serializer.fromJson<String>(json['clientId']),
      garmentTypeId: serializer.fromJson<String>(json['garmentTypeId']),
      templateId: serializer.fromJson<String?>(json['templateId']),
      orderId: serializer.fromJson<String?>(json['orderId']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      templateNameSnapshot: serializer.fromJson<String>(
        json['templateNameSnapshot'],
      ),
      garmentLabelSnapshot: serializer.fromJson<String>(
        json['garmentLabelSnapshot'],
      ),
      unitSnapshot: serializer.fromJson<String>(json['unitSnapshot']),
      notes: serializer.fromJson<String?>(json['notes']),
      conflictOfId: serializer.fromJson<String?>(json['conflictOfId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workshopId': serializer.toJson<String>(workshopId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'clientId': serializer.toJson<String>(clientId),
      'garmentTypeId': serializer.toJson<String>(garmentTypeId),
      'templateId': serializer.toJson<String?>(templateId),
      'orderId': serializer.toJson<String?>(orderId),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'templateNameSnapshot': serializer.toJson<String>(templateNameSnapshot),
      'garmentLabelSnapshot': serializer.toJson<String>(garmentLabelSnapshot),
      'unitSnapshot': serializer.toJson<String>(unitSnapshot),
      'notes': serializer.toJson<String?>(notes),
      'conflictOfId': serializer.toJson<String?>(conflictOfId),
    };
  }

  ClientMeasurement copyWith({
    String? id,
    String? workshopId,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? deviceId,
    String? syncStatus,
    String? clientId,
    String? garmentTypeId,
    Value<String?> templateId = const Value.absent(),
    Value<String?> orderId = const Value.absent(),
    DateTime? takenAt,
    String? templateNameSnapshot,
    String? garmentLabelSnapshot,
    String? unitSnapshot,
    Value<String?> notes = const Value.absent(),
    Value<String?> conflictOfId = const Value.absent(),
  }) => ClientMeasurement(
    id: id ?? this.id,
    workshopId: workshopId ?? this.workshopId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    deviceId: deviceId ?? this.deviceId,
    syncStatus: syncStatus ?? this.syncStatus,
    clientId: clientId ?? this.clientId,
    garmentTypeId: garmentTypeId ?? this.garmentTypeId,
    templateId: templateId.present ? templateId.value : this.templateId,
    orderId: orderId.present ? orderId.value : this.orderId,
    takenAt: takenAt ?? this.takenAt,
    templateNameSnapshot: templateNameSnapshot ?? this.templateNameSnapshot,
    garmentLabelSnapshot: garmentLabelSnapshot ?? this.garmentLabelSnapshot,
    unitSnapshot: unitSnapshot ?? this.unitSnapshot,
    notes: notes.present ? notes.value : this.notes,
    conflictOfId: conflictOfId.present ? conflictOfId.value : this.conflictOfId,
  );
  ClientMeasurement copyWithCompanion(ClientMeasurementsCompanion data) {
    return ClientMeasurement(
      id: data.id.present ? data.id.value : this.id,
      workshopId: data.workshopId.present
          ? data.workshopId.value
          : this.workshopId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      garmentTypeId: data.garmentTypeId.present
          ? data.garmentTypeId.value
          : this.garmentTypeId,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      templateNameSnapshot: data.templateNameSnapshot.present
          ? data.templateNameSnapshot.value
          : this.templateNameSnapshot,
      garmentLabelSnapshot: data.garmentLabelSnapshot.present
          ? data.garmentLabelSnapshot.value
          : this.garmentLabelSnapshot,
      unitSnapshot: data.unitSnapshot.present
          ? data.unitSnapshot.value
          : this.unitSnapshot,
      notes: data.notes.present ? data.notes.value : this.notes,
      conflictOfId: data.conflictOfId.present
          ? data.conflictOfId.value
          : this.conflictOfId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientMeasurement(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('clientId: $clientId, ')
          ..write('garmentTypeId: $garmentTypeId, ')
          ..write('templateId: $templateId, ')
          ..write('orderId: $orderId, ')
          ..write('takenAt: $takenAt, ')
          ..write('templateNameSnapshot: $templateNameSnapshot, ')
          ..write('garmentLabelSnapshot: $garmentLabelSnapshot, ')
          ..write('unitSnapshot: $unitSnapshot, ')
          ..write('notes: $notes, ')
          ..write('conflictOfId: $conflictOfId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    clientId,
    garmentTypeId,
    templateId,
    orderId,
    takenAt,
    templateNameSnapshot,
    garmentLabelSnapshot,
    unitSnapshot,
    notes,
    conflictOfId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientMeasurement &&
          other.id == this.id &&
          other.workshopId == this.workshopId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.deviceId == this.deviceId &&
          other.syncStatus == this.syncStatus &&
          other.clientId == this.clientId &&
          other.garmentTypeId == this.garmentTypeId &&
          other.templateId == this.templateId &&
          other.orderId == this.orderId &&
          other.takenAt == this.takenAt &&
          other.templateNameSnapshot == this.templateNameSnapshot &&
          other.garmentLabelSnapshot == this.garmentLabelSnapshot &&
          other.unitSnapshot == this.unitSnapshot &&
          other.notes == this.notes &&
          other.conflictOfId == this.conflictOfId);
}

class ClientMeasurementsCompanion extends UpdateCompanion<ClientMeasurement> {
  final Value<String> id;
  final Value<String> workshopId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> deviceId;
  final Value<String> syncStatus;
  final Value<String> clientId;
  final Value<String> garmentTypeId;
  final Value<String?> templateId;
  final Value<String?> orderId;
  final Value<DateTime> takenAt;
  final Value<String> templateNameSnapshot;
  final Value<String> garmentLabelSnapshot;
  final Value<String> unitSnapshot;
  final Value<String?> notes;
  final Value<String?> conflictOfId;
  final Value<int> rowid;
  const ClientMeasurementsCompanion({
    this.id = const Value.absent(),
    this.workshopId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.clientId = const Value.absent(),
    this.garmentTypeId = const Value.absent(),
    this.templateId = const Value.absent(),
    this.orderId = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.templateNameSnapshot = const Value.absent(),
    this.garmentLabelSnapshot = const Value.absent(),
    this.unitSnapshot = const Value.absent(),
    this.notes = const Value.absent(),
    this.conflictOfId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClientMeasurementsCompanion.insert({
    required String id,
    required String workshopId,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required DateTime localUpdatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String deviceId,
    this.syncStatus = const Value.absent(),
    required String clientId,
    required String garmentTypeId,
    this.templateId = const Value.absent(),
    this.orderId = const Value.absent(),
    required DateTime takenAt,
    required String templateNameSnapshot,
    required String garmentLabelSnapshot,
    required String unitSnapshot,
    this.notes = const Value.absent(),
    this.conflictOfId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workshopId = Value(workshopId),
       createdAt = Value(createdAt),
       localUpdatedAt = Value(localUpdatedAt),
       deviceId = Value(deviceId),
       clientId = Value(clientId),
       garmentTypeId = Value(garmentTypeId),
       takenAt = Value(takenAt),
       templateNameSnapshot = Value(templateNameSnapshot),
       garmentLabelSnapshot = Value(garmentLabelSnapshot),
       unitSnapshot = Value(unitSnapshot);
  static Insertable<ClientMeasurement> custom({
    Expression<String>? id,
    Expression<String>? workshopId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? deviceId,
    Expression<String>? syncStatus,
    Expression<String>? clientId,
    Expression<String>? garmentTypeId,
    Expression<String>? templateId,
    Expression<String>? orderId,
    Expression<DateTime>? takenAt,
    Expression<String>? templateNameSnapshot,
    Expression<String>? garmentLabelSnapshot,
    Expression<String>? unitSnapshot,
    Expression<String>? notes,
    Expression<String>? conflictOfId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workshopId != null) 'workshop_id': workshopId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (deviceId != null) 'device_id': deviceId,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (clientId != null) 'client_id': clientId,
      if (garmentTypeId != null) 'garment_type_id': garmentTypeId,
      if (templateId != null) 'template_id': templateId,
      if (orderId != null) 'order_id': orderId,
      if (takenAt != null) 'taken_at': takenAt,
      if (templateNameSnapshot != null)
        'template_name_snapshot': templateNameSnapshot,
      if (garmentLabelSnapshot != null)
        'garment_label_snapshot': garmentLabelSnapshot,
      if (unitSnapshot != null) 'unit_snapshot': unitSnapshot,
      if (notes != null) 'notes': notes,
      if (conflictOfId != null) 'conflict_of_id': conflictOfId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClientMeasurementsCompanion copyWith({
    Value<String>? id,
    Value<String>? workshopId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? deviceId,
    Value<String>? syncStatus,
    Value<String>? clientId,
    Value<String>? garmentTypeId,
    Value<String?>? templateId,
    Value<String?>? orderId,
    Value<DateTime>? takenAt,
    Value<String>? templateNameSnapshot,
    Value<String>? garmentLabelSnapshot,
    Value<String>? unitSnapshot,
    Value<String?>? notes,
    Value<String?>? conflictOfId,
    Value<int>? rowid,
  }) {
    return ClientMeasurementsCompanion(
      id: id ?? this.id,
      workshopId: workshopId ?? this.workshopId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      deviceId: deviceId ?? this.deviceId,
      syncStatus: syncStatus ?? this.syncStatus,
      clientId: clientId ?? this.clientId,
      garmentTypeId: garmentTypeId ?? this.garmentTypeId,
      templateId: templateId ?? this.templateId,
      orderId: orderId ?? this.orderId,
      takenAt: takenAt ?? this.takenAt,
      templateNameSnapshot: templateNameSnapshot ?? this.templateNameSnapshot,
      garmentLabelSnapshot: garmentLabelSnapshot ?? this.garmentLabelSnapshot,
      unitSnapshot: unitSnapshot ?? this.unitSnapshot,
      notes: notes ?? this.notes,
      conflictOfId: conflictOfId ?? this.conflictOfId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workshopId.present) {
      map['workshop_id'] = Variable<String>(workshopId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (garmentTypeId.present) {
      map['garment_type_id'] = Variable<String>(garmentTypeId.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (templateNameSnapshot.present) {
      map['template_name_snapshot'] = Variable<String>(
        templateNameSnapshot.value,
      );
    }
    if (garmentLabelSnapshot.present) {
      map['garment_label_snapshot'] = Variable<String>(
        garmentLabelSnapshot.value,
      );
    }
    if (unitSnapshot.present) {
      map['unit_snapshot'] = Variable<String>(unitSnapshot.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (conflictOfId.present) {
      map['conflict_of_id'] = Variable<String>(conflictOfId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientMeasurementsCompanion(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('clientId: $clientId, ')
          ..write('garmentTypeId: $garmentTypeId, ')
          ..write('templateId: $templateId, ')
          ..write('orderId: $orderId, ')
          ..write('takenAt: $takenAt, ')
          ..write('templateNameSnapshot: $templateNameSnapshot, ')
          ..write('garmentLabelSnapshot: $garmentLabelSnapshot, ')
          ..write('unitSnapshot: $unitSnapshot, ')
          ..write('notes: $notes, ')
          ..write('conflictOfId: $conflictOfId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClientMeasurementValuesTable extends ClientMeasurementValues
    with TableInfo<$ClientMeasurementValuesTable, ClientMeasurementValue> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientMeasurementValuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measurementIdMeta = const VerificationMeta(
    'measurementId',
  );
  @override
  late final GeneratedColumn<String> measurementId = GeneratedColumn<String>(
    'measurement_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES client_measurements (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fieldIdMeta = const VerificationMeta(
    'fieldId',
  );
  @override
  late final GeneratedColumn<String> fieldId = GeneratedColumn<String>(
    'field_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _labelSnapshotMeta = const VerificationMeta(
    'labelSnapshot',
  );
  @override
  late final GeneratedColumn<String> labelSnapshot = GeneratedColumn<String>(
    'label_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _abbreviationSnapshotMeta =
      const VerificationMeta('abbreviationSnapshot');
  @override
  late final GeneratedColumn<String> abbreviationSnapshot =
      GeneratedColumn<String>(
        'abbreviation_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _symbolSnapshotMeta = const VerificationMeta(
    'symbolSnapshot',
  );
  @override
  late final GeneratedColumn<String> symbolSnapshot = GeneratedColumn<String>(
    'symbol_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitSnapshotMeta = const VerificationMeta(
    'unitSnapshot',
  );
  @override
  late final GeneratedColumn<String> unitSnapshot = GeneratedColumn<String>(
    'unit_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valueTextMeta = const VerificationMeta(
    'valueText',
  );
  @override
  late final GeneratedColumn<String> valueText = GeneratedColumn<String>(
    'value_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    measurementId,
    fieldId,
    labelSnapshot,
    abbreviationSnapshot,
    symbolSnapshot,
    unitSnapshot,
    value,
    valueText,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'client_measurement_values';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClientMeasurementValue> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('measurement_id')) {
      context.handle(
        _measurementIdMeta,
        measurementId.isAcceptableOrUnknown(
          data['measurement_id']!,
          _measurementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measurementIdMeta);
    }
    if (data.containsKey('field_id')) {
      context.handle(
        _fieldIdMeta,
        fieldId.isAcceptableOrUnknown(data['field_id']!, _fieldIdMeta),
      );
    }
    if (data.containsKey('label_snapshot')) {
      context.handle(
        _labelSnapshotMeta,
        labelSnapshot.isAcceptableOrUnknown(
          data['label_snapshot']!,
          _labelSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_labelSnapshotMeta);
    }
    if (data.containsKey('abbreviation_snapshot')) {
      context.handle(
        _abbreviationSnapshotMeta,
        abbreviationSnapshot.isAcceptableOrUnknown(
          data['abbreviation_snapshot']!,
          _abbreviationSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('symbol_snapshot')) {
      context.handle(
        _symbolSnapshotMeta,
        symbolSnapshot.isAcceptableOrUnknown(
          data['symbol_snapshot']!,
          _symbolSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('unit_snapshot')) {
      context.handle(
        _unitSnapshotMeta,
        unitSnapshot.isAcceptableOrUnknown(
          data['unit_snapshot']!,
          _unitSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    if (data.containsKey('value_text')) {
      context.handle(
        _valueTextMeta,
        valueText.isAcceptableOrUnknown(data['value_text']!, _valueTextMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientMeasurementValue map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientMeasurementValue(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      measurementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurement_id'],
      )!,
      fieldId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_id'],
      ),
      labelSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label_snapshot'],
      )!,
      abbreviationSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}abbreviation_snapshot'],
      ),
      symbolSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol_snapshot'],
      ),
      unitSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_snapshot'],
      ),
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      ),
      valueText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_text'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $ClientMeasurementValuesTable createAlias(String alias) {
    return $ClientMeasurementValuesTable(attachedDatabase, alias);
  }
}

class ClientMeasurementValue extends DataClass
    implements Insertable<ClientMeasurementValue> {
  final String id;
  final String measurementId;
  final String? fieldId;
  final String labelSnapshot;
  final String? abbreviationSnapshot;
  final String? symbolSnapshot;
  final String? unitSnapshot;
  final double? value;
  final String? valueText;
  final int sortOrder;
  const ClientMeasurementValue({
    required this.id,
    required this.measurementId,
    this.fieldId,
    required this.labelSnapshot,
    this.abbreviationSnapshot,
    this.symbolSnapshot,
    this.unitSnapshot,
    this.value,
    this.valueText,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['measurement_id'] = Variable<String>(measurementId);
    if (!nullToAbsent || fieldId != null) {
      map['field_id'] = Variable<String>(fieldId);
    }
    map['label_snapshot'] = Variable<String>(labelSnapshot);
    if (!nullToAbsent || abbreviationSnapshot != null) {
      map['abbreviation_snapshot'] = Variable<String>(abbreviationSnapshot);
    }
    if (!nullToAbsent || symbolSnapshot != null) {
      map['symbol_snapshot'] = Variable<String>(symbolSnapshot);
    }
    if (!nullToAbsent || unitSnapshot != null) {
      map['unit_snapshot'] = Variable<String>(unitSnapshot);
    }
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<double>(value);
    }
    if (!nullToAbsent || valueText != null) {
      map['value_text'] = Variable<String>(valueText);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  ClientMeasurementValuesCompanion toCompanion(bool nullToAbsent) {
    return ClientMeasurementValuesCompanion(
      id: Value(id),
      measurementId: Value(measurementId),
      fieldId: fieldId == null && nullToAbsent
          ? const Value.absent()
          : Value(fieldId),
      labelSnapshot: Value(labelSnapshot),
      abbreviationSnapshot: abbreviationSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(abbreviationSnapshot),
      symbolSnapshot: symbolSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(symbolSnapshot),
      unitSnapshot: unitSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(unitSnapshot),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
      valueText: valueText == null && nullToAbsent
          ? const Value.absent()
          : Value(valueText),
      sortOrder: Value(sortOrder),
    );
  }

  factory ClientMeasurementValue.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientMeasurementValue(
      id: serializer.fromJson<String>(json['id']),
      measurementId: serializer.fromJson<String>(json['measurementId']),
      fieldId: serializer.fromJson<String?>(json['fieldId']),
      labelSnapshot: serializer.fromJson<String>(json['labelSnapshot']),
      abbreviationSnapshot: serializer.fromJson<String?>(
        json['abbreviationSnapshot'],
      ),
      symbolSnapshot: serializer.fromJson<String?>(json['symbolSnapshot']),
      unitSnapshot: serializer.fromJson<String?>(json['unitSnapshot']),
      value: serializer.fromJson<double?>(json['value']),
      valueText: serializer.fromJson<String?>(json['valueText']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'measurementId': serializer.toJson<String>(measurementId),
      'fieldId': serializer.toJson<String?>(fieldId),
      'labelSnapshot': serializer.toJson<String>(labelSnapshot),
      'abbreviationSnapshot': serializer.toJson<String?>(abbreviationSnapshot),
      'symbolSnapshot': serializer.toJson<String?>(symbolSnapshot),
      'unitSnapshot': serializer.toJson<String?>(unitSnapshot),
      'value': serializer.toJson<double?>(value),
      'valueText': serializer.toJson<String?>(valueText),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  ClientMeasurementValue copyWith({
    String? id,
    String? measurementId,
    Value<String?> fieldId = const Value.absent(),
    String? labelSnapshot,
    Value<String?> abbreviationSnapshot = const Value.absent(),
    Value<String?> symbolSnapshot = const Value.absent(),
    Value<String?> unitSnapshot = const Value.absent(),
    Value<double?> value = const Value.absent(),
    Value<String?> valueText = const Value.absent(),
    int? sortOrder,
  }) => ClientMeasurementValue(
    id: id ?? this.id,
    measurementId: measurementId ?? this.measurementId,
    fieldId: fieldId.present ? fieldId.value : this.fieldId,
    labelSnapshot: labelSnapshot ?? this.labelSnapshot,
    abbreviationSnapshot: abbreviationSnapshot.present
        ? abbreviationSnapshot.value
        : this.abbreviationSnapshot,
    symbolSnapshot: symbolSnapshot.present
        ? symbolSnapshot.value
        : this.symbolSnapshot,
    unitSnapshot: unitSnapshot.present ? unitSnapshot.value : this.unitSnapshot,
    value: value.present ? value.value : this.value,
    valueText: valueText.present ? valueText.value : this.valueText,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ClientMeasurementValue copyWithCompanion(
    ClientMeasurementValuesCompanion data,
  ) {
    return ClientMeasurementValue(
      id: data.id.present ? data.id.value : this.id,
      measurementId: data.measurementId.present
          ? data.measurementId.value
          : this.measurementId,
      fieldId: data.fieldId.present ? data.fieldId.value : this.fieldId,
      labelSnapshot: data.labelSnapshot.present
          ? data.labelSnapshot.value
          : this.labelSnapshot,
      abbreviationSnapshot: data.abbreviationSnapshot.present
          ? data.abbreviationSnapshot.value
          : this.abbreviationSnapshot,
      symbolSnapshot: data.symbolSnapshot.present
          ? data.symbolSnapshot.value
          : this.symbolSnapshot,
      unitSnapshot: data.unitSnapshot.present
          ? data.unitSnapshot.value
          : this.unitSnapshot,
      value: data.value.present ? data.value.value : this.value,
      valueText: data.valueText.present ? data.valueText.value : this.valueText,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientMeasurementValue(')
          ..write('id: $id, ')
          ..write('measurementId: $measurementId, ')
          ..write('fieldId: $fieldId, ')
          ..write('labelSnapshot: $labelSnapshot, ')
          ..write('abbreviationSnapshot: $abbreviationSnapshot, ')
          ..write('symbolSnapshot: $symbolSnapshot, ')
          ..write('unitSnapshot: $unitSnapshot, ')
          ..write('value: $value, ')
          ..write('valueText: $valueText, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    measurementId,
    fieldId,
    labelSnapshot,
    abbreviationSnapshot,
    symbolSnapshot,
    unitSnapshot,
    value,
    valueText,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientMeasurementValue &&
          other.id == this.id &&
          other.measurementId == this.measurementId &&
          other.fieldId == this.fieldId &&
          other.labelSnapshot == this.labelSnapshot &&
          other.abbreviationSnapshot == this.abbreviationSnapshot &&
          other.symbolSnapshot == this.symbolSnapshot &&
          other.unitSnapshot == this.unitSnapshot &&
          other.value == this.value &&
          other.valueText == this.valueText &&
          other.sortOrder == this.sortOrder);
}

class ClientMeasurementValuesCompanion
    extends UpdateCompanion<ClientMeasurementValue> {
  final Value<String> id;
  final Value<String> measurementId;
  final Value<String?> fieldId;
  final Value<String> labelSnapshot;
  final Value<String?> abbreviationSnapshot;
  final Value<String?> symbolSnapshot;
  final Value<String?> unitSnapshot;
  final Value<double?> value;
  final Value<String?> valueText;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const ClientMeasurementValuesCompanion({
    this.id = const Value.absent(),
    this.measurementId = const Value.absent(),
    this.fieldId = const Value.absent(),
    this.labelSnapshot = const Value.absent(),
    this.abbreviationSnapshot = const Value.absent(),
    this.symbolSnapshot = const Value.absent(),
    this.unitSnapshot = const Value.absent(),
    this.value = const Value.absent(),
    this.valueText = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClientMeasurementValuesCompanion.insert({
    required String id,
    required String measurementId,
    this.fieldId = const Value.absent(),
    required String labelSnapshot,
    this.abbreviationSnapshot = const Value.absent(),
    this.symbolSnapshot = const Value.absent(),
    this.unitSnapshot = const Value.absent(),
    this.value = const Value.absent(),
    this.valueText = const Value.absent(),
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       measurementId = Value(measurementId),
       labelSnapshot = Value(labelSnapshot),
       sortOrder = Value(sortOrder);
  static Insertable<ClientMeasurementValue> custom({
    Expression<String>? id,
    Expression<String>? measurementId,
    Expression<String>? fieldId,
    Expression<String>? labelSnapshot,
    Expression<String>? abbreviationSnapshot,
    Expression<String>? symbolSnapshot,
    Expression<String>? unitSnapshot,
    Expression<double>? value,
    Expression<String>? valueText,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (measurementId != null) 'measurement_id': measurementId,
      if (fieldId != null) 'field_id': fieldId,
      if (labelSnapshot != null) 'label_snapshot': labelSnapshot,
      if (abbreviationSnapshot != null)
        'abbreviation_snapshot': abbreviationSnapshot,
      if (symbolSnapshot != null) 'symbol_snapshot': symbolSnapshot,
      if (unitSnapshot != null) 'unit_snapshot': unitSnapshot,
      if (value != null) 'value': value,
      if (valueText != null) 'value_text': valueText,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClientMeasurementValuesCompanion copyWith({
    Value<String>? id,
    Value<String>? measurementId,
    Value<String?>? fieldId,
    Value<String>? labelSnapshot,
    Value<String?>? abbreviationSnapshot,
    Value<String?>? symbolSnapshot,
    Value<String?>? unitSnapshot,
    Value<double?>? value,
    Value<String?>? valueText,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return ClientMeasurementValuesCompanion(
      id: id ?? this.id,
      measurementId: measurementId ?? this.measurementId,
      fieldId: fieldId ?? this.fieldId,
      labelSnapshot: labelSnapshot ?? this.labelSnapshot,
      abbreviationSnapshot: abbreviationSnapshot ?? this.abbreviationSnapshot,
      symbolSnapshot: symbolSnapshot ?? this.symbolSnapshot,
      unitSnapshot: unitSnapshot ?? this.unitSnapshot,
      value: value ?? this.value,
      valueText: valueText ?? this.valueText,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (measurementId.present) {
      map['measurement_id'] = Variable<String>(measurementId.value);
    }
    if (fieldId.present) {
      map['field_id'] = Variable<String>(fieldId.value);
    }
    if (labelSnapshot.present) {
      map['label_snapshot'] = Variable<String>(labelSnapshot.value);
    }
    if (abbreviationSnapshot.present) {
      map['abbreviation_snapshot'] = Variable<String>(
        abbreviationSnapshot.value,
      );
    }
    if (symbolSnapshot.present) {
      map['symbol_snapshot'] = Variable<String>(symbolSnapshot.value);
    }
    if (unitSnapshot.present) {
      map['unit_snapshot'] = Variable<String>(unitSnapshot.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (valueText.present) {
      map['value_text'] = Variable<String>(valueText.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientMeasurementValuesCompanion(')
          ..write('id: $id, ')
          ..write('measurementId: $measurementId, ')
          ..write('fieldId: $fieldId, ')
          ..write('labelSnapshot: $labelSnapshot, ')
          ..write('abbreviationSnapshot: $abbreviationSnapshot, ')
          ..write('symbolSnapshot: $symbolSnapshot, ')
          ..write('unitSnapshot: $unitSnapshot, ')
          ..write('value: $value, ')
          ..write('valueText: $valueText, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrdersTable extends Orders with TableInfo<$OrdersTable, Order> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopIdMeta = const VerificationMeta(
    'workshopId',
  );
  @override
  late final GeneratedColumn<String> workshopId = GeneratedColumn<String>(
    'workshop_id',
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
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingCreate'),
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _garmentTypeIdMeta = const VerificationMeta(
    'garmentTypeId',
  );
  @override
  late final GeneratedColumn<String> garmentTypeId = GeneratedColumn<String>(
    'garment_type_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _garmentLabelSnapshotMeta =
      const VerificationMeta('garmentLabelSnapshot');
  @override
  late final GeneratedColumn<String> garmentLabelSnapshot =
      GeneratedColumn<String>(
        'garment_label_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _categoryKeyMeta = const VerificationMeta(
    'categoryKey',
  );
  @override
  late final GeneratedColumn<String> categoryKey = GeneratedColumn<String>(
    'category_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measurementIdMeta = const VerificationMeta(
    'measurementId',
  );
  @override
  late final GeneratedColumn<String> measurementId = GeneratedColumn<String>(
    'measurement_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _totalAmountMeta = const VerificationMeta(
    'totalAmount',
  );
  @override
  late final GeneratedColumn<int> totalAmount = GeneratedColumn<int>(
    'total_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('XAF'),
  );
  static const VerificationMeta _orderDayMeta = const VerificationMeta(
    'orderDay',
  );
  @override
  late final GeneratedColumn<String> orderDay = GeneratedColumn<String>(
    'order_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryDayMeta = const VerificationMeta(
    'deliveryDay',
  );
  @override
  late final GeneratedColumn<String> deliveryDay = GeneratedColumn<String>(
    'delivery_day',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deliveryTimeMeta = const VerificationMeta(
    'deliveryTime',
  );
  @override
  late final GeneratedColumn<String> deliveryTime = GeneratedColumn<String>(
    'delivery_time',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    clientId,
    garmentTypeId,
    garmentLabelSnapshot,
    categoryKey,
    measurementId,
    status,
    totalAmount,
    currency,
    orderDay,
    deliveryDay,
    deliveryTime,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Order> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workshop_id')) {
      context.handle(
        _workshopIdMeta,
        workshopId.isAcceptableOrUnknown(data['workshop_id']!, _workshopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workshopIdMeta);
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
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localUpdatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('garment_type_id')) {
      context.handle(
        _garmentTypeIdMeta,
        garmentTypeId.isAcceptableOrUnknown(
          data['garment_type_id']!,
          _garmentTypeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_garmentTypeIdMeta);
    }
    if (data.containsKey('garment_label_snapshot')) {
      context.handle(
        _garmentLabelSnapshotMeta,
        garmentLabelSnapshot.isAcceptableOrUnknown(
          data['garment_label_snapshot']!,
          _garmentLabelSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_garmentLabelSnapshotMeta);
    }
    if (data.containsKey('category_key')) {
      context.handle(
        _categoryKeyMeta,
        categoryKey.isAcceptableOrUnknown(
          data['category_key']!,
          _categoryKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoryKeyMeta);
    }
    if (data.containsKey('measurement_id')) {
      context.handle(
        _measurementIdMeta,
        measurementId.isAcceptableOrUnknown(
          data['measurement_id']!,
          _measurementIdMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('total_amount')) {
      context.handle(
        _totalAmountMeta,
        totalAmount.isAcceptableOrUnknown(
          data['total_amount']!,
          _totalAmountMeta,
        ),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('order_day')) {
      context.handle(
        _orderDayMeta,
        orderDay.isAcceptableOrUnknown(data['order_day']!, _orderDayMeta),
      );
    } else if (isInserting) {
      context.missing(_orderDayMeta);
    }
    if (data.containsKey('delivery_day')) {
      context.handle(
        _deliveryDayMeta,
        deliveryDay.isAcceptableOrUnknown(
          data['delivery_day']!,
          _deliveryDayMeta,
        ),
      );
    }
    if (data.containsKey('delivery_time')) {
      context.handle(
        _deliveryTimeMeta,
        deliveryTime.isAcceptableOrUnknown(
          data['delivery_time']!,
          _deliveryTimeMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Order map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Order(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workshopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      )!,
      garmentTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_type_id'],
      )!,
      garmentLabelSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_label_snapshot'],
      )!,
      categoryKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_key'],
      )!,
      measurementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurement_id'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      totalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_amount'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      orderDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_day'],
      )!,
      deliveryDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_day'],
      ),
      deliveryTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_time'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $OrdersTable createAlias(String alias) {
    return $OrdersTable(attachedDatabase, alias);
  }
}

class Order extends DataClass implements Insertable<Order> {
  /// UUID v4 généré sur l'appareil.
  final String id;

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  final String workshopId;
  final DateTime createdAt;

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  final DateTime? updatedAt;

  /// Dernière modification locale (aide à la résolution de conflits).
  final DateTime localUpdatedAt;

  /// null = actif ; date = dans la corbeille (suppression douce).
  final DateTime? deletedAt;
  final int version;

  /// Appareil auteur de la dernière modification.
  final String deviceId;

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  final String syncStatus;
  final String clientId;
  final String garmentTypeId;
  final String garmentLabelSnapshot;
  final String categoryKey;
  final String? measurementId;

  /// pending | inProgress | fitting | ready | delivered | cancelled
  final String status;
  final int totalAmount;
  final String currency;
  final String orderDay;
  final String? deliveryDay;
  final String? deliveryTime;
  final String? notes;
  const Order({
    required this.id,
    required this.workshopId,
    required this.createdAt,
    this.updatedAt,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.version,
    required this.deviceId,
    required this.syncStatus,
    required this.clientId,
    required this.garmentTypeId,
    required this.garmentLabelSnapshot,
    required this.categoryKey,
    this.measurementId,
    required this.status,
    required this.totalAmount,
    required this.currency,
    required this.orderDay,
    this.deliveryDay,
    this.deliveryTime,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workshop_id'] = Variable<String>(workshopId);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_status'] = Variable<String>(syncStatus);
    map['client_id'] = Variable<String>(clientId);
    map['garment_type_id'] = Variable<String>(garmentTypeId);
    map['garment_label_snapshot'] = Variable<String>(garmentLabelSnapshot);
    map['category_key'] = Variable<String>(categoryKey);
    if (!nullToAbsent || measurementId != null) {
      map['measurement_id'] = Variable<String>(measurementId);
    }
    map['status'] = Variable<String>(status);
    map['total_amount'] = Variable<int>(totalAmount);
    map['currency'] = Variable<String>(currency);
    map['order_day'] = Variable<String>(orderDay);
    if (!nullToAbsent || deliveryDay != null) {
      map['delivery_day'] = Variable<String>(deliveryDay);
    }
    if (!nullToAbsent || deliveryTime != null) {
      map['delivery_time'] = Variable<String>(deliveryTime);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  OrdersCompanion toCompanion(bool nullToAbsent) {
    return OrdersCompanion(
      id: Value(id),
      workshopId: Value(workshopId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      deviceId: Value(deviceId),
      syncStatus: Value(syncStatus),
      clientId: Value(clientId),
      garmentTypeId: Value(garmentTypeId),
      garmentLabelSnapshot: Value(garmentLabelSnapshot),
      categoryKey: Value(categoryKey),
      measurementId: measurementId == null && nullToAbsent
          ? const Value.absent()
          : Value(measurementId),
      status: Value(status),
      totalAmount: Value(totalAmount),
      currency: Value(currency),
      orderDay: Value(orderDay),
      deliveryDay: deliveryDay == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryDay),
      deliveryTime: deliveryTime == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryTime),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Order.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Order(
      id: serializer.fromJson<String>(json['id']),
      workshopId: serializer.fromJson<String>(json['workshopId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      clientId: serializer.fromJson<String>(json['clientId']),
      garmentTypeId: serializer.fromJson<String>(json['garmentTypeId']),
      garmentLabelSnapshot: serializer.fromJson<String>(
        json['garmentLabelSnapshot'],
      ),
      categoryKey: serializer.fromJson<String>(json['categoryKey']),
      measurementId: serializer.fromJson<String?>(json['measurementId']),
      status: serializer.fromJson<String>(json['status']),
      totalAmount: serializer.fromJson<int>(json['totalAmount']),
      currency: serializer.fromJson<String>(json['currency']),
      orderDay: serializer.fromJson<String>(json['orderDay']),
      deliveryDay: serializer.fromJson<String?>(json['deliveryDay']),
      deliveryTime: serializer.fromJson<String?>(json['deliveryTime']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workshopId': serializer.toJson<String>(workshopId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'clientId': serializer.toJson<String>(clientId),
      'garmentTypeId': serializer.toJson<String>(garmentTypeId),
      'garmentLabelSnapshot': serializer.toJson<String>(garmentLabelSnapshot),
      'categoryKey': serializer.toJson<String>(categoryKey),
      'measurementId': serializer.toJson<String?>(measurementId),
      'status': serializer.toJson<String>(status),
      'totalAmount': serializer.toJson<int>(totalAmount),
      'currency': serializer.toJson<String>(currency),
      'orderDay': serializer.toJson<String>(orderDay),
      'deliveryDay': serializer.toJson<String?>(deliveryDay),
      'deliveryTime': serializer.toJson<String?>(deliveryTime),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Order copyWith({
    String? id,
    String? workshopId,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? deviceId,
    String? syncStatus,
    String? clientId,
    String? garmentTypeId,
    String? garmentLabelSnapshot,
    String? categoryKey,
    Value<String?> measurementId = const Value.absent(),
    String? status,
    int? totalAmount,
    String? currency,
    String? orderDay,
    Value<String?> deliveryDay = const Value.absent(),
    Value<String?> deliveryTime = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => Order(
    id: id ?? this.id,
    workshopId: workshopId ?? this.workshopId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    deviceId: deviceId ?? this.deviceId,
    syncStatus: syncStatus ?? this.syncStatus,
    clientId: clientId ?? this.clientId,
    garmentTypeId: garmentTypeId ?? this.garmentTypeId,
    garmentLabelSnapshot: garmentLabelSnapshot ?? this.garmentLabelSnapshot,
    categoryKey: categoryKey ?? this.categoryKey,
    measurementId: measurementId.present
        ? measurementId.value
        : this.measurementId,
    status: status ?? this.status,
    totalAmount: totalAmount ?? this.totalAmount,
    currency: currency ?? this.currency,
    orderDay: orderDay ?? this.orderDay,
    deliveryDay: deliveryDay.present ? deliveryDay.value : this.deliveryDay,
    deliveryTime: deliveryTime.present ? deliveryTime.value : this.deliveryTime,
    notes: notes.present ? notes.value : this.notes,
  );
  Order copyWithCompanion(OrdersCompanion data) {
    return Order(
      id: data.id.present ? data.id.value : this.id,
      workshopId: data.workshopId.present
          ? data.workshopId.value
          : this.workshopId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      garmentTypeId: data.garmentTypeId.present
          ? data.garmentTypeId.value
          : this.garmentTypeId,
      garmentLabelSnapshot: data.garmentLabelSnapshot.present
          ? data.garmentLabelSnapshot.value
          : this.garmentLabelSnapshot,
      categoryKey: data.categoryKey.present
          ? data.categoryKey.value
          : this.categoryKey,
      measurementId: data.measurementId.present
          ? data.measurementId.value
          : this.measurementId,
      status: data.status.present ? data.status.value : this.status,
      totalAmount: data.totalAmount.present
          ? data.totalAmount.value
          : this.totalAmount,
      currency: data.currency.present ? data.currency.value : this.currency,
      orderDay: data.orderDay.present ? data.orderDay.value : this.orderDay,
      deliveryDay: data.deliveryDay.present
          ? data.deliveryDay.value
          : this.deliveryDay,
      deliveryTime: data.deliveryTime.present
          ? data.deliveryTime.value
          : this.deliveryTime,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Order(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('clientId: $clientId, ')
          ..write('garmentTypeId: $garmentTypeId, ')
          ..write('garmentLabelSnapshot: $garmentLabelSnapshot, ')
          ..write('categoryKey: $categoryKey, ')
          ..write('measurementId: $measurementId, ')
          ..write('status: $status, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('currency: $currency, ')
          ..write('orderDay: $orderDay, ')
          ..write('deliveryDay: $deliveryDay, ')
          ..write('deliveryTime: $deliveryTime, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    clientId,
    garmentTypeId,
    garmentLabelSnapshot,
    categoryKey,
    measurementId,
    status,
    totalAmount,
    currency,
    orderDay,
    deliveryDay,
    deliveryTime,
    notes,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Order &&
          other.id == this.id &&
          other.workshopId == this.workshopId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.deviceId == this.deviceId &&
          other.syncStatus == this.syncStatus &&
          other.clientId == this.clientId &&
          other.garmentTypeId == this.garmentTypeId &&
          other.garmentLabelSnapshot == this.garmentLabelSnapshot &&
          other.categoryKey == this.categoryKey &&
          other.measurementId == this.measurementId &&
          other.status == this.status &&
          other.totalAmount == this.totalAmount &&
          other.currency == this.currency &&
          other.orderDay == this.orderDay &&
          other.deliveryDay == this.deliveryDay &&
          other.deliveryTime == this.deliveryTime &&
          other.notes == this.notes);
}

class OrdersCompanion extends UpdateCompanion<Order> {
  final Value<String> id;
  final Value<String> workshopId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> deviceId;
  final Value<String> syncStatus;
  final Value<String> clientId;
  final Value<String> garmentTypeId;
  final Value<String> garmentLabelSnapshot;
  final Value<String> categoryKey;
  final Value<String?> measurementId;
  final Value<String> status;
  final Value<int> totalAmount;
  final Value<String> currency;
  final Value<String> orderDay;
  final Value<String?> deliveryDay;
  final Value<String?> deliveryTime;
  final Value<String?> notes;
  final Value<int> rowid;
  const OrdersCompanion({
    this.id = const Value.absent(),
    this.workshopId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.clientId = const Value.absent(),
    this.garmentTypeId = const Value.absent(),
    this.garmentLabelSnapshot = const Value.absent(),
    this.categoryKey = const Value.absent(),
    this.measurementId = const Value.absent(),
    this.status = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.currency = const Value.absent(),
    this.orderDay = const Value.absent(),
    this.deliveryDay = const Value.absent(),
    this.deliveryTime = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrdersCompanion.insert({
    required String id,
    required String workshopId,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required DateTime localUpdatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String deviceId,
    this.syncStatus = const Value.absent(),
    required String clientId,
    required String garmentTypeId,
    required String garmentLabelSnapshot,
    required String categoryKey,
    this.measurementId = const Value.absent(),
    this.status = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.currency = const Value.absent(),
    required String orderDay,
    this.deliveryDay = const Value.absent(),
    this.deliveryTime = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workshopId = Value(workshopId),
       createdAt = Value(createdAt),
       localUpdatedAt = Value(localUpdatedAt),
       deviceId = Value(deviceId),
       clientId = Value(clientId),
       garmentTypeId = Value(garmentTypeId),
       garmentLabelSnapshot = Value(garmentLabelSnapshot),
       categoryKey = Value(categoryKey),
       orderDay = Value(orderDay);
  static Insertable<Order> custom({
    Expression<String>? id,
    Expression<String>? workshopId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? deviceId,
    Expression<String>? syncStatus,
    Expression<String>? clientId,
    Expression<String>? garmentTypeId,
    Expression<String>? garmentLabelSnapshot,
    Expression<String>? categoryKey,
    Expression<String>? measurementId,
    Expression<String>? status,
    Expression<int>? totalAmount,
    Expression<String>? currency,
    Expression<String>? orderDay,
    Expression<String>? deliveryDay,
    Expression<String>? deliveryTime,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workshopId != null) 'workshop_id': workshopId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (deviceId != null) 'device_id': deviceId,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (clientId != null) 'client_id': clientId,
      if (garmentTypeId != null) 'garment_type_id': garmentTypeId,
      if (garmentLabelSnapshot != null)
        'garment_label_snapshot': garmentLabelSnapshot,
      if (categoryKey != null) 'category_key': categoryKey,
      if (measurementId != null) 'measurement_id': measurementId,
      if (status != null) 'status': status,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (currency != null) 'currency': currency,
      if (orderDay != null) 'order_day': orderDay,
      if (deliveryDay != null) 'delivery_day': deliveryDay,
      if (deliveryTime != null) 'delivery_time': deliveryTime,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrdersCompanion copyWith({
    Value<String>? id,
    Value<String>? workshopId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? deviceId,
    Value<String>? syncStatus,
    Value<String>? clientId,
    Value<String>? garmentTypeId,
    Value<String>? garmentLabelSnapshot,
    Value<String>? categoryKey,
    Value<String?>? measurementId,
    Value<String>? status,
    Value<int>? totalAmount,
    Value<String>? currency,
    Value<String>? orderDay,
    Value<String?>? deliveryDay,
    Value<String?>? deliveryTime,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return OrdersCompanion(
      id: id ?? this.id,
      workshopId: workshopId ?? this.workshopId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      deviceId: deviceId ?? this.deviceId,
      syncStatus: syncStatus ?? this.syncStatus,
      clientId: clientId ?? this.clientId,
      garmentTypeId: garmentTypeId ?? this.garmentTypeId,
      garmentLabelSnapshot: garmentLabelSnapshot ?? this.garmentLabelSnapshot,
      categoryKey: categoryKey ?? this.categoryKey,
      measurementId: measurementId ?? this.measurementId,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      currency: currency ?? this.currency,
      orderDay: orderDay ?? this.orderDay,
      deliveryDay: deliveryDay ?? this.deliveryDay,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workshopId.present) {
      map['workshop_id'] = Variable<String>(workshopId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (garmentTypeId.present) {
      map['garment_type_id'] = Variable<String>(garmentTypeId.value);
    }
    if (garmentLabelSnapshot.present) {
      map['garment_label_snapshot'] = Variable<String>(
        garmentLabelSnapshot.value,
      );
    }
    if (categoryKey.present) {
      map['category_key'] = Variable<String>(categoryKey.value);
    }
    if (measurementId.present) {
      map['measurement_id'] = Variable<String>(measurementId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<int>(totalAmount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (orderDay.present) {
      map['order_day'] = Variable<String>(orderDay.value);
    }
    if (deliveryDay.present) {
      map['delivery_day'] = Variable<String>(deliveryDay.value);
    }
    if (deliveryTime.present) {
      map['delivery_time'] = Variable<String>(deliveryTime.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdersCompanion(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('clientId: $clientId, ')
          ..write('garmentTypeId: $garmentTypeId, ')
          ..write('garmentLabelSnapshot: $garmentLabelSnapshot, ')
          ..write('categoryKey: $categoryKey, ')
          ..write('measurementId: $measurementId, ')
          ..write('status: $status, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('currency: $currency, ')
          ..write('orderDay: $orderDay, ')
          ..write('deliveryDay: $deliveryDay, ')
          ..write('deliveryTime: $deliveryTime, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrderFittingsTable extends OrderFittings
    with TableInfo<$OrderFittingsTable, OrderFitting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrderFittingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopIdMeta = const VerificationMeta(
    'workshopId',
  );
  @override
  late final GeneratedColumn<String> workshopId = GeneratedColumn<String>(
    'workshop_id',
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
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingCreate'),
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fittingDayMeta = const VerificationMeta(
    'fittingDay',
  );
  @override
  late final GeneratedColumn<String> fittingDay = GeneratedColumn<String>(
    'fitting_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fittingTimeMeta = const VerificationMeta(
    'fittingTime',
  );
  @override
  late final GeneratedColumn<String> fittingTime = GeneratedColumn<String>(
    'fitting_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<DateTime> doneAt = GeneratedColumn<DateTime>(
    'done_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    orderId,
    fittingDay,
    fittingTime,
    note,
    doneAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'order_fittings';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrderFitting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workshop_id')) {
      context.handle(
        _workshopIdMeta,
        workshopId.isAcceptableOrUnknown(data['workshop_id']!, _workshopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workshopIdMeta);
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
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localUpdatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('fitting_day')) {
      context.handle(
        _fittingDayMeta,
        fittingDay.isAcceptableOrUnknown(data['fitting_day']!, _fittingDayMeta),
      );
    } else if (isInserting) {
      context.missing(_fittingDayMeta);
    }
    if (data.containsKey('fitting_time')) {
      context.handle(
        _fittingTimeMeta,
        fittingTime.isAcceptableOrUnknown(
          data['fitting_time']!,
          _fittingTimeMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('done_at')) {
      context.handle(
        _doneAtMeta,
        doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderFitting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderFitting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workshopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      )!,
      fittingDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fitting_day'],
      )!,
      fittingTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fitting_time'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      doneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}done_at'],
      ),
    );
  }

  @override
  $OrderFittingsTable createAlias(String alias) {
    return $OrderFittingsTable(attachedDatabase, alias);
  }
}

class OrderFitting extends DataClass implements Insertable<OrderFitting> {
  /// UUID v4 généré sur l'appareil.
  final String id;

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  final String workshopId;
  final DateTime createdAt;

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  final DateTime? updatedAt;

  /// Dernière modification locale (aide à la résolution de conflits).
  final DateTime localUpdatedAt;

  /// null = actif ; date = dans la corbeille (suppression douce).
  final DateTime? deletedAt;
  final int version;

  /// Appareil auteur de la dernière modification.
  final String deviceId;

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  final String syncStatus;
  final String orderId;
  final String fittingDay;
  final String? fittingTime;
  final String? note;
  final DateTime? doneAt;
  const OrderFitting({
    required this.id,
    required this.workshopId,
    required this.createdAt,
    this.updatedAt,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.version,
    required this.deviceId,
    required this.syncStatus,
    required this.orderId,
    required this.fittingDay,
    this.fittingTime,
    this.note,
    this.doneAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workshop_id'] = Variable<String>(workshopId);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_status'] = Variable<String>(syncStatus);
    map['order_id'] = Variable<String>(orderId);
    map['fitting_day'] = Variable<String>(fittingDay);
    if (!nullToAbsent || fittingTime != null) {
      map['fitting_time'] = Variable<String>(fittingTime);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || doneAt != null) {
      map['done_at'] = Variable<DateTime>(doneAt);
    }
    return map;
  }

  OrderFittingsCompanion toCompanion(bool nullToAbsent) {
    return OrderFittingsCompanion(
      id: Value(id),
      workshopId: Value(workshopId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      deviceId: Value(deviceId),
      syncStatus: Value(syncStatus),
      orderId: Value(orderId),
      fittingDay: Value(fittingDay),
      fittingTime: fittingTime == null && nullToAbsent
          ? const Value.absent()
          : Value(fittingTime),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      doneAt: doneAt == null && nullToAbsent
          ? const Value.absent()
          : Value(doneAt),
    );
  }

  factory OrderFitting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderFitting(
      id: serializer.fromJson<String>(json['id']),
      workshopId: serializer.fromJson<String>(json['workshopId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      orderId: serializer.fromJson<String>(json['orderId']),
      fittingDay: serializer.fromJson<String>(json['fittingDay']),
      fittingTime: serializer.fromJson<String?>(json['fittingTime']),
      note: serializer.fromJson<String?>(json['note']),
      doneAt: serializer.fromJson<DateTime?>(json['doneAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workshopId': serializer.toJson<String>(workshopId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'orderId': serializer.toJson<String>(orderId),
      'fittingDay': serializer.toJson<String>(fittingDay),
      'fittingTime': serializer.toJson<String?>(fittingTime),
      'note': serializer.toJson<String?>(note),
      'doneAt': serializer.toJson<DateTime?>(doneAt),
    };
  }

  OrderFitting copyWith({
    String? id,
    String? workshopId,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? deviceId,
    String? syncStatus,
    String? orderId,
    String? fittingDay,
    Value<String?> fittingTime = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<DateTime?> doneAt = const Value.absent(),
  }) => OrderFitting(
    id: id ?? this.id,
    workshopId: workshopId ?? this.workshopId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    deviceId: deviceId ?? this.deviceId,
    syncStatus: syncStatus ?? this.syncStatus,
    orderId: orderId ?? this.orderId,
    fittingDay: fittingDay ?? this.fittingDay,
    fittingTime: fittingTime.present ? fittingTime.value : this.fittingTime,
    note: note.present ? note.value : this.note,
    doneAt: doneAt.present ? doneAt.value : this.doneAt,
  );
  OrderFitting copyWithCompanion(OrderFittingsCompanion data) {
    return OrderFitting(
      id: data.id.present ? data.id.value : this.id,
      workshopId: data.workshopId.present
          ? data.workshopId.value
          : this.workshopId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      fittingDay: data.fittingDay.present
          ? data.fittingDay.value
          : this.fittingDay,
      fittingTime: data.fittingTime.present
          ? data.fittingTime.value
          : this.fittingTime,
      note: data.note.present ? data.note.value : this.note,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderFitting(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('orderId: $orderId, ')
          ..write('fittingDay: $fittingDay, ')
          ..write('fittingTime: $fittingTime, ')
          ..write('note: $note, ')
          ..write('doneAt: $doneAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    orderId,
    fittingDay,
    fittingTime,
    note,
    doneAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderFitting &&
          other.id == this.id &&
          other.workshopId == this.workshopId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.deviceId == this.deviceId &&
          other.syncStatus == this.syncStatus &&
          other.orderId == this.orderId &&
          other.fittingDay == this.fittingDay &&
          other.fittingTime == this.fittingTime &&
          other.note == this.note &&
          other.doneAt == this.doneAt);
}

class OrderFittingsCompanion extends UpdateCompanion<OrderFitting> {
  final Value<String> id;
  final Value<String> workshopId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> deviceId;
  final Value<String> syncStatus;
  final Value<String> orderId;
  final Value<String> fittingDay;
  final Value<String?> fittingTime;
  final Value<String?> note;
  final Value<DateTime?> doneAt;
  final Value<int> rowid;
  const OrderFittingsCompanion({
    this.id = const Value.absent(),
    this.workshopId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.orderId = const Value.absent(),
    this.fittingDay = const Value.absent(),
    this.fittingTime = const Value.absent(),
    this.note = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrderFittingsCompanion.insert({
    required String id,
    required String workshopId,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required DateTime localUpdatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String deviceId,
    this.syncStatus = const Value.absent(),
    required String orderId,
    required String fittingDay,
    this.fittingTime = const Value.absent(),
    this.note = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workshopId = Value(workshopId),
       createdAt = Value(createdAt),
       localUpdatedAt = Value(localUpdatedAt),
       deviceId = Value(deviceId),
       orderId = Value(orderId),
       fittingDay = Value(fittingDay);
  static Insertable<OrderFitting> custom({
    Expression<String>? id,
    Expression<String>? workshopId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? deviceId,
    Expression<String>? syncStatus,
    Expression<String>? orderId,
    Expression<String>? fittingDay,
    Expression<String>? fittingTime,
    Expression<String>? note,
    Expression<DateTime>? doneAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workshopId != null) 'workshop_id': workshopId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (deviceId != null) 'device_id': deviceId,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (orderId != null) 'order_id': orderId,
      if (fittingDay != null) 'fitting_day': fittingDay,
      if (fittingTime != null) 'fitting_time': fittingTime,
      if (note != null) 'note': note,
      if (doneAt != null) 'done_at': doneAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrderFittingsCompanion copyWith({
    Value<String>? id,
    Value<String>? workshopId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? deviceId,
    Value<String>? syncStatus,
    Value<String>? orderId,
    Value<String>? fittingDay,
    Value<String?>? fittingTime,
    Value<String?>? note,
    Value<DateTime?>? doneAt,
    Value<int>? rowid,
  }) {
    return OrderFittingsCompanion(
      id: id ?? this.id,
      workshopId: workshopId ?? this.workshopId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      deviceId: deviceId ?? this.deviceId,
      syncStatus: syncStatus ?? this.syncStatus,
      orderId: orderId ?? this.orderId,
      fittingDay: fittingDay ?? this.fittingDay,
      fittingTime: fittingTime ?? this.fittingTime,
      note: note ?? this.note,
      doneAt: doneAt ?? this.doneAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workshopId.present) {
      map['workshop_id'] = Variable<String>(workshopId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (fittingDay.present) {
      map['fitting_day'] = Variable<String>(fittingDay.value);
    }
    if (fittingTime.present) {
      map['fitting_time'] = Variable<String>(fittingTime.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<DateTime>(doneAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrderFittingsCompanion(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('orderId: $orderId, ')
          ..write('fittingDay: $fittingDay, ')
          ..write('fittingTime: $fittingTime, ')
          ..write('note: $note, ')
          ..write('doneAt: $doneAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrderMediaTable extends OrderMedia
    with TableInfo<$OrderMediaTable, OrderMediaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrderMediaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopIdMeta = const VerificationMeta(
    'workshopId',
  );
  @override
  late final GeneratedColumn<String> workshopId = GeneratedColumn<String>(
    'workshop_id',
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
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingCreate'),
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remotePathMeta = const VerificationMeta(
    'remotePath',
  );
  @override
  late final GeneratedColumn<String> remotePath = GeneratedColumn<String>(
    'remote_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
    'width',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
    'height',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uploadStatusMeta = const VerificationMeta(
    'uploadStatus',
  );
  @override
  late final GeneratedColumn<String> uploadStatus = GeneratedColumn<String>(
    'upload_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingUpload'),
  );
  static const VerificationMeta _uploadAttemptsMeta = const VerificationMeta(
    'uploadAttempts',
  );
  @override
  late final GeneratedColumn<int> uploadAttempts = GeneratedColumn<int>(
    'upload_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastUploadErrorMeta = const VerificationMeta(
    'lastUploadError',
  );
  @override
  late final GeneratedColumn<String> lastUploadError = GeneratedColumn<String>(
    'last_upload_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    orderId,
    kind,
    mimeType,
    localPath,
    remotePath,
    sizeBytes,
    durationMs,
    width,
    height,
    uploadStatus,
    uploadAttempts,
    lastUploadError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'order_media';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrderMediaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workshop_id')) {
      context.handle(
        _workshopIdMeta,
        workshopId.isAcceptableOrUnknown(data['workshop_id']!, _workshopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workshopIdMeta);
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
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localUpdatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    }
    if (data.containsKey('remote_path')) {
      context.handle(
        _remotePathMeta,
        remotePath.isAcceptableOrUnknown(data['remote_path']!, _remotePathMeta),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('width')) {
      context.handle(
        _widthMeta,
        width.isAcceptableOrUnknown(data['width']!, _widthMeta),
      );
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    }
    if (data.containsKey('upload_status')) {
      context.handle(
        _uploadStatusMeta,
        uploadStatus.isAcceptableOrUnknown(
          data['upload_status']!,
          _uploadStatusMeta,
        ),
      );
    }
    if (data.containsKey('upload_attempts')) {
      context.handle(
        _uploadAttemptsMeta,
        uploadAttempts.isAcceptableOrUnknown(
          data['upload_attempts']!,
          _uploadAttemptsMeta,
        ),
      );
    }
    if (data.containsKey('last_upload_error')) {
      context.handle(
        _lastUploadErrorMeta,
        lastUploadError.isAcceptableOrUnknown(
          data['last_upload_error']!,
          _lastUploadErrorMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderMediaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderMediaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workshopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      ),
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      ),
      remotePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_path'],
      ),
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      ),
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      width: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}width'],
      ),
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height'],
      ),
      uploadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}upload_status'],
      )!,
      uploadAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}upload_attempts'],
      )!,
      lastUploadError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_upload_error'],
      ),
    );
  }

  @override
  $OrderMediaTable createAlias(String alias) {
    return $OrderMediaTable(attachedDatabase, alias);
  }
}

class OrderMediaData extends DataClass implements Insertable<OrderMediaData> {
  /// UUID v4 généré sur l'appareil.
  final String id;

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  final String workshopId;
  final DateTime createdAt;

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  final DateTime? updatedAt;

  /// Dernière modification locale (aide à la résolution de conflits).
  final DateTime localUpdatedAt;

  /// null = actif ; date = dans la corbeille (suppression douce).
  final DateTime? deletedAt;
  final int version;

  /// Appareil auteur de la dernière modification.
  final String deviceId;

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  final String syncStatus;
  final String orderId;
  final String kind;
  final String? mimeType;
  final String? localPath;
  final String? remotePath;
  final int? sizeBytes;
  final int? durationMs;
  final int? width;
  final int? height;

  /// pendingUpload | uploading | uploaded | failed | remoteOnly (à télécharger)
  final String uploadStatus;
  final int uploadAttempts;
  final String? lastUploadError;
  const OrderMediaData({
    required this.id,
    required this.workshopId,
    required this.createdAt,
    this.updatedAt,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.version,
    required this.deviceId,
    required this.syncStatus,
    required this.orderId,
    required this.kind,
    this.mimeType,
    this.localPath,
    this.remotePath,
    this.sizeBytes,
    this.durationMs,
    this.width,
    this.height,
    required this.uploadStatus,
    required this.uploadAttempts,
    this.lastUploadError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workshop_id'] = Variable<String>(workshopId);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_status'] = Variable<String>(syncStatus);
    map['order_id'] = Variable<String>(orderId);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    if (!nullToAbsent || remotePath != null) {
      map['remote_path'] = Variable<String>(remotePath);
    }
    if (!nullToAbsent || sizeBytes != null) {
      map['size_bytes'] = Variable<int>(sizeBytes);
    }
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    if (!nullToAbsent || width != null) {
      map['width'] = Variable<int>(width);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<int>(height);
    }
    map['upload_status'] = Variable<String>(uploadStatus);
    map['upload_attempts'] = Variable<int>(uploadAttempts);
    if (!nullToAbsent || lastUploadError != null) {
      map['last_upload_error'] = Variable<String>(lastUploadError);
    }
    return map;
  }

  OrderMediaCompanion toCompanion(bool nullToAbsent) {
    return OrderMediaCompanion(
      id: Value(id),
      workshopId: Value(workshopId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      deviceId: Value(deviceId),
      syncStatus: Value(syncStatus),
      orderId: Value(orderId),
      kind: Value(kind),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
      remotePath: remotePath == null && nullToAbsent
          ? const Value.absent()
          : Value(remotePath),
      sizeBytes: sizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(sizeBytes),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      width: width == null && nullToAbsent
          ? const Value.absent()
          : Value(width),
      height: height == null && nullToAbsent
          ? const Value.absent()
          : Value(height),
      uploadStatus: Value(uploadStatus),
      uploadAttempts: Value(uploadAttempts),
      lastUploadError: lastUploadError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastUploadError),
    );
  }

  factory OrderMediaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderMediaData(
      id: serializer.fromJson<String>(json['id']),
      workshopId: serializer.fromJson<String>(json['workshopId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      orderId: serializer.fromJson<String>(json['orderId']),
      kind: serializer.fromJson<String>(json['kind']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
      localPath: serializer.fromJson<String?>(json['localPath']),
      remotePath: serializer.fromJson<String?>(json['remotePath']),
      sizeBytes: serializer.fromJson<int?>(json['sizeBytes']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      width: serializer.fromJson<int?>(json['width']),
      height: serializer.fromJson<int?>(json['height']),
      uploadStatus: serializer.fromJson<String>(json['uploadStatus']),
      uploadAttempts: serializer.fromJson<int>(json['uploadAttempts']),
      lastUploadError: serializer.fromJson<String?>(json['lastUploadError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workshopId': serializer.toJson<String>(workshopId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'orderId': serializer.toJson<String>(orderId),
      'kind': serializer.toJson<String>(kind),
      'mimeType': serializer.toJson<String?>(mimeType),
      'localPath': serializer.toJson<String?>(localPath),
      'remotePath': serializer.toJson<String?>(remotePath),
      'sizeBytes': serializer.toJson<int?>(sizeBytes),
      'durationMs': serializer.toJson<int?>(durationMs),
      'width': serializer.toJson<int?>(width),
      'height': serializer.toJson<int?>(height),
      'uploadStatus': serializer.toJson<String>(uploadStatus),
      'uploadAttempts': serializer.toJson<int>(uploadAttempts),
      'lastUploadError': serializer.toJson<String?>(lastUploadError),
    };
  }

  OrderMediaData copyWith({
    String? id,
    String? workshopId,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? deviceId,
    String? syncStatus,
    String? orderId,
    String? kind,
    Value<String?> mimeType = const Value.absent(),
    Value<String?> localPath = const Value.absent(),
    Value<String?> remotePath = const Value.absent(),
    Value<int?> sizeBytes = const Value.absent(),
    Value<int?> durationMs = const Value.absent(),
    Value<int?> width = const Value.absent(),
    Value<int?> height = const Value.absent(),
    String? uploadStatus,
    int? uploadAttempts,
    Value<String?> lastUploadError = const Value.absent(),
  }) => OrderMediaData(
    id: id ?? this.id,
    workshopId: workshopId ?? this.workshopId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    deviceId: deviceId ?? this.deviceId,
    syncStatus: syncStatus ?? this.syncStatus,
    orderId: orderId ?? this.orderId,
    kind: kind ?? this.kind,
    mimeType: mimeType.present ? mimeType.value : this.mimeType,
    localPath: localPath.present ? localPath.value : this.localPath,
    remotePath: remotePath.present ? remotePath.value : this.remotePath,
    sizeBytes: sizeBytes.present ? sizeBytes.value : this.sizeBytes,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    width: width.present ? width.value : this.width,
    height: height.present ? height.value : this.height,
    uploadStatus: uploadStatus ?? this.uploadStatus,
    uploadAttempts: uploadAttempts ?? this.uploadAttempts,
    lastUploadError: lastUploadError.present
        ? lastUploadError.value
        : this.lastUploadError,
  );
  OrderMediaData copyWithCompanion(OrderMediaCompanion data) {
    return OrderMediaData(
      id: data.id.present ? data.id.value : this.id,
      workshopId: data.workshopId.present
          ? data.workshopId.value
          : this.workshopId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      kind: data.kind.present ? data.kind.value : this.kind,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      remotePath: data.remotePath.present
          ? data.remotePath.value
          : this.remotePath,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      uploadStatus: data.uploadStatus.present
          ? data.uploadStatus.value
          : this.uploadStatus,
      uploadAttempts: data.uploadAttempts.present
          ? data.uploadAttempts.value
          : this.uploadAttempts,
      lastUploadError: data.lastUploadError.present
          ? data.lastUploadError.value
          : this.lastUploadError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderMediaData(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('orderId: $orderId, ')
          ..write('kind: $kind, ')
          ..write('mimeType: $mimeType, ')
          ..write('localPath: $localPath, ')
          ..write('remotePath: $remotePath, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('durationMs: $durationMs, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('uploadStatus: $uploadStatus, ')
          ..write('uploadAttempts: $uploadAttempts, ')
          ..write('lastUploadError: $lastUploadError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    orderId,
    kind,
    mimeType,
    localPath,
    remotePath,
    sizeBytes,
    durationMs,
    width,
    height,
    uploadStatus,
    uploadAttempts,
    lastUploadError,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderMediaData &&
          other.id == this.id &&
          other.workshopId == this.workshopId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.deviceId == this.deviceId &&
          other.syncStatus == this.syncStatus &&
          other.orderId == this.orderId &&
          other.kind == this.kind &&
          other.mimeType == this.mimeType &&
          other.localPath == this.localPath &&
          other.remotePath == this.remotePath &&
          other.sizeBytes == this.sizeBytes &&
          other.durationMs == this.durationMs &&
          other.width == this.width &&
          other.height == this.height &&
          other.uploadStatus == this.uploadStatus &&
          other.uploadAttempts == this.uploadAttempts &&
          other.lastUploadError == this.lastUploadError);
}

class OrderMediaCompanion extends UpdateCompanion<OrderMediaData> {
  final Value<String> id;
  final Value<String> workshopId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> deviceId;
  final Value<String> syncStatus;
  final Value<String> orderId;
  final Value<String> kind;
  final Value<String?> mimeType;
  final Value<String?> localPath;
  final Value<String?> remotePath;
  final Value<int?> sizeBytes;
  final Value<int?> durationMs;
  final Value<int?> width;
  final Value<int?> height;
  final Value<String> uploadStatus;
  final Value<int> uploadAttempts;
  final Value<String?> lastUploadError;
  final Value<int> rowid;
  const OrderMediaCompanion({
    this.id = const Value.absent(),
    this.workshopId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.orderId = const Value.absent(),
    this.kind = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.localPath = const Value.absent(),
    this.remotePath = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.uploadStatus = const Value.absent(),
    this.uploadAttempts = const Value.absent(),
    this.lastUploadError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrderMediaCompanion.insert({
    required String id,
    required String workshopId,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required DateTime localUpdatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String deviceId,
    this.syncStatus = const Value.absent(),
    required String orderId,
    required String kind,
    this.mimeType = const Value.absent(),
    this.localPath = const Value.absent(),
    this.remotePath = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.uploadStatus = const Value.absent(),
    this.uploadAttempts = const Value.absent(),
    this.lastUploadError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workshopId = Value(workshopId),
       createdAt = Value(createdAt),
       localUpdatedAt = Value(localUpdatedAt),
       deviceId = Value(deviceId),
       orderId = Value(orderId),
       kind = Value(kind);
  static Insertable<OrderMediaData> custom({
    Expression<String>? id,
    Expression<String>? workshopId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? deviceId,
    Expression<String>? syncStatus,
    Expression<String>? orderId,
    Expression<String>? kind,
    Expression<String>? mimeType,
    Expression<String>? localPath,
    Expression<String>? remotePath,
    Expression<int>? sizeBytes,
    Expression<int>? durationMs,
    Expression<int>? width,
    Expression<int>? height,
    Expression<String>? uploadStatus,
    Expression<int>? uploadAttempts,
    Expression<String>? lastUploadError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workshopId != null) 'workshop_id': workshopId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (deviceId != null) 'device_id': deviceId,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (orderId != null) 'order_id': orderId,
      if (kind != null) 'kind': kind,
      if (mimeType != null) 'mime_type': mimeType,
      if (localPath != null) 'local_path': localPath,
      if (remotePath != null) 'remote_path': remotePath,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (durationMs != null) 'duration_ms': durationMs,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (uploadStatus != null) 'upload_status': uploadStatus,
      if (uploadAttempts != null) 'upload_attempts': uploadAttempts,
      if (lastUploadError != null) 'last_upload_error': lastUploadError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrderMediaCompanion copyWith({
    Value<String>? id,
    Value<String>? workshopId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? deviceId,
    Value<String>? syncStatus,
    Value<String>? orderId,
    Value<String>? kind,
    Value<String?>? mimeType,
    Value<String?>? localPath,
    Value<String?>? remotePath,
    Value<int?>? sizeBytes,
    Value<int?>? durationMs,
    Value<int?>? width,
    Value<int?>? height,
    Value<String>? uploadStatus,
    Value<int>? uploadAttempts,
    Value<String?>? lastUploadError,
    Value<int>? rowid,
  }) {
    return OrderMediaCompanion(
      id: id ?? this.id,
      workshopId: workshopId ?? this.workshopId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      deviceId: deviceId ?? this.deviceId,
      syncStatus: syncStatus ?? this.syncStatus,
      orderId: orderId ?? this.orderId,
      kind: kind ?? this.kind,
      mimeType: mimeType ?? this.mimeType,
      localPath: localPath ?? this.localPath,
      remotePath: remotePath ?? this.remotePath,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      durationMs: durationMs ?? this.durationMs,
      width: width ?? this.width,
      height: height ?? this.height,
      uploadStatus: uploadStatus ?? this.uploadStatus,
      uploadAttempts: uploadAttempts ?? this.uploadAttempts,
      lastUploadError: lastUploadError ?? this.lastUploadError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workshopId.present) {
      map['workshop_id'] = Variable<String>(workshopId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (remotePath.present) {
      map['remote_path'] = Variable<String>(remotePath.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (uploadStatus.present) {
      map['upload_status'] = Variable<String>(uploadStatus.value);
    }
    if (uploadAttempts.present) {
      map['upload_attempts'] = Variable<int>(uploadAttempts.value);
    }
    if (lastUploadError.present) {
      map['last_upload_error'] = Variable<String>(lastUploadError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrderMediaCompanion(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('orderId: $orderId, ')
          ..write('kind: $kind, ')
          ..write('mimeType: $mimeType, ')
          ..write('localPath: $localPath, ')
          ..write('remotePath: $remotePath, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('durationMs: $durationMs, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('uploadStatus: $uploadStatus, ')
          ..write('uploadAttempts: $uploadAttempts, ')
          ..write('lastUploadError: $lastUploadError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentsTable extends Payments with TableInfo<$PaymentsTable, Payment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 36,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopIdMeta = const VerificationMeta(
    'workshopId',
  );
  @override
  late final GeneratedColumn<String> workshopId = GeneratedColumn<String>(
    'workshop_id',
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
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendingCreate'),
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('XAF'),
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reversesPaymentIdMeta = const VerificationMeta(
    'reversesPaymentId',
  );
  @override
  late final GeneratedColumn<String> reversesPaymentId =
      GeneratedColumn<String>(
        'reverses_payment_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    orderId,
    kind,
    amount,
    currency,
    paidAt,
    reversesPaymentId,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Payment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workshop_id')) {
      context.handle(
        _workshopIdMeta,
        workshopId.isAcceptableOrUnknown(data['workshop_id']!, _workshopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workshopIdMeta);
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
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localUpdatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    } else if (isInserting) {
      context.missing(_paidAtMeta);
    }
    if (data.containsKey('reverses_payment_id')) {
      context.handle(
        _reversesPaymentIdMeta,
        reversesPaymentId.isAcceptableOrUnknown(
          data['reverses_payment_id']!,
          _reversesPaymentIdMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Payment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workshopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      )!,
      reversesPaymentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reverses_payment_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $PaymentsTable createAlias(String alias) {
    return $PaymentsTable(attachedDatabase, alias);
  }
}

class Payment extends DataClass implements Insertable<Payment> {
  /// UUID v4 généré sur l'appareil.
  final String id;

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  final String workshopId;
  final DateTime createdAt;

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  final DateTime? updatedAt;

  /// Dernière modification locale (aide à la résolution de conflits).
  final DateTime localUpdatedAt;

  /// null = actif ; date = dans la corbeille (suppression douce).
  final DateTime? deletedAt;
  final int version;

  /// Appareil auteur de la dernière modification.
  final String deviceId;

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  final String syncStatus;
  final String orderId;
  final String kind;
  final int amount;
  final String currency;
  final DateTime paidAt;
  final String? reversesPaymentId;
  final String? note;
  const Payment({
    required this.id,
    required this.workshopId,
    required this.createdAt,
    this.updatedAt,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.version,
    required this.deviceId,
    required this.syncStatus,
    required this.orderId,
    required this.kind,
    required this.amount,
    required this.currency,
    required this.paidAt,
    this.reversesPaymentId,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workshop_id'] = Variable<String>(workshopId);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_status'] = Variable<String>(syncStatus);
    map['order_id'] = Variable<String>(orderId);
    map['kind'] = Variable<String>(kind);
    map['amount'] = Variable<int>(amount);
    map['currency'] = Variable<String>(currency);
    map['paid_at'] = Variable<DateTime>(paidAt);
    if (!nullToAbsent || reversesPaymentId != null) {
      map['reverses_payment_id'] = Variable<String>(reversesPaymentId);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  PaymentsCompanion toCompanion(bool nullToAbsent) {
    return PaymentsCompanion(
      id: Value(id),
      workshopId: Value(workshopId),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      deviceId: Value(deviceId),
      syncStatus: Value(syncStatus),
      orderId: Value(orderId),
      kind: Value(kind),
      amount: Value(amount),
      currency: Value(currency),
      paidAt: Value(paidAt),
      reversesPaymentId: reversesPaymentId == null && nullToAbsent
          ? const Value.absent()
          : Value(reversesPaymentId),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory Payment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payment(
      id: serializer.fromJson<String>(json['id']),
      workshopId: serializer.fromJson<String>(json['workshopId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      orderId: serializer.fromJson<String>(json['orderId']),
      kind: serializer.fromJson<String>(json['kind']),
      amount: serializer.fromJson<int>(json['amount']),
      currency: serializer.fromJson<String>(json['currency']),
      paidAt: serializer.fromJson<DateTime>(json['paidAt']),
      reversesPaymentId: serializer.fromJson<String?>(
        json['reversesPaymentId'],
      ),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workshopId': serializer.toJson<String>(workshopId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'orderId': serializer.toJson<String>(orderId),
      'kind': serializer.toJson<String>(kind),
      'amount': serializer.toJson<int>(amount),
      'currency': serializer.toJson<String>(currency),
      'paidAt': serializer.toJson<DateTime>(paidAt),
      'reversesPaymentId': serializer.toJson<String?>(reversesPaymentId),
      'note': serializer.toJson<String?>(note),
    };
  }

  Payment copyWith({
    String? id,
    String? workshopId,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? deviceId,
    String? syncStatus,
    String? orderId,
    String? kind,
    int? amount,
    String? currency,
    DateTime? paidAt,
    Value<String?> reversesPaymentId = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => Payment(
    id: id ?? this.id,
    workshopId: workshopId ?? this.workshopId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    deviceId: deviceId ?? this.deviceId,
    syncStatus: syncStatus ?? this.syncStatus,
    orderId: orderId ?? this.orderId,
    kind: kind ?? this.kind,
    amount: amount ?? this.amount,
    currency: currency ?? this.currency,
    paidAt: paidAt ?? this.paidAt,
    reversesPaymentId: reversesPaymentId.present
        ? reversesPaymentId.value
        : this.reversesPaymentId,
    note: note.present ? note.value : this.note,
  );
  Payment copyWithCompanion(PaymentsCompanion data) {
    return Payment(
      id: data.id.present ? data.id.value : this.id,
      workshopId: data.workshopId.present
          ? data.workshopId.value
          : this.workshopId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      kind: data.kind.present ? data.kind.value : this.kind,
      amount: data.amount.present ? data.amount.value : this.amount,
      currency: data.currency.present ? data.currency.value : this.currency,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
      reversesPaymentId: data.reversesPaymentId.present
          ? data.reversesPaymentId.value
          : this.reversesPaymentId,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payment(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('orderId: $orderId, ')
          ..write('kind: $kind, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('paidAt: $paidAt, ')
          ..write('reversesPaymentId: $reversesPaymentId, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workshopId,
    createdAt,
    updatedAt,
    localUpdatedAt,
    deletedAt,
    version,
    deviceId,
    syncStatus,
    orderId,
    kind,
    amount,
    currency,
    paidAt,
    reversesPaymentId,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payment &&
          other.id == this.id &&
          other.workshopId == this.workshopId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.deviceId == this.deviceId &&
          other.syncStatus == this.syncStatus &&
          other.orderId == this.orderId &&
          other.kind == this.kind &&
          other.amount == this.amount &&
          other.currency == this.currency &&
          other.paidAt == this.paidAt &&
          other.reversesPaymentId == this.reversesPaymentId &&
          other.note == this.note);
}

class PaymentsCompanion extends UpdateCompanion<Payment> {
  final Value<String> id;
  final Value<String> workshopId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> deviceId;
  final Value<String> syncStatus;
  final Value<String> orderId;
  final Value<String> kind;
  final Value<int> amount;
  final Value<String> currency;
  final Value<DateTime> paidAt;
  final Value<String?> reversesPaymentId;
  final Value<String?> note;
  final Value<int> rowid;
  const PaymentsCompanion({
    this.id = const Value.absent(),
    this.workshopId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.orderId = const Value.absent(),
    this.kind = const Value.absent(),
    this.amount = const Value.absent(),
    this.currency = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.reversesPaymentId = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentsCompanion.insert({
    required String id,
    required String workshopId,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    required DateTime localUpdatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String deviceId,
    this.syncStatus = const Value.absent(),
    required String orderId,
    required String kind,
    required int amount,
    this.currency = const Value.absent(),
    required DateTime paidAt,
    this.reversesPaymentId = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workshopId = Value(workshopId),
       createdAt = Value(createdAt),
       localUpdatedAt = Value(localUpdatedAt),
       deviceId = Value(deviceId),
       orderId = Value(orderId),
       kind = Value(kind),
       amount = Value(amount),
       paidAt = Value(paidAt);
  static Insertable<Payment> custom({
    Expression<String>? id,
    Expression<String>? workshopId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? deviceId,
    Expression<String>? syncStatus,
    Expression<String>? orderId,
    Expression<String>? kind,
    Expression<int>? amount,
    Expression<String>? currency,
    Expression<DateTime>? paidAt,
    Expression<String>? reversesPaymentId,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workshopId != null) 'workshop_id': workshopId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (deviceId != null) 'device_id': deviceId,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (orderId != null) 'order_id': orderId,
      if (kind != null) 'kind': kind,
      if (amount != null) 'amount': amount,
      if (currency != null) 'currency': currency,
      if (paidAt != null) 'paid_at': paidAt,
      if (reversesPaymentId != null) 'reverses_payment_id': reversesPaymentId,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentsCompanion copyWith({
    Value<String>? id,
    Value<String>? workshopId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? deviceId,
    Value<String>? syncStatus,
    Value<String>? orderId,
    Value<String>? kind,
    Value<int>? amount,
    Value<String>? currency,
    Value<DateTime>? paidAt,
    Value<String?>? reversesPaymentId,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return PaymentsCompanion(
      id: id ?? this.id,
      workshopId: workshopId ?? this.workshopId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      deviceId: deviceId ?? this.deviceId,
      syncStatus: syncStatus ?? this.syncStatus,
      orderId: orderId ?? this.orderId,
      kind: kind ?? this.kind,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      paidAt: paidAt ?? this.paidAt,
      reversesPaymentId: reversesPaymentId ?? this.reversesPaymentId,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workshopId.present) {
      map['workshop_id'] = Variable<String>(workshopId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    if (reversesPaymentId.present) {
      map['reverses_payment_id'] = Variable<String>(reversesPaymentId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentsCompanion(')
          ..write('id: $id, ')
          ..write('workshopId: $workshopId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('orderId: $orderId, ')
          ..write('kind: $kind, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('paidAt: $paidAt, ')
          ..write('reversesPaymentId: $reversesPaymentId, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextAttemptAtMeta = const VerificationMeta(
    'nextAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>(
        'next_attempt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [
    seq,
    entityType,
    entityId,
    operation,
    payload,
    attempts,
    lastError,
    nextAttemptAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
        _nextAttemptAtMeta,
        nextAttemptAt.isAcceptableOrUnknown(
          data['next_attempt_at']!,
          _nextAttemptAtMeta,
        ),
      );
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
  Set<GeneratedColumn> get $primaryKey => {seq};
  @override
  SyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueData(
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      nextAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_attempt_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueData extends DataClass implements Insertable<SyncQueueData> {
  final int seq;
  final String entityType;
  final String entityId;
  final String operation;
  final String payload;
  final int attempts;
  final String? lastError;
  final DateTime? nextAttemptAt;
  final DateTime createdAt;
  const SyncQueueData({
    required this.seq,
    required this.entityType,
    required this.entityId,
    required this.operation,
    required this.payload,
    required this.attempts,
    this.lastError,
    this.nextAttemptAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['seq'] = Variable<int>(seq);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload'] = Variable<String>(payload);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      seq: Value(seq),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      payload: Value(payload),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      nextAttemptAt: nextAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAt),
      createdAt: Value(createdAt),
    );
  }

  factory SyncQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueData(
      seq: serializer.fromJson<int>(json['seq']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payload: serializer.fromJson<String>(json['payload']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      nextAttemptAt: serializer.fromJson<DateTime?>(json['nextAttemptAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'seq': serializer.toJson<int>(seq),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payload': serializer.toJson<String>(payload),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'nextAttemptAt': serializer.toJson<DateTime?>(nextAttemptAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncQueueData copyWith({
    int? seq,
    String? entityType,
    String? entityId,
    String? operation,
    String? payload,
    int? attempts,
    Value<String?> lastError = const Value.absent(),
    Value<DateTime?> nextAttemptAt = const Value.absent(),
    DateTime? createdAt,
  }) => SyncQueueData(
    seq: seq ?? this.seq,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    operation: operation ?? this.operation,
    payload: payload ?? this.payload,
    attempts: attempts ?? this.attempts,
    lastError: lastError.present ? lastError.value : this.lastError,
    nextAttemptAt: nextAttemptAt.present
        ? nextAttemptAt.value
        : this.nextAttemptAt,
    createdAt: createdAt ?? this.createdAt,
  );
  SyncQueueData copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueData(
      seq: data.seq.present ? data.seq.value : this.seq,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payload: data.payload.present ? data.payload.value : this.payload,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueData(')
          ..write('seq: $seq, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    seq,
    entityType,
    entityId,
    operation,
    payload,
    attempts,
    lastError,
    nextAttemptAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueData &&
          other.seq == this.seq &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payload == this.payload &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.nextAttemptAt == this.nextAttemptAt &&
          other.createdAt == this.createdAt);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueData> {
  final Value<int> seq;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payload;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<DateTime?> nextAttemptAt;
  final Value<DateTime> createdAt;
  const SyncQueueCompanion({
    this.seq = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payload = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    this.seq = const Value.absent(),
    required String entityType,
    required String entityId,
    required String operation,
    required String payload,
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    required DateTime createdAt,
  }) : entityType = Value(entityType),
       entityId = Value(entityId),
       operation = Value(operation),
       payload = Value(payload),
       createdAt = Value(createdAt);
  static Insertable<SyncQueueData> custom({
    Expression<int>? seq,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payload,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<DateTime>? nextAttemptAt,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (seq != null) 'seq': seq,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payload != null) 'payload': payload,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SyncQueueCompanion copyWith({
    Value<int>? seq,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? operation,
    Value<String>? payload,
    Value<int>? attempts,
    Value<String?>? lastError,
    Value<DateTime?>? nextAttemptAt,
    Value<DateTime>? createdAt,
  }) {
    return SyncQueueCompanion(
      seq: seq ?? this.seq,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payload: payload ?? this.payload,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('seq: $seq, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SyncStateTable extends SyncState
    with TableInfo<$SyncStateTable, SyncStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _collectionMeta = const VerificationMeta(
    'collection',
  );
  @override
  late final GeneratedColumn<String> collection = GeneratedColumn<String>(
    'collection',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastPulledAtMeta = const VerificationMeta(
    'lastPulledAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPulledAt = GeneratedColumn<DateTime>(
    'last_pulled_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastDocIdMeta = const VerificationMeta(
    'lastDocId',
  );
  @override
  late final GeneratedColumn<String> lastDocId = GeneratedColumn<String>(
    'last_doc_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _initialSyncDoneMeta = const VerificationMeta(
    'initialSyncDone',
  );
  @override
  late final GeneratedColumn<bool> initialSyncDone = GeneratedColumn<bool>(
    'initial_sync_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("initial_sync_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    collection,
    lastPulledAt,
    lastDocId,
    initialSyncDone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('collection')) {
      context.handle(
        _collectionMeta,
        collection.isAcceptableOrUnknown(data['collection']!, _collectionMeta),
      );
    } else if (isInserting) {
      context.missing(_collectionMeta);
    }
    if (data.containsKey('last_pulled_at')) {
      context.handle(
        _lastPulledAtMeta,
        lastPulledAt.isAcceptableOrUnknown(
          data['last_pulled_at']!,
          _lastPulledAtMeta,
        ),
      );
    }
    if (data.containsKey('last_doc_id')) {
      context.handle(
        _lastDocIdMeta,
        lastDocId.isAcceptableOrUnknown(data['last_doc_id']!, _lastDocIdMeta),
      );
    }
    if (data.containsKey('initial_sync_done')) {
      context.handle(
        _initialSyncDoneMeta,
        initialSyncDone.isAcceptableOrUnknown(
          data['initial_sync_done']!,
          _initialSyncDoneMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {collection};
  @override
  SyncStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncStateData(
      collection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection'],
      )!,
      lastPulledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_pulled_at'],
      ),
      lastDocId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_doc_id'],
      ),
      initialSyncDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}initial_sync_done'],
      )!,
    );
  }

  @override
  $SyncStateTable createAlias(String alias) {
    return $SyncStateTable(attachedDatabase, alias);
  }
}

class SyncStateData extends DataClass implements Insertable<SyncStateData> {
  final String collection;
  final DateTime? lastPulledAt;
  final String? lastDocId;
  final bool initialSyncDone;
  const SyncStateData({
    required this.collection,
    this.lastPulledAt,
    this.lastDocId,
    required this.initialSyncDone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['collection'] = Variable<String>(collection);
    if (!nullToAbsent || lastPulledAt != null) {
      map['last_pulled_at'] = Variable<DateTime>(lastPulledAt);
    }
    if (!nullToAbsent || lastDocId != null) {
      map['last_doc_id'] = Variable<String>(lastDocId);
    }
    map['initial_sync_done'] = Variable<bool>(initialSyncDone);
    return map;
  }

  SyncStateCompanion toCompanion(bool nullToAbsent) {
    return SyncStateCompanion(
      collection: Value(collection),
      lastPulledAt: lastPulledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPulledAt),
      lastDocId: lastDocId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastDocId),
      initialSyncDone: Value(initialSyncDone),
    );
  }

  factory SyncStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncStateData(
      collection: serializer.fromJson<String>(json['collection']),
      lastPulledAt: serializer.fromJson<DateTime?>(json['lastPulledAt']),
      lastDocId: serializer.fromJson<String?>(json['lastDocId']),
      initialSyncDone: serializer.fromJson<bool>(json['initialSyncDone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'collection': serializer.toJson<String>(collection),
      'lastPulledAt': serializer.toJson<DateTime?>(lastPulledAt),
      'lastDocId': serializer.toJson<String?>(lastDocId),
      'initialSyncDone': serializer.toJson<bool>(initialSyncDone),
    };
  }

  SyncStateData copyWith({
    String? collection,
    Value<DateTime?> lastPulledAt = const Value.absent(),
    Value<String?> lastDocId = const Value.absent(),
    bool? initialSyncDone,
  }) => SyncStateData(
    collection: collection ?? this.collection,
    lastPulledAt: lastPulledAt.present ? lastPulledAt.value : this.lastPulledAt,
    lastDocId: lastDocId.present ? lastDocId.value : this.lastDocId,
    initialSyncDone: initialSyncDone ?? this.initialSyncDone,
  );
  SyncStateData copyWithCompanion(SyncStateCompanion data) {
    return SyncStateData(
      collection: data.collection.present
          ? data.collection.value
          : this.collection,
      lastPulledAt: data.lastPulledAt.present
          ? data.lastPulledAt.value
          : this.lastPulledAt,
      lastDocId: data.lastDocId.present ? data.lastDocId.value : this.lastDocId,
      initialSyncDone: data.initialSyncDone.present
          ? data.initialSyncDone.value
          : this.initialSyncDone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateData(')
          ..write('collection: $collection, ')
          ..write('lastPulledAt: $lastPulledAt, ')
          ..write('lastDocId: $lastDocId, ')
          ..write('initialSyncDone: $initialSyncDone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(collection, lastPulledAt, lastDocId, initialSyncDone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncStateData &&
          other.collection == this.collection &&
          other.lastPulledAt == this.lastPulledAt &&
          other.lastDocId == this.lastDocId &&
          other.initialSyncDone == this.initialSyncDone);
}

class SyncStateCompanion extends UpdateCompanion<SyncStateData> {
  final Value<String> collection;
  final Value<DateTime?> lastPulledAt;
  final Value<String?> lastDocId;
  final Value<bool> initialSyncDone;
  final Value<int> rowid;
  const SyncStateCompanion({
    this.collection = const Value.absent(),
    this.lastPulledAt = const Value.absent(),
    this.lastDocId = const Value.absent(),
    this.initialSyncDone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncStateCompanion.insert({
    required String collection,
    this.lastPulledAt = const Value.absent(),
    this.lastDocId = const Value.absent(),
    this.initialSyncDone = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : collection = Value(collection);
  static Insertable<SyncStateData> custom({
    Expression<String>? collection,
    Expression<DateTime>? lastPulledAt,
    Expression<String>? lastDocId,
    Expression<bool>? initialSyncDone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (collection != null) 'collection': collection,
      if (lastPulledAt != null) 'last_pulled_at': lastPulledAt,
      if (lastDocId != null) 'last_doc_id': lastDocId,
      if (initialSyncDone != null) 'initial_sync_done': initialSyncDone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncStateCompanion copyWith({
    Value<String>? collection,
    Value<DateTime?>? lastPulledAt,
    Value<String?>? lastDocId,
    Value<bool>? initialSyncDone,
    Value<int>? rowid,
  }) {
    return SyncStateCompanion(
      collection: collection ?? this.collection,
      lastPulledAt: lastPulledAt ?? this.lastPulledAt,
      lastDocId: lastDocId ?? this.lastDocId,
      initialSyncDone: initialSyncDone ?? this.initialSyncDone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (collection.present) {
      map['collection'] = Variable<String>(collection.value);
    }
    if (lastPulledAt.present) {
      map['last_pulled_at'] = Variable<DateTime>(lastPulledAt.value);
    }
    if (lastDocId.present) {
      map['last_doc_id'] = Variable<String>(lastDocId.value);
    }
    if (initialSyncDone.present) {
      map['initial_sync_done'] = Variable<bool>(initialSyncDone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateCompanion(')
          ..write('collection: $collection, ')
          ..write('lastPulledAt: $lastPulledAt, ')
          ..write('lastDocId: $lastDocId, ')
          ..write('initialSyncDone: $initialSyncDone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotificationScheduleTable extends NotificationSchedule
    with TableInfo<$NotificationScheduleTable, NotificationScheduleData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationScheduleTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fireAtMeta = const VerificationMeta('fireAt');
  @override
  late final GeneratedColumn<DateTime> fireAt = GeneratedColumn<DateTime>(
    'fire_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _platformIdMeta = const VerificationMeta(
    'platformId',
  );
  @override
  late final GeneratedColumn<int> platformId = GeneratedColumn<int>(
    'platform_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    orderId,
    refId,
    fireAt,
    platformId,
    title,
    body,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notification_schedule';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotificationScheduleData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    } else if (isInserting) {
      context.missing(_refIdMeta);
    }
    if (data.containsKey('fire_at')) {
      context.handle(
        _fireAtMeta,
        fireAt.isAcceptableOrUnknown(data['fire_at']!, _fireAtMeta),
      );
    } else if (isInserting) {
      context.missing(_fireAtMeta);
    }
    if (data.containsKey('platform_id')) {
      context.handle(
        _platformIdMeta,
        platformId.isAcceptableOrUnknown(data['platform_id']!, _platformIdMeta),
      );
    } else if (isInserting) {
      context.missing(_platformIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotificationScheduleData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotificationScheduleData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      )!,
      fireAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fire_at'],
      )!,
      platformId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}platform_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
    );
  }

  @override
  $NotificationScheduleTable createAlias(String alias) {
    return $NotificationScheduleTable(attachedDatabase, alias);
  }
}

class NotificationScheduleData extends DataClass
    implements Insertable<NotificationScheduleData> {
  final String id;
  final String kind;
  final String orderId;
  final String refId;
  final DateTime fireAt;
  final int platformId;
  final String title;
  final String body;
  const NotificationScheduleData({
    required this.id,
    required this.kind,
    required this.orderId,
    required this.refId,
    required this.fireAt,
    required this.platformId,
    required this.title,
    required this.body,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['order_id'] = Variable<String>(orderId);
    map['ref_id'] = Variable<String>(refId);
    map['fire_at'] = Variable<DateTime>(fireAt);
    map['platform_id'] = Variable<int>(platformId);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    return map;
  }

  NotificationScheduleCompanion toCompanion(bool nullToAbsent) {
    return NotificationScheduleCompanion(
      id: Value(id),
      kind: Value(kind),
      orderId: Value(orderId),
      refId: Value(refId),
      fireAt: Value(fireAt),
      platformId: Value(platformId),
      title: Value(title),
      body: Value(body),
    );
  }

  factory NotificationScheduleData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotificationScheduleData(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      orderId: serializer.fromJson<String>(json['orderId']),
      refId: serializer.fromJson<String>(json['refId']),
      fireAt: serializer.fromJson<DateTime>(json['fireAt']),
      platformId: serializer.fromJson<int>(json['platformId']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'orderId': serializer.toJson<String>(orderId),
      'refId': serializer.toJson<String>(refId),
      'fireAt': serializer.toJson<DateTime>(fireAt),
      'platformId': serializer.toJson<int>(platformId),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
    };
  }

  NotificationScheduleData copyWith({
    String? id,
    String? kind,
    String? orderId,
    String? refId,
    DateTime? fireAt,
    int? platformId,
    String? title,
    String? body,
  }) => NotificationScheduleData(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    orderId: orderId ?? this.orderId,
    refId: refId ?? this.refId,
    fireAt: fireAt ?? this.fireAt,
    platformId: platformId ?? this.platformId,
    title: title ?? this.title,
    body: body ?? this.body,
  );
  NotificationScheduleData copyWithCompanion(
    NotificationScheduleCompanion data,
  ) {
    return NotificationScheduleData(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      refId: data.refId.present ? data.refId.value : this.refId,
      fireAt: data.fireAt.present ? data.fireAt.value : this.fireAt,
      platformId: data.platformId.present
          ? data.platformId.value
          : this.platformId,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotificationScheduleData(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('orderId: $orderId, ')
          ..write('refId: $refId, ')
          ..write('fireAt: $fireAt, ')
          ..write('platformId: $platformId, ')
          ..write('title: $title, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, kind, orderId, refId, fireAt, platformId, title, body);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationScheduleData &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.orderId == this.orderId &&
          other.refId == this.refId &&
          other.fireAt == this.fireAt &&
          other.platformId == this.platformId &&
          other.title == this.title &&
          other.body == this.body);
}

class NotificationScheduleCompanion
    extends UpdateCompanion<NotificationScheduleData> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String> orderId;
  final Value<String> refId;
  final Value<DateTime> fireAt;
  final Value<int> platformId;
  final Value<String> title;
  final Value<String> body;
  final Value<int> rowid;
  const NotificationScheduleCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.orderId = const Value.absent(),
    this.refId = const Value.absent(),
    this.fireAt = const Value.absent(),
    this.platformId = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotificationScheduleCompanion.insert({
    required String id,
    required String kind,
    required String orderId,
    required String refId,
    required DateTime fireAt,
    required int platformId,
    required String title,
    required String body,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       orderId = Value(orderId),
       refId = Value(refId),
       fireAt = Value(fireAt),
       platformId = Value(platformId),
       title = Value(title),
       body = Value(body);
  static Insertable<NotificationScheduleData> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? orderId,
    Expression<String>? refId,
    Expression<DateTime>? fireAt,
    Expression<int>? platformId,
    Expression<String>? title,
    Expression<String>? body,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (orderId != null) 'order_id': orderId,
      if (refId != null) 'ref_id': refId,
      if (fireAt != null) 'fire_at': fireAt,
      if (platformId != null) 'platform_id': platformId,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotificationScheduleCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String>? orderId,
    Value<String>? refId,
    Value<DateTime>? fireAt,
    Value<int>? platformId,
    Value<String>? title,
    Value<String>? body,
    Value<int>? rowid,
  }) {
    return NotificationScheduleCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      orderId: orderId ?? this.orderId,
      refId: refId ?? this.refId,
      fireAt: fireAt ?? this.fireAt,
      platformId: platformId ?? this.platformId,
      title: title ?? this.title,
      body: body ?? this.body,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (fireAt.present) {
      map['fire_at'] = Variable<DateTime>(fireAt.value);
    }
    if (platformId.present) {
      map['platform_id'] = Variable<int>(platformId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationScheduleCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('orderId: $orderId, ')
          ..write('refId: $refId, ')
          ..write('fireAt: $fireAt, ')
          ..write('platformId: $platformId, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Setting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String key;
  final String value;
  const Setting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({String? key, String? value}) =>
      Setting(key: key ?? this.key, value: value ?? this.value);
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting && other.key == this.key && other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<Setting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncLogTable extends SyncLog with TableInfo<$SyncLogTable, SyncLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncLogTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, at, level, message];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncLogData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
    );
  }

  @override
  $SyncLogTable createAlias(String alias) {
    return $SyncLogTable(attachedDatabase, alias);
  }
}

class SyncLogData extends DataClass implements Insertable<SyncLogData> {
  final int id;
  final DateTime at;
  final String level;
  final String message;
  const SyncLogData({
    required this.id,
    required this.at,
    required this.level,
    required this.message,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['at'] = Variable<DateTime>(at);
    map['level'] = Variable<String>(level);
    map['message'] = Variable<String>(message);
    return map;
  }

  SyncLogCompanion toCompanion(bool nullToAbsent) {
    return SyncLogCompanion(
      id: Value(id),
      at: Value(at),
      level: Value(level),
      message: Value(message),
    );
  }

  factory SyncLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncLogData(
      id: serializer.fromJson<int>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      level: serializer.fromJson<String>(json['level']),
      message: serializer.fromJson<String>(json['message']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'at': serializer.toJson<DateTime>(at),
      'level': serializer.toJson<String>(level),
      'message': serializer.toJson<String>(message),
    };
  }

  SyncLogData copyWith({
    int? id,
    DateTime? at,
    String? level,
    String? message,
  }) => SyncLogData(
    id: id ?? this.id,
    at: at ?? this.at,
    level: level ?? this.level,
    message: message ?? this.message,
  );
  SyncLogData copyWithCompanion(SyncLogCompanion data) {
    return SyncLogData(
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      level: data.level.present ? data.level.value : this.level,
      message: data.message.present ? data.message.value : this.message,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncLogData(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('level: $level, ')
          ..write('message: $message')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, at, level, message);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncLogData &&
          other.id == this.id &&
          other.at == this.at &&
          other.level == this.level &&
          other.message == this.message);
}

class SyncLogCompanion extends UpdateCompanion<SyncLogData> {
  final Value<int> id;
  final Value<DateTime> at;
  final Value<String> level;
  final Value<String> message;
  const SyncLogCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.level = const Value.absent(),
    this.message = const Value.absent(),
  });
  SyncLogCompanion.insert({
    this.id = const Value.absent(),
    required DateTime at,
    required String level,
    required String message,
  }) : at = Value(at),
       level = Value(level),
       message = Value(message);
  static Insertable<SyncLogData> custom({
    Expression<int>? id,
    Expression<DateTime>? at,
    Expression<String>? level,
    Expression<String>? message,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (level != null) 'level': level,
      if (message != null) 'message': message,
    });
  }

  SyncLogCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? at,
    Value<String>? level,
    Value<String>? message,
  }) {
    return SyncLogCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      level: level ?? this.level,
      message: message ?? this.message,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncLogCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('level: $level, ')
          ..write('message: $message')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $ClientsTable clients = $ClientsTable(this);
  late final $GarmentCategoriesTable garmentCategories =
      $GarmentCategoriesTable(this);
  late final $GarmentTypesTable garmentTypes = $GarmentTypesTable(this);
  late final $MeasurementTemplatesTable measurementTemplates =
      $MeasurementTemplatesTable(this);
  late final $MeasurementTemplateFieldsTable measurementTemplateFields =
      $MeasurementTemplateFieldsTable(this);
  late final $ClientMeasurementsTable clientMeasurements =
      $ClientMeasurementsTable(this);
  late final $ClientMeasurementValuesTable clientMeasurementValues =
      $ClientMeasurementValuesTable(this);
  late final $OrdersTable orders = $OrdersTable(this);
  late final $OrderFittingsTable orderFittings = $OrderFittingsTable(this);
  late final $OrderMediaTable orderMedia = $OrderMediaTable(this);
  late final $PaymentsTable payments = $PaymentsTable(this);
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  late final $SyncStateTable syncState = $SyncStateTable(this);
  late final $NotificationScheduleTable notificationSchedule =
      $NotificationScheduleTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $SyncLogTable syncLog = $SyncLogTable(this);
  late final Index idxClientsName = Index(
    'idx_clients_name',
    'CREATE INDEX idx_clients_name ON clients (full_name)',
  );
  late final Index idxClientsDeleted = Index(
    'idx_clients_deleted',
    'CREATE INDEX idx_clients_deleted ON clients (deleted_at)',
  );
  late final Index idxGarmentTypesCat = Index(
    'idx_garment_types_cat',
    'CREATE INDEX idx_garment_types_cat ON garment_types (category_id)',
  );
  late final Index idxTemplatesType = Index(
    'idx_templates_type',
    'CREATE INDEX idx_templates_type ON measurement_templates (garment_type_id)',
  );
  late final Index idxCmClient = Index(
    'idx_cm_client',
    'CREATE INDEX idx_cm_client ON client_measurements (client_id, taken_at)',
  );
  late final Index idxCmOrder = Index(
    'idx_cm_order',
    'CREATE INDEX idx_cm_order ON client_measurements (order_id)',
  );
  late final Index idxOrdersClient = Index(
    'idx_orders_client',
    'CREATE INDEX idx_orders_client ON orders (client_id)',
  );
  late final Index idxOrdersDelivery = Index(
    'idx_orders_delivery',
    'CREATE INDEX idx_orders_delivery ON orders (delivery_day)',
  );
  late final Index idxOrdersOrderday = Index(
    'idx_orders_orderday',
    'CREATE INDEX idx_orders_orderday ON orders (order_day)',
  );
  late final Index idxOrdersStatus = Index(
    'idx_orders_status',
    'CREATE INDEX idx_orders_status ON orders (status)',
  );
  late final Index idxOrdersDeleted = Index(
    'idx_orders_deleted',
    'CREATE INDEX idx_orders_deleted ON orders (deleted_at)',
  );
  late final Index idxFittingsOrder = Index(
    'idx_fittings_order',
    'CREATE INDEX idx_fittings_order ON order_fittings (order_id)',
  );
  late final Index idxFittingsDay = Index(
    'idx_fittings_day',
    'CREATE INDEX idx_fittings_day ON order_fittings (fitting_day)',
  );
  late final Index idxMediaOrder = Index(
    'idx_media_order',
    'CREATE INDEX idx_media_order ON order_media (order_id)',
  );
  late final Index idxMediaUpload = Index(
    'idx_media_upload',
    'CREATE INDEX idx_media_upload ON order_media (upload_status)',
  );
  late final Index idxPaymentsOrder = Index(
    'idx_payments_order',
    'CREATE INDEX idx_payments_order ON payments (order_id)',
  );
  late final Index idxPaymentsPaidat = Index(
    'idx_payments_paidat',
    'CREATE INDEX idx_payments_paidat ON payments (paid_at)',
  );
  late final Index idxQueueEntity = Index(
    'idx_queue_entity',
    'CREATE INDEX idx_queue_entity ON sync_queue (entity_type, entity_id)',
  );
  late final Index idxNotifFire = Index(
    'idx_notif_fire',
    'CREATE INDEX idx_notif_fire ON notification_schedule (fire_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiles,
    clients,
    garmentCategories,
    garmentTypes,
    measurementTemplates,
    measurementTemplateFields,
    clientMeasurements,
    clientMeasurementValues,
    orders,
    orderFittings,
    orderMedia,
    payments,
    syncQueue,
    syncState,
    notificationSchedule,
    settings,
    syncLog,
    idxClientsName,
    idxClientsDeleted,
    idxGarmentTypesCat,
    idxTemplatesType,
    idxCmClient,
    idxCmOrder,
    idxOrdersClient,
    idxOrdersDelivery,
    idxOrdersOrderday,
    idxOrdersStatus,
    idxOrdersDeleted,
    idxFittingsOrder,
    idxFittingsDay,
    idxMediaOrder,
    idxMediaUpload,
    idxPaymentsOrder,
    idxPaymentsPaidat,
    idxQueueEntity,
    idxNotifFire,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'measurement_templates',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('measurement_template_fields', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'client_measurements',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('client_measurement_values', kind: UpdateKind.delete),
      ],
    ),
  ]);
}

typedef $$ProfilesTableCreateCompanionBuilder =
    ProfilesCompanion Function({
      required String id,
      required String workshopId,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required DateTime localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String deviceId,
      Value<String> syncStatus,
      required String ownerName,
      Value<String?> workshopName,
      Value<String?> phone,
      Value<String?> address,
      Value<String?> logoLocalPath,
      Value<String?> logoRemotePath,
      Value<String> currency,
      Value<String> defaultUnit,
      Value<int> rowid,
    });
typedef $$ProfilesTableUpdateCompanionBuilder =
    ProfilesCompanion Function({
      Value<String> id,
      Value<String> workshopId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> deviceId,
      Value<String> syncStatus,
      Value<String> ownerName,
      Value<String?> workshopName,
      Value<String?> phone,
      Value<String?> address,
      Value<String?> logoLocalPath,
      Value<String?> logoRemotePath,
      Value<String> currency,
      Value<String> defaultUnit,
      Value<int> rowid,
    });

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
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

  ColumnFilters<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get workshopName => $composableBuilder(
    column: $table.workshopName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoLocalPath => $composableBuilder(
    column: $table.logoLocalPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoRemotePath => $composableBuilder(
    column: $table.logoRemotePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultUnit => $composableBuilder(
    column: $table.defaultUnit,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get workshopName => $composableBuilder(
    column: $table.workshopName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoLocalPath => $composableBuilder(
    column: $table.logoLocalPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoRemotePath => $composableBuilder(
    column: $table.logoRemotePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultUnit => $composableBuilder(
    column: $table.defaultUnit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get workshopName => $composableBuilder(
    column: $table.workshopName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get logoLocalPath => $composableBuilder(
    column: $table.logoLocalPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get logoRemotePath => $composableBuilder(
    column: $table.logoRemotePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get defaultUnit => $composableBuilder(
    column: $table.defaultUnit,
    builder: (column) => column,
  );
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          Profile,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
          Profile,
          PrefetchHooks Function()
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workshopId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String?> workshopName = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> logoLocalPath = const Value.absent(),
                Value<String?> logoRemotePath = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String> defaultUnit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                ownerName: ownerName,
                workshopName: workshopName,
                phone: phone,
                address: address,
                logoLocalPath: logoLocalPath,
                logoRemotePath: logoRemotePath,
                currency: currency,
                defaultUnit: defaultUnit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workshopId,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required DateTime localUpdatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String deviceId,
                Value<String> syncStatus = const Value.absent(),
                required String ownerName,
                Value<String?> workshopName = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> logoLocalPath = const Value.absent(),
                Value<String?> logoRemotePath = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String> defaultUnit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                ownerName: ownerName,
                workshopName: workshopName,
                phone: phone,
                address: address,
                logoLocalPath: logoLocalPath,
                logoRemotePath: logoRemotePath,
                currency: currency,
                defaultUnit: defaultUnit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilesTable, Profile>(table),
                  BaseReferences<_$AppDatabase, $ProfilesTable, Profile>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      Profile,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
      Profile,
      PrefetchHooks Function()
    >;
typedef $$ClientsTableCreateCompanionBuilder =
    ClientsCompanion Function({
      required String id,
      required String workshopId,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required DateTime localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String deviceId,
      Value<String> syncStatus,
      required String fullName,
      Value<String?> phone,
      Value<String?> whatsapp,
      Value<String?> email,
      Value<String?> address,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$ClientsTableUpdateCompanionBuilder =
    ClientsCompanion Function({
      Value<String> id,
      Value<String> workshopId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> deviceId,
      Value<String> syncStatus,
      Value<String> fullName,
      Value<String?> phone,
      Value<String?> whatsapp,
      Value<String?> email,
      Value<String?> address,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$ClientsTableFilterComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableFilterComposer({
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

  ColumnFilters<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get whatsapp => $composableBuilder(
    column: $table.whatsapp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClientsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableOrderingComposer({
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

  ColumnOrderings<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get whatsapp => $composableBuilder(
    column: $table.whatsapp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get whatsapp =>
      $composableBuilder(column: $table.whatsapp, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$ClientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientsTable,
          Client,
          $$ClientsTableFilterComposer,
          $$ClientsTableOrderingComposer,
          $$ClientsTableAnnotationComposer,
          $$ClientsTableCreateCompanionBuilder,
          $$ClientsTableUpdateCompanionBuilder,
          (Client, BaseReferences<_$AppDatabase, $ClientsTable, Client>),
          Client,
          PrefetchHooks Function()
        > {
  $$ClientsTableTableManager(_$AppDatabase db, $ClientsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workshopId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> whatsapp = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientsCompanion(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                fullName: fullName,
                phone: phone,
                whatsapp: whatsapp,
                email: email,
                address: address,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workshopId,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required DateTime localUpdatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String deviceId,
                Value<String> syncStatus = const Value.absent(),
                required String fullName,
                Value<String?> phone = const Value.absent(),
                Value<String?> whatsapp = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientsCompanion.insert(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                fullName: fullName,
                phone: phone,
                whatsapp: whatsapp,
                email: email,
                address: address,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClientsTable, Client>(table),
                  BaseReferences<_$AppDatabase, $ClientsTable, Client>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientsTable,
      Client,
      $$ClientsTableFilterComposer,
      $$ClientsTableOrderingComposer,
      $$ClientsTableAnnotationComposer,
      $$ClientsTableCreateCompanionBuilder,
      $$ClientsTableUpdateCompanionBuilder,
      (Client, BaseReferences<_$AppDatabase, $ClientsTable, Client>),
      Client,
      PrefetchHooks Function()
    >;
typedef $$GarmentCategoriesTableCreateCompanionBuilder =
    GarmentCategoriesCompanion Function({
      required String id,
      required String workshopId,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required DateTime localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String deviceId,
      Value<String> syncStatus,
      required String key,
      required String label,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$GarmentCategoriesTableUpdateCompanionBuilder =
    GarmentCategoriesCompanion Function({
      Value<String> id,
      Value<String> workshopId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> deviceId,
      Value<String> syncStatus,
      Value<String> key,
      Value<String> label,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$GarmentCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $GarmentCategoriesTable> {
  $$GarmentCategoriesTableFilterComposer({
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

  ColumnFilters<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GarmentCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $GarmentCategoriesTable> {
  $$GarmentCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GarmentCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GarmentCategoriesTable> {
  $$GarmentCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$GarmentCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GarmentCategoriesTable,
          GarmentCategory,
          $$GarmentCategoriesTableFilterComposer,
          $$GarmentCategoriesTableOrderingComposer,
          $$GarmentCategoriesTableAnnotationComposer,
          $$GarmentCategoriesTableCreateCompanionBuilder,
          $$GarmentCategoriesTableUpdateCompanionBuilder,
          (
            GarmentCategory,
            BaseReferences<
              _$AppDatabase,
              $GarmentCategoriesTable,
              GarmentCategory
            >,
          ),
          GarmentCategory,
          PrefetchHooks Function()
        > {
  $$GarmentCategoriesTableTableManager(
    _$AppDatabase db,
    $GarmentCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GarmentCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GarmentCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GarmentCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workshopId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GarmentCategoriesCompanion(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                key: key,
                label: label,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workshopId,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required DateTime localUpdatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String deviceId,
                Value<String> syncStatus = const Value.absent(),
                required String key,
                required String label,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GarmentCategoriesCompanion.insert(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                key: key,
                label: label,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GarmentCategoriesTable, GarmentCategory>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $GarmentCategoriesTable,
                    GarmentCategory
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GarmentCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GarmentCategoriesTable,
      GarmentCategory,
      $$GarmentCategoriesTableFilterComposer,
      $$GarmentCategoriesTableOrderingComposer,
      $$GarmentCategoriesTableAnnotationComposer,
      $$GarmentCategoriesTableCreateCompanionBuilder,
      $$GarmentCategoriesTableUpdateCompanionBuilder,
      (
        GarmentCategory,
        BaseReferences<_$AppDatabase, $GarmentCategoriesTable, GarmentCategory>,
      ),
      GarmentCategory,
      PrefetchHooks Function()
    >;
typedef $$GarmentTypesTableCreateCompanionBuilder =
    GarmentTypesCompanion Function({
      required String id,
      required String workshopId,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required DateTime localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String deviceId,
      Value<String> syncStatus,
      required String categoryId,
      required String name,
      Value<String?> childGender,
      Value<bool> isCustom,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$GarmentTypesTableUpdateCompanionBuilder =
    GarmentTypesCompanion Function({
      Value<String> id,
      Value<String> workshopId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> deviceId,
      Value<String> syncStatus,
      Value<String> categoryId,
      Value<String> name,
      Value<String?> childGender,
      Value<bool> isCustom,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$GarmentTypesTableFilterComposer
    extends Composer<_$AppDatabase, $GarmentTypesTable> {
  $$GarmentTypesTableFilterComposer({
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

  ColumnFilters<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childGender => $composableBuilder(
    column: $table.childGender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GarmentTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $GarmentTypesTable> {
  $$GarmentTypesTableOrderingComposer({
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

  ColumnOrderings<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childGender => $composableBuilder(
    column: $table.childGender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GarmentTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GarmentTypesTable> {
  $$GarmentTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get childGender => $composableBuilder(
    column: $table.childGender,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$GarmentTypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GarmentTypesTable,
          GarmentType,
          $$GarmentTypesTableFilterComposer,
          $$GarmentTypesTableOrderingComposer,
          $$GarmentTypesTableAnnotationComposer,
          $$GarmentTypesTableCreateCompanionBuilder,
          $$GarmentTypesTableUpdateCompanionBuilder,
          (
            GarmentType,
            BaseReferences<_$AppDatabase, $GarmentTypesTable, GarmentType>,
          ),
          GarmentType,
          PrefetchHooks Function()
        > {
  $$GarmentTypesTableTableManager(_$AppDatabase db, $GarmentTypesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GarmentTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GarmentTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GarmentTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workshopId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> childGender = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GarmentTypesCompanion(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                categoryId: categoryId,
                name: name,
                childGender: childGender,
                isCustom: isCustom,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workshopId,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required DateTime localUpdatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String deviceId,
                Value<String> syncStatus = const Value.absent(),
                required String categoryId,
                required String name,
                Value<String?> childGender = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GarmentTypesCompanion.insert(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                categoryId: categoryId,
                name: name,
                childGender: childGender,
                isCustom: isCustom,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GarmentTypesTable, GarmentType>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $GarmentTypesTable,
                    GarmentType
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GarmentTypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GarmentTypesTable,
      GarmentType,
      $$GarmentTypesTableFilterComposer,
      $$GarmentTypesTableOrderingComposer,
      $$GarmentTypesTableAnnotationComposer,
      $$GarmentTypesTableCreateCompanionBuilder,
      $$GarmentTypesTableUpdateCompanionBuilder,
      (
        GarmentType,
        BaseReferences<_$AppDatabase, $GarmentTypesTable, GarmentType>,
      ),
      GarmentType,
      PrefetchHooks Function()
    >;
typedef $$MeasurementTemplatesTableCreateCompanionBuilder =
    MeasurementTemplatesCompanion Function({
      required String id,
      required String workshopId,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required DateTime localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String deviceId,
      Value<String> syncStatus,
      required String garmentTypeId,
      required String name,
      Value<String> unit,
      Value<String?> note,
      Value<String?> schemaImageLocalPath,
      Value<String?> schemaImageRemotePath,
      Value<bool> isReusableModel,
      Value<String?> duplicatedFromId,
      Value<int> rowid,
    });
typedef $$MeasurementTemplatesTableUpdateCompanionBuilder =
    MeasurementTemplatesCompanion Function({
      Value<String> id,
      Value<String> workshopId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> deviceId,
      Value<String> syncStatus,
      Value<String> garmentTypeId,
      Value<String> name,
      Value<String> unit,
      Value<String?> note,
      Value<String?> schemaImageLocalPath,
      Value<String?> schemaImageRemotePath,
      Value<bool> isReusableModel,
      Value<String?> duplicatedFromId,
      Value<int> rowid,
    });

final class $$MeasurementTemplatesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MeasurementTemplatesTable,
          MeasurementTemplate
        > {
  $$MeasurementTemplatesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $MeasurementTemplateFieldsTable,
    List<MeasurementTemplateField>
  >
  _measurementTemplateFieldsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.measurementTemplateFields,
    aliasName:
        'measurement_templates__id__measurement_template_fields__template_id',
  );

  $$MeasurementTemplateFieldsTableProcessedTableManager
  get measurementTemplateFieldsRefs {
    final manager = $$MeasurementTemplateFieldsTableTableManager(
      $_db,
      $_db.measurementTemplateFields,
    ).filter((f) => f.templateId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _measurementTemplateFieldsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MeasurementTemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $MeasurementTemplatesTable> {
  $$MeasurementTemplatesTableFilterComposer({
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

  ColumnFilters<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentTypeId => $composableBuilder(
    column: $table.garmentTypeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get schemaImageLocalPath => $composableBuilder(
    column: $table.schemaImageLocalPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get schemaImageRemotePath => $composableBuilder(
    column: $table.schemaImageRemotePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReusableModel => $composableBuilder(
    column: $table.isReusableModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get duplicatedFromId => $composableBuilder(
    column: $table.duplicatedFromId,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> measurementTemplateFieldsRefs(
    Expression<bool> Function($$MeasurementTemplateFieldsTableFilterComposer f)
    f,
  ) {
    final $$MeasurementTemplateFieldsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.measurementTemplateFields,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementTemplateFieldsTableFilterComposer(
                $db: $db,
                $table: $db.measurementTemplateFields,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MeasurementTemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $MeasurementTemplatesTable> {
  $$MeasurementTemplatesTableOrderingComposer({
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

  ColumnOrderings<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentTypeId => $composableBuilder(
    column: $table.garmentTypeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get schemaImageLocalPath => $composableBuilder(
    column: $table.schemaImageLocalPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get schemaImageRemotePath => $composableBuilder(
    column: $table.schemaImageRemotePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReusableModel => $composableBuilder(
    column: $table.isReusableModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get duplicatedFromId => $composableBuilder(
    column: $table.duplicatedFromId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MeasurementTemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MeasurementTemplatesTable> {
  $$MeasurementTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get garmentTypeId => $composableBuilder(
    column: $table.garmentTypeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get schemaImageLocalPath => $composableBuilder(
    column: $table.schemaImageLocalPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get schemaImageRemotePath => $composableBuilder(
    column: $table.schemaImageRemotePath,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isReusableModel => $composableBuilder(
    column: $table.isReusableModel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get duplicatedFromId => $composableBuilder(
    column: $table.duplicatedFromId,
    builder: (column) => column,
  );

  Expression<T> measurementTemplateFieldsRefs<T extends Object>(
    Expression<T> Function($$MeasurementTemplateFieldsTableAnnotationComposer a)
    f,
  ) {
    final $$MeasurementTemplateFieldsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.measurementTemplateFields,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementTemplateFieldsTableAnnotationComposer(
                $db: $db,
                $table: $db.measurementTemplateFields,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MeasurementTemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MeasurementTemplatesTable,
          MeasurementTemplate,
          $$MeasurementTemplatesTableFilterComposer,
          $$MeasurementTemplatesTableOrderingComposer,
          $$MeasurementTemplatesTableAnnotationComposer,
          $$MeasurementTemplatesTableCreateCompanionBuilder,
          $$MeasurementTemplatesTableUpdateCompanionBuilder,
          (MeasurementTemplate, $$MeasurementTemplatesTableReferences),
          MeasurementTemplate,
          PrefetchHooks Function({bool measurementTemplateFieldsRefs})
        > {
  $$MeasurementTemplatesTableTableManager(
    _$AppDatabase db,
    $MeasurementTemplatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeasurementTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeasurementTemplatesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MeasurementTemplatesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workshopId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> garmentTypeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> schemaImageLocalPath = const Value.absent(),
                Value<String?> schemaImageRemotePath = const Value.absent(),
                Value<bool> isReusableModel = const Value.absent(),
                Value<String?> duplicatedFromId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementTemplatesCompanion(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                garmentTypeId: garmentTypeId,
                name: name,
                unit: unit,
                note: note,
                schemaImageLocalPath: schemaImageLocalPath,
                schemaImageRemotePath: schemaImageRemotePath,
                isReusableModel: isReusableModel,
                duplicatedFromId: duplicatedFromId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workshopId,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required DateTime localUpdatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String deviceId,
                Value<String> syncStatus = const Value.absent(),
                required String garmentTypeId,
                required String name,
                Value<String> unit = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> schemaImageLocalPath = const Value.absent(),
                Value<String?> schemaImageRemotePath = const Value.absent(),
                Value<bool> isReusableModel = const Value.absent(),
                Value<String?> duplicatedFromId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementTemplatesCompanion.insert(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                garmentTypeId: garmentTypeId,
                name: name,
                unit: unit,
                note: note,
                schemaImageLocalPath: schemaImageLocalPath,
                schemaImageRemotePath: schemaImageRemotePath,
                isReusableModel: isReusableModel,
                duplicatedFromId: duplicatedFromId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MeasurementTemplatesTable, MeasurementTemplate>(
                    table,
                  ),
                  $$MeasurementTemplatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({measurementTemplateFieldsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (measurementTemplateFieldsRefs) db.measurementTemplateFields,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (measurementTemplateFieldsRefs)
                    await $_getPrefetchedDataByColumns<
                      MeasurementTemplate,
                      $MeasurementTemplatesTable,
                      MeasurementTemplateField,
                      $MeasurementTemplateFieldsTable
                    >(
                      currentTable: table,
                      referencedTable: $$MeasurementTemplatesTableReferences
                          ._measurementTemplateFieldsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MeasurementTemplatesTableReferences(
                            db,
                            table,
                            p0,
                          ).measurementTemplateFieldsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'template_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MeasurementTemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MeasurementTemplatesTable,
      MeasurementTemplate,
      $$MeasurementTemplatesTableFilterComposer,
      $$MeasurementTemplatesTableOrderingComposer,
      $$MeasurementTemplatesTableAnnotationComposer,
      $$MeasurementTemplatesTableCreateCompanionBuilder,
      $$MeasurementTemplatesTableUpdateCompanionBuilder,
      (MeasurementTemplate, $$MeasurementTemplatesTableReferences),
      MeasurementTemplate,
      PrefetchHooks Function({bool measurementTemplateFieldsRefs})
    >;
typedef $$MeasurementTemplateFieldsTableCreateCompanionBuilder =
    MeasurementTemplateFieldsCompanion Function({
      required String id,
      required String templateId,
      required String label,
      Value<String?> abbreviation,
      Value<String?> symbol,
      Value<String?> unit,
      Value<String?> note,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$MeasurementTemplateFieldsTableUpdateCompanionBuilder =
    MeasurementTemplateFieldsCompanion Function({
      Value<String> id,
      Value<String> templateId,
      Value<String> label,
      Value<String?> abbreviation,
      Value<String?> symbol,
      Value<String?> unit,
      Value<String?> note,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$MeasurementTemplateFieldsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MeasurementTemplateFieldsTable,
          MeasurementTemplateField
        > {
  $$MeasurementTemplateFieldsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MeasurementTemplatesTable _templateIdTable(_$AppDatabase db) =>
      db.measurementTemplates.createAlias(
        'measurement_template_fields__template_id__measurement_templates__id',
      );

  $$MeasurementTemplatesTableProcessedTableManager get templateId {
    final $_column = $_itemColumn<String>('template_id')!;

    final manager = $$MeasurementTemplatesTableTableManager(
      $_db,
      $_db.measurementTemplates,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MeasurementTemplateFieldsTableFilterComposer
    extends Composer<_$AppDatabase, $MeasurementTemplateFieldsTable> {
  $$MeasurementTemplateFieldsTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get abbreviation => $composableBuilder(
    column: $table.abbreviation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$MeasurementTemplatesTableFilterComposer get templateId {
    final $$MeasurementTemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.measurementTemplates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MeasurementTemplatesTableFilterComposer(
            $db: $db,
            $table: $db.measurementTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MeasurementTemplateFieldsTableOrderingComposer
    extends Composer<_$AppDatabase, $MeasurementTemplateFieldsTable> {
  $$MeasurementTemplateFieldsTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abbreviation => $composableBuilder(
    column: $table.abbreviation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$MeasurementTemplatesTableOrderingComposer get templateId {
    final $$MeasurementTemplatesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.templateId,
          referencedTable: $db.measurementTemplates,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementTemplatesTableOrderingComposer(
                $db: $db,
                $table: $db.measurementTemplates,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MeasurementTemplateFieldsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MeasurementTemplateFieldsTable> {
  $$MeasurementTemplateFieldsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get abbreviation => $composableBuilder(
    column: $table.abbreviation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get symbol =>
      $composableBuilder(column: $table.symbol, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$MeasurementTemplatesTableAnnotationComposer get templateId {
    final $$MeasurementTemplatesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.templateId,
          referencedTable: $db.measurementTemplates,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementTemplatesTableAnnotationComposer(
                $db: $db,
                $table: $db.measurementTemplates,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MeasurementTemplateFieldsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MeasurementTemplateFieldsTable,
          MeasurementTemplateField,
          $$MeasurementTemplateFieldsTableFilterComposer,
          $$MeasurementTemplateFieldsTableOrderingComposer,
          $$MeasurementTemplateFieldsTableAnnotationComposer,
          $$MeasurementTemplateFieldsTableCreateCompanionBuilder,
          $$MeasurementTemplateFieldsTableUpdateCompanionBuilder,
          (
            MeasurementTemplateField,
            $$MeasurementTemplateFieldsTableReferences,
          ),
          MeasurementTemplateField,
          PrefetchHooks Function({bool templateId})
        > {
  $$MeasurementTemplateFieldsTableTableManager(
    _$AppDatabase db,
    $MeasurementTemplateFieldsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeasurementTemplateFieldsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MeasurementTemplateFieldsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MeasurementTemplateFieldsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> templateId = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String?> abbreviation = const Value.absent(),
                Value<String?> symbol = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementTemplateFieldsCompanion(
                id: id,
                templateId: templateId,
                label: label,
                abbreviation: abbreviation,
                symbol: symbol,
                unit: unit,
                note: note,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String templateId,
                required String label,
                Value<String?> abbreviation = const Value.absent(),
                Value<String?> symbol = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => MeasurementTemplateFieldsCompanion.insert(
                id: id,
                templateId: templateId,
                label: label,
                abbreviation: abbreviation,
                symbol: symbol,
                unit: unit,
                note: note,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MeasurementTemplateFieldsTable,
                    MeasurementTemplateField
                  >(table),
                  $$MeasurementTemplateFieldsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({templateId = false}) {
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
                    if (templateId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.templateId,
                                referencedTable:
                                    $$MeasurementTemplateFieldsTableReferences
                                        ._templateIdTable(db),
                                referencedColumn:
                                    $$MeasurementTemplateFieldsTableReferences
                                        ._templateIdTable(db)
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

typedef $$MeasurementTemplateFieldsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MeasurementTemplateFieldsTable,
      MeasurementTemplateField,
      $$MeasurementTemplateFieldsTableFilterComposer,
      $$MeasurementTemplateFieldsTableOrderingComposer,
      $$MeasurementTemplateFieldsTableAnnotationComposer,
      $$MeasurementTemplateFieldsTableCreateCompanionBuilder,
      $$MeasurementTemplateFieldsTableUpdateCompanionBuilder,
      (MeasurementTemplateField, $$MeasurementTemplateFieldsTableReferences),
      MeasurementTemplateField,
      PrefetchHooks Function({bool templateId})
    >;
typedef $$ClientMeasurementsTableCreateCompanionBuilder =
    ClientMeasurementsCompanion Function({
      required String id,
      required String workshopId,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required DateTime localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String deviceId,
      Value<String> syncStatus,
      required String clientId,
      required String garmentTypeId,
      Value<String?> templateId,
      Value<String?> orderId,
      required DateTime takenAt,
      required String templateNameSnapshot,
      required String garmentLabelSnapshot,
      required String unitSnapshot,
      Value<String?> notes,
      Value<String?> conflictOfId,
      Value<int> rowid,
    });
typedef $$ClientMeasurementsTableUpdateCompanionBuilder =
    ClientMeasurementsCompanion Function({
      Value<String> id,
      Value<String> workshopId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> deviceId,
      Value<String> syncStatus,
      Value<String> clientId,
      Value<String> garmentTypeId,
      Value<String?> templateId,
      Value<String?> orderId,
      Value<DateTime> takenAt,
      Value<String> templateNameSnapshot,
      Value<String> garmentLabelSnapshot,
      Value<String> unitSnapshot,
      Value<String?> notes,
      Value<String?> conflictOfId,
      Value<int> rowid,
    });

final class $$ClientMeasurementsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ClientMeasurementsTable,
          ClientMeasurement
        > {
  $$ClientMeasurementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ClientMeasurementValuesTable,
    List<ClientMeasurementValue>
  >
  _clientMeasurementValuesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.clientMeasurementValues,
    aliasName:
        'client_measurements__id__client_measurement_values__measurement_id',
  );

  $$ClientMeasurementValuesTableProcessedTableManager
  get clientMeasurementValuesRefs {
    final manager = $$ClientMeasurementValuesTableTableManager(
      $_db,
      $_db.clientMeasurementValues,
    ).filter((f) => f.measurementId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _clientMeasurementValuesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClientMeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $ClientMeasurementsTable> {
  $$ClientMeasurementsTableFilterComposer({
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

  ColumnFilters<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentTypeId => $composableBuilder(
    column: $table.garmentTypeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateNameSnapshot => $composableBuilder(
    column: $table.templateNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentLabelSnapshot => $composableBuilder(
    column: $table.garmentLabelSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conflictOfId => $composableBuilder(
    column: $table.conflictOfId,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> clientMeasurementValuesRefs(
    Expression<bool> Function($$ClientMeasurementValuesTableFilterComposer f) f,
  ) {
    final $$ClientMeasurementValuesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.clientMeasurementValues,
          getReferencedColumn: (t) => t.measurementId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClientMeasurementValuesTableFilterComposer(
                $db: $db,
                $table: $db.clientMeasurementValues,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ClientMeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientMeasurementsTable> {
  $$ClientMeasurementsTableOrderingComposer({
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

  ColumnOrderings<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentTypeId => $composableBuilder(
    column: $table.garmentTypeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateNameSnapshot => $composableBuilder(
    column: $table.templateNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentLabelSnapshot => $composableBuilder(
    column: $table.garmentLabelSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conflictOfId => $composableBuilder(
    column: $table.conflictOfId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientMeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientMeasurementsTable> {
  $$ClientMeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<String> get garmentTypeId => $composableBuilder(
    column: $table.garmentTypeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get orderId =>
      $composableBuilder(column: $table.orderId, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get templateNameSnapshot => $composableBuilder(
    column: $table.templateNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get garmentLabelSnapshot => $composableBuilder(
    column: $table.garmentLabelSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get conflictOfId => $composableBuilder(
    column: $table.conflictOfId,
    builder: (column) => column,
  );

  Expression<T> clientMeasurementValuesRefs<T extends Object>(
    Expression<T> Function($$ClientMeasurementValuesTableAnnotationComposer a)
    f,
  ) {
    final $$ClientMeasurementValuesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.clientMeasurementValues,
          getReferencedColumn: (t) => t.measurementId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClientMeasurementValuesTableAnnotationComposer(
                $db: $db,
                $table: $db.clientMeasurementValues,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ClientMeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientMeasurementsTable,
          ClientMeasurement,
          $$ClientMeasurementsTableFilterComposer,
          $$ClientMeasurementsTableOrderingComposer,
          $$ClientMeasurementsTableAnnotationComposer,
          $$ClientMeasurementsTableCreateCompanionBuilder,
          $$ClientMeasurementsTableUpdateCompanionBuilder,
          (ClientMeasurement, $$ClientMeasurementsTableReferences),
          ClientMeasurement,
          PrefetchHooks Function({bool clientMeasurementValuesRefs})
        > {
  $$ClientMeasurementsTableTableManager(
    _$AppDatabase db,
    $ClientMeasurementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientMeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientMeasurementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientMeasurementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workshopId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> clientId = const Value.absent(),
                Value<String> garmentTypeId = const Value.absent(),
                Value<String?> templateId = const Value.absent(),
                Value<String?> orderId = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<String> templateNameSnapshot = const Value.absent(),
                Value<String> garmentLabelSnapshot = const Value.absent(),
                Value<String> unitSnapshot = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> conflictOfId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientMeasurementsCompanion(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                clientId: clientId,
                garmentTypeId: garmentTypeId,
                templateId: templateId,
                orderId: orderId,
                takenAt: takenAt,
                templateNameSnapshot: templateNameSnapshot,
                garmentLabelSnapshot: garmentLabelSnapshot,
                unitSnapshot: unitSnapshot,
                notes: notes,
                conflictOfId: conflictOfId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workshopId,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required DateTime localUpdatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String deviceId,
                Value<String> syncStatus = const Value.absent(),
                required String clientId,
                required String garmentTypeId,
                Value<String?> templateId = const Value.absent(),
                Value<String?> orderId = const Value.absent(),
                required DateTime takenAt,
                required String templateNameSnapshot,
                required String garmentLabelSnapshot,
                required String unitSnapshot,
                Value<String?> notes = const Value.absent(),
                Value<String?> conflictOfId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientMeasurementsCompanion.insert(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                clientId: clientId,
                garmentTypeId: garmentTypeId,
                templateId: templateId,
                orderId: orderId,
                takenAt: takenAt,
                templateNameSnapshot: templateNameSnapshot,
                garmentLabelSnapshot: garmentLabelSnapshot,
                unitSnapshot: unitSnapshot,
                notes: notes,
                conflictOfId: conflictOfId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClientMeasurementsTable, ClientMeasurement>(
                    table,
                  ),
                  $$ClientMeasurementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({clientMeasurementValuesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (clientMeasurementValuesRefs) db.clientMeasurementValues,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (clientMeasurementValuesRefs)
                    await $_getPrefetchedDataByColumns<
                      ClientMeasurement,
                      $ClientMeasurementsTable,
                      ClientMeasurementValue,
                      $ClientMeasurementValuesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ClientMeasurementsTableReferences
                          ._clientMeasurementValuesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ClientMeasurementsTableReferences(
                            db,
                            table,
                            p0,
                          ).clientMeasurementValuesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'measurement_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ClientMeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientMeasurementsTable,
      ClientMeasurement,
      $$ClientMeasurementsTableFilterComposer,
      $$ClientMeasurementsTableOrderingComposer,
      $$ClientMeasurementsTableAnnotationComposer,
      $$ClientMeasurementsTableCreateCompanionBuilder,
      $$ClientMeasurementsTableUpdateCompanionBuilder,
      (ClientMeasurement, $$ClientMeasurementsTableReferences),
      ClientMeasurement,
      PrefetchHooks Function({bool clientMeasurementValuesRefs})
    >;
typedef $$ClientMeasurementValuesTableCreateCompanionBuilder =
    ClientMeasurementValuesCompanion Function({
      required String id,
      required String measurementId,
      Value<String?> fieldId,
      required String labelSnapshot,
      Value<String?> abbreviationSnapshot,
      Value<String?> symbolSnapshot,
      Value<String?> unitSnapshot,
      Value<double?> value,
      Value<String?> valueText,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$ClientMeasurementValuesTableUpdateCompanionBuilder =
    ClientMeasurementValuesCompanion Function({
      Value<String> id,
      Value<String> measurementId,
      Value<String?> fieldId,
      Value<String> labelSnapshot,
      Value<String?> abbreviationSnapshot,
      Value<String?> symbolSnapshot,
      Value<String?> unitSnapshot,
      Value<double?> value,
      Value<String?> valueText,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$ClientMeasurementValuesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ClientMeasurementValuesTable,
          ClientMeasurementValue
        > {
  $$ClientMeasurementValuesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClientMeasurementsTable _measurementIdTable(_$AppDatabase db) =>
      db.clientMeasurements.createAlias(
        'client_measurement_values__measurement_id__client_measurements__id',
      );

  $$ClientMeasurementsTableProcessedTableManager get measurementId {
    final $_column = $_itemColumn<String>('measurement_id')!;

    final manager = $$ClientMeasurementsTableTableManager(
      $_db,
      $_db.clientMeasurements,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_measurementIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ClientMeasurementValuesTableFilterComposer
    extends Composer<_$AppDatabase, $ClientMeasurementValuesTable> {
  $$ClientMeasurementValuesTableFilterComposer({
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

  ColumnFilters<String> get fieldId => $composableBuilder(
    column: $table.fieldId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get labelSnapshot => $composableBuilder(
    column: $table.labelSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get abbreviationSnapshot => $composableBuilder(
    column: $table.abbreviationSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symbolSnapshot => $composableBuilder(
    column: $table.symbolSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valueText => $composableBuilder(
    column: $table.valueText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ClientMeasurementsTableFilterComposer get measurementId {
    final $$ClientMeasurementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.measurementId,
      referencedTable: $db.clientMeasurements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientMeasurementsTableFilterComposer(
            $db: $db,
            $table: $db.clientMeasurements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClientMeasurementValuesTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientMeasurementValuesTable> {
  $$ClientMeasurementValuesTableOrderingComposer({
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

  ColumnOrderings<String> get fieldId => $composableBuilder(
    column: $table.fieldId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get labelSnapshot => $composableBuilder(
    column: $table.labelSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abbreviationSnapshot => $composableBuilder(
    column: $table.abbreviationSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symbolSnapshot => $composableBuilder(
    column: $table.symbolSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valueText => $composableBuilder(
    column: $table.valueText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClientMeasurementsTableOrderingComposer get measurementId {
    final $$ClientMeasurementsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.measurementId,
      referencedTable: $db.clientMeasurements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientMeasurementsTableOrderingComposer(
            $db: $db,
            $table: $db.clientMeasurements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClientMeasurementValuesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientMeasurementValuesTable> {
  $$ClientMeasurementValuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fieldId =>
      $composableBuilder(column: $table.fieldId, builder: (column) => column);

  GeneratedColumn<String> get labelSnapshot => $composableBuilder(
    column: $table.labelSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get abbreviationSnapshot => $composableBuilder(
    column: $table.abbreviationSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get symbolSnapshot => $composableBuilder(
    column: $table.symbolSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitSnapshot => $composableBuilder(
    column: $table.unitSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get valueText =>
      $composableBuilder(column: $table.valueText, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ClientMeasurementsTableAnnotationComposer get measurementId {
    final $$ClientMeasurementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.measurementId,
          referencedTable: $db.clientMeasurements,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClientMeasurementsTableAnnotationComposer(
                $db: $db,
                $table: $db.clientMeasurements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ClientMeasurementValuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientMeasurementValuesTable,
          ClientMeasurementValue,
          $$ClientMeasurementValuesTableFilterComposer,
          $$ClientMeasurementValuesTableOrderingComposer,
          $$ClientMeasurementValuesTableAnnotationComposer,
          $$ClientMeasurementValuesTableCreateCompanionBuilder,
          $$ClientMeasurementValuesTableUpdateCompanionBuilder,
          (ClientMeasurementValue, $$ClientMeasurementValuesTableReferences),
          ClientMeasurementValue,
          PrefetchHooks Function({bool measurementId})
        > {
  $$ClientMeasurementValuesTableTableManager(
    _$AppDatabase db,
    $ClientMeasurementValuesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientMeasurementValuesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ClientMeasurementValuesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ClientMeasurementValuesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> measurementId = const Value.absent(),
                Value<String?> fieldId = const Value.absent(),
                Value<String> labelSnapshot = const Value.absent(),
                Value<String?> abbreviationSnapshot = const Value.absent(),
                Value<String?> symbolSnapshot = const Value.absent(),
                Value<String?> unitSnapshot = const Value.absent(),
                Value<double?> value = const Value.absent(),
                Value<String?> valueText = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientMeasurementValuesCompanion(
                id: id,
                measurementId: measurementId,
                fieldId: fieldId,
                labelSnapshot: labelSnapshot,
                abbreviationSnapshot: abbreviationSnapshot,
                symbolSnapshot: symbolSnapshot,
                unitSnapshot: unitSnapshot,
                value: value,
                valueText: valueText,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String measurementId,
                Value<String?> fieldId = const Value.absent(),
                required String labelSnapshot,
                Value<String?> abbreviationSnapshot = const Value.absent(),
                Value<String?> symbolSnapshot = const Value.absent(),
                Value<String?> unitSnapshot = const Value.absent(),
                Value<double?> value = const Value.absent(),
                Value<String?> valueText = const Value.absent(),
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => ClientMeasurementValuesCompanion.insert(
                id: id,
                measurementId: measurementId,
                fieldId: fieldId,
                labelSnapshot: labelSnapshot,
                abbreviationSnapshot: abbreviationSnapshot,
                symbolSnapshot: symbolSnapshot,
                unitSnapshot: unitSnapshot,
                value: value,
                valueText: valueText,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ClientMeasurementValuesTable,
                    ClientMeasurementValue
                  >(table),
                  $$ClientMeasurementValuesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({measurementId = false}) {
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
                    if (measurementId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.measurementId,
                                referencedTable:
                                    $$ClientMeasurementValuesTableReferences
                                        ._measurementIdTable(db),
                                referencedColumn:
                                    $$ClientMeasurementValuesTableReferences
                                        ._measurementIdTable(db)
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

typedef $$ClientMeasurementValuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientMeasurementValuesTable,
      ClientMeasurementValue,
      $$ClientMeasurementValuesTableFilterComposer,
      $$ClientMeasurementValuesTableOrderingComposer,
      $$ClientMeasurementValuesTableAnnotationComposer,
      $$ClientMeasurementValuesTableCreateCompanionBuilder,
      $$ClientMeasurementValuesTableUpdateCompanionBuilder,
      (ClientMeasurementValue, $$ClientMeasurementValuesTableReferences),
      ClientMeasurementValue,
      PrefetchHooks Function({bool measurementId})
    >;
typedef $$OrdersTableCreateCompanionBuilder =
    OrdersCompanion Function({
      required String id,
      required String workshopId,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required DateTime localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String deviceId,
      Value<String> syncStatus,
      required String clientId,
      required String garmentTypeId,
      required String garmentLabelSnapshot,
      required String categoryKey,
      Value<String?> measurementId,
      Value<String> status,
      Value<int> totalAmount,
      Value<String> currency,
      required String orderDay,
      Value<String?> deliveryDay,
      Value<String?> deliveryTime,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$OrdersTableUpdateCompanionBuilder =
    OrdersCompanion Function({
      Value<String> id,
      Value<String> workshopId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> deviceId,
      Value<String> syncStatus,
      Value<String> clientId,
      Value<String> garmentTypeId,
      Value<String> garmentLabelSnapshot,
      Value<String> categoryKey,
      Value<String?> measurementId,
      Value<String> status,
      Value<int> totalAmount,
      Value<String> currency,
      Value<String> orderDay,
      Value<String?> deliveryDay,
      Value<String?> deliveryTime,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$OrdersTableFilterComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableFilterComposer({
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

  ColumnFilters<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentTypeId => $composableBuilder(
    column: $table.garmentTypeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentLabelSnapshot => $composableBuilder(
    column: $table.garmentLabelSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryKey => $composableBuilder(
    column: $table.categoryKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get measurementId => $composableBuilder(
    column: $table.measurementId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderDay => $composableBuilder(
    column: $table.orderDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deliveryDay => $composableBuilder(
    column: $table.deliveryDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deliveryTime => $composableBuilder(
    column: $table.deliveryTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableOrderingComposer({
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

  ColumnOrderings<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentTypeId => $composableBuilder(
    column: $table.garmentTypeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentLabelSnapshot => $composableBuilder(
    column: $table.garmentLabelSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryKey => $composableBuilder(
    column: $table.categoryKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurementId => $composableBuilder(
    column: $table.measurementId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderDay => $composableBuilder(
    column: $table.orderDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deliveryDay => $composableBuilder(
    column: $table.deliveryDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deliveryTime => $composableBuilder(
    column: $table.deliveryTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<String> get garmentTypeId => $composableBuilder(
    column: $table.garmentTypeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get garmentLabelSnapshot => $composableBuilder(
    column: $table.garmentLabelSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryKey => $composableBuilder(
    column: $table.categoryKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get measurementId => $composableBuilder(
    column: $table.measurementId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get orderDay =>
      $composableBuilder(column: $table.orderDay, builder: (column) => column);

  GeneratedColumn<String> get deliveryDay => $composableBuilder(
    column: $table.deliveryDay,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deliveryTime => $composableBuilder(
    column: $table.deliveryTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$OrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrdersTable,
          Order,
          $$OrdersTableFilterComposer,
          $$OrdersTableOrderingComposer,
          $$OrdersTableAnnotationComposer,
          $$OrdersTableCreateCompanionBuilder,
          $$OrdersTableUpdateCompanionBuilder,
          (Order, BaseReferences<_$AppDatabase, $OrdersTable, Order>),
          Order,
          PrefetchHooks Function()
        > {
  $$OrdersTableTableManager(_$AppDatabase db, $OrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workshopId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> clientId = const Value.absent(),
                Value<String> garmentTypeId = const Value.absent(),
                Value<String> garmentLabelSnapshot = const Value.absent(),
                Value<String> categoryKey = const Value.absent(),
                Value<String?> measurementId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> totalAmount = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String> orderDay = const Value.absent(),
                Value<String?> deliveryDay = const Value.absent(),
                Value<String?> deliveryTime = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrdersCompanion(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                clientId: clientId,
                garmentTypeId: garmentTypeId,
                garmentLabelSnapshot: garmentLabelSnapshot,
                categoryKey: categoryKey,
                measurementId: measurementId,
                status: status,
                totalAmount: totalAmount,
                currency: currency,
                orderDay: orderDay,
                deliveryDay: deliveryDay,
                deliveryTime: deliveryTime,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workshopId,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required DateTime localUpdatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String deviceId,
                Value<String> syncStatus = const Value.absent(),
                required String clientId,
                required String garmentTypeId,
                required String garmentLabelSnapshot,
                required String categoryKey,
                Value<String?> measurementId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> totalAmount = const Value.absent(),
                Value<String> currency = const Value.absent(),
                required String orderDay,
                Value<String?> deliveryDay = const Value.absent(),
                Value<String?> deliveryTime = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrdersCompanion.insert(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                clientId: clientId,
                garmentTypeId: garmentTypeId,
                garmentLabelSnapshot: garmentLabelSnapshot,
                categoryKey: categoryKey,
                measurementId: measurementId,
                status: status,
                totalAmount: totalAmount,
                currency: currency,
                orderDay: orderDay,
                deliveryDay: deliveryDay,
                deliveryTime: deliveryTime,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrdersTable, Order>(table),
                  BaseReferences<_$AppDatabase, $OrdersTable, Order>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrdersTable,
      Order,
      $$OrdersTableFilterComposer,
      $$OrdersTableOrderingComposer,
      $$OrdersTableAnnotationComposer,
      $$OrdersTableCreateCompanionBuilder,
      $$OrdersTableUpdateCompanionBuilder,
      (Order, BaseReferences<_$AppDatabase, $OrdersTable, Order>),
      Order,
      PrefetchHooks Function()
    >;
typedef $$OrderFittingsTableCreateCompanionBuilder =
    OrderFittingsCompanion Function({
      required String id,
      required String workshopId,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required DateTime localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String deviceId,
      Value<String> syncStatus,
      required String orderId,
      required String fittingDay,
      Value<String?> fittingTime,
      Value<String?> note,
      Value<DateTime?> doneAt,
      Value<int> rowid,
    });
typedef $$OrderFittingsTableUpdateCompanionBuilder =
    OrderFittingsCompanion Function({
      Value<String> id,
      Value<String> workshopId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> deviceId,
      Value<String> syncStatus,
      Value<String> orderId,
      Value<String> fittingDay,
      Value<String?> fittingTime,
      Value<String?> note,
      Value<DateTime?> doneAt,
      Value<int> rowid,
    });

class $$OrderFittingsTableFilterComposer
    extends Composer<_$AppDatabase, $OrderFittingsTable> {
  $$OrderFittingsTableFilterComposer({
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

  ColumnFilters<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fittingDay => $composableBuilder(
    column: $table.fittingDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fittingTime => $composableBuilder(
    column: $table.fittingTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OrderFittingsTableOrderingComposer
    extends Composer<_$AppDatabase, $OrderFittingsTable> {
  $$OrderFittingsTableOrderingComposer({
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

  ColumnOrderings<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fittingDay => $composableBuilder(
    column: $table.fittingDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fittingTime => $composableBuilder(
    column: $table.fittingTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OrderFittingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrderFittingsTable> {
  $$OrderFittingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get orderId =>
      $composableBuilder(column: $table.orderId, builder: (column) => column);

  GeneratedColumn<String> get fittingDay => $composableBuilder(
    column: $table.fittingDay,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fittingTime => $composableBuilder(
    column: $table.fittingTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);
}

class $$OrderFittingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrderFittingsTable,
          OrderFitting,
          $$OrderFittingsTableFilterComposer,
          $$OrderFittingsTableOrderingComposer,
          $$OrderFittingsTableAnnotationComposer,
          $$OrderFittingsTableCreateCompanionBuilder,
          $$OrderFittingsTableUpdateCompanionBuilder,
          (
            OrderFitting,
            BaseReferences<_$AppDatabase, $OrderFittingsTable, OrderFitting>,
          ),
          OrderFitting,
          PrefetchHooks Function()
        > {
  $$OrderFittingsTableTableManager(_$AppDatabase db, $OrderFittingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrderFittingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrderFittingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrderFittingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workshopId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> orderId = const Value.absent(),
                Value<String> fittingDay = const Value.absent(),
                Value<String?> fittingTime = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> doneAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderFittingsCompanion(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                orderId: orderId,
                fittingDay: fittingDay,
                fittingTime: fittingTime,
                note: note,
                doneAt: doneAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workshopId,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required DateTime localUpdatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String deviceId,
                Value<String> syncStatus = const Value.absent(),
                required String orderId,
                required String fittingDay,
                Value<String?> fittingTime = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> doneAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderFittingsCompanion.insert(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                orderId: orderId,
                fittingDay: fittingDay,
                fittingTime: fittingTime,
                note: note,
                doneAt: doneAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrderFittingsTable, OrderFitting>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $OrderFittingsTable,
                    OrderFitting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OrderFittingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrderFittingsTable,
      OrderFitting,
      $$OrderFittingsTableFilterComposer,
      $$OrderFittingsTableOrderingComposer,
      $$OrderFittingsTableAnnotationComposer,
      $$OrderFittingsTableCreateCompanionBuilder,
      $$OrderFittingsTableUpdateCompanionBuilder,
      (
        OrderFitting,
        BaseReferences<_$AppDatabase, $OrderFittingsTable, OrderFitting>,
      ),
      OrderFitting,
      PrefetchHooks Function()
    >;
typedef $$OrderMediaTableCreateCompanionBuilder =
    OrderMediaCompanion Function({
      required String id,
      required String workshopId,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required DateTime localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String deviceId,
      Value<String> syncStatus,
      required String orderId,
      required String kind,
      Value<String?> mimeType,
      Value<String?> localPath,
      Value<String?> remotePath,
      Value<int?> sizeBytes,
      Value<int?> durationMs,
      Value<int?> width,
      Value<int?> height,
      Value<String> uploadStatus,
      Value<int> uploadAttempts,
      Value<String?> lastUploadError,
      Value<int> rowid,
    });
typedef $$OrderMediaTableUpdateCompanionBuilder =
    OrderMediaCompanion Function({
      Value<String> id,
      Value<String> workshopId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> deviceId,
      Value<String> syncStatus,
      Value<String> orderId,
      Value<String> kind,
      Value<String?> mimeType,
      Value<String?> localPath,
      Value<String?> remotePath,
      Value<int?> sizeBytes,
      Value<int?> durationMs,
      Value<int?> width,
      Value<int?> height,
      Value<String> uploadStatus,
      Value<int> uploadAttempts,
      Value<String?> lastUploadError,
      Value<int> rowid,
    });

class $$OrderMediaTableFilterComposer
    extends Composer<_$AppDatabase, $OrderMediaTable> {
  $$OrderMediaTableFilterComposer({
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

  ColumnFilters<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uploadAttempts => $composableBuilder(
    column: $table.uploadAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastUploadError => $composableBuilder(
    column: $table.lastUploadError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OrderMediaTableOrderingComposer
    extends Composer<_$AppDatabase, $OrderMediaTable> {
  $$OrderMediaTableOrderingComposer({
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

  ColumnOrderings<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uploadAttempts => $composableBuilder(
    column: $table.uploadAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastUploadError => $composableBuilder(
    column: $table.lastUploadError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OrderMediaTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrderMediaTable> {
  $$OrderMediaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get orderId =>
      $composableBuilder(column: $table.orderId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get uploadAttempts => $composableBuilder(
    column: $table.uploadAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastUploadError => $composableBuilder(
    column: $table.lastUploadError,
    builder: (column) => column,
  );
}

class $$OrderMediaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrderMediaTable,
          OrderMediaData,
          $$OrderMediaTableFilterComposer,
          $$OrderMediaTableOrderingComposer,
          $$OrderMediaTableAnnotationComposer,
          $$OrderMediaTableCreateCompanionBuilder,
          $$OrderMediaTableUpdateCompanionBuilder,
          (
            OrderMediaData,
            BaseReferences<_$AppDatabase, $OrderMediaTable, OrderMediaData>,
          ),
          OrderMediaData,
          PrefetchHooks Function()
        > {
  $$OrderMediaTableTableManager(_$AppDatabase db, $OrderMediaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrderMediaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrderMediaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrderMediaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workshopId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> orderId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<String?> localPath = const Value.absent(),
                Value<String?> remotePath = const Value.absent(),
                Value<int?> sizeBytes = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<String> uploadStatus = const Value.absent(),
                Value<int> uploadAttempts = const Value.absent(),
                Value<String?> lastUploadError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderMediaCompanion(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                orderId: orderId,
                kind: kind,
                mimeType: mimeType,
                localPath: localPath,
                remotePath: remotePath,
                sizeBytes: sizeBytes,
                durationMs: durationMs,
                width: width,
                height: height,
                uploadStatus: uploadStatus,
                uploadAttempts: uploadAttempts,
                lastUploadError: lastUploadError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workshopId,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required DateTime localUpdatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String deviceId,
                Value<String> syncStatus = const Value.absent(),
                required String orderId,
                required String kind,
                Value<String?> mimeType = const Value.absent(),
                Value<String?> localPath = const Value.absent(),
                Value<String?> remotePath = const Value.absent(),
                Value<int?> sizeBytes = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<String> uploadStatus = const Value.absent(),
                Value<int> uploadAttempts = const Value.absent(),
                Value<String?> lastUploadError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderMediaCompanion.insert(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                orderId: orderId,
                kind: kind,
                mimeType: mimeType,
                localPath: localPath,
                remotePath: remotePath,
                sizeBytes: sizeBytes,
                durationMs: durationMs,
                width: width,
                height: height,
                uploadStatus: uploadStatus,
                uploadAttempts: uploadAttempts,
                lastUploadError: lastUploadError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrderMediaTable, OrderMediaData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $OrderMediaTable,
                    OrderMediaData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OrderMediaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrderMediaTable,
      OrderMediaData,
      $$OrderMediaTableFilterComposer,
      $$OrderMediaTableOrderingComposer,
      $$OrderMediaTableAnnotationComposer,
      $$OrderMediaTableCreateCompanionBuilder,
      $$OrderMediaTableUpdateCompanionBuilder,
      (
        OrderMediaData,
        BaseReferences<_$AppDatabase, $OrderMediaTable, OrderMediaData>,
      ),
      OrderMediaData,
      PrefetchHooks Function()
    >;
typedef $$PaymentsTableCreateCompanionBuilder =
    PaymentsCompanion Function({
      required String id,
      required String workshopId,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      required DateTime localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String deviceId,
      Value<String> syncStatus,
      required String orderId,
      required String kind,
      required int amount,
      Value<String> currency,
      required DateTime paidAt,
      Value<String?> reversesPaymentId,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$PaymentsTableUpdateCompanionBuilder =
    PaymentsCompanion Function({
      Value<String> id,
      Value<String> workshopId,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> deviceId,
      Value<String> syncStatus,
      Value<String> orderId,
      Value<String> kind,
      Value<int> amount,
      Value<String> currency,
      Value<DateTime> paidAt,
      Value<String?> reversesPaymentId,
      Value<String?> note,
      Value<int> rowid,
    });

class $$PaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableFilterComposer({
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

  ColumnFilters<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reversesPaymentId => $composableBuilder(
    column: $table.reversesPaymentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableOrderingComposer({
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

  ColumnOrderings<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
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

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reversesPaymentId => $composableBuilder(
    column: $table.reversesPaymentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workshopId => $composableBuilder(
    column: $table.workshopId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get orderId =>
      $composableBuilder(column: $table.orderId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  GeneratedColumn<String> get reversesPaymentId => $composableBuilder(
    column: $table.reversesPaymentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$PaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentsTable,
          Payment,
          $$PaymentsTableFilterComposer,
          $$PaymentsTableOrderingComposer,
          $$PaymentsTableAnnotationComposer,
          $$PaymentsTableCreateCompanionBuilder,
          $$PaymentsTableUpdateCompanionBuilder,
          (Payment, BaseReferences<_$AppDatabase, $PaymentsTable, Payment>),
          Payment,
          PrefetchHooks Function()
        > {
  $$PaymentsTableTableManager(_$AppDatabase db, $PaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workshopId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String> orderId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<DateTime> paidAt = const Value.absent(),
                Value<String?> reversesPaymentId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentsCompanion(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                orderId: orderId,
                kind: kind,
                amount: amount,
                currency: currency,
                paidAt: paidAt,
                reversesPaymentId: reversesPaymentId,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workshopId,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                required DateTime localUpdatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String deviceId,
                Value<String> syncStatus = const Value.absent(),
                required String orderId,
                required String kind,
                required int amount,
                Value<String> currency = const Value.absent(),
                required DateTime paidAt,
                Value<String?> reversesPaymentId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentsCompanion.insert(
                id: id,
                workshopId: workshopId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                version: version,
                deviceId: deviceId,
                syncStatus: syncStatus,
                orderId: orderId,
                kind: kind,
                amount: amount,
                currency: currency,
                paidAt: paidAt,
                reversesPaymentId: reversesPaymentId,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PaymentsTable, Payment>(table),
                  BaseReferences<_$AppDatabase, $PaymentsTable, Payment>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentsTable,
      Payment,
      $$PaymentsTableFilterComposer,
      $$PaymentsTableOrderingComposer,
      $$PaymentsTableAnnotationComposer,
      $$PaymentsTableCreateCompanionBuilder,
      $$PaymentsTableUpdateCompanionBuilder,
      (Payment, BaseReferences<_$AppDatabase, $PaymentsTable, Payment>),
      Payment,
      PrefetchHooks Function()
    >;
typedef $$SyncQueueTableCreateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> seq,
      required String entityType,
      required String entityId,
      required String operation,
      required String payload,
      Value<int> attempts,
      Value<String?> lastError,
      Value<DateTime?> nextAttemptAt,
      required DateTime createdAt,
    });
typedef $$SyncQueueTableUpdateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> seq,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> operation,
      Value<String> payload,
      Value<int> attempts,
      Value<String?> lastError,
      Value<DateTime?> nextAttemptAt,
      Value<DateTime> createdAt,
    });

class $$SyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTable,
          SyncQueueData,
          $$SyncQueueTableFilterComposer,
          $$SyncQueueTableOrderingComposer,
          $$SyncQueueTableAnnotationComposer,
          $$SyncQueueTableCreateCompanionBuilder,
          $$SyncQueueTableUpdateCompanionBuilder,
          (
            SyncQueueData,
            BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
          ),
          SyncQueueData,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime?> nextAttemptAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SyncQueueCompanion(
                seq: seq,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payload: payload,
                attempts: attempts,
                lastError: lastError,
                nextAttemptAt: nextAttemptAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                required String entityType,
                required String entityId,
                required String operation,
                required String payload,
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime?> nextAttemptAt = const Value.absent(),
                required DateTime createdAt,
              }) => SyncQueueCompanion.insert(
                seq: seq,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payload: payload,
                attempts: attempts,
                lastError: lastError,
                nextAttemptAt: nextAttemptAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncQueueTable, SyncQueueData>(table),
                  BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTable,
      SyncQueueData,
      $$SyncQueueTableFilterComposer,
      $$SyncQueueTableOrderingComposer,
      $$SyncQueueTableAnnotationComposer,
      $$SyncQueueTableCreateCompanionBuilder,
      $$SyncQueueTableUpdateCompanionBuilder,
      (
        SyncQueueData,
        BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
      ),
      SyncQueueData,
      PrefetchHooks Function()
    >;
typedef $$SyncStateTableCreateCompanionBuilder =
    SyncStateCompanion Function({
      required String collection,
      Value<DateTime?> lastPulledAt,
      Value<String?> lastDocId,
      Value<bool> initialSyncDone,
      Value<int> rowid,
    });
typedef $$SyncStateTableUpdateCompanionBuilder =
    SyncStateCompanion Function({
      Value<String> collection,
      Value<DateTime?> lastPulledAt,
      Value<String?> lastDocId,
      Value<bool> initialSyncDone,
      Value<int> rowid,
    });

class $$SyncStateTableFilterComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get collection => $composableBuilder(
    column: $table.collection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPulledAt => $composableBuilder(
    column: $table.lastPulledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastDocId => $composableBuilder(
    column: $table.lastDocId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get initialSyncDone => $composableBuilder(
    column: $table.initialSyncDone,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncStateTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get collection => $composableBuilder(
    column: $table.collection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPulledAt => $composableBuilder(
    column: $table.lastPulledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastDocId => $composableBuilder(
    column: $table.lastDocId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get initialSyncDone => $composableBuilder(
    column: $table.initialSyncDone,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get collection => $composableBuilder(
    column: $table.collection,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPulledAt => $composableBuilder(
    column: $table.lastPulledAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastDocId =>
      $composableBuilder(column: $table.lastDocId, builder: (column) => column);

  GeneratedColumn<bool> get initialSyncDone => $composableBuilder(
    column: $table.initialSyncDone,
    builder: (column) => column,
  );
}

class $$SyncStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStateTable,
          SyncStateData,
          $$SyncStateTableFilterComposer,
          $$SyncStateTableOrderingComposer,
          $$SyncStateTableAnnotationComposer,
          $$SyncStateTableCreateCompanionBuilder,
          $$SyncStateTableUpdateCompanionBuilder,
          (
            SyncStateData,
            BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>,
          ),
          SyncStateData,
          PrefetchHooks Function()
        > {
  $$SyncStateTableTableManager(_$AppDatabase db, $SyncStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> collection = const Value.absent(),
                Value<DateTime?> lastPulledAt = const Value.absent(),
                Value<String?> lastDocId = const Value.absent(),
                Value<bool> initialSyncDone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStateCompanion(
                collection: collection,
                lastPulledAt: lastPulledAt,
                lastDocId: lastDocId,
                initialSyncDone: initialSyncDone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String collection,
                Value<DateTime?> lastPulledAt = const Value.absent(),
                Value<String?> lastDocId = const Value.absent(),
                Value<bool> initialSyncDone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStateCompanion.insert(
                collection: collection,
                lastPulledAt: lastPulledAt,
                lastDocId: lastDocId,
                initialSyncDone: initialSyncDone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncStateTable, SyncStateData>(table),
                  BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStateTable,
      SyncStateData,
      $$SyncStateTableFilterComposer,
      $$SyncStateTableOrderingComposer,
      $$SyncStateTableAnnotationComposer,
      $$SyncStateTableCreateCompanionBuilder,
      $$SyncStateTableUpdateCompanionBuilder,
      (
        SyncStateData,
        BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>,
      ),
      SyncStateData,
      PrefetchHooks Function()
    >;
typedef $$NotificationScheduleTableCreateCompanionBuilder =
    NotificationScheduleCompanion Function({
      required String id,
      required String kind,
      required String orderId,
      required String refId,
      required DateTime fireAt,
      required int platformId,
      required String title,
      required String body,
      Value<int> rowid,
    });
typedef $$NotificationScheduleTableUpdateCompanionBuilder =
    NotificationScheduleCompanion Function({
      Value<String> id,
      Value<String> kind,
      Value<String> orderId,
      Value<String> refId,
      Value<DateTime> fireAt,
      Value<int> platformId,
      Value<String> title,
      Value<String> body,
      Value<int> rowid,
    });

class $$NotificationScheduleTableFilterComposer
    extends Composer<_$AppDatabase, $NotificationScheduleTable> {
  $$NotificationScheduleTableFilterComposer({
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

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fireAt => $composableBuilder(
    column: $table.fireAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get platformId => $composableBuilder(
    column: $table.platformId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotificationScheduleTableOrderingComposer
    extends Composer<_$AppDatabase, $NotificationScheduleTable> {
  $$NotificationScheduleTableOrderingComposer({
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

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fireAt => $composableBuilder(
    column: $table.fireAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get platformId => $composableBuilder(
    column: $table.platformId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotificationScheduleTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotificationScheduleTable> {
  $$NotificationScheduleTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get orderId =>
      $composableBuilder(column: $table.orderId, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<DateTime> get fireAt =>
      $composableBuilder(column: $table.fireAt, builder: (column) => column);

  GeneratedColumn<int> get platformId => $composableBuilder(
    column: $table.platformId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);
}

class $$NotificationScheduleTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotificationScheduleTable,
          NotificationScheduleData,
          $$NotificationScheduleTableFilterComposer,
          $$NotificationScheduleTableOrderingComposer,
          $$NotificationScheduleTableAnnotationComposer,
          $$NotificationScheduleTableCreateCompanionBuilder,
          $$NotificationScheduleTableUpdateCompanionBuilder,
          (
            NotificationScheduleData,
            BaseReferences<
              _$AppDatabase,
              $NotificationScheduleTable,
              NotificationScheduleData
            >,
          ),
          NotificationScheduleData,
          PrefetchHooks Function()
        > {
  $$NotificationScheduleTableTableManager(
    _$AppDatabase db,
    $NotificationScheduleTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationScheduleTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotificationScheduleTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NotificationScheduleTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> orderId = const Value.absent(),
                Value<String> refId = const Value.absent(),
                Value<DateTime> fireAt = const Value.absent(),
                Value<int> platformId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotificationScheduleCompanion(
                id: id,
                kind: kind,
                orderId: orderId,
                refId: refId,
                fireAt: fireAt,
                platformId: platformId,
                title: title,
                body: body,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required String orderId,
                required String refId,
                required DateTime fireAt,
                required int platformId,
                required String title,
                required String body,
                Value<int> rowid = const Value.absent(),
              }) => NotificationScheduleCompanion.insert(
                id: id,
                kind: kind,
                orderId: orderId,
                refId: refId,
                fireAt: fireAt,
                platformId: platformId,
                title: title,
                body: body,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $NotificationScheduleTable,
                    NotificationScheduleData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $NotificationScheduleTable,
                    NotificationScheduleData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotificationScheduleTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotificationScheduleTable,
      NotificationScheduleData,
      $$NotificationScheduleTableFilterComposer,
      $$NotificationScheduleTableOrderingComposer,
      $$NotificationScheduleTableAnnotationComposer,
      $$NotificationScheduleTableCreateCompanionBuilder,
      $$NotificationScheduleTableUpdateCompanionBuilder,
      (
        NotificationScheduleData,
        BaseReferences<
          _$AppDatabase,
          $NotificationScheduleTable,
          NotificationScheduleData
        >,
      ),
      NotificationScheduleData,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableCreateCompanionBuilder =
    SettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$SettingsTableUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, Setting>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, Setting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;
typedef $$SyncLogTableCreateCompanionBuilder =
    SyncLogCompanion Function({
      Value<int> id,
      required DateTime at,
      required String level,
      required String message,
    });
typedef $$SyncLogTableUpdateCompanionBuilder =
    SyncLogCompanion Function({
      Value<int> id,
      Value<DateTime> at,
      Value<String> level,
      Value<String> message,
    });

class $$SyncLogTableFilterComposer
    extends Composer<_$AppDatabase, $SyncLogTable> {
  $$SyncLogTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncLogTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncLogTable> {
  $$SyncLogTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncLogTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncLogTable> {
  $$SyncLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);
}

class $$SyncLogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncLogTable,
          SyncLogData,
          $$SyncLogTableFilterComposer,
          $$SyncLogTableOrderingComposer,
          $$SyncLogTableAnnotationComposer,
          $$SyncLogTableCreateCompanionBuilder,
          $$SyncLogTableUpdateCompanionBuilder,
          (
            SyncLogData,
            BaseReferences<_$AppDatabase, $SyncLogTable, SyncLogData>,
          ),
          SyncLogData,
          PrefetchHooks Function()
        > {
  $$SyncLogTableTableManager(_$AppDatabase db, $SyncLogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> level = const Value.absent(),
                Value<String> message = const Value.absent(),
              }) => SyncLogCompanion(
                id: id,
                at: at,
                level: level,
                message: message,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime at,
                required String level,
                required String message,
              }) => SyncLogCompanion.insert(
                id: id,
                at: at,
                level: level,
                message: message,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncLogTable, SyncLogData>(table),
                  BaseReferences<_$AppDatabase, $SyncLogTable, SyncLogData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncLogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncLogTable,
      SyncLogData,
      $$SyncLogTableFilterComposer,
      $$SyncLogTableOrderingComposer,
      $$SyncLogTableAnnotationComposer,
      $$SyncLogTableCreateCompanionBuilder,
      $$SyncLogTableUpdateCompanionBuilder,
      (SyncLogData, BaseReferences<_$AppDatabase, $SyncLogTable, SyncLogData>),
      SyncLogData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$ClientsTableTableManager get clients =>
      $$ClientsTableTableManager(_db, _db.clients);
  $$GarmentCategoriesTableTableManager get garmentCategories =>
      $$GarmentCategoriesTableTableManager(_db, _db.garmentCategories);
  $$GarmentTypesTableTableManager get garmentTypes =>
      $$GarmentTypesTableTableManager(_db, _db.garmentTypes);
  $$MeasurementTemplatesTableTableManager get measurementTemplates =>
      $$MeasurementTemplatesTableTableManager(_db, _db.measurementTemplates);
  $$MeasurementTemplateFieldsTableTableManager get measurementTemplateFields =>
      $$MeasurementTemplateFieldsTableTableManager(
        _db,
        _db.measurementTemplateFields,
      );
  $$ClientMeasurementsTableTableManager get clientMeasurements =>
      $$ClientMeasurementsTableTableManager(_db, _db.clientMeasurements);
  $$ClientMeasurementValuesTableTableManager get clientMeasurementValues =>
      $$ClientMeasurementValuesTableTableManager(
        _db,
        _db.clientMeasurementValues,
      );
  $$OrdersTableTableManager get orders =>
      $$OrdersTableTableManager(_db, _db.orders);
  $$OrderFittingsTableTableManager get orderFittings =>
      $$OrderFittingsTableTableManager(_db, _db.orderFittings);
  $$OrderMediaTableTableManager get orderMedia =>
      $$OrderMediaTableTableManager(_db, _db.orderMedia);
  $$PaymentsTableTableManager get payments =>
      $$PaymentsTableTableManager(_db, _db.payments);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
  $$SyncStateTableTableManager get syncState =>
      $$SyncStateTableTableManager(_db, _db.syncState);
  $$NotificationScheduleTableTableManager get notificationSchedule =>
      $$NotificationScheduleTableTableManager(_db, _db.notificationSchedule);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$SyncLogTableTableManager get syncLog =>
      $$SyncLogTableTableManager(_db, _db.syncLog);
}
