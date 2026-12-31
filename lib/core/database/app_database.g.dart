// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class GymSettings extends Table with TableInfo<GymSettings, GymSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  GymSettings(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY CHECK (id = 1)');
  static const VerificationMeta _gymNameMeta =
      const VerificationMeta('gymName');
  late final GeneratedColumn<String> gymName = GeneratedColumn<String>(
      'gym_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _logoPathMeta =
      const VerificationMeta('logoPath');
  late final GeneratedColumn<String> logoPath = GeneratedColumn<String>(
      'logo_path', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _duplicateCardFeeMeta =
      const VerificationMeta('duplicateCardFee');
  late final GeneratedColumn<int> duplicateCardFee = GeneratedColumn<int>(
      'duplicate_card_fee', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 0 CHECK (duplicate_card_fee >= 0)',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _lockAfterSecondsMeta =
      const VerificationMeta('lockAfterSeconds');
  late final GeneratedColumn<int> lockAfterSeconds = GeneratedColumn<int>(
      'lock_after_seconds', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 300 CHECK (lock_after_seconds > 0)',
      defaultValue: const CustomExpression('300'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, gymName, logoPath, phone, duplicateCardFee, lockAfterSeconds];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gym_settings';
  @override
  VerificationContext validateIntegrity(Insertable<GymSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('gym_name')) {
      context.handle(_gymNameMeta,
          gymName.isAcceptableOrUnknown(data['gym_name']!, _gymNameMeta));
    } else if (isInserting) {
      context.missing(_gymNameMeta);
    }
    if (data.containsKey('logo_path')) {
      context.handle(_logoPathMeta,
          logoPath.isAcceptableOrUnknown(data['logo_path']!, _logoPathMeta));
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    }
    if (data.containsKey('duplicate_card_fee')) {
      context.handle(
          _duplicateCardFeeMeta,
          duplicateCardFee.isAcceptableOrUnknown(
              data['duplicate_card_fee']!, _duplicateCardFeeMeta));
    }
    if (data.containsKey('lock_after_seconds')) {
      context.handle(
          _lockAfterSecondsMeta,
          lockAfterSeconds.isAcceptableOrUnknown(
              data['lock_after_seconds']!, _lockAfterSecondsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GymSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GymSetting(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      gymName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}gym_name'])!,
      logoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}logo_path']),
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone']),
      duplicateCardFee: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}duplicate_card_fee'])!,
      lockAfterSeconds: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}lock_after_seconds'])!,
    );
  }

  @override
  GymSettings createAlias(String alias) {
    return GymSettings(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class GymSetting extends DataClass implements Insertable<GymSetting> {
  final int id;
  final String gymName;
  final String? logoPath;
  final String? phone;
  final int duplicateCardFee;
  final int lockAfterSeconds;
  const GymSetting(
      {required this.id,
      required this.gymName,
      this.logoPath,
      this.phone,
      required this.duplicateCardFee,
      required this.lockAfterSeconds});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['gym_name'] = Variable<String>(gymName);
    if (!nullToAbsent || logoPath != null) {
      map['logo_path'] = Variable<String>(logoPath);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    map['duplicate_card_fee'] = Variable<int>(duplicateCardFee);
    map['lock_after_seconds'] = Variable<int>(lockAfterSeconds);
    return map;
  }

  GymSettingsCompanion toCompanion(bool nullToAbsent) {
    return GymSettingsCompanion(
      id: Value(id),
      gymName: Value(gymName),
      logoPath: logoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPath),
      phone:
          phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      duplicateCardFee: Value(duplicateCardFee),
      lockAfterSeconds: Value(lockAfterSeconds),
    );
  }

  factory GymSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GymSetting(
      id: serializer.fromJson<int>(json['id']),
      gymName: serializer.fromJson<String>(json['gym_name']),
      logoPath: serializer.fromJson<String?>(json['logo_path']),
      phone: serializer.fromJson<String?>(json['phone']),
      duplicateCardFee: serializer.fromJson<int>(json['duplicate_card_fee']),
      lockAfterSeconds: serializer.fromJson<int>(json['lock_after_seconds']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gym_name': serializer.toJson<String>(gymName),
      'logo_path': serializer.toJson<String?>(logoPath),
      'phone': serializer.toJson<String?>(phone),
      'duplicate_card_fee': serializer.toJson<int>(duplicateCardFee),
      'lock_after_seconds': serializer.toJson<int>(lockAfterSeconds),
    };
  }

  GymSetting copyWith(
          {int? id,
          String? gymName,
          Value<String?> logoPath = const Value.absent(),
          Value<String?> phone = const Value.absent(),
          int? duplicateCardFee,
          int? lockAfterSeconds}) =>
      GymSetting(
        id: id ?? this.id,
        gymName: gymName ?? this.gymName,
        logoPath: logoPath.present ? logoPath.value : this.logoPath,
        phone: phone.present ? phone.value : this.phone,
        duplicateCardFee: duplicateCardFee ?? this.duplicateCardFee,
        lockAfterSeconds: lockAfterSeconds ?? this.lockAfterSeconds,
      );
  GymSetting copyWithCompanion(GymSettingsCompanion data) {
    return GymSetting(
      id: data.id.present ? data.id.value : this.id,
      gymName: data.gymName.present ? data.gymName.value : this.gymName,
      logoPath: data.logoPath.present ? data.logoPath.value : this.logoPath,
      phone: data.phone.present ? data.phone.value : this.phone,
      duplicateCardFee: data.duplicateCardFee.present
          ? data.duplicateCardFee.value
          : this.duplicateCardFee,
      lockAfterSeconds: data.lockAfterSeconds.present
          ? data.lockAfterSeconds.value
          : this.lockAfterSeconds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GymSetting(')
          ..write('id: $id, ')
          ..write('gymName: $gymName, ')
          ..write('logoPath: $logoPath, ')
          ..write('phone: $phone, ')
          ..write('duplicateCardFee: $duplicateCardFee, ')
          ..write('lockAfterSeconds: $lockAfterSeconds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, gymName, logoPath, phone, duplicateCardFee, lockAfterSeconds);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GymSetting &&
          other.id == this.id &&
          other.gymName == this.gymName &&
          other.logoPath == this.logoPath &&
          other.phone == this.phone &&
          other.duplicateCardFee == this.duplicateCardFee &&
          other.lockAfterSeconds == this.lockAfterSeconds);
}

class GymSettingsCompanion extends UpdateCompanion<GymSetting> {
  final Value<int> id;
  final Value<String> gymName;
  final Value<String?> logoPath;
  final Value<String?> phone;
  final Value<int> duplicateCardFee;
  final Value<int> lockAfterSeconds;
  const GymSettingsCompanion({
    this.id = const Value.absent(),
    this.gymName = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.phone = const Value.absent(),
    this.duplicateCardFee = const Value.absent(),
    this.lockAfterSeconds = const Value.absent(),
  });
  GymSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String gymName,
    this.logoPath = const Value.absent(),
    this.phone = const Value.absent(),
    this.duplicateCardFee = const Value.absent(),
    this.lockAfterSeconds = const Value.absent(),
  }) : gymName = Value(gymName);
  static Insertable<GymSetting> custom({
    Expression<int>? id,
    Expression<String>? gymName,
    Expression<String>? logoPath,
    Expression<String>? phone,
    Expression<int>? duplicateCardFee,
    Expression<int>? lockAfterSeconds,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gymName != null) 'gym_name': gymName,
      if (logoPath != null) 'logo_path': logoPath,
      if (phone != null) 'phone': phone,
      if (duplicateCardFee != null) 'duplicate_card_fee': duplicateCardFee,
      if (lockAfterSeconds != null) 'lock_after_seconds': lockAfterSeconds,
    });
  }

  GymSettingsCompanion copyWith(
      {Value<int>? id,
      Value<String>? gymName,
      Value<String?>? logoPath,
      Value<String?>? phone,
      Value<int>? duplicateCardFee,
      Value<int>? lockAfterSeconds}) {
    return GymSettingsCompanion(
      id: id ?? this.id,
      gymName: gymName ?? this.gymName,
      logoPath: logoPath ?? this.logoPath,
      phone: phone ?? this.phone,
      duplicateCardFee: duplicateCardFee ?? this.duplicateCardFee,
      lockAfterSeconds: lockAfterSeconds ?? this.lockAfterSeconds,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gymName.present) {
      map['gym_name'] = Variable<String>(gymName.value);
    }
    if (logoPath.present) {
      map['logo_path'] = Variable<String>(logoPath.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (duplicateCardFee.present) {
      map['duplicate_card_fee'] = Variable<int>(duplicateCardFee.value);
    }
    if (lockAfterSeconds.present) {
      map['lock_after_seconds'] = Variable<int>(lockAfterSeconds.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GymSettingsCompanion(')
          ..write('id: $id, ')
          ..write('gymName: $gymName, ')
          ..write('logoPath: $logoPath, ')
          ..write('phone: $phone, ')
          ..write('duplicateCardFee: $duplicateCardFee, ')
          ..write('lockAfterSeconds: $lockAfterSeconds')
          ..write(')'))
        .toString();
  }
}

class Users extends Table with TableInfo<Users, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Users(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _fullNameMeta =
      const VerificationMeta('fullName');
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
      'full_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _pinHashMeta =
      const VerificationMeta('pinHash');
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
      'pin_hash', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _pinSaltMeta =
      const VerificationMeta('pinSalt');
  late final GeneratedColumn<String> pinSalt = GeneratedColumn<String>(
      'pin_salt', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _failedAttemptsMeta =
      const VerificationMeta('failedAttempts');
  late final GeneratedColumn<int> failedAttempts = GeneratedColumn<int>(
      'failed_attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 0',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _lockedUntilMeta =
      const VerificationMeta('lockedUntil');
  late final GeneratedColumn<DateTime> lockedUntil = GeneratedColumn<DateTime>(
      'locked_until', aliasedName, true,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        fullName,
        pinHash,
        pinSalt,
        failedAttempts,
        lockedUntil,
        isActive,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(Insertable<User> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('full_name')) {
      context.handle(_fullNameMeta,
          fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta));
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('pin_hash')) {
      context.handle(_pinHashMeta,
          pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta));
    } else if (isInserting) {
      context.missing(_pinHashMeta);
    }
    if (data.containsKey('pin_salt')) {
      context.handle(_pinSaltMeta,
          pinSalt.isAcceptableOrUnknown(data['pin_salt']!, _pinSaltMeta));
    } else if (isInserting) {
      context.missing(_pinSaltMeta);
    }
    if (data.containsKey('failed_attempts')) {
      context.handle(
          _failedAttemptsMeta,
          failedAttempts.isAcceptableOrUnknown(
              data['failed_attempts']!, _failedAttemptsMeta));
    }
    if (data.containsKey('locked_until')) {
      context.handle(
          _lockedUntilMeta,
          lockedUntil.isAcceptableOrUnknown(
              data['locked_until']!, _lockedUntilMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      fullName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}full_name'])!,
      pinHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pin_hash'])!,
      pinSalt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pin_salt'])!,
      failedAttempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}failed_attempts'])!,
      lockedUntil: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}locked_until']),
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  Users createAlias(String alias) {
    return Users(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class User extends DataClass implements Insertable<User> {
  final int id;
  final String fullName;
  final String pinHash;
  final String pinSalt;
  final int failedAttempts;
  final DateTime? lockedUntil;
  final bool isActive;
  final DateTime createdAt;
  const User(
      {required this.id,
      required this.fullName,
      required this.pinHash,
      required this.pinSalt,
      required this.failedAttempts,
      this.lockedUntil,
      required this.isActive,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['full_name'] = Variable<String>(fullName);
    map['pin_hash'] = Variable<String>(pinHash);
    map['pin_salt'] = Variable<String>(pinSalt);
    map['failed_attempts'] = Variable<int>(failedAttempts);
    if (!nullToAbsent || lockedUntil != null) {
      map['locked_until'] = Variable<DateTime>(lockedUntil);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      fullName: Value(fullName),
      pinHash: Value(pinHash),
      pinSalt: Value(pinSalt),
      failedAttempts: Value(failedAttempts),
      lockedUntil: lockedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(lockedUntil),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory User.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<int>(json['id']),
      fullName: serializer.fromJson<String>(json['full_name']),
      pinHash: serializer.fromJson<String>(json['pin_hash']),
      pinSalt: serializer.fromJson<String>(json['pin_salt']),
      failedAttempts: serializer.fromJson<int>(json['failed_attempts']),
      lockedUntil: serializer.fromJson<DateTime?>(json['locked_until']),
      isActive: serializer.fromJson<bool>(json['is_active']),
      createdAt: serializer.fromJson<DateTime>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'full_name': serializer.toJson<String>(fullName),
      'pin_hash': serializer.toJson<String>(pinHash),
      'pin_salt': serializer.toJson<String>(pinSalt),
      'failed_attempts': serializer.toJson<int>(failedAttempts),
      'locked_until': serializer.toJson<DateTime?>(lockedUntil),
      'is_active': serializer.toJson<bool>(isActive),
      'created_at': serializer.toJson<DateTime>(createdAt),
    };
  }

  User copyWith(
          {int? id,
          String? fullName,
          String? pinHash,
          String? pinSalt,
          int? failedAttempts,
          Value<DateTime?> lockedUntil = const Value.absent(),
          bool? isActive,
          DateTime? createdAt}) =>
      User(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        pinHash: pinHash ?? this.pinHash,
        pinSalt: pinSalt ?? this.pinSalt,
        failedAttempts: failedAttempts ?? this.failedAttempts,
        lockedUntil: lockedUntil.present ? lockedUntil.value : this.lockedUntil,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
      );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      pinSalt: data.pinSalt.present ? data.pinSalt.value : this.pinSalt,
      failedAttempts: data.failedAttempts.present
          ? data.failedAttempts.value
          : this.failedAttempts,
      lockedUntil:
          data.lockedUntil.present ? data.lockedUntil.value : this.lockedUntil,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('failedAttempts: $failedAttempts, ')
          ..write('lockedUntil: $lockedUntil, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, fullName, pinHash, pinSalt,
      failedAttempts, lockedUntil, isActive, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.pinHash == this.pinHash &&
          other.pinSalt == this.pinSalt &&
          other.failedAttempts == this.failedAttempts &&
          other.lockedUntil == this.lockedUntil &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<int> id;
  final Value<String> fullName;
  final Value<String> pinHash;
  final Value<String> pinSalt;
  final Value<int> failedAttempts;
  final Value<DateTime?> lockedUntil;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinSalt = const Value.absent(),
    this.failedAttempts = const Value.absent(),
    this.lockedUntil = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  UsersCompanion.insert({
    this.id = const Value.absent(),
    required String fullName,
    required String pinHash,
    required String pinSalt,
    this.failedAttempts = const Value.absent(),
    this.lockedUntil = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime createdAt,
  })  : fullName = Value(fullName),
        pinHash = Value(pinHash),
        pinSalt = Value(pinSalt),
        createdAt = Value(createdAt);
  static Insertable<User> custom({
    Expression<int>? id,
    Expression<String>? fullName,
    Expression<String>? pinHash,
    Expression<String>? pinSalt,
    Expression<int>? failedAttempts,
    Expression<DateTime>? lockedUntil,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (pinHash != null) 'pin_hash': pinHash,
      if (pinSalt != null) 'pin_salt': pinSalt,
      if (failedAttempts != null) 'failed_attempts': failedAttempts,
      if (lockedUntil != null) 'locked_until': lockedUntil,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  UsersCompanion copyWith(
      {Value<int>? id,
      Value<String>? fullName,
      Value<String>? pinHash,
      Value<String>? pinSalt,
      Value<int>? failedAttempts,
      Value<DateTime?>? lockedUntil,
      Value<bool>? isActive,
      Value<DateTime>? createdAt}) {
    return UsersCompanion(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      pinHash: pinHash ?? this.pinHash,
      pinSalt: pinSalt ?? this.pinSalt,
      failedAttempts: failedAttempts ?? this.failedAttempts,
      lockedUntil: lockedUntil ?? this.lockedUntil,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (pinSalt.present) {
      map['pin_salt'] = Variable<String>(pinSalt.value);
    }
    if (failedAttempts.present) {
      map['failed_attempts'] = Variable<int>(failedAttempts.value);
    }
    if (lockedUntil.present) {
      map['locked_until'] = Variable<DateTime>(lockedUntil.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('failedAttempts: $failedAttempts, ')
          ..write('lockedUntil: $lockedUntil, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class Members extends Table with TableInfo<Members, Member> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Members(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _memberCodeMeta =
      const VerificationMeta('memberCode');
  late final GeneratedColumn<String> memberCode = GeneratedColumn<String>(
      'member_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL UNIQUE');
  static const VerificationMeta _firstNameMeta =
      const VerificationMeta('firstName');
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
      'first_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL CHECK (length(trim(first_name)) > 0)');
  static const VerificationMeta _lastNameMeta =
      const VerificationMeta('lastName');
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
      'last_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL CHECK (length(trim(last_name)) > 0)');
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _photoPathMeta =
      const VerificationMeta('photoPath');
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
      'photo_path', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  static const VerificationMeta _registeredAtMeta =
      const VerificationMeta('registeredAt');
  late final GeneratedColumn<DateTime> registeredAt = GeneratedColumn<DateTime>(
      'registered_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        memberCode,
        firstName,
        lastName,
        phone,
        email,
        photoPath,
        isActive,
        registeredAt,
        deletedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'members';
  @override
  VerificationContext validateIntegrity(Insertable<Member> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('member_code')) {
      context.handle(
          _memberCodeMeta,
          memberCode.isAcceptableOrUnknown(
              data['member_code']!, _memberCodeMeta));
    } else if (isInserting) {
      context.missing(_memberCodeMeta);
    }
    if (data.containsKey('first_name')) {
      context.handle(_firstNameMeta,
          firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta));
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(_lastNameMeta,
          lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta));
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('photo_path')) {
      context.handle(_photoPathMeta,
          photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('registered_at')) {
      context.handle(
          _registeredAtMeta,
          registeredAt.isAcceptableOrUnknown(
              data['registered_at']!, _registeredAtMeta));
    } else if (isInserting) {
      context.missing(_registeredAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Member map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Member(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      memberCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}member_code'])!,
      firstName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}first_name'])!,
      lastName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_name'])!,
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      photoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_path']),
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      registeredAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}registered_at'])!,
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
    );
  }

  @override
  Members createAlias(String alias) {
    return Members(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Member extends DataClass implements Insertable<Member> {
  final int id;
  final String memberCode;
  final String firstName;
  final String lastName;
  final String phone;
  final String? email;
  final String? photoPath;
  final bool isActive;
  final DateTime registeredAt;
  final DateTime? deletedAt;
  const Member(
      {required this.id,
      required this.memberCode,
      required this.firstName,
      required this.lastName,
      required this.phone,
      this.email,
      this.photoPath,
      required this.isActive,
      required this.registeredAt,
      this.deletedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['member_code'] = Variable<String>(memberCode);
    map['first_name'] = Variable<String>(firstName);
    map['last_name'] = Variable<String>(lastName);
    map['phone'] = Variable<String>(phone);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['registered_at'] = Variable<DateTime>(registeredAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  MembersCompanion toCompanion(bool nullToAbsent) {
    return MembersCompanion(
      id: Value(id),
      memberCode: Value(memberCode),
      firstName: Value(firstName),
      lastName: Value(lastName),
      phone: Value(phone),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      isActive: Value(isActive),
      registeredAt: Value(registeredAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Member.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Member(
      id: serializer.fromJson<int>(json['id']),
      memberCode: serializer.fromJson<String>(json['member_code']),
      firstName: serializer.fromJson<String>(json['first_name']),
      lastName: serializer.fromJson<String>(json['last_name']),
      phone: serializer.fromJson<String>(json['phone']),
      email: serializer.fromJson<String?>(json['email']),
      photoPath: serializer.fromJson<String?>(json['photo_path']),
      isActive: serializer.fromJson<bool>(json['is_active']),
      registeredAt: serializer.fromJson<DateTime>(json['registered_at']),
      deletedAt: serializer.fromJson<DateTime?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'member_code': serializer.toJson<String>(memberCode),
      'first_name': serializer.toJson<String>(firstName),
      'last_name': serializer.toJson<String>(lastName),
      'phone': serializer.toJson<String>(phone),
      'email': serializer.toJson<String?>(email),
      'photo_path': serializer.toJson<String?>(photoPath),
      'is_active': serializer.toJson<bool>(isActive),
      'registered_at': serializer.toJson<DateTime>(registeredAt),
      'deleted_at': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  Member copyWith(
          {int? id,
          String? memberCode,
          String? firstName,
          String? lastName,
          String? phone,
          Value<String?> email = const Value.absent(),
          Value<String?> photoPath = const Value.absent(),
          bool? isActive,
          DateTime? registeredAt,
          Value<DateTime?> deletedAt = const Value.absent()}) =>
      Member(
        id: id ?? this.id,
        memberCode: memberCode ?? this.memberCode,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        phone: phone ?? this.phone,
        email: email.present ? email.value : this.email,
        photoPath: photoPath.present ? photoPath.value : this.photoPath,
        isActive: isActive ?? this.isActive,
        registeredAt: registeredAt ?? this.registeredAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
      );
  Member copyWithCompanion(MembersCompanion data) {
    return Member(
      id: data.id.present ? data.id.value : this.id,
      memberCode:
          data.memberCode.present ? data.memberCode.value : this.memberCode,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      registeredAt: data.registeredAt.present
          ? data.registeredAt.value
          : this.registeredAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Member(')
          ..write('id: $id, ')
          ..write('memberCode: $memberCode, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('photoPath: $photoPath, ')
          ..write('isActive: $isActive, ')
          ..write('registeredAt: $registeredAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, memberCode, firstName, lastName, phone,
      email, photoPath, isActive, registeredAt, deletedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Member &&
          other.id == this.id &&
          other.memberCode == this.memberCode &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.photoPath == this.photoPath &&
          other.isActive == this.isActive &&
          other.registeredAt == this.registeredAt &&
          other.deletedAt == this.deletedAt);
}

class MembersCompanion extends UpdateCompanion<Member> {
  final Value<int> id;
  final Value<String> memberCode;
  final Value<String> firstName;
  final Value<String> lastName;
  final Value<String> phone;
  final Value<String?> email;
  final Value<String?> photoPath;
  final Value<bool> isActive;
  final Value<DateTime> registeredAt;
  final Value<DateTime?> deletedAt;
  const MembersCompanion({
    this.id = const Value.absent(),
    this.memberCode = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.isActive = const Value.absent(),
    this.registeredAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
  });
  MembersCompanion.insert({
    this.id = const Value.absent(),
    required String memberCode,
    required String firstName,
    required String lastName,
    required String phone,
    this.email = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime registeredAt,
    this.deletedAt = const Value.absent(),
  })  : memberCode = Value(memberCode),
        firstName = Value(firstName),
        lastName = Value(lastName),
        phone = Value(phone),
        registeredAt = Value(registeredAt);
  static Insertable<Member> custom({
    Expression<int>? id,
    Expression<String>? memberCode,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<String>? photoPath,
    Expression<bool>? isActive,
    Expression<DateTime>? registeredAt,
    Expression<DateTime>? deletedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberCode != null) 'member_code': memberCode,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (photoPath != null) 'photo_path': photoPath,
      if (isActive != null) 'is_active': isActive,
      if (registeredAt != null) 'registered_at': registeredAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
    });
  }

  MembersCompanion copyWith(
      {Value<int>? id,
      Value<String>? memberCode,
      Value<String>? firstName,
      Value<String>? lastName,
      Value<String>? phone,
      Value<String?>? email,
      Value<String?>? photoPath,
      Value<bool>? isActive,
      Value<DateTime>? registeredAt,
      Value<DateTime?>? deletedAt}) {
    return MembersCompanion(
      id: id ?? this.id,
      memberCode: memberCode ?? this.memberCode,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      photoPath: photoPath ?? this.photoPath,
      isActive: isActive ?? this.isActive,
      registeredAt: registeredAt ?? this.registeredAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (memberCode.present) {
      map['member_code'] = Variable<String>(memberCode.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (registeredAt.present) {
      map['registered_at'] = Variable<DateTime>(registeredAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembersCompanion(')
          ..write('id: $id, ')
          ..write('memberCode: $memberCode, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('photoPath: $photoPath, ')
          ..write('isActive: $isActive, ')
          ..write('registeredAt: $registeredAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }
}

class SubscriptionPlans extends Table
    with TableInfo<SubscriptionPlans, SubscriptionPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  SubscriptionPlans(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _durationValueMeta =
      const VerificationMeta('durationValue');
  late final GeneratedColumn<int> durationValue = GeneratedColumn<int>(
      'duration_value', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL CHECK (duration_value > 0)');
  static const VerificationMeta _durationUnitMeta =
      const VerificationMeta('durationUnit');
  late final GeneratedColumn<String> durationUnit = GeneratedColumn<String>(
      'duration_unit', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints:
          'NOT NULL CHECK (duration_unit IN (\'day\', \'month\'))');
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
      'price', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL CHECK (price >= 0)');
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, durationValue, durationUnit, price, description, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscription_plans';
  @override
  VerificationContext validateIntegrity(Insertable<SubscriptionPlan> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('duration_value')) {
      context.handle(
          _durationValueMeta,
          durationValue.isAcceptableOrUnknown(
              data['duration_value']!, _durationValueMeta));
    } else if (isInserting) {
      context.missing(_durationValueMeta);
    }
    if (data.containsKey('duration_unit')) {
      context.handle(
          _durationUnitMeta,
          durationUnit.isAcceptableOrUnknown(
              data['duration_unit']!, _durationUnitMeta));
    } else if (isInserting) {
      context.missing(_durationUnitMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubscriptionPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionPlan(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      durationValue: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_value'])!,
      durationUnit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}duration_unit'])!,
      price: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}price'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
    );
  }

  @override
  SubscriptionPlans createAlias(String alias) {
    return SubscriptionPlans(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class SubscriptionPlan extends DataClass
    implements Insertable<SubscriptionPlan> {
  final int id;
  final String name;
  final int durationValue;
  final String durationUnit;
  final int price;
  final String? description;
  final bool isActive;
  const SubscriptionPlan(
      {required this.id,
      required this.name,
      required this.durationValue,
      required this.durationUnit,
      required this.price,
      this.description,
      required this.isActive});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['duration_value'] = Variable<int>(durationValue);
    map['duration_unit'] = Variable<String>(durationUnit);
    map['price'] = Variable<int>(price);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  SubscriptionPlansCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionPlansCompanion(
      id: Value(id),
      name: Value(name),
      durationValue: Value(durationValue),
      durationUnit: Value(durationUnit),
      price: Value(price),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isActive: Value(isActive),
    );
  }

  factory SubscriptionPlan.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionPlan(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      durationValue: serializer.fromJson<int>(json['duration_value']),
      durationUnit: serializer.fromJson<String>(json['duration_unit']),
      price: serializer.fromJson<int>(json['price']),
      description: serializer.fromJson<String?>(json['description']),
      isActive: serializer.fromJson<bool>(json['is_active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'duration_value': serializer.toJson<int>(durationValue),
      'duration_unit': serializer.toJson<String>(durationUnit),
      'price': serializer.toJson<int>(price),
      'description': serializer.toJson<String?>(description),
      'is_active': serializer.toJson<bool>(isActive),
    };
  }

  SubscriptionPlan copyWith(
          {int? id,
          String? name,
          int? durationValue,
          String? durationUnit,
          int? price,
          Value<String?> description = const Value.absent(),
          bool? isActive}) =>
      SubscriptionPlan(
        id: id ?? this.id,
        name: name ?? this.name,
        durationValue: durationValue ?? this.durationValue,
        durationUnit: durationUnit ?? this.durationUnit,
        price: price ?? this.price,
        description: description.present ? description.value : this.description,
        isActive: isActive ?? this.isActive,
      );
  SubscriptionPlan copyWithCompanion(SubscriptionPlansCompanion data) {
    return SubscriptionPlan(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      durationValue: data.durationValue.present
          ? data.durationValue.value
          : this.durationValue,
      durationUnit: data.durationUnit.present
          ? data.durationUnit.value
          : this.durationUnit,
      price: data.price.present ? data.price.value : this.price,
      description:
          data.description.present ? data.description.value : this.description,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionPlan(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('durationValue: $durationValue, ')
          ..write('durationUnit: $durationUnit, ')
          ..write('price: $price, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, name, durationValue, durationUnit, price, description, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionPlan &&
          other.id == this.id &&
          other.name == this.name &&
          other.durationValue == this.durationValue &&
          other.durationUnit == this.durationUnit &&
          other.price == this.price &&
          other.description == this.description &&
          other.isActive == this.isActive);
}

class SubscriptionPlansCompanion extends UpdateCompanion<SubscriptionPlan> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> durationValue;
  final Value<String> durationUnit;
  final Value<int> price;
  final Value<String?> description;
  final Value<bool> isActive;
  const SubscriptionPlansCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.durationValue = const Value.absent(),
    this.durationUnit = const Value.absent(),
    this.price = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  SubscriptionPlansCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int durationValue,
    required String durationUnit,
    required int price,
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
  })  : name = Value(name),
        durationValue = Value(durationValue),
        durationUnit = Value(durationUnit),
        price = Value(price);
  static Insertable<SubscriptionPlan> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? durationValue,
    Expression<String>? durationUnit,
    Expression<int>? price,
    Expression<String>? description,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (durationValue != null) 'duration_value': durationValue,
      if (durationUnit != null) 'duration_unit': durationUnit,
      if (price != null) 'price': price,
      if (description != null) 'description': description,
      if (isActive != null) 'is_active': isActive,
    });
  }

  SubscriptionPlansCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<int>? durationValue,
      Value<String>? durationUnit,
      Value<int>? price,
      Value<String?>? description,
      Value<bool>? isActive}) {
    return SubscriptionPlansCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      durationValue: durationValue ?? this.durationValue,
      durationUnit: durationUnit ?? this.durationUnit,
      price: price ?? this.price,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (durationValue.present) {
      map['duration_value'] = Variable<int>(durationValue.value);
    }
    if (durationUnit.present) {
      map['duration_unit'] = Variable<String>(durationUnit.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionPlansCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('durationValue: $durationValue, ')
          ..write('durationUnit: $durationUnit, ')
          ..write('price: $price, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class DailyRates extends Table with TableInfo<DailyRates, DailyRate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  DailyRates(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
      'price', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL CHECK (price > 0)');
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  @override
  List<GeneratedColumn> get $columns => [id, name, price, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_rates';
  @override
  VerificationContext validateIntegrity(Insertable<DailyRate> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyRate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyRate(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      price: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}price'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
    );
  }

  @override
  DailyRates createAlias(String alias) {
    return DailyRates(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class DailyRate extends DataClass implements Insertable<DailyRate> {
  final int id;
  final String name;
  final int price;
  final bool isActive;
  const DailyRate(
      {required this.id,
      required this.name,
      required this.price,
      required this.isActive});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['price'] = Variable<int>(price);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  DailyRatesCompanion toCompanion(bool nullToAbsent) {
    return DailyRatesCompanion(
      id: Value(id),
      name: Value(name),
      price: Value(price),
      isActive: Value(isActive),
    );
  }

  factory DailyRate.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyRate(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      price: serializer.fromJson<int>(json['price']),
      isActive: serializer.fromJson<bool>(json['is_active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'price': serializer.toJson<int>(price),
      'is_active': serializer.toJson<bool>(isActive),
    };
  }

  DailyRate copyWith({int? id, String? name, int? price, bool? isActive}) =>
      DailyRate(
        id: id ?? this.id,
        name: name ?? this.name,
        price: price ?? this.price,
        isActive: isActive ?? this.isActive,
      );
  DailyRate copyWithCompanion(DailyRatesCompanion data) {
    return DailyRate(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      price: data.price.present ? data.price.value : this.price,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyRate(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, price, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyRate &&
          other.id == this.id &&
          other.name == this.name &&
          other.price == this.price &&
          other.isActive == this.isActive);
}

class DailyRatesCompanion extends UpdateCompanion<DailyRate> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> price;
  final Value<bool> isActive;
  const DailyRatesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.price = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  DailyRatesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int price,
    this.isActive = const Value.absent(),
  })  : name = Value(name),
        price = Value(price);
  static Insertable<DailyRate> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? price,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (price != null) 'price': price,
      if (isActive != null) 'is_active': isActive,
    });
  }

  DailyRatesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<int>? price,
      Value<bool>? isActive}) {
    return DailyRatesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyRatesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class PaymentMethods extends Table
    with TableInfo<PaymentMethods, PaymentMethod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  PaymentMethods(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL UNIQUE');
  static const VerificationMeta _isCashMeta = const VerificationMeta('isCash');
  late final GeneratedColumn<bool> isCash = GeneratedColumn<bool>(
      'is_cash', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 0',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  static const VerificationMeta _logoPathMeta =
      const VerificationMeta('logoPath');
  late final GeneratedColumn<String> logoPath = GeneratedColumn<String>(
      'logo_path', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [id, name, isCash, isActive, logoPath];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_methods';
  @override
  VerificationContext validateIntegrity(Insertable<PaymentMethod> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_cash')) {
      context.handle(_isCashMeta,
          isCash.isAcceptableOrUnknown(data['is_cash']!, _isCashMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('logo_path')) {
      context.handle(_logoPathMeta,
          logoPath.isAcceptableOrUnknown(data['logo_path']!, _logoPathMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentMethod map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentMethod(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      isCash: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_cash'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      logoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}logo_path']),
    );
  }

  @override
  PaymentMethods createAlias(String alias) {
    return PaymentMethods(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class PaymentMethod extends DataClass implements Insertable<PaymentMethod> {
  final int id;
  final String name;
  final bool isCash;
  final bool isActive;
  final String? logoPath;
  const PaymentMethod(
      {required this.id,
      required this.name,
      required this.isCash,
      required this.isActive,
      this.logoPath});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['is_cash'] = Variable<bool>(isCash);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || logoPath != null) {
      map['logo_path'] = Variable<String>(logoPath);
    }
    return map;
  }

  PaymentMethodsCompanion toCompanion(bool nullToAbsent) {
    return PaymentMethodsCompanion(
      id: Value(id),
      name: Value(name),
      isCash: Value(isCash),
      isActive: Value(isActive),
      logoPath: logoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPath),
    );
  }

  factory PaymentMethod.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentMethod(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isCash: serializer.fromJson<bool>(json['is_cash']),
      isActive: serializer.fromJson<bool>(json['is_active']),
      logoPath: serializer.fromJson<String?>(json['logo_path']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'is_cash': serializer.toJson<bool>(isCash),
      'is_active': serializer.toJson<bool>(isActive),
      'logo_path': serializer.toJson<String?>(logoPath),
    };
  }

  PaymentMethod copyWith(
          {int? id,
          String? name,
          bool? isCash,
          bool? isActive,
          Value<String?> logoPath = const Value.absent()}) =>
      PaymentMethod(
        id: id ?? this.id,
        name: name ?? this.name,
        isCash: isCash ?? this.isCash,
        isActive: isActive ?? this.isActive,
        logoPath: logoPath.present ? logoPath.value : this.logoPath,
      );
  PaymentMethod copyWithCompanion(PaymentMethodsCompanion data) {
    return PaymentMethod(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isCash: data.isCash.present ? data.isCash.value : this.isCash,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      logoPath: data.logoPath.present ? data.logoPath.value : this.logoPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentMethod(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isCash: $isCash, ')
          ..write('isActive: $isActive, ')
          ..write('logoPath: $logoPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, isCash, isActive, logoPath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentMethod &&
          other.id == this.id &&
          other.name == this.name &&
          other.isCash == this.isCash &&
          other.isActive == this.isActive &&
          other.logoPath == this.logoPath);
}

class PaymentMethodsCompanion extends UpdateCompanion<PaymentMethod> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> isCash;
  final Value<bool> isActive;
  final Value<String?> logoPath;
  const PaymentMethodsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isCash = const Value.absent(),
    this.isActive = const Value.absent(),
    this.logoPath = const Value.absent(),
  });
  PaymentMethodsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.isCash = const Value.absent(),
    this.isActive = const Value.absent(),
    this.logoPath = const Value.absent(),
  }) : name = Value(name);
  static Insertable<PaymentMethod> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? isCash,
    Expression<bool>? isActive,
    Expression<String>? logoPath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isCash != null) 'is_cash': isCash,
      if (isActive != null) 'is_active': isActive,
      if (logoPath != null) 'logo_path': logoPath,
    });
  }

  PaymentMethodsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<bool>? isCash,
      Value<bool>? isActive,
      Value<String?>? logoPath}) {
    return PaymentMethodsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isCash: isCash ?? this.isCash,
      isActive: isActive ?? this.isActive,
      logoPath: logoPath ?? this.logoPath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isCash.present) {
      map['is_cash'] = Variable<bool>(isCash.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (logoPath.present) {
      map['logo_path'] = Variable<String>(logoPath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentMethodsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isCash: $isCash, ')
          ..write('isActive: $isActive, ')
          ..write('logoPath: $logoPath')
          ..write(')'))
        .toString();
  }
}

class Payments extends Table with TableInfo<Payments, Payment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Payments(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _transactionNumberMeta =
      const VerificationMeta('transactionNumber');
  late final GeneratedColumn<String> transactionNumber =
      GeneratedColumn<String>('transaction_number', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: true,
          $customConstraints: 'NOT NULL UNIQUE');
  static const VerificationMeta _idempotencyKeyMeta =
      const VerificationMeta('idempotencyKey');
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
      'idempotency_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL UNIQUE');
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints:
          'NOT NULL CHECK (kind IN (\'payment\', \'cancellation\', \'refund\'))');
  static const VerificationMeta _purposeMeta =
      const VerificationMeta('purpose');
  late final GeneratedColumn<String> purpose = GeneratedColumn<String>(
      'purpose', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints:
          'NOT NULL CHECK (purpose IN (\'subscription\', \'daily\', \'duplicate_card\', \'other\'))');
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
      'amount', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL CHECK (amount > 0)');
  static const VerificationMeta _memberIdMeta =
      const VerificationMeta('memberId');
  late final GeneratedColumn<int> memberId = GeneratedColumn<int>(
      'member_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES members(id)');
  static const VerificationMeta _methodIdMeta =
      const VerificationMeta('methodId');
  late final GeneratedColumn<int> methodId = GeneratedColumn<int>(
      'method_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES payment_methods(id)');
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
      'user_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES users(id)');
  static const VerificationMeta _externalReferenceMeta =
      const VerificationMeta('externalReference');
  late final GeneratedColumn<String> externalReference =
      GeneratedColumn<String>('external_reference', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          $customConstraints: '');
  static const VerificationMeta _reversesPaymentIdMeta =
      const VerificationMeta('reversesPaymentId');
  late final GeneratedColumn<int> reversesPaymentId = GeneratedColumn<int>(
      'reverses_payment_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES payments(id)');
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        transactionNumber,
        idempotencyKey,
        kind,
        purpose,
        amount,
        memberId,
        methodId,
        userId,
        externalReference,
        reversesPaymentId,
        reason,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payments';
  @override
  VerificationContext validateIntegrity(Insertable<Payment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('transaction_number')) {
      context.handle(
          _transactionNumberMeta,
          transactionNumber.isAcceptableOrUnknown(
              data['transaction_number']!, _transactionNumberMeta));
    } else if (isInserting) {
      context.missing(_transactionNumberMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
          _idempotencyKeyMeta,
          idempotencyKey.isAcceptableOrUnknown(
              data['idempotency_key']!, _idempotencyKeyMeta));
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('purpose')) {
      context.handle(_purposeMeta,
          purpose.isAcceptableOrUnknown(data['purpose']!, _purposeMeta));
    } else if (isInserting) {
      context.missing(_purposeMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(_memberIdMeta,
          memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta));
    }
    if (data.containsKey('method_id')) {
      context.handle(_methodIdMeta,
          methodId.isAcceptableOrUnknown(data['method_id']!, _methodIdMeta));
    } else if (isInserting) {
      context.missing(_methodIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('external_reference')) {
      context.handle(
          _externalReferenceMeta,
          externalReference.isAcceptableOrUnknown(
              data['external_reference']!, _externalReferenceMeta));
    }
    if (data.containsKey('reverses_payment_id')) {
      context.handle(
          _reversesPaymentIdMeta,
          reversesPaymentId.isAcceptableOrUnknown(
              data['reverses_payment_id']!, _reversesPaymentIdMeta));
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Payment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payment(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      transactionNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}transaction_number'])!,
      idempotencyKey: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}idempotency_key'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      purpose: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}purpose'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount'])!,
      memberId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}member_id']),
      methodId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}method_id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}user_id']),
      externalReference: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}external_reference']),
      reversesPaymentId: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}reverses_payment_id']),
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  Payments createAlias(String alias) {
    return Payments(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
        'CHECK((kind = \'payment\')=(reverses_payment_id IS NULL))',
        'CHECK(kind = \'payment\' OR(length(trim(coalesce(reason, \'\'))) > 0 AND user_id IS NOT NULL))'
      ];
  @override
  bool get dontWriteConstraints => true;
}

class Payment extends DataClass implements Insertable<Payment> {
  final int id;
  final String transactionNumber;
  final String idempotencyKey;
  final String kind;
  final String purpose;
  final int amount;
  final int? memberId;
  final int methodId;
  final int? userId;
  final String? externalReference;
  final int? reversesPaymentId;
  final String? reason;
  final DateTime createdAt;
  const Payment(
      {required this.id,
      required this.transactionNumber,
      required this.idempotencyKey,
      required this.kind,
      required this.purpose,
      required this.amount,
      this.memberId,
      required this.methodId,
      this.userId,
      this.externalReference,
      this.reversesPaymentId,
      this.reason,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['transaction_number'] = Variable<String>(transactionNumber);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['kind'] = Variable<String>(kind);
    map['purpose'] = Variable<String>(purpose);
    map['amount'] = Variable<int>(amount);
    if (!nullToAbsent || memberId != null) {
      map['member_id'] = Variable<int>(memberId);
    }
    map['method_id'] = Variable<int>(methodId);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<int>(userId);
    }
    if (!nullToAbsent || externalReference != null) {
      map['external_reference'] = Variable<String>(externalReference);
    }
    if (!nullToAbsent || reversesPaymentId != null) {
      map['reverses_payment_id'] = Variable<int>(reversesPaymentId);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PaymentsCompanion toCompanion(bool nullToAbsent) {
    return PaymentsCompanion(
      id: Value(id),
      transactionNumber: Value(transactionNumber),
      idempotencyKey: Value(idempotencyKey),
      kind: Value(kind),
      purpose: Value(purpose),
      amount: Value(amount),
      memberId: memberId == null && nullToAbsent
          ? const Value.absent()
          : Value(memberId),
      methodId: Value(methodId),
      userId:
          userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      externalReference: externalReference == null && nullToAbsent
          ? const Value.absent()
          : Value(externalReference),
      reversesPaymentId: reversesPaymentId == null && nullToAbsent
          ? const Value.absent()
          : Value(reversesPaymentId),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      createdAt: Value(createdAt),
    );
  }

  factory Payment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payment(
      id: serializer.fromJson<int>(json['id']),
      transactionNumber:
          serializer.fromJson<String>(json['transaction_number']),
      idempotencyKey: serializer.fromJson<String>(json['idempotency_key']),
      kind: serializer.fromJson<String>(json['kind']),
      purpose: serializer.fromJson<String>(json['purpose']),
      amount: serializer.fromJson<int>(json['amount']),
      memberId: serializer.fromJson<int?>(json['member_id']),
      methodId: serializer.fromJson<int>(json['method_id']),
      userId: serializer.fromJson<int?>(json['user_id']),
      externalReference:
          serializer.fromJson<String?>(json['external_reference']),
      reversesPaymentId: serializer.fromJson<int?>(json['reverses_payment_id']),
      reason: serializer.fromJson<String?>(json['reason']),
      createdAt: serializer.fromJson<DateTime>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'transaction_number': serializer.toJson<String>(transactionNumber),
      'idempotency_key': serializer.toJson<String>(idempotencyKey),
      'kind': serializer.toJson<String>(kind),
      'purpose': serializer.toJson<String>(purpose),
      'amount': serializer.toJson<int>(amount),
      'member_id': serializer.toJson<int?>(memberId),
      'method_id': serializer.toJson<int>(methodId),
      'user_id': serializer.toJson<int?>(userId),
      'external_reference': serializer.toJson<String?>(externalReference),
      'reverses_payment_id': serializer.toJson<int?>(reversesPaymentId),
      'reason': serializer.toJson<String?>(reason),
      'created_at': serializer.toJson<DateTime>(createdAt),
    };
  }

  Payment copyWith(
          {int? id,
          String? transactionNumber,
          String? idempotencyKey,
          String? kind,
          String? purpose,
          int? amount,
          Value<int?> memberId = const Value.absent(),
          int? methodId,
          Value<int?> userId = const Value.absent(),
          Value<String?> externalReference = const Value.absent(),
          Value<int?> reversesPaymentId = const Value.absent(),
          Value<String?> reason = const Value.absent(),
          DateTime? createdAt}) =>
      Payment(
        id: id ?? this.id,
        transactionNumber: transactionNumber ?? this.transactionNumber,
        idempotencyKey: idempotencyKey ?? this.idempotencyKey,
        kind: kind ?? this.kind,
        purpose: purpose ?? this.purpose,
        amount: amount ?? this.amount,
        memberId: memberId.present ? memberId.value : this.memberId,
        methodId: methodId ?? this.methodId,
        userId: userId.present ? userId.value : this.userId,
        externalReference: externalReference.present
            ? externalReference.value
            : this.externalReference,
        reversesPaymentId: reversesPaymentId.present
            ? reversesPaymentId.value
            : this.reversesPaymentId,
        reason: reason.present ? reason.value : this.reason,
        createdAt: createdAt ?? this.createdAt,
      );
  Payment copyWithCompanion(PaymentsCompanion data) {
    return Payment(
      id: data.id.present ? data.id.value : this.id,
      transactionNumber: data.transactionNumber.present
          ? data.transactionNumber.value
          : this.transactionNumber,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      kind: data.kind.present ? data.kind.value : this.kind,
      purpose: data.purpose.present ? data.purpose.value : this.purpose,
      amount: data.amount.present ? data.amount.value : this.amount,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      methodId: data.methodId.present ? data.methodId.value : this.methodId,
      userId: data.userId.present ? data.userId.value : this.userId,
      externalReference: data.externalReference.present
          ? data.externalReference.value
          : this.externalReference,
      reversesPaymentId: data.reversesPaymentId.present
          ? data.reversesPaymentId.value
          : this.reversesPaymentId,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payment(')
          ..write('id: $id, ')
          ..write('transactionNumber: $transactionNumber, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('kind: $kind, ')
          ..write('purpose: $purpose, ')
          ..write('amount: $amount, ')
          ..write('memberId: $memberId, ')
          ..write('methodId: $methodId, ')
          ..write('userId: $userId, ')
          ..write('externalReference: $externalReference, ')
          ..write('reversesPaymentId: $reversesPaymentId, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      transactionNumber,
      idempotencyKey,
      kind,
      purpose,
      amount,
      memberId,
      methodId,
      userId,
      externalReference,
      reversesPaymentId,
      reason,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payment &&
          other.id == this.id &&
          other.transactionNumber == this.transactionNumber &&
          other.idempotencyKey == this.idempotencyKey &&
          other.kind == this.kind &&
          other.purpose == this.purpose &&
          other.amount == this.amount &&
          other.memberId == this.memberId &&
          other.methodId == this.methodId &&
          other.userId == this.userId &&
          other.externalReference == this.externalReference &&
          other.reversesPaymentId == this.reversesPaymentId &&
          other.reason == this.reason &&
          other.createdAt == this.createdAt);
}

class PaymentsCompanion extends UpdateCompanion<Payment> {
  final Value<int> id;
  final Value<String> transactionNumber;
  final Value<String> idempotencyKey;
  final Value<String> kind;
  final Value<String> purpose;
  final Value<int> amount;
  final Value<int?> memberId;
  final Value<int> methodId;
  final Value<int?> userId;
  final Value<String?> externalReference;
  final Value<int?> reversesPaymentId;
  final Value<String?> reason;
  final Value<DateTime> createdAt;
  const PaymentsCompanion({
    this.id = const Value.absent(),
    this.transactionNumber = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.kind = const Value.absent(),
    this.purpose = const Value.absent(),
    this.amount = const Value.absent(),
    this.memberId = const Value.absent(),
    this.methodId = const Value.absent(),
    this.userId = const Value.absent(),
    this.externalReference = const Value.absent(),
    this.reversesPaymentId = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PaymentsCompanion.insert({
    this.id = const Value.absent(),
    required String transactionNumber,
    required String idempotencyKey,
    required String kind,
    required String purpose,
    required int amount,
    this.memberId = const Value.absent(),
    required int methodId,
    this.userId = const Value.absent(),
    this.externalReference = const Value.absent(),
    this.reversesPaymentId = const Value.absent(),
    this.reason = const Value.absent(),
    required DateTime createdAt,
  })  : transactionNumber = Value(transactionNumber),
        idempotencyKey = Value(idempotencyKey),
        kind = Value(kind),
        purpose = Value(purpose),
        amount = Value(amount),
        methodId = Value(methodId),
        createdAt = Value(createdAt);
  static Insertable<Payment> custom({
    Expression<int>? id,
    Expression<String>? transactionNumber,
    Expression<String>? idempotencyKey,
    Expression<String>? kind,
    Expression<String>? purpose,
    Expression<int>? amount,
    Expression<int>? memberId,
    Expression<int>? methodId,
    Expression<int>? userId,
    Expression<String>? externalReference,
    Expression<int>? reversesPaymentId,
    Expression<String>? reason,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transactionNumber != null) 'transaction_number': transactionNumber,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (kind != null) 'kind': kind,
      if (purpose != null) 'purpose': purpose,
      if (amount != null) 'amount': amount,
      if (memberId != null) 'member_id': memberId,
      if (methodId != null) 'method_id': methodId,
      if (userId != null) 'user_id': userId,
      if (externalReference != null) 'external_reference': externalReference,
      if (reversesPaymentId != null) 'reverses_payment_id': reversesPaymentId,
      if (reason != null) 'reason': reason,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PaymentsCompanion copyWith(
      {Value<int>? id,
      Value<String>? transactionNumber,
      Value<String>? idempotencyKey,
      Value<String>? kind,
      Value<String>? purpose,
      Value<int>? amount,
      Value<int?>? memberId,
      Value<int>? methodId,
      Value<int?>? userId,
      Value<String?>? externalReference,
      Value<int?>? reversesPaymentId,
      Value<String?>? reason,
      Value<DateTime>? createdAt}) {
    return PaymentsCompanion(
      id: id ?? this.id,
      transactionNumber: transactionNumber ?? this.transactionNumber,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      kind: kind ?? this.kind,
      purpose: purpose ?? this.purpose,
      amount: amount ?? this.amount,
      memberId: memberId ?? this.memberId,
      methodId: methodId ?? this.methodId,
      userId: userId ?? this.userId,
      externalReference: externalReference ?? this.externalReference,
      reversesPaymentId: reversesPaymentId ?? this.reversesPaymentId,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (transactionNumber.present) {
      map['transaction_number'] = Variable<String>(transactionNumber.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (purpose.present) {
      map['purpose'] = Variable<String>(purpose.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<int>(memberId.value);
    }
    if (methodId.present) {
      map['method_id'] = Variable<int>(methodId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (externalReference.present) {
      map['external_reference'] = Variable<String>(externalReference.value);
    }
    if (reversesPaymentId.present) {
      map['reverses_payment_id'] = Variable<int>(reversesPaymentId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentsCompanion(')
          ..write('id: $id, ')
          ..write('transactionNumber: $transactionNumber, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('kind: $kind, ')
          ..write('purpose: $purpose, ')
          ..write('amount: $amount, ')
          ..write('memberId: $memberId, ')
          ..write('methodId: $methodId, ')
          ..write('userId: $userId, ')
          ..write('externalReference: $externalReference, ')
          ..write('reversesPaymentId: $reversesPaymentId, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class Subscriptions extends Table with TableInfo<Subscriptions, Subscription> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Subscriptions(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _memberIdMeta =
      const VerificationMeta('memberId');
  late final GeneratedColumn<int> memberId = GeneratedColumn<int>(
      'member_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES members(id)');
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  late final GeneratedColumn<int> planId = GeneratedColumn<int>(
      'plan_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES subscription_plans(id)');
  static const VerificationMeta _paymentIdMeta =
      const VerificationMeta('paymentId');
  late final GeneratedColumn<int> paymentId = GeneratedColumn<int>(
      'payment_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL UNIQUE REFERENCES payments(id)');
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
      'price', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL CHECK (price >= 0)');
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
      'start_date', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
      'end_date', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints:
          'NOT NULL DEFAULT \'active\' CHECK (status IN (\'active\', \'suspended\', \'cancelled\'))',
      defaultValue: const CustomExpression('\'active\''));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _suspendedOnMeta =
      const VerificationMeta('suspendedOn');
  late final GeneratedColumn<String> suspendedOn = GeneratedColumn<String>(
      'suspended_on', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        memberId,
        planId,
        paymentId,
        price,
        startDate,
        endDate,
        status,
        createdAt,
        suspendedOn
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscriptions';
  @override
  VerificationContext validateIntegrity(Insertable<Subscription> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('member_id')) {
      context.handle(_memberIdMeta,
          memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta));
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(_planIdMeta,
          planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta));
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('payment_id')) {
      context.handle(_paymentIdMeta,
          paymentId.isAcceptableOrUnknown(data['payment_id']!, _paymentIdMeta));
    } else if (isInserting) {
      context.missing(_paymentIdMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('suspended_on')) {
      context.handle(
          _suspendedOnMeta,
          suspendedOn.isAcceptableOrUnknown(
              data['suspended_on']!, _suspendedOnMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Subscription map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Subscription(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      memberId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}member_id'])!,
      planId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}plan_id'])!,
      paymentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}payment_id'])!,
      price: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}price'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}end_date'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      suspendedOn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}suspended_on']),
    );
  }

  @override
  Subscriptions createAlias(String alias) {
    return Subscriptions(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['CHECK(end_date >= start_date)'];
  @override
  bool get dontWriteConstraints => true;
}

class Subscription extends DataClass implements Insertable<Subscription> {
  final int id;
  final int memberId;
  final int planId;
  final int paymentId;
  final int price;
  final String startDate;
  final String endDate;
  final String status;
  final DateTime createdAt;
  final String? suspendedOn;
  const Subscription(
      {required this.id,
      required this.memberId,
      required this.planId,
      required this.paymentId,
      required this.price,
      required this.startDate,
      required this.endDate,
      required this.status,
      required this.createdAt,
      this.suspendedOn});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['member_id'] = Variable<int>(memberId);
    map['plan_id'] = Variable<int>(planId);
    map['payment_id'] = Variable<int>(paymentId);
    map['price'] = Variable<int>(price);
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || suspendedOn != null) {
      map['suspended_on'] = Variable<String>(suspendedOn);
    }
    return map;
  }

  SubscriptionsCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionsCompanion(
      id: Value(id),
      memberId: Value(memberId),
      planId: Value(planId),
      paymentId: Value(paymentId),
      price: Value(price),
      startDate: Value(startDate),
      endDate: Value(endDate),
      status: Value(status),
      createdAt: Value(createdAt),
      suspendedOn: suspendedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(suspendedOn),
    );
  }

  factory Subscription.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Subscription(
      id: serializer.fromJson<int>(json['id']),
      memberId: serializer.fromJson<int>(json['member_id']),
      planId: serializer.fromJson<int>(json['plan_id']),
      paymentId: serializer.fromJson<int>(json['payment_id']),
      price: serializer.fromJson<int>(json['price']),
      startDate: serializer.fromJson<String>(json['start_date']),
      endDate: serializer.fromJson<String>(json['end_date']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['created_at']),
      suspendedOn: serializer.fromJson<String?>(json['suspended_on']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'member_id': serializer.toJson<int>(memberId),
      'plan_id': serializer.toJson<int>(planId),
      'payment_id': serializer.toJson<int>(paymentId),
      'price': serializer.toJson<int>(price),
      'start_date': serializer.toJson<String>(startDate),
      'end_date': serializer.toJson<String>(endDate),
      'status': serializer.toJson<String>(status),
      'created_at': serializer.toJson<DateTime>(createdAt),
      'suspended_on': serializer.toJson<String?>(suspendedOn),
    };
  }

  Subscription copyWith(
          {int? id,
          int? memberId,
          int? planId,
          int? paymentId,
          int? price,
          String? startDate,
          String? endDate,
          String? status,
          DateTime? createdAt,
          Value<String?> suspendedOn = const Value.absent()}) =>
      Subscription(
        id: id ?? this.id,
        memberId: memberId ?? this.memberId,
        planId: planId ?? this.planId,
        paymentId: paymentId ?? this.paymentId,
        price: price ?? this.price,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        suspendedOn: suspendedOn.present ? suspendedOn.value : this.suspendedOn,
      );
  Subscription copyWithCompanion(SubscriptionsCompanion data) {
    return Subscription(
      id: data.id.present ? data.id.value : this.id,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      planId: data.planId.present ? data.planId.value : this.planId,
      paymentId: data.paymentId.present ? data.paymentId.value : this.paymentId,
      price: data.price.present ? data.price.value : this.price,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      suspendedOn:
          data.suspendedOn.present ? data.suspendedOn.value : this.suspendedOn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Subscription(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('planId: $planId, ')
          ..write('paymentId: $paymentId, ')
          ..write('price: $price, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('suspendedOn: $suspendedOn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, memberId, planId, paymentId, price,
      startDate, endDate, status, createdAt, suspendedOn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Subscription &&
          other.id == this.id &&
          other.memberId == this.memberId &&
          other.planId == this.planId &&
          other.paymentId == this.paymentId &&
          other.price == this.price &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.suspendedOn == this.suspendedOn);
}

class SubscriptionsCompanion extends UpdateCompanion<Subscription> {
  final Value<int> id;
  final Value<int> memberId;
  final Value<int> planId;
  final Value<int> paymentId;
  final Value<int> price;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<String?> suspendedOn;
  const SubscriptionsCompanion({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.planId = const Value.absent(),
    this.paymentId = const Value.absent(),
    this.price = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.suspendedOn = const Value.absent(),
  });
  SubscriptionsCompanion.insert({
    this.id = const Value.absent(),
    required int memberId,
    required int planId,
    required int paymentId,
    required int price,
    required String startDate,
    required String endDate,
    this.status = const Value.absent(),
    required DateTime createdAt,
    this.suspendedOn = const Value.absent(),
  })  : memberId = Value(memberId),
        planId = Value(planId),
        paymentId = Value(paymentId),
        price = Value(price),
        startDate = Value(startDate),
        endDate = Value(endDate),
        createdAt = Value(createdAt);
  static Insertable<Subscription> custom({
    Expression<int>? id,
    Expression<int>? memberId,
    Expression<int>? planId,
    Expression<int>? paymentId,
    Expression<int>? price,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<String>? suspendedOn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberId != null) 'member_id': memberId,
      if (planId != null) 'plan_id': planId,
      if (paymentId != null) 'payment_id': paymentId,
      if (price != null) 'price': price,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (suspendedOn != null) 'suspended_on': suspendedOn,
    });
  }

  SubscriptionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? memberId,
      Value<int>? planId,
      Value<int>? paymentId,
      Value<int>? price,
      Value<String>? startDate,
      Value<String>? endDate,
      Value<String>? status,
      Value<DateTime>? createdAt,
      Value<String?>? suspendedOn}) {
    return SubscriptionsCompanion(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      planId: planId ?? this.planId,
      paymentId: paymentId ?? this.paymentId,
      price: price ?? this.price,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      suspendedOn: suspendedOn ?? this.suspendedOn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<int>(memberId.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<int>(planId.value);
    }
    if (paymentId.present) {
      map['payment_id'] = Variable<int>(paymentId.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (suspendedOn.present) {
      map['suspended_on'] = Variable<String>(suspendedOn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionsCompanion(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('planId: $planId, ')
          ..write('paymentId: $paymentId, ')
          ..write('price: $price, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('suspendedOn: $suspendedOn')
          ..write(')'))
        .toString();
  }
}

class MembershipCards extends Table
    with TableInfo<MembershipCards, MembershipCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MembershipCards(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _memberIdMeta =
      const VerificationMeta('memberId');
  late final GeneratedColumn<int> memberId = GeneratedColumn<int>(
      'member_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES members(id)');
  static const VerificationMeta _cardNumberMeta =
      const VerificationMeta('cardNumber');
  late final GeneratedColumn<String> cardNumber = GeneratedColumn<String>(
      'card_number', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL UNIQUE');
  static const VerificationMeta _tokenMeta = const VerificationMeta('token');
  late final GeneratedColumn<String> token = GeneratedColumn<String>(
      'token', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL UNIQUE CHECK (length(token) >= 32)');
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints:
          'NOT NULL DEFAULT \'active\' CHECK (status IN (\'active\', \'revoked\'))',
      defaultValue: const CustomExpression('\'active\''));
  static const VerificationMeta _issuedAtMeta =
      const VerificationMeta('issuedAt');
  late final GeneratedColumn<DateTime> issuedAt = GeneratedColumn<DateTime>(
      'issued_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _revokedAtMeta =
      const VerificationMeta('revokedAt');
  late final GeneratedColumn<DateTime> revokedAt = GeneratedColumn<DateTime>(
      'revoked_at', aliasedName, true,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns =>
      [id, memberId, cardNumber, token, status, issuedAt, revokedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'membership_cards';
  @override
  VerificationContext validateIntegrity(Insertable<MembershipCard> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('member_id')) {
      context.handle(_memberIdMeta,
          memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta));
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('card_number')) {
      context.handle(
          _cardNumberMeta,
          cardNumber.isAcceptableOrUnknown(
              data['card_number']!, _cardNumberMeta));
    } else if (isInserting) {
      context.missing(_cardNumberMeta);
    }
    if (data.containsKey('token')) {
      context.handle(
          _tokenMeta, token.isAcceptableOrUnknown(data['token']!, _tokenMeta));
    } else if (isInserting) {
      context.missing(_tokenMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('issued_at')) {
      context.handle(_issuedAtMeta,
          issuedAt.isAcceptableOrUnknown(data['issued_at']!, _issuedAtMeta));
    } else if (isInserting) {
      context.missing(_issuedAtMeta);
    }
    if (data.containsKey('revoked_at')) {
      context.handle(_revokedAtMeta,
          revokedAt.isAcceptableOrUnknown(data['revoked_at']!, _revokedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MembershipCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MembershipCard(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      memberId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}member_id'])!,
      cardNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_number'])!,
      token: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}token'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      issuedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}issued_at'])!,
      revokedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}revoked_at']),
    );
  }

  @override
  MembershipCards createAlias(String alias) {
    return MembershipCards(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class MembershipCard extends DataClass implements Insertable<MembershipCard> {
  final int id;
  final int memberId;
  final String cardNumber;
  final String token;
  final String status;
  final DateTime issuedAt;
  final DateTime? revokedAt;
  const MembershipCard(
      {required this.id,
      required this.memberId,
      required this.cardNumber,
      required this.token,
      required this.status,
      required this.issuedAt,
      this.revokedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['member_id'] = Variable<int>(memberId);
    map['card_number'] = Variable<String>(cardNumber);
    map['token'] = Variable<String>(token);
    map['status'] = Variable<String>(status);
    map['issued_at'] = Variable<DateTime>(issuedAt);
    if (!nullToAbsent || revokedAt != null) {
      map['revoked_at'] = Variable<DateTime>(revokedAt);
    }
    return map;
  }

  MembershipCardsCompanion toCompanion(bool nullToAbsent) {
    return MembershipCardsCompanion(
      id: Value(id),
      memberId: Value(memberId),
      cardNumber: Value(cardNumber),
      token: Value(token),
      status: Value(status),
      issuedAt: Value(issuedAt),
      revokedAt: revokedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(revokedAt),
    );
  }

  factory MembershipCard.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MembershipCard(
      id: serializer.fromJson<int>(json['id']),
      memberId: serializer.fromJson<int>(json['member_id']),
      cardNumber: serializer.fromJson<String>(json['card_number']),
      token: serializer.fromJson<String>(json['token']),
      status: serializer.fromJson<String>(json['status']),
      issuedAt: serializer.fromJson<DateTime>(json['issued_at']),
      revokedAt: serializer.fromJson<DateTime?>(json['revoked_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'member_id': serializer.toJson<int>(memberId),
      'card_number': serializer.toJson<String>(cardNumber),
      'token': serializer.toJson<String>(token),
      'status': serializer.toJson<String>(status),
      'issued_at': serializer.toJson<DateTime>(issuedAt),
      'revoked_at': serializer.toJson<DateTime?>(revokedAt),
    };
  }

  MembershipCard copyWith(
          {int? id,
          int? memberId,
          String? cardNumber,
          String? token,
          String? status,
          DateTime? issuedAt,
          Value<DateTime?> revokedAt = const Value.absent()}) =>
      MembershipCard(
        id: id ?? this.id,
        memberId: memberId ?? this.memberId,
        cardNumber: cardNumber ?? this.cardNumber,
        token: token ?? this.token,
        status: status ?? this.status,
        issuedAt: issuedAt ?? this.issuedAt,
        revokedAt: revokedAt.present ? revokedAt.value : this.revokedAt,
      );
  MembershipCard copyWithCompanion(MembershipCardsCompanion data) {
    return MembershipCard(
      id: data.id.present ? data.id.value : this.id,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      cardNumber:
          data.cardNumber.present ? data.cardNumber.value : this.cardNumber,
      token: data.token.present ? data.token.value : this.token,
      status: data.status.present ? data.status.value : this.status,
      issuedAt: data.issuedAt.present ? data.issuedAt.value : this.issuedAt,
      revokedAt: data.revokedAt.present ? data.revokedAt.value : this.revokedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MembershipCard(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('cardNumber: $cardNumber, ')
          ..write('token: $token, ')
          ..write('status: $status, ')
          ..write('issuedAt: $issuedAt, ')
          ..write('revokedAt: $revokedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, memberId, cardNumber, token, status, issuedAt, revokedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MembershipCard &&
          other.id == this.id &&
          other.memberId == this.memberId &&
          other.cardNumber == this.cardNumber &&
          other.token == this.token &&
          other.status == this.status &&
          other.issuedAt == this.issuedAt &&
          other.revokedAt == this.revokedAt);
}

class MembershipCardsCompanion extends UpdateCompanion<MembershipCard> {
  final Value<int> id;
  final Value<int> memberId;
  final Value<String> cardNumber;
  final Value<String> token;
  final Value<String> status;
  final Value<DateTime> issuedAt;
  final Value<DateTime?> revokedAt;
  const MembershipCardsCompanion({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.cardNumber = const Value.absent(),
    this.token = const Value.absent(),
    this.status = const Value.absent(),
    this.issuedAt = const Value.absent(),
    this.revokedAt = const Value.absent(),
  });
  MembershipCardsCompanion.insert({
    this.id = const Value.absent(),
    required int memberId,
    required String cardNumber,
    required String token,
    this.status = const Value.absent(),
    required DateTime issuedAt,
    this.revokedAt = const Value.absent(),
  })  : memberId = Value(memberId),
        cardNumber = Value(cardNumber),
        token = Value(token),
        issuedAt = Value(issuedAt);
  static Insertable<MembershipCard> custom({
    Expression<int>? id,
    Expression<int>? memberId,
    Expression<String>? cardNumber,
    Expression<String>? token,
    Expression<String>? status,
    Expression<DateTime>? issuedAt,
    Expression<DateTime>? revokedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberId != null) 'member_id': memberId,
      if (cardNumber != null) 'card_number': cardNumber,
      if (token != null) 'token': token,
      if (status != null) 'status': status,
      if (issuedAt != null) 'issued_at': issuedAt,
      if (revokedAt != null) 'revoked_at': revokedAt,
    });
  }

  MembershipCardsCompanion copyWith(
      {Value<int>? id,
      Value<int>? memberId,
      Value<String>? cardNumber,
      Value<String>? token,
      Value<String>? status,
      Value<DateTime>? issuedAt,
      Value<DateTime?>? revokedAt}) {
    return MembershipCardsCompanion(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      cardNumber: cardNumber ?? this.cardNumber,
      token: token ?? this.token,
      status: status ?? this.status,
      issuedAt: issuedAt ?? this.issuedAt,
      revokedAt: revokedAt ?? this.revokedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<int>(memberId.value);
    }
    if (cardNumber.present) {
      map['card_number'] = Variable<String>(cardNumber.value);
    }
    if (token.present) {
      map['token'] = Variable<String>(token.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (issuedAt.present) {
      map['issued_at'] = Variable<DateTime>(issuedAt.value);
    }
    if (revokedAt.present) {
      map['revoked_at'] = Variable<DateTime>(revokedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembershipCardsCompanion(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('cardNumber: $cardNumber, ')
          ..write('token: $token, ')
          ..write('status: $status, ')
          ..write('issuedAt: $issuedAt, ')
          ..write('revokedAt: $revokedAt')
          ..write(')'))
        .toString();
  }
}

class DailyVisits extends Table with TableInfo<DailyVisits, DailyVisit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  DailyVisits(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _receiptNumberMeta =
      const VerificationMeta('receiptNumber');
  late final GeneratedColumn<String> receiptNumber = GeneratedColumn<String>(
      'receipt_number', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL UNIQUE');
  static const VerificationMeta _clientNameMeta =
      const VerificationMeta('clientName');
  late final GeneratedColumn<String> clientName = GeneratedColumn<String>(
      'client_name', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _clientPhoneMeta =
      const VerificationMeta('clientPhone');
  late final GeneratedColumn<String> clientPhone = GeneratedColumn<String>(
      'client_phone', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _rateIdMeta = const VerificationMeta('rateId');
  late final GeneratedColumn<int> rateId = GeneratedColumn<int>(
      'rate_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES daily_rates(id)');
  static const VerificationMeta _paymentIdMeta =
      const VerificationMeta('paymentId');
  late final GeneratedColumn<int> paymentId = GeneratedColumn<int>(
      'payment_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL UNIQUE REFERENCES payments(id)');
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        receiptNumber,
        clientName,
        clientPhone,
        rateId,
        paymentId,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_visits';
  @override
  VerificationContext validateIntegrity(Insertable<DailyVisit> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('receipt_number')) {
      context.handle(
          _receiptNumberMeta,
          receiptNumber.isAcceptableOrUnknown(
              data['receipt_number']!, _receiptNumberMeta));
    } else if (isInserting) {
      context.missing(_receiptNumberMeta);
    }
    if (data.containsKey('client_name')) {
      context.handle(
          _clientNameMeta,
          clientName.isAcceptableOrUnknown(
              data['client_name']!, _clientNameMeta));
    }
    if (data.containsKey('client_phone')) {
      context.handle(
          _clientPhoneMeta,
          clientPhone.isAcceptableOrUnknown(
              data['client_phone']!, _clientPhoneMeta));
    }
    if (data.containsKey('rate_id')) {
      context.handle(_rateIdMeta,
          rateId.isAcceptableOrUnknown(data['rate_id']!, _rateIdMeta));
    } else if (isInserting) {
      context.missing(_rateIdMeta);
    }
    if (data.containsKey('payment_id')) {
      context.handle(_paymentIdMeta,
          paymentId.isAcceptableOrUnknown(data['payment_id']!, _paymentIdMeta));
    } else if (isInserting) {
      context.missing(_paymentIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyVisit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyVisit(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      receiptNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}receipt_number'])!,
      clientName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}client_name']),
      clientPhone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}client_phone']),
      rateId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rate_id'])!,
      paymentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}payment_id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  DailyVisits createAlias(String alias) {
    return DailyVisits(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class DailyVisit extends DataClass implements Insertable<DailyVisit> {
  final int id;
  final String receiptNumber;
  final String? clientName;
  final String? clientPhone;
  final int rateId;
  final int paymentId;
  final DateTime createdAt;
  const DailyVisit(
      {required this.id,
      required this.receiptNumber,
      this.clientName,
      this.clientPhone,
      required this.rateId,
      required this.paymentId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['receipt_number'] = Variable<String>(receiptNumber);
    if (!nullToAbsent || clientName != null) {
      map['client_name'] = Variable<String>(clientName);
    }
    if (!nullToAbsent || clientPhone != null) {
      map['client_phone'] = Variable<String>(clientPhone);
    }
    map['rate_id'] = Variable<int>(rateId);
    map['payment_id'] = Variable<int>(paymentId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DailyVisitsCompanion toCompanion(bool nullToAbsent) {
    return DailyVisitsCompanion(
      id: Value(id),
      receiptNumber: Value(receiptNumber),
      clientName: clientName == null && nullToAbsent
          ? const Value.absent()
          : Value(clientName),
      clientPhone: clientPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(clientPhone),
      rateId: Value(rateId),
      paymentId: Value(paymentId),
      createdAt: Value(createdAt),
    );
  }

  factory DailyVisit.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyVisit(
      id: serializer.fromJson<int>(json['id']),
      receiptNumber: serializer.fromJson<String>(json['receipt_number']),
      clientName: serializer.fromJson<String?>(json['client_name']),
      clientPhone: serializer.fromJson<String?>(json['client_phone']),
      rateId: serializer.fromJson<int>(json['rate_id']),
      paymentId: serializer.fromJson<int>(json['payment_id']),
      createdAt: serializer.fromJson<DateTime>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'receipt_number': serializer.toJson<String>(receiptNumber),
      'client_name': serializer.toJson<String?>(clientName),
      'client_phone': serializer.toJson<String?>(clientPhone),
      'rate_id': serializer.toJson<int>(rateId),
      'payment_id': serializer.toJson<int>(paymentId),
      'created_at': serializer.toJson<DateTime>(createdAt),
    };
  }

  DailyVisit copyWith(
          {int? id,
          String? receiptNumber,
          Value<String?> clientName = const Value.absent(),
          Value<String?> clientPhone = const Value.absent(),
          int? rateId,
          int? paymentId,
          DateTime? createdAt}) =>
      DailyVisit(
        id: id ?? this.id,
        receiptNumber: receiptNumber ?? this.receiptNumber,
        clientName: clientName.present ? clientName.value : this.clientName,
        clientPhone: clientPhone.present ? clientPhone.value : this.clientPhone,
        rateId: rateId ?? this.rateId,
        paymentId: paymentId ?? this.paymentId,
        createdAt: createdAt ?? this.createdAt,
      );
  DailyVisit copyWithCompanion(DailyVisitsCompanion data) {
    return DailyVisit(
      id: data.id.present ? data.id.value : this.id,
      receiptNumber: data.receiptNumber.present
          ? data.receiptNumber.value
          : this.receiptNumber,
      clientName:
          data.clientName.present ? data.clientName.value : this.clientName,
      clientPhone:
          data.clientPhone.present ? data.clientPhone.value : this.clientPhone,
      rateId: data.rateId.present ? data.rateId.value : this.rateId,
      paymentId: data.paymentId.present ? data.paymentId.value : this.paymentId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyVisit(')
          ..write('id: $id, ')
          ..write('receiptNumber: $receiptNumber, ')
          ..write('clientName: $clientName, ')
          ..write('clientPhone: $clientPhone, ')
          ..write('rateId: $rateId, ')
          ..write('paymentId: $paymentId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, receiptNumber, clientName, clientPhone, rateId, paymentId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyVisit &&
          other.id == this.id &&
          other.receiptNumber == this.receiptNumber &&
          other.clientName == this.clientName &&
          other.clientPhone == this.clientPhone &&
          other.rateId == this.rateId &&
          other.paymentId == this.paymentId &&
          other.createdAt == this.createdAt);
}

class DailyVisitsCompanion extends UpdateCompanion<DailyVisit> {
  final Value<int> id;
  final Value<String> receiptNumber;
  final Value<String?> clientName;
  final Value<String?> clientPhone;
  final Value<int> rateId;
  final Value<int> paymentId;
  final Value<DateTime> createdAt;
  const DailyVisitsCompanion({
    this.id = const Value.absent(),
    this.receiptNumber = const Value.absent(),
    this.clientName = const Value.absent(),
    this.clientPhone = const Value.absent(),
    this.rateId = const Value.absent(),
    this.paymentId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DailyVisitsCompanion.insert({
    this.id = const Value.absent(),
    required String receiptNumber,
    this.clientName = const Value.absent(),
    this.clientPhone = const Value.absent(),
    required int rateId,
    required int paymentId,
    required DateTime createdAt,
  })  : receiptNumber = Value(receiptNumber),
        rateId = Value(rateId),
        paymentId = Value(paymentId),
        createdAt = Value(createdAt);
  static Insertable<DailyVisit> custom({
    Expression<int>? id,
    Expression<String>? receiptNumber,
    Expression<String>? clientName,
    Expression<String>? clientPhone,
    Expression<int>? rateId,
    Expression<int>? paymentId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (receiptNumber != null) 'receipt_number': receiptNumber,
      if (clientName != null) 'client_name': clientName,
      if (clientPhone != null) 'client_phone': clientPhone,
      if (rateId != null) 'rate_id': rateId,
      if (paymentId != null) 'payment_id': paymentId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DailyVisitsCompanion copyWith(
      {Value<int>? id,
      Value<String>? receiptNumber,
      Value<String?>? clientName,
      Value<String?>? clientPhone,
      Value<int>? rateId,
      Value<int>? paymentId,
      Value<DateTime>? createdAt}) {
    return DailyVisitsCompanion(
      id: id ?? this.id,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      clientName: clientName ?? this.clientName,
      clientPhone: clientPhone ?? this.clientPhone,
      rateId: rateId ?? this.rateId,
      paymentId: paymentId ?? this.paymentId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (receiptNumber.present) {
      map['receipt_number'] = Variable<String>(receiptNumber.value);
    }
    if (clientName.present) {
      map['client_name'] = Variable<String>(clientName.value);
    }
    if (clientPhone.present) {
      map['client_phone'] = Variable<String>(clientPhone.value);
    }
    if (rateId.present) {
      map['rate_id'] = Variable<int>(rateId.value);
    }
    if (paymentId.present) {
      map['payment_id'] = Variable<int>(paymentId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyVisitsCompanion(')
          ..write('id: $id, ')
          ..write('receiptNumber: $receiptNumber, ')
          ..write('clientName: $clientName, ')
          ..write('clientPhone: $clientPhone, ')
          ..write('rateId: $rateId, ')
          ..write('paymentId: $paymentId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class AttendanceLogs extends Table
    with TableInfo<AttendanceLogs, AttendanceLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  AttendanceLogs(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _memberIdMeta =
      const VerificationMeta('memberId');
  late final GeneratedColumn<int> memberId = GeneratedColumn<int>(
      'member_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES members(id)');
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  late final GeneratedColumn<int> cardId = GeneratedColumn<int>(
      'card_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES membership_cards(id)');
  static const VerificationMeta _dailyVisitIdMeta =
      const VerificationMeta('dailyVisitId');
  late final GeneratedColumn<int> dailyVisitId = GeneratedColumn<int>(
      'daily_visit_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES daily_visits(id)');
  static const VerificationMeta _resultMeta = const VerificationMeta('result');
  late final GeneratedColumn<String> result = GeneratedColumn<String>(
      'result', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints:
          'NOT NULL CHECK (result IN (\'granted\', \'expired\', \'unknown_card\', \'revoked_card\', \'inactive_member\', \'error\'))');
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _scannedAtMeta =
      const VerificationMeta('scannedAt');
  late final GeneratedColumn<DateTime> scannedAt = GeneratedColumn<DateTime>(
      'scanned_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns =>
      [id, memberId, cardId, dailyVisitId, result, deviceId, scannedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendance_logs';
  @override
  VerificationContext validateIntegrity(Insertable<AttendanceLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('member_id')) {
      context.handle(_memberIdMeta,
          memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta));
    }
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta,
          cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    }
    if (data.containsKey('daily_visit_id')) {
      context.handle(
          _dailyVisitIdMeta,
          dailyVisitId.isAcceptableOrUnknown(
              data['daily_visit_id']!, _dailyVisitIdMeta));
    }
    if (data.containsKey('result')) {
      context.handle(_resultMeta,
          result.isAcceptableOrUnknown(data['result']!, _resultMeta));
    } else if (isInserting) {
      context.missing(_resultMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('scanned_at')) {
      context.handle(_scannedAtMeta,
          scannedAt.isAcceptableOrUnknown(data['scanned_at']!, _scannedAtMeta));
    } else if (isInserting) {
      context.missing(_scannedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttendanceLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttendanceLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      memberId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}member_id']),
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}card_id']),
      dailyVisitId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}daily_visit_id']),
      result: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}result'])!,
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id'])!,
      scannedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}scanned_at'])!,
    );
  }

  @override
  AttendanceLogs createAlias(String alias) {
    return AttendanceLogs(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class AttendanceLog extends DataClass implements Insertable<AttendanceLog> {
  final int id;
  final int? memberId;
  final int? cardId;
  final int? dailyVisitId;
  final String result;
  final String deviceId;
  final DateTime scannedAt;
  const AttendanceLog(
      {required this.id,
      this.memberId,
      this.cardId,
      this.dailyVisitId,
      required this.result,
      required this.deviceId,
      required this.scannedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || memberId != null) {
      map['member_id'] = Variable<int>(memberId);
    }
    if (!nullToAbsent || cardId != null) {
      map['card_id'] = Variable<int>(cardId);
    }
    if (!nullToAbsent || dailyVisitId != null) {
      map['daily_visit_id'] = Variable<int>(dailyVisitId);
    }
    map['result'] = Variable<String>(result);
    map['device_id'] = Variable<String>(deviceId);
    map['scanned_at'] = Variable<DateTime>(scannedAt);
    return map;
  }

  AttendanceLogsCompanion toCompanion(bool nullToAbsent) {
    return AttendanceLogsCompanion(
      id: Value(id),
      memberId: memberId == null && nullToAbsent
          ? const Value.absent()
          : Value(memberId),
      cardId:
          cardId == null && nullToAbsent ? const Value.absent() : Value(cardId),
      dailyVisitId: dailyVisitId == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyVisitId),
      result: Value(result),
      deviceId: Value(deviceId),
      scannedAt: Value(scannedAt),
    );
  }

  factory AttendanceLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttendanceLog(
      id: serializer.fromJson<int>(json['id']),
      memberId: serializer.fromJson<int?>(json['member_id']),
      cardId: serializer.fromJson<int?>(json['card_id']),
      dailyVisitId: serializer.fromJson<int?>(json['daily_visit_id']),
      result: serializer.fromJson<String>(json['result']),
      deviceId: serializer.fromJson<String>(json['device_id']),
      scannedAt: serializer.fromJson<DateTime>(json['scanned_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'member_id': serializer.toJson<int?>(memberId),
      'card_id': serializer.toJson<int?>(cardId),
      'daily_visit_id': serializer.toJson<int?>(dailyVisitId),
      'result': serializer.toJson<String>(result),
      'device_id': serializer.toJson<String>(deviceId),
      'scanned_at': serializer.toJson<DateTime>(scannedAt),
    };
  }

  AttendanceLog copyWith(
          {int? id,
          Value<int?> memberId = const Value.absent(),
          Value<int?> cardId = const Value.absent(),
          Value<int?> dailyVisitId = const Value.absent(),
          String? result,
          String? deviceId,
          DateTime? scannedAt}) =>
      AttendanceLog(
        id: id ?? this.id,
        memberId: memberId.present ? memberId.value : this.memberId,
        cardId: cardId.present ? cardId.value : this.cardId,
        dailyVisitId:
            dailyVisitId.present ? dailyVisitId.value : this.dailyVisitId,
        result: result ?? this.result,
        deviceId: deviceId ?? this.deviceId,
        scannedAt: scannedAt ?? this.scannedAt,
      );
  AttendanceLog copyWithCompanion(AttendanceLogsCompanion data) {
    return AttendanceLog(
      id: data.id.present ? data.id.value : this.id,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      dailyVisitId: data.dailyVisitId.present
          ? data.dailyVisitId.value
          : this.dailyVisitId,
      result: data.result.present ? data.result.value : this.result,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      scannedAt: data.scannedAt.present ? data.scannedAt.value : this.scannedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceLog(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('cardId: $cardId, ')
          ..write('dailyVisitId: $dailyVisitId, ')
          ..write('result: $result, ')
          ..write('deviceId: $deviceId, ')
          ..write('scannedAt: $scannedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, memberId, cardId, dailyVisitId, result, deviceId, scannedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttendanceLog &&
          other.id == this.id &&
          other.memberId == this.memberId &&
          other.cardId == this.cardId &&
          other.dailyVisitId == this.dailyVisitId &&
          other.result == this.result &&
          other.deviceId == this.deviceId &&
          other.scannedAt == this.scannedAt);
}

class AttendanceLogsCompanion extends UpdateCompanion<AttendanceLog> {
  final Value<int> id;
  final Value<int?> memberId;
  final Value<int?> cardId;
  final Value<int?> dailyVisitId;
  final Value<String> result;
  final Value<String> deviceId;
  final Value<DateTime> scannedAt;
  const AttendanceLogsCompanion({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.cardId = const Value.absent(),
    this.dailyVisitId = const Value.absent(),
    this.result = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.scannedAt = const Value.absent(),
  });
  AttendanceLogsCompanion.insert({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.cardId = const Value.absent(),
    this.dailyVisitId = const Value.absent(),
    required String result,
    required String deviceId,
    required DateTime scannedAt,
  })  : result = Value(result),
        deviceId = Value(deviceId),
        scannedAt = Value(scannedAt);
  static Insertable<AttendanceLog> custom({
    Expression<int>? id,
    Expression<int>? memberId,
    Expression<int>? cardId,
    Expression<int>? dailyVisitId,
    Expression<String>? result,
    Expression<String>? deviceId,
    Expression<DateTime>? scannedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberId != null) 'member_id': memberId,
      if (cardId != null) 'card_id': cardId,
      if (dailyVisitId != null) 'daily_visit_id': dailyVisitId,
      if (result != null) 'result': result,
      if (deviceId != null) 'device_id': deviceId,
      if (scannedAt != null) 'scanned_at': scannedAt,
    });
  }

  AttendanceLogsCompanion copyWith(
      {Value<int>? id,
      Value<int?>? memberId,
      Value<int?>? cardId,
      Value<int?>? dailyVisitId,
      Value<String>? result,
      Value<String>? deviceId,
      Value<DateTime>? scannedAt}) {
    return AttendanceLogsCompanion(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      cardId: cardId ?? this.cardId,
      dailyVisitId: dailyVisitId ?? this.dailyVisitId,
      result: result ?? this.result,
      deviceId: deviceId ?? this.deviceId,
      scannedAt: scannedAt ?? this.scannedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<int>(memberId.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<int>(cardId.value);
    }
    if (dailyVisitId.present) {
      map['daily_visit_id'] = Variable<int>(dailyVisitId.value);
    }
    if (result.present) {
      map['result'] = Variable<String>(result.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (scannedAt.present) {
      map['scanned_at'] = Variable<DateTime>(scannedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceLogsCompanion(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('cardId: $cardId, ')
          ..write('dailyVisitId: $dailyVisitId, ')
          ..write('result: $result, ')
          ..write('deviceId: $deviceId, ')
          ..write('scannedAt: $scannedAt')
          ..write(')'))
        .toString();
  }
}

class Expenses extends Table with TableInfo<Expenses, Expense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Expenses(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
      'label', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
      'amount', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL CHECK (amount > 0)');
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints:
          'NOT NULL CHECK (category IN (\'electricity\', \'water\', \'maintenance\', \'equipment\', \'cleaning\', \'other\'))');
  static const VerificationMeta _methodIdMeta =
      const VerificationMeta('methodId');
  late final GeneratedColumn<int> methodId = GeneratedColumn<int>(
      'method_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES payment_methods(id)');
  static const VerificationMeta _spentOnMeta =
      const VerificationMeta('spentOn');
  late final GeneratedColumn<String> spentOn = GeneratedColumn<String>(
      'spent_on', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _attachmentPathMeta =
      const VerificationMeta('attachmentPath');
  late final GeneratedColumn<String> attachmentPath = GeneratedColumn<String>(
      'attachment_path', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _cancelledAtMeta =
      const VerificationMeta('cancelledAt');
  late final GeneratedColumn<DateTime> cancelledAt = GeneratedColumn<DateTime>(
      'cancelled_at', aliasedName, true,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _cancelReasonMeta =
      const VerificationMeta('cancelReason');
  late final GeneratedColumn<String> cancelReason = GeneratedColumn<String>(
      'cancel_reason', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        label,
        amount,
        category,
        methodId,
        spentOn,
        note,
        attachmentPath,
        cancelledAt,
        cancelReason
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(Insertable<Expense> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('label')) {
      context.handle(
          _labelMeta, label.isAcceptableOrUnknown(data['label']!, _labelMeta));
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('method_id')) {
      context.handle(_methodIdMeta,
          methodId.isAcceptableOrUnknown(data['method_id']!, _methodIdMeta));
    } else if (isInserting) {
      context.missing(_methodIdMeta);
    }
    if (data.containsKey('spent_on')) {
      context.handle(_spentOnMeta,
          spentOn.isAcceptableOrUnknown(data['spent_on']!, _spentOnMeta));
    } else if (isInserting) {
      context.missing(_spentOnMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('attachment_path')) {
      context.handle(
          _attachmentPathMeta,
          attachmentPath.isAcceptableOrUnknown(
              data['attachment_path']!, _attachmentPathMeta));
    }
    if (data.containsKey('cancelled_at')) {
      context.handle(
          _cancelledAtMeta,
          cancelledAt.isAcceptableOrUnknown(
              data['cancelled_at']!, _cancelledAtMeta));
    }
    if (data.containsKey('cancel_reason')) {
      context.handle(
          _cancelReasonMeta,
          cancelReason.isAcceptableOrUnknown(
              data['cancel_reason']!, _cancelReasonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Expense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Expense(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      label: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}label'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      methodId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}method_id'])!,
      spentOn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}spent_on'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      attachmentPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}attachment_path']),
      cancelledAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cancelled_at']),
      cancelReason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cancel_reason']),
    );
  }

  @override
  Expenses createAlias(String alias) {
    return Expenses(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
        'CHECK(cancelled_at IS NULL OR length(trim(coalesce(cancel_reason, \'\'))) > 0)'
      ];
  @override
  bool get dontWriteConstraints => true;
}

class Expense extends DataClass implements Insertable<Expense> {
  final int id;
  final String label;
  final int amount;
  final String category;
  final int methodId;
  final String spentOn;
  final String? note;
  final String? attachmentPath;
  final DateTime? cancelledAt;
  final String? cancelReason;
  const Expense(
      {required this.id,
      required this.label,
      required this.amount,
      required this.category,
      required this.methodId,
      required this.spentOn,
      this.note,
      this.attachmentPath,
      this.cancelledAt,
      this.cancelReason});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['label'] = Variable<String>(label);
    map['amount'] = Variable<int>(amount);
    map['category'] = Variable<String>(category);
    map['method_id'] = Variable<int>(methodId);
    map['spent_on'] = Variable<String>(spentOn);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || attachmentPath != null) {
      map['attachment_path'] = Variable<String>(attachmentPath);
    }
    if (!nullToAbsent || cancelledAt != null) {
      map['cancelled_at'] = Variable<DateTime>(cancelledAt);
    }
    if (!nullToAbsent || cancelReason != null) {
      map['cancel_reason'] = Variable<String>(cancelReason);
    }
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      id: Value(id),
      label: Value(label),
      amount: Value(amount),
      category: Value(category),
      methodId: Value(methodId),
      spentOn: Value(spentOn),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      attachmentPath: attachmentPath == null && nullToAbsent
          ? const Value.absent()
          : Value(attachmentPath),
      cancelledAt: cancelledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(cancelledAt),
      cancelReason: cancelReason == null && nullToAbsent
          ? const Value.absent()
          : Value(cancelReason),
    );
  }

  factory Expense.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Expense(
      id: serializer.fromJson<int>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      amount: serializer.fromJson<int>(json['amount']),
      category: serializer.fromJson<String>(json['category']),
      methodId: serializer.fromJson<int>(json['method_id']),
      spentOn: serializer.fromJson<String>(json['spent_on']),
      note: serializer.fromJson<String?>(json['note']),
      attachmentPath: serializer.fromJson<String?>(json['attachment_path']),
      cancelledAt: serializer.fromJson<DateTime?>(json['cancelled_at']),
      cancelReason: serializer.fromJson<String?>(json['cancel_reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'label': serializer.toJson<String>(label),
      'amount': serializer.toJson<int>(amount),
      'category': serializer.toJson<String>(category),
      'method_id': serializer.toJson<int>(methodId),
      'spent_on': serializer.toJson<String>(spentOn),
      'note': serializer.toJson<String?>(note),
      'attachment_path': serializer.toJson<String?>(attachmentPath),
      'cancelled_at': serializer.toJson<DateTime?>(cancelledAt),
      'cancel_reason': serializer.toJson<String?>(cancelReason),
    };
  }

  Expense copyWith(
          {int? id,
          String? label,
          int? amount,
          String? category,
          int? methodId,
          String? spentOn,
          Value<String?> note = const Value.absent(),
          Value<String?> attachmentPath = const Value.absent(),
          Value<DateTime?> cancelledAt = const Value.absent(),
          Value<String?> cancelReason = const Value.absent()}) =>
      Expense(
        id: id ?? this.id,
        label: label ?? this.label,
        amount: amount ?? this.amount,
        category: category ?? this.category,
        methodId: methodId ?? this.methodId,
        spentOn: spentOn ?? this.spentOn,
        note: note.present ? note.value : this.note,
        attachmentPath:
            attachmentPath.present ? attachmentPath.value : this.attachmentPath,
        cancelledAt: cancelledAt.present ? cancelledAt.value : this.cancelledAt,
        cancelReason:
            cancelReason.present ? cancelReason.value : this.cancelReason,
      );
  Expense copyWithCompanion(ExpensesCompanion data) {
    return Expense(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      amount: data.amount.present ? data.amount.value : this.amount,
      category: data.category.present ? data.category.value : this.category,
      methodId: data.methodId.present ? data.methodId.value : this.methodId,
      spentOn: data.spentOn.present ? data.spentOn.value : this.spentOn,
      note: data.note.present ? data.note.value : this.note,
      attachmentPath: data.attachmentPath.present
          ? data.attachmentPath.value
          : this.attachmentPath,
      cancelledAt:
          data.cancelledAt.present ? data.cancelledAt.value : this.cancelledAt,
      cancelReason: data.cancelReason.present
          ? data.cancelReason.value
          : this.cancelReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Expense(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('amount: $amount, ')
          ..write('category: $category, ')
          ..write('methodId: $methodId, ')
          ..write('spentOn: $spentOn, ')
          ..write('note: $note, ')
          ..write('attachmentPath: $attachmentPath, ')
          ..write('cancelledAt: $cancelledAt, ')
          ..write('cancelReason: $cancelReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, label, amount, category, methodId,
      spentOn, note, attachmentPath, cancelledAt, cancelReason);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Expense &&
          other.id == this.id &&
          other.label == this.label &&
          other.amount == this.amount &&
          other.category == this.category &&
          other.methodId == this.methodId &&
          other.spentOn == this.spentOn &&
          other.note == this.note &&
          other.attachmentPath == this.attachmentPath &&
          other.cancelledAt == this.cancelledAt &&
          other.cancelReason == this.cancelReason);
}

class ExpensesCompanion extends UpdateCompanion<Expense> {
  final Value<int> id;
  final Value<String> label;
  final Value<int> amount;
  final Value<String> category;
  final Value<int> methodId;
  final Value<String> spentOn;
  final Value<String?> note;
  final Value<String?> attachmentPath;
  final Value<DateTime?> cancelledAt;
  final Value<String?> cancelReason;
  const ExpensesCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.amount = const Value.absent(),
    this.category = const Value.absent(),
    this.methodId = const Value.absent(),
    this.spentOn = const Value.absent(),
    this.note = const Value.absent(),
    this.attachmentPath = const Value.absent(),
    this.cancelledAt = const Value.absent(),
    this.cancelReason = const Value.absent(),
  });
  ExpensesCompanion.insert({
    this.id = const Value.absent(),
    required String label,
    required int amount,
    required String category,
    required int methodId,
    required String spentOn,
    this.note = const Value.absent(),
    this.attachmentPath = const Value.absent(),
    this.cancelledAt = const Value.absent(),
    this.cancelReason = const Value.absent(),
  })  : label = Value(label),
        amount = Value(amount),
        category = Value(category),
        methodId = Value(methodId),
        spentOn = Value(spentOn);
  static Insertable<Expense> custom({
    Expression<int>? id,
    Expression<String>? label,
    Expression<int>? amount,
    Expression<String>? category,
    Expression<int>? methodId,
    Expression<String>? spentOn,
    Expression<String>? note,
    Expression<String>? attachmentPath,
    Expression<DateTime>? cancelledAt,
    Expression<String>? cancelReason,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (amount != null) 'amount': amount,
      if (category != null) 'category': category,
      if (methodId != null) 'method_id': methodId,
      if (spentOn != null) 'spent_on': spentOn,
      if (note != null) 'note': note,
      if (attachmentPath != null) 'attachment_path': attachmentPath,
      if (cancelledAt != null) 'cancelled_at': cancelledAt,
      if (cancelReason != null) 'cancel_reason': cancelReason,
    });
  }

  ExpensesCompanion copyWith(
      {Value<int>? id,
      Value<String>? label,
      Value<int>? amount,
      Value<String>? category,
      Value<int>? methodId,
      Value<String>? spentOn,
      Value<String?>? note,
      Value<String?>? attachmentPath,
      Value<DateTime?>? cancelledAt,
      Value<String?>? cancelReason}) {
    return ExpensesCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      methodId: methodId ?? this.methodId,
      spentOn: spentOn ?? this.spentOn,
      note: note ?? this.note,
      attachmentPath: attachmentPath ?? this.attachmentPath,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      cancelReason: cancelReason ?? this.cancelReason,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (methodId.present) {
      map['method_id'] = Variable<int>(methodId.value);
    }
    if (spentOn.present) {
      map['spent_on'] = Variable<String>(spentOn.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (attachmentPath.present) {
      map['attachment_path'] = Variable<String>(attachmentPath.value);
    }
    if (cancelledAt.present) {
      map['cancelled_at'] = Variable<DateTime>(cancelledAt.value);
    }
    if (cancelReason.present) {
      map['cancel_reason'] = Variable<String>(cancelReason.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpensesCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('amount: $amount, ')
          ..write('category: $category, ')
          ..write('methodId: $methodId, ')
          ..write('spentOn: $spentOn, ')
          ..write('note: $note, ')
          ..write('attachmentPath: $attachmentPath, ')
          ..write('cancelledAt: $cancelledAt, ')
          ..write('cancelReason: $cancelReason')
          ..write(')'))
        .toString();
  }
}

class CashSessions extends Table with TableInfo<CashSessions, CashSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  CashSessions(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _openedAtMeta =
      const VerificationMeta('openedAt');
  late final GeneratedColumn<DateTime> openedAt = GeneratedColumn<DateTime>(
      'opened_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _openedByMeta =
      const VerificationMeta('openedBy');
  late final GeneratedColumn<int> openedBy = GeneratedColumn<int>(
      'opened_by', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES users(id)');
  static const VerificationMeta _openingFloatMeta =
      const VerificationMeta('openingFloat');
  late final GeneratedColumn<int> openingFloat = GeneratedColumn<int>(
      'opening_float', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 0 CHECK (opening_float >= 0)',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _isOpenMeta = const VerificationMeta('isOpen');
  late final GeneratedColumn<bool> isOpen = GeneratedColumn<bool>(
      'is_open', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  static const VerificationMeta _closedAtMeta =
      const VerificationMeta('closedAt');
  late final GeneratedColumn<DateTime> closedAt = GeneratedColumn<DateTime>(
      'closed_at', aliasedName, true,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _closedByMeta =
      const VerificationMeta('closedBy');
  late final GeneratedColumn<int> closedBy = GeneratedColumn<int>(
      'closed_by', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES users(id)');
  static const VerificationMeta _theoreticalCashMeta =
      const VerificationMeta('theoreticalCash');
  late final GeneratedColumn<int> theoreticalCash = GeneratedColumn<int>(
      'theoretical_cash', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _countedCashMeta =
      const VerificationMeta('countedCash');
  late final GeneratedColumn<int> countedCash = GeneratedColumn<int>(
      'counted_cash', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'CHECK (counted_cash >= 0)');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        openedAt,
        openedBy,
        openingFloat,
        isOpen,
        closedAt,
        closedBy,
        theoreticalCash,
        countedCash
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cash_sessions';
  @override
  VerificationContext validateIntegrity(Insertable<CashSession> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('opened_at')) {
      context.handle(_openedAtMeta,
          openedAt.isAcceptableOrUnknown(data['opened_at']!, _openedAtMeta));
    } else if (isInserting) {
      context.missing(_openedAtMeta);
    }
    if (data.containsKey('opened_by')) {
      context.handle(_openedByMeta,
          openedBy.isAcceptableOrUnknown(data['opened_by']!, _openedByMeta));
    } else if (isInserting) {
      context.missing(_openedByMeta);
    }
    if (data.containsKey('opening_float')) {
      context.handle(
          _openingFloatMeta,
          openingFloat.isAcceptableOrUnknown(
              data['opening_float']!, _openingFloatMeta));
    }
    if (data.containsKey('is_open')) {
      context.handle(_isOpenMeta,
          isOpen.isAcceptableOrUnknown(data['is_open']!, _isOpenMeta));
    }
    if (data.containsKey('closed_at')) {
      context.handle(_closedAtMeta,
          closedAt.isAcceptableOrUnknown(data['closed_at']!, _closedAtMeta));
    }
    if (data.containsKey('closed_by')) {
      context.handle(_closedByMeta,
          closedBy.isAcceptableOrUnknown(data['closed_by']!, _closedByMeta));
    }
    if (data.containsKey('theoretical_cash')) {
      context.handle(
          _theoreticalCashMeta,
          theoreticalCash.isAcceptableOrUnknown(
              data['theoretical_cash']!, _theoreticalCashMeta));
    }
    if (data.containsKey('counted_cash')) {
      context.handle(
          _countedCashMeta,
          countedCash.isAcceptableOrUnknown(
              data['counted_cash']!, _countedCashMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CashSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CashSession(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      openedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}opened_at'])!,
      openedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}opened_by'])!,
      openingFloat: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}opening_float'])!,
      isOpen: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_open'])!,
      closedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}closed_at']),
      closedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}closed_by']),
      theoreticalCash: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}theoretical_cash']),
      countedCash: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}counted_cash']),
    );
  }

  @override
  CashSessions createAlias(String alias) {
    return CashSessions(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class CashSession extends DataClass implements Insertable<CashSession> {
  final int id;
  final DateTime openedAt;
  final int openedBy;
  final int openingFloat;
  final bool isOpen;
  final DateTime? closedAt;
  final int? closedBy;
  final int? theoreticalCash;
  final int? countedCash;
  const CashSession(
      {required this.id,
      required this.openedAt,
      required this.openedBy,
      required this.openingFloat,
      required this.isOpen,
      this.closedAt,
      this.closedBy,
      this.theoreticalCash,
      this.countedCash});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['opened_at'] = Variable<DateTime>(openedAt);
    map['opened_by'] = Variable<int>(openedBy);
    map['opening_float'] = Variable<int>(openingFloat);
    map['is_open'] = Variable<bool>(isOpen);
    if (!nullToAbsent || closedAt != null) {
      map['closed_at'] = Variable<DateTime>(closedAt);
    }
    if (!nullToAbsent || closedBy != null) {
      map['closed_by'] = Variable<int>(closedBy);
    }
    if (!nullToAbsent || theoreticalCash != null) {
      map['theoretical_cash'] = Variable<int>(theoreticalCash);
    }
    if (!nullToAbsent || countedCash != null) {
      map['counted_cash'] = Variable<int>(countedCash);
    }
    return map;
  }

  CashSessionsCompanion toCompanion(bool nullToAbsent) {
    return CashSessionsCompanion(
      id: Value(id),
      openedAt: Value(openedAt),
      openedBy: Value(openedBy),
      openingFloat: Value(openingFloat),
      isOpen: Value(isOpen),
      closedAt: closedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(closedAt),
      closedBy: closedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(closedBy),
      theoreticalCash: theoreticalCash == null && nullToAbsent
          ? const Value.absent()
          : Value(theoreticalCash),
      countedCash: countedCash == null && nullToAbsent
          ? const Value.absent()
          : Value(countedCash),
    );
  }

  factory CashSession.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CashSession(
      id: serializer.fromJson<int>(json['id']),
      openedAt: serializer.fromJson<DateTime>(json['opened_at']),
      openedBy: serializer.fromJson<int>(json['opened_by']),
      openingFloat: serializer.fromJson<int>(json['opening_float']),
      isOpen: serializer.fromJson<bool>(json['is_open']),
      closedAt: serializer.fromJson<DateTime?>(json['closed_at']),
      closedBy: serializer.fromJson<int?>(json['closed_by']),
      theoreticalCash: serializer.fromJson<int?>(json['theoretical_cash']),
      countedCash: serializer.fromJson<int?>(json['counted_cash']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'opened_at': serializer.toJson<DateTime>(openedAt),
      'opened_by': serializer.toJson<int>(openedBy),
      'opening_float': serializer.toJson<int>(openingFloat),
      'is_open': serializer.toJson<bool>(isOpen),
      'closed_at': serializer.toJson<DateTime?>(closedAt),
      'closed_by': serializer.toJson<int?>(closedBy),
      'theoretical_cash': serializer.toJson<int?>(theoreticalCash),
      'counted_cash': serializer.toJson<int?>(countedCash),
    };
  }

  CashSession copyWith(
          {int? id,
          DateTime? openedAt,
          int? openedBy,
          int? openingFloat,
          bool? isOpen,
          Value<DateTime?> closedAt = const Value.absent(),
          Value<int?> closedBy = const Value.absent(),
          Value<int?> theoreticalCash = const Value.absent(),
          Value<int?> countedCash = const Value.absent()}) =>
      CashSession(
        id: id ?? this.id,
        openedAt: openedAt ?? this.openedAt,
        openedBy: openedBy ?? this.openedBy,
        openingFloat: openingFloat ?? this.openingFloat,
        isOpen: isOpen ?? this.isOpen,
        closedAt: closedAt.present ? closedAt.value : this.closedAt,
        closedBy: closedBy.present ? closedBy.value : this.closedBy,
        theoreticalCash: theoreticalCash.present
            ? theoreticalCash.value
            : this.theoreticalCash,
        countedCash: countedCash.present ? countedCash.value : this.countedCash,
      );
  CashSession copyWithCompanion(CashSessionsCompanion data) {
    return CashSession(
      id: data.id.present ? data.id.value : this.id,
      openedAt: data.openedAt.present ? data.openedAt.value : this.openedAt,
      openedBy: data.openedBy.present ? data.openedBy.value : this.openedBy,
      openingFloat: data.openingFloat.present
          ? data.openingFloat.value
          : this.openingFloat,
      isOpen: data.isOpen.present ? data.isOpen.value : this.isOpen,
      closedAt: data.closedAt.present ? data.closedAt.value : this.closedAt,
      closedBy: data.closedBy.present ? data.closedBy.value : this.closedBy,
      theoreticalCash: data.theoreticalCash.present
          ? data.theoreticalCash.value
          : this.theoreticalCash,
      countedCash:
          data.countedCash.present ? data.countedCash.value : this.countedCash,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CashSession(')
          ..write('id: $id, ')
          ..write('openedAt: $openedAt, ')
          ..write('openedBy: $openedBy, ')
          ..write('openingFloat: $openingFloat, ')
          ..write('isOpen: $isOpen, ')
          ..write('closedAt: $closedAt, ')
          ..write('closedBy: $closedBy, ')
          ..write('theoreticalCash: $theoreticalCash, ')
          ..write('countedCash: $countedCash')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, openedAt, openedBy, openingFloat, isOpen,
      closedAt, closedBy, theoreticalCash, countedCash);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CashSession &&
          other.id == this.id &&
          other.openedAt == this.openedAt &&
          other.openedBy == this.openedBy &&
          other.openingFloat == this.openingFloat &&
          other.isOpen == this.isOpen &&
          other.closedAt == this.closedAt &&
          other.closedBy == this.closedBy &&
          other.theoreticalCash == this.theoreticalCash &&
          other.countedCash == this.countedCash);
}

class CashSessionsCompanion extends UpdateCompanion<CashSession> {
  final Value<int> id;
  final Value<DateTime> openedAt;
  final Value<int> openedBy;
  final Value<int> openingFloat;
  final Value<bool> isOpen;
  final Value<DateTime?> closedAt;
  final Value<int?> closedBy;
  final Value<int?> theoreticalCash;
  final Value<int?> countedCash;
  const CashSessionsCompanion({
    this.id = const Value.absent(),
    this.openedAt = const Value.absent(),
    this.openedBy = const Value.absent(),
    this.openingFloat = const Value.absent(),
    this.isOpen = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.closedBy = const Value.absent(),
    this.theoreticalCash = const Value.absent(),
    this.countedCash = const Value.absent(),
  });
  CashSessionsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime openedAt,
    required int openedBy,
    this.openingFloat = const Value.absent(),
    this.isOpen = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.closedBy = const Value.absent(),
    this.theoreticalCash = const Value.absent(),
    this.countedCash = const Value.absent(),
  })  : openedAt = Value(openedAt),
        openedBy = Value(openedBy);
  static Insertable<CashSession> custom({
    Expression<int>? id,
    Expression<DateTime>? openedAt,
    Expression<int>? openedBy,
    Expression<int>? openingFloat,
    Expression<bool>? isOpen,
    Expression<DateTime>? closedAt,
    Expression<int>? closedBy,
    Expression<int>? theoreticalCash,
    Expression<int>? countedCash,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (openedAt != null) 'opened_at': openedAt,
      if (openedBy != null) 'opened_by': openedBy,
      if (openingFloat != null) 'opening_float': openingFloat,
      if (isOpen != null) 'is_open': isOpen,
      if (closedAt != null) 'closed_at': closedAt,
      if (closedBy != null) 'closed_by': closedBy,
      if (theoreticalCash != null) 'theoretical_cash': theoreticalCash,
      if (countedCash != null) 'counted_cash': countedCash,
    });
  }

  CashSessionsCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? openedAt,
      Value<int>? openedBy,
      Value<int>? openingFloat,
      Value<bool>? isOpen,
      Value<DateTime?>? closedAt,
      Value<int?>? closedBy,
      Value<int?>? theoreticalCash,
      Value<int?>? countedCash}) {
    return CashSessionsCompanion(
      id: id ?? this.id,
      openedAt: openedAt ?? this.openedAt,
      openedBy: openedBy ?? this.openedBy,
      openingFloat: openingFloat ?? this.openingFloat,
      isOpen: isOpen ?? this.isOpen,
      closedAt: closedAt ?? this.closedAt,
      closedBy: closedBy ?? this.closedBy,
      theoreticalCash: theoreticalCash ?? this.theoreticalCash,
      countedCash: countedCash ?? this.countedCash,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (openedAt.present) {
      map['opened_at'] = Variable<DateTime>(openedAt.value);
    }
    if (openedBy.present) {
      map['opened_by'] = Variable<int>(openedBy.value);
    }
    if (openingFloat.present) {
      map['opening_float'] = Variable<int>(openingFloat.value);
    }
    if (isOpen.present) {
      map['is_open'] = Variable<bool>(isOpen.value);
    }
    if (closedAt.present) {
      map['closed_at'] = Variable<DateTime>(closedAt.value);
    }
    if (closedBy.present) {
      map['closed_by'] = Variable<int>(closedBy.value);
    }
    if (theoreticalCash.present) {
      map['theoretical_cash'] = Variable<int>(theoreticalCash.value);
    }
    if (countedCash.present) {
      map['counted_cash'] = Variable<int>(countedCash.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CashSessionsCompanion(')
          ..write('id: $id, ')
          ..write('openedAt: $openedAt, ')
          ..write('openedBy: $openedBy, ')
          ..write('openingFloat: $openingFloat, ')
          ..write('isOpen: $isOpen, ')
          ..write('closedAt: $closedAt, ')
          ..write('closedBy: $closedBy, ')
          ..write('theoreticalCash: $theoreticalCash, ')
          ..write('countedCash: $countedCash')
          ..write(')'))
        .toString();
  }
}

class CashTransactions extends Table
    with TableInfo<CashTransactions, CashTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  CashTransactions(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _sessionIdMeta =
      const VerificationMeta('sessionId');
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
      'session_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES cash_sessions(id)');
  static const VerificationMeta _paymentIdMeta =
      const VerificationMeta('paymentId');
  late final GeneratedColumn<int> paymentId = GeneratedColumn<int>(
      'payment_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'UNIQUE REFERENCES payments(id)');
  static const VerificationMeta _expenseIdMeta =
      const VerificationMeta('expenseId');
  late final GeneratedColumn<int> expenseId = GeneratedColumn<int>(
      'expense_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'UNIQUE REFERENCES expenses(id)');
  @override
  List<GeneratedColumn> get $columns => [id, sessionId, paymentId, expenseId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cash_transactions';
  @override
  VerificationContext validateIntegrity(Insertable<CashTransaction> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(_sessionIdMeta,
          sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta));
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('payment_id')) {
      context.handle(_paymentIdMeta,
          paymentId.isAcceptableOrUnknown(data['payment_id']!, _paymentIdMeta));
    }
    if (data.containsKey('expense_id')) {
      context.handle(_expenseIdMeta,
          expenseId.isAcceptableOrUnknown(data['expense_id']!, _expenseIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CashTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CashTransaction(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sessionId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}session_id'])!,
      paymentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}payment_id']),
      expenseId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}expense_id']),
    );
  }

  @override
  CashTransactions createAlias(String alias) {
    return CashTransactions(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints =>
      const ['CHECK((payment_id IS NULL)<>(expense_id IS NULL))'];
  @override
  bool get dontWriteConstraints => true;
}

class CashTransaction extends DataClass implements Insertable<CashTransaction> {
  final int id;
  final int sessionId;
  final int? paymentId;
  final int? expenseId;
  const CashTransaction(
      {required this.id,
      required this.sessionId,
      this.paymentId,
      this.expenseId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<int>(sessionId);
    if (!nullToAbsent || paymentId != null) {
      map['payment_id'] = Variable<int>(paymentId);
    }
    if (!nullToAbsent || expenseId != null) {
      map['expense_id'] = Variable<int>(expenseId);
    }
    return map;
  }

  CashTransactionsCompanion toCompanion(bool nullToAbsent) {
    return CashTransactionsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      paymentId: paymentId == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentId),
      expenseId: expenseId == null && nullToAbsent
          ? const Value.absent()
          : Value(expenseId),
    );
  }

  factory CashTransaction.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CashTransaction(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<int>(json['session_id']),
      paymentId: serializer.fromJson<int?>(json['payment_id']),
      expenseId: serializer.fromJson<int?>(json['expense_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'session_id': serializer.toJson<int>(sessionId),
      'payment_id': serializer.toJson<int?>(paymentId),
      'expense_id': serializer.toJson<int?>(expenseId),
    };
  }

  CashTransaction copyWith(
          {int? id,
          int? sessionId,
          Value<int?> paymentId = const Value.absent(),
          Value<int?> expenseId = const Value.absent()}) =>
      CashTransaction(
        id: id ?? this.id,
        sessionId: sessionId ?? this.sessionId,
        paymentId: paymentId.present ? paymentId.value : this.paymentId,
        expenseId: expenseId.present ? expenseId.value : this.expenseId,
      );
  CashTransaction copyWithCompanion(CashTransactionsCompanion data) {
    return CashTransaction(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      paymentId: data.paymentId.present ? data.paymentId.value : this.paymentId,
      expenseId: data.expenseId.present ? data.expenseId.value : this.expenseId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CashTransaction(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('paymentId: $paymentId, ')
          ..write('expenseId: $expenseId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sessionId, paymentId, expenseId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CashTransaction &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.paymentId == this.paymentId &&
          other.expenseId == this.expenseId);
}

class CashTransactionsCompanion extends UpdateCompanion<CashTransaction> {
  final Value<int> id;
  final Value<int> sessionId;
  final Value<int?> paymentId;
  final Value<int?> expenseId;
  const CashTransactionsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.paymentId = const Value.absent(),
    this.expenseId = const Value.absent(),
  });
  CashTransactionsCompanion.insert({
    this.id = const Value.absent(),
    required int sessionId,
    this.paymentId = const Value.absent(),
    this.expenseId = const Value.absent(),
  }) : sessionId = Value(sessionId);
  static Insertable<CashTransaction> custom({
    Expression<int>? id,
    Expression<int>? sessionId,
    Expression<int>? paymentId,
    Expression<int>? expenseId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (paymentId != null) 'payment_id': paymentId,
      if (expenseId != null) 'expense_id': expenseId,
    });
  }

  CashTransactionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? sessionId,
      Value<int?>? paymentId,
      Value<int?>? expenseId}) {
    return CashTransactionsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      paymentId: paymentId ?? this.paymentId,
      expenseId: expenseId ?? this.expenseId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (paymentId.present) {
      map['payment_id'] = Variable<int>(paymentId.value);
    }
    if (expenseId.present) {
      map['expense_id'] = Variable<int>(expenseId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CashTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('paymentId: $paymentId, ')
          ..write('expenseId: $expenseId')
          ..write(')'))
        .toString();
  }
}

class AuditLogs extends Table with TableInfo<AuditLogs, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  AuditLogs(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
      'user_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'REFERENCES users(id)');
  static const VerificationMeta _actionNameMeta =
      const VerificationMeta('actionName');
  late final GeneratedColumn<String> actionName = GeneratedColumn<String>(
      'action_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _oldValueMeta =
      const VerificationMeta('oldValue');
  late final GeneratedColumn<String> oldValue = GeneratedColumn<String>(
      'old_value', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _newValueMeta =
      const VerificationMeta('newValue');
  late final GeneratedColumn<String> newValue = GeneratedColumn<String>(
      'new_value', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns =>
      [id, userId, actionName, oldValue, newValue, reason, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(Insertable<AuditLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('action_name')) {
      context.handle(
          _actionNameMeta,
          actionName.isAcceptableOrUnknown(
              data['action_name']!, _actionNameMeta));
    } else if (isInserting) {
      context.missing(_actionNameMeta);
    }
    if (data.containsKey('old_value')) {
      context.handle(_oldValueMeta,
          oldValue.isAcceptableOrUnknown(data['old_value']!, _oldValueMeta));
    }
    if (data.containsKey('new_value')) {
      context.handle(_newValueMeta,
          newValue.isAcceptableOrUnknown(data['new_value']!, _newValueMeta));
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}user_id']),
      actionName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}action_name'])!,
      oldValue: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}old_value']),
      newValue: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}new_value']),
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  AuditLogs createAlias(String alias) {
    return AuditLogs(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final int id;
  final int? userId;
  final String actionName;
  final String? oldValue;
  final String? newValue;
  final String? reason;
  final DateTime createdAt;
  const AuditLog(
      {required this.id,
      this.userId,
      required this.actionName,
      this.oldValue,
      this.newValue,
      this.reason,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<int>(userId);
    }
    map['action_name'] = Variable<String>(actionName);
    if (!nullToAbsent || oldValue != null) {
      map['old_value'] = Variable<String>(oldValue);
    }
    if (!nullToAbsent || newValue != null) {
      map['new_value'] = Variable<String>(newValue);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      userId:
          userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      actionName: Value(actionName),
      oldValue: oldValue == null && nullToAbsent
          ? const Value.absent()
          : Value(oldValue),
      newValue: newValue == null && nullToAbsent
          ? const Value.absent()
          : Value(newValue),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      createdAt: Value(createdAt),
    );
  }

  factory AuditLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<int?>(json['user_id']),
      actionName: serializer.fromJson<String>(json['action_name']),
      oldValue: serializer.fromJson<String?>(json['old_value']),
      newValue: serializer.fromJson<String?>(json['new_value']),
      reason: serializer.fromJson<String?>(json['reason']),
      createdAt: serializer.fromJson<DateTime>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'user_id': serializer.toJson<int?>(userId),
      'action_name': serializer.toJson<String>(actionName),
      'old_value': serializer.toJson<String?>(oldValue),
      'new_value': serializer.toJson<String?>(newValue),
      'reason': serializer.toJson<String?>(reason),
      'created_at': serializer.toJson<DateTime>(createdAt),
    };
  }

  AuditLog copyWith(
          {int? id,
          Value<int?> userId = const Value.absent(),
          String? actionName,
          Value<String?> oldValue = const Value.absent(),
          Value<String?> newValue = const Value.absent(),
          Value<String?> reason = const Value.absent(),
          DateTime? createdAt}) =>
      AuditLog(
        id: id ?? this.id,
        userId: userId.present ? userId.value : this.userId,
        actionName: actionName ?? this.actionName,
        oldValue: oldValue.present ? oldValue.value : this.oldValue,
        newValue: newValue.present ? newValue.value : this.newValue,
        reason: reason.present ? reason.value : this.reason,
        createdAt: createdAt ?? this.createdAt,
      );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      actionName:
          data.actionName.present ? data.actionName.value : this.actionName,
      oldValue: data.oldValue.present ? data.oldValue.value : this.oldValue,
      newValue: data.newValue.present ? data.newValue.value : this.newValue,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('actionName: $actionName, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, userId, actionName, oldValue, newValue, reason, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.actionName == this.actionName &&
          other.oldValue == this.oldValue &&
          other.newValue == this.newValue &&
          other.reason == this.reason &&
          other.createdAt == this.createdAt);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<int> id;
  final Value<int?> userId;
  final Value<String> actionName;
  final Value<String?> oldValue;
  final Value<String?> newValue;
  final Value<String?> reason;
  final Value<DateTime> createdAt;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.actionName = const Value.absent(),
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    required String actionName,
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
    this.reason = const Value.absent(),
    required DateTime createdAt,
  })  : actionName = Value(actionName),
        createdAt = Value(createdAt);
  static Insertable<AuditLog> custom({
    Expression<int>? id,
    Expression<int>? userId,
    Expression<String>? actionName,
    Expression<String>? oldValue,
    Expression<String>? newValue,
    Expression<String>? reason,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (actionName != null) 'action_name': actionName,
      if (oldValue != null) 'old_value': oldValue,
      if (newValue != null) 'new_value': newValue,
      if (reason != null) 'reason': reason,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AuditLogsCompanion copyWith(
      {Value<int>? id,
      Value<int?>? userId,
      Value<String>? actionName,
      Value<String?>? oldValue,
      Value<String?>? newValue,
      Value<String?>? reason,
      Value<DateTime>? createdAt}) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      actionName: actionName ?? this.actionName,
      oldValue: oldValue ?? this.oldValue,
      newValue: newValue ?? this.newValue,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (actionName.present) {
      map['action_name'] = Variable<String>(actionName.value);
    }
    if (oldValue.present) {
      map['old_value'] = Variable<String>(oldValue.value);
    }
    if (newValue.present) {
      map['new_value'] = Variable<String>(newValue.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('actionName: $actionName, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class AppLicenses extends Table with TableInfo<AppLicenses, AppLicense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  AppLicenses(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _licenseIdMeta =
      const VerificationMeta('licenseId');
  late final GeneratedColumn<String> licenseId = GeneratedColumn<String>(
      'license_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _signedPayloadMeta =
      const VerificationMeta('signedPayload');
  late final GeneratedColumn<String> signedPayload = GeneratedColumn<String>(
      'signed_payload', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _licenseTypeMeta =
      const VerificationMeta('licenseType');
  late final GeneratedColumn<String> licenseType = GeneratedColumn<String>(
      'license_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints:
          'NOT NULL CHECK (license_type IN (\'annual\', \'lifetime\'))');
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _activatedAtMeta =
      const VerificationMeta('activatedAt');
  late final GeneratedColumn<DateTime> activatedAt = GeneratedColumn<DateTime>(
      'activated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _expiresAtMeta =
      const VerificationMeta('expiresAt');
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
      'expires_at', aliasedName, true,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns =>
      [licenseId, signedPayload, licenseType, deviceId, activatedAt, expiresAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_licenses';
  @override
  VerificationContext validateIntegrity(Insertable<AppLicense> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('license_id')) {
      context.handle(_licenseIdMeta,
          licenseId.isAcceptableOrUnknown(data['license_id']!, _licenseIdMeta));
    } else if (isInserting) {
      context.missing(_licenseIdMeta);
    }
    if (data.containsKey('signed_payload')) {
      context.handle(
          _signedPayloadMeta,
          signedPayload.isAcceptableOrUnknown(
              data['signed_payload']!, _signedPayloadMeta));
    } else if (isInserting) {
      context.missing(_signedPayloadMeta);
    }
    if (data.containsKey('license_type')) {
      context.handle(
          _licenseTypeMeta,
          licenseType.isAcceptableOrUnknown(
              data['license_type']!, _licenseTypeMeta));
    } else if (isInserting) {
      context.missing(_licenseTypeMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('activated_at')) {
      context.handle(
          _activatedAtMeta,
          activatedAt.isAcceptableOrUnknown(
              data['activated_at']!, _activatedAtMeta));
    } else if (isInserting) {
      context.missing(_activatedAtMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(_expiresAtMeta,
          expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {licenseId};
  @override
  AppLicense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppLicense(
      licenseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}license_id'])!,
      signedPayload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}signed_payload'])!,
      licenseType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}license_type'])!,
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id'])!,
      activatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}activated_at'])!,
      expiresAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expires_at']),
    );
  }

  @override
  AppLicenses createAlias(String alias) {
    return AppLicenses(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class AppLicense extends DataClass implements Insertable<AppLicense> {
  final String licenseId;
  final String signedPayload;
  final String licenseType;
  final String deviceId;
  final DateTime activatedAt;
  final DateTime? expiresAt;
  const AppLicense(
      {required this.licenseId,
      required this.signedPayload,
      required this.licenseType,
      required this.deviceId,
      required this.activatedAt,
      this.expiresAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['license_id'] = Variable<String>(licenseId);
    map['signed_payload'] = Variable<String>(signedPayload);
    map['license_type'] = Variable<String>(licenseType);
    map['device_id'] = Variable<String>(deviceId);
    map['activated_at'] = Variable<DateTime>(activatedAt);
    if (!nullToAbsent || expiresAt != null) {
      map['expires_at'] = Variable<DateTime>(expiresAt);
    }
    return map;
  }

  AppLicensesCompanion toCompanion(bool nullToAbsent) {
    return AppLicensesCompanion(
      licenseId: Value(licenseId),
      signedPayload: Value(signedPayload),
      licenseType: Value(licenseType),
      deviceId: Value(deviceId),
      activatedAt: Value(activatedAt),
      expiresAt: expiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAt),
    );
  }

  factory AppLicense.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppLicense(
      licenseId: serializer.fromJson<String>(json['license_id']),
      signedPayload: serializer.fromJson<String>(json['signed_payload']),
      licenseType: serializer.fromJson<String>(json['license_type']),
      deviceId: serializer.fromJson<String>(json['device_id']),
      activatedAt: serializer.fromJson<DateTime>(json['activated_at']),
      expiresAt: serializer.fromJson<DateTime?>(json['expires_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'license_id': serializer.toJson<String>(licenseId),
      'signed_payload': serializer.toJson<String>(signedPayload),
      'license_type': serializer.toJson<String>(licenseType),
      'device_id': serializer.toJson<String>(deviceId),
      'activated_at': serializer.toJson<DateTime>(activatedAt),
      'expires_at': serializer.toJson<DateTime?>(expiresAt),
    };
  }

  AppLicense copyWith(
          {String? licenseId,
          String? signedPayload,
          String? licenseType,
          String? deviceId,
          DateTime? activatedAt,
          Value<DateTime?> expiresAt = const Value.absent()}) =>
      AppLicense(
        licenseId: licenseId ?? this.licenseId,
        signedPayload: signedPayload ?? this.signedPayload,
        licenseType: licenseType ?? this.licenseType,
        deviceId: deviceId ?? this.deviceId,
        activatedAt: activatedAt ?? this.activatedAt,
        expiresAt: expiresAt.present ? expiresAt.value : this.expiresAt,
      );
  AppLicense copyWithCompanion(AppLicensesCompanion data) {
    return AppLicense(
      licenseId: data.licenseId.present ? data.licenseId.value : this.licenseId,
      signedPayload: data.signedPayload.present
          ? data.signedPayload.value
          : this.signedPayload,
      licenseType:
          data.licenseType.present ? data.licenseType.value : this.licenseType,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      activatedAt:
          data.activatedAt.present ? data.activatedAt.value : this.activatedAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppLicense(')
          ..write('licenseId: $licenseId, ')
          ..write('signedPayload: $signedPayload, ')
          ..write('licenseType: $licenseType, ')
          ..write('deviceId: $deviceId, ')
          ..write('activatedAt: $activatedAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      licenseId, signedPayload, licenseType, deviceId, activatedAt, expiresAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppLicense &&
          other.licenseId == this.licenseId &&
          other.signedPayload == this.signedPayload &&
          other.licenseType == this.licenseType &&
          other.deviceId == this.deviceId &&
          other.activatedAt == this.activatedAt &&
          other.expiresAt == this.expiresAt);
}

class AppLicensesCompanion extends UpdateCompanion<AppLicense> {
  final Value<String> licenseId;
  final Value<String> signedPayload;
  final Value<String> licenseType;
  final Value<String> deviceId;
  final Value<DateTime> activatedAt;
  final Value<DateTime?> expiresAt;
  final Value<int> rowid;
  const AppLicensesCompanion({
    this.licenseId = const Value.absent(),
    this.signedPayload = const Value.absent(),
    this.licenseType = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.activatedAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppLicensesCompanion.insert({
    required String licenseId,
    required String signedPayload,
    required String licenseType,
    required String deviceId,
    required DateTime activatedAt,
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : licenseId = Value(licenseId),
        signedPayload = Value(signedPayload),
        licenseType = Value(licenseType),
        deviceId = Value(deviceId),
        activatedAt = Value(activatedAt);
  static Insertable<AppLicense> custom({
    Expression<String>? licenseId,
    Expression<String>? signedPayload,
    Expression<String>? licenseType,
    Expression<String>? deviceId,
    Expression<DateTime>? activatedAt,
    Expression<DateTime>? expiresAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (licenseId != null) 'license_id': licenseId,
      if (signedPayload != null) 'signed_payload': signedPayload,
      if (licenseType != null) 'license_type': licenseType,
      if (deviceId != null) 'device_id': deviceId,
      if (activatedAt != null) 'activated_at': activatedAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppLicensesCompanion copyWith(
      {Value<String>? licenseId,
      Value<String>? signedPayload,
      Value<String>? licenseType,
      Value<String>? deviceId,
      Value<DateTime>? activatedAt,
      Value<DateTime?>? expiresAt,
      Value<int>? rowid}) {
    return AppLicensesCompanion(
      licenseId: licenseId ?? this.licenseId,
      signedPayload: signedPayload ?? this.signedPayload,
      licenseType: licenseType ?? this.licenseType,
      deviceId: deviceId ?? this.deviceId,
      activatedAt: activatedAt ?? this.activatedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (licenseId.present) {
      map['license_id'] = Variable<String>(licenseId.value);
    }
    if (signedPayload.present) {
      map['signed_payload'] = Variable<String>(signedPayload.value);
    }
    if (licenseType.present) {
      map['license_type'] = Variable<String>(licenseType.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (activatedAt.present) {
      map['activated_at'] = Variable<DateTime>(activatedAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppLicensesCompanion(')
          ..write('licenseId: $licenseId, ')
          ..write('signedPayload: $signedPayload, ')
          ..write('licenseType: $licenseType, ')
          ..write('deviceId: $deviceId, ')
          ..write('activatedAt: $activatedAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class BackupHistory extends Table with TableInfo<BackupHistory, BackupRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  BackupHistory(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _fileNameMeta =
      const VerificationMeta('fileName');
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
      'file_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _checksumMeta =
      const VerificationMeta('checksum');
  late final GeneratedColumn<String> checksum = GeneratedColumn<String>(
      'checksum', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _isAutomaticMeta =
      const VerificationMeta('isAutomatic');
  late final GeneratedColumn<bool> isAutomatic = GeneratedColumn<bool>(
      'is_automatic', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns =>
      [id, fileName, checksum, isAutomatic, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_history';
  @override
  VerificationContext validateIntegrity(Insertable<BackupRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('file_name')) {
      context.handle(_fileNameMeta,
          fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta));
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('checksum')) {
      context.handle(_checksumMeta,
          checksum.isAcceptableOrUnknown(data['checksum']!, _checksumMeta));
    } else if (isInserting) {
      context.missing(_checksumMeta);
    }
    if (data.containsKey('is_automatic')) {
      context.handle(
          _isAutomaticMeta,
          isAutomatic.isAcceptableOrUnknown(
              data['is_automatic']!, _isAutomaticMeta));
    } else if (isInserting) {
      context.missing(_isAutomaticMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BackupRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      fileName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_name'])!,
      checksum: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}checksum'])!,
      isAutomatic: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_automatic'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  BackupHistory createAlias(String alias) {
    return BackupHistory(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class BackupRecord extends DataClass implements Insertable<BackupRecord> {
  final int id;
  final String fileName;
  final String checksum;
  final bool isAutomatic;
  final DateTime createdAt;
  const BackupRecord(
      {required this.id,
      required this.fileName,
      required this.checksum,
      required this.isAutomatic,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['file_name'] = Variable<String>(fileName);
    map['checksum'] = Variable<String>(checksum);
    map['is_automatic'] = Variable<bool>(isAutomatic);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BackupHistoryCompanion toCompanion(bool nullToAbsent) {
    return BackupHistoryCompanion(
      id: Value(id),
      fileName: Value(fileName),
      checksum: Value(checksum),
      isAutomatic: Value(isAutomatic),
      createdAt: Value(createdAt),
    );
  }

  factory BackupRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupRecord(
      id: serializer.fromJson<int>(json['id']),
      fileName: serializer.fromJson<String>(json['file_name']),
      checksum: serializer.fromJson<String>(json['checksum']),
      isAutomatic: serializer.fromJson<bool>(json['is_automatic']),
      createdAt: serializer.fromJson<DateTime>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'file_name': serializer.toJson<String>(fileName),
      'checksum': serializer.toJson<String>(checksum),
      'is_automatic': serializer.toJson<bool>(isAutomatic),
      'created_at': serializer.toJson<DateTime>(createdAt),
    };
  }

  BackupRecord copyWith(
          {int? id,
          String? fileName,
          String? checksum,
          bool? isAutomatic,
          DateTime? createdAt}) =>
      BackupRecord(
        id: id ?? this.id,
        fileName: fileName ?? this.fileName,
        checksum: checksum ?? this.checksum,
        isAutomatic: isAutomatic ?? this.isAutomatic,
        createdAt: createdAt ?? this.createdAt,
      );
  BackupRecord copyWithCompanion(BackupHistoryCompanion data) {
    return BackupRecord(
      id: data.id.present ? data.id.value : this.id,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      checksum: data.checksum.present ? data.checksum.value : this.checksum,
      isAutomatic:
          data.isAutomatic.present ? data.isAutomatic.value : this.isAutomatic,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupRecord(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('checksum: $checksum, ')
          ..write('isAutomatic: $isAutomatic, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, fileName, checksum, isAutomatic, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupRecord &&
          other.id == this.id &&
          other.fileName == this.fileName &&
          other.checksum == this.checksum &&
          other.isAutomatic == this.isAutomatic &&
          other.createdAt == this.createdAt);
}

class BackupHistoryCompanion extends UpdateCompanion<BackupRecord> {
  final Value<int> id;
  final Value<String> fileName;
  final Value<String> checksum;
  final Value<bool> isAutomatic;
  final Value<DateTime> createdAt;
  const BackupHistoryCompanion({
    this.id = const Value.absent(),
    this.fileName = const Value.absent(),
    this.checksum = const Value.absent(),
    this.isAutomatic = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BackupHistoryCompanion.insert({
    this.id = const Value.absent(),
    required String fileName,
    required String checksum,
    required bool isAutomatic,
    required DateTime createdAt,
  })  : fileName = Value(fileName),
        checksum = Value(checksum),
        isAutomatic = Value(isAutomatic),
        createdAt = Value(createdAt);
  static Insertable<BackupRecord> custom({
    Expression<int>? id,
    Expression<String>? fileName,
    Expression<String>? checksum,
    Expression<bool>? isAutomatic,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fileName != null) 'file_name': fileName,
      if (checksum != null) 'checksum': checksum,
      if (isAutomatic != null) 'is_automatic': isAutomatic,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BackupHistoryCompanion copyWith(
      {Value<int>? id,
      Value<String>? fileName,
      Value<String>? checksum,
      Value<bool>? isAutomatic,
      Value<DateTime>? createdAt}) {
    return BackupHistoryCompanion(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      checksum: checksum ?? this.checksum,
      isAutomatic: isAutomatic ?? this.isAutomatic,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (checksum.present) {
      map['checksum'] = Variable<String>(checksum.value);
    }
    if (isAutomatic.present) {
      map['is_automatic'] = Variable<bool>(isAutomatic.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupHistoryCompanion(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('checksum: $checksum, ')
          ..write('isAutomatic: $isAutomatic, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final GymSettings gymSettings = GymSettings(this);
  late final Users users = Users(this);
  late final Members members = Members(this);
  late final Trigger membersNoDelete = Trigger(
      'CREATE TRIGGER members_no_delete BEFORE DELETE ON members BEGIN SELECT RAISE (ABORT, \'history_is_preserved\');END',
      'members_no_delete');
  late final Index membersName = Index('members_name',
      'CREATE INDEX members_name ON members (last_name, first_name)');
  late final Index membersPhone =
      Index('members_phone', 'CREATE INDEX members_phone ON members (phone)');
  late final SubscriptionPlans subscriptionPlans = SubscriptionPlans(this);
  late final DailyRates dailyRates = DailyRates(this);
  late final PaymentMethods paymentMethods = PaymentMethods(this);
  late final Payments payments = Payments(this);
  late final Index paymentsDate = Index(
      'payments_date', 'CREATE INDEX payments_date ON payments (created_at)');
  late final Index paymentsMember = Index('payments_member',
      'CREATE INDEX payments_member ON payments (member_id)');
  late final Trigger paymentsReversalValid = Trigger(
      'CREATE TRIGGER payments_reversal_valid BEFORE INSERT ON payments WHEN NEW.reverses_payment_id IS NOT NULL BEGIN SELECT RAISE (ABORT, \'invalid_reversal\') WHERE NOT EXISTS (SELECT 1 FROM payments WHERE id = NEW.reverses_payment_id AND kind = \'payment\');SELECT RAISE (ABORT, \'reversal_exceeds_payment\') WHERE NEW.amount + (SELECT coalesce(sum(amount), 0) FROM payments WHERE reverses_payment_id = NEW.reverses_payment_id) > (SELECT amount FROM payments WHERE id = NEW.reverses_payment_id);END',
      'payments_reversal_valid');
  late final Trigger paymentsNoUpdate = Trigger(
      'CREATE TRIGGER payments_no_update BEFORE UPDATE ON payments BEGIN SELECT RAISE (ABORT, \'payments_are_immutable\');END',
      'payments_no_update');
  late final Trigger paymentsNoDelete = Trigger(
      'CREATE TRIGGER payments_no_delete BEFORE DELETE ON payments BEGIN SELECT RAISE (ABORT, \'payments_are_immutable\');END',
      'payments_no_delete');
  late final Subscriptions subscriptions = Subscriptions(this);
  late final Index subscriptionsMember = Index('subscriptions_member',
      'CREATE INDEX subscriptions_member ON subscriptions (member_id, end_date)');
  late final Trigger subscriptionsNoDelete = Trigger(
      'CREATE TRIGGER subscriptions_no_delete BEFORE DELETE ON subscriptions BEGIN SELECT RAISE (ABORT, \'history_is_preserved\');END',
      'subscriptions_no_delete');
  late final MembershipCards membershipCards = MembershipCards(this);
  late final Index oneActiveCard = Index('one_active_card',
      'CREATE UNIQUE INDEX one_active_card ON membership_cards (member_id) WHERE status = \'active\'');
  late final Trigger cardsNeedSubscription = Trigger(
      'CREATE TRIGGER cards_need_subscription BEFORE INSERT ON membership_cards WHEN NOT EXISTS (SELECT 1 FROM subscriptions WHERE member_id = NEW.member_id) BEGIN SELECT RAISE (ABORT, \'card_requires_subscription\');END',
      'cards_need_subscription');
  late final Trigger cardsNoDelete = Trigger(
      'CREATE TRIGGER cards_no_delete BEFORE DELETE ON membership_cards BEGIN SELECT RAISE (ABORT, \'history_is_preserved\');END',
      'cards_no_delete');
  late final DailyVisits dailyVisits = DailyVisits(this);
  late final AttendanceLogs attendanceLogs = AttendanceLogs(this);
  late final Index attendanceDate = Index('attendance_date',
      'CREATE INDEX attendance_date ON attendance_logs (scanned_at)');
  late final Index attendanceCard = Index('attendance_card',
      'CREATE INDEX attendance_card ON attendance_logs (card_id, scanned_at)');
  late final Expenses expenses = Expenses(this);
  late final CashSessions cashSessions = CashSessions(this);
  late final Index oneOpenSession = Index('one_open_session',
      'CREATE UNIQUE INDEX one_open_session ON cash_sessions (is_open) WHERE is_open = 1');
  late final Trigger sessionsNoDelete = Trigger(
      'CREATE TRIGGER sessions_no_delete BEFORE DELETE ON cash_sessions BEGIN SELECT RAISE (ABORT, \'history_is_preserved\');END',
      'sessions_no_delete');
  late final CashTransactions cashTransactions = CashTransactions(this);
  late final Trigger cashClosedNoInsert = Trigger(
      'CREATE TRIGGER cash_closed_no_insert BEFORE INSERT ON cash_transactions WHEN (SELECT is_open FROM cash_sessions WHERE id = NEW.session_id) = 0 BEGIN SELECT RAISE (ABORT, \'cash_session_closed\');END',
      'cash_closed_no_insert');
  late final Trigger cashTxNoUpdate = Trigger(
      'CREATE TRIGGER cash_tx_no_update BEFORE UPDATE ON cash_transactions BEGIN SELECT RAISE (ABORT, \'history_is_preserved\');END',
      'cash_tx_no_update');
  late final Trigger cashTxNoDelete = Trigger(
      'CREATE TRIGGER cash_tx_no_delete BEFORE DELETE ON cash_transactions BEGIN SELECT RAISE (ABORT, \'history_is_preserved\');END',
      'cash_tx_no_delete');
  late final Trigger expensesClosedNoUpdate = Trigger(
      'CREATE TRIGGER expenses_closed_no_update BEFORE UPDATE ON expenses WHEN EXISTS (SELECT 1 FROM cash_transactions AS t JOIN cash_sessions AS s ON s.id = t.session_id WHERE t.expense_id = OLD.id AND s.is_open = 0) BEGIN SELECT RAISE (ABORT, \'cash_session_closed\');END',
      'expenses_closed_no_update');
  late final Trigger expensesNoDelete = Trigger(
      'CREATE TRIGGER expenses_no_delete BEFORE DELETE ON expenses BEGIN SELECT RAISE (ABORT, \'history_is_preserved\');END',
      'expenses_no_delete');
  late final AuditLogs auditLogs = AuditLogs(this);
  late final Trigger auditNoUpdate = Trigger(
      'CREATE TRIGGER audit_no_update BEFORE UPDATE ON audit_logs BEGIN SELECT RAISE (ABORT, \'audit_is_immutable\');END',
      'audit_no_update');
  late final Trigger auditNoDelete = Trigger(
      'CREATE TRIGGER audit_no_delete BEFORE DELETE ON audit_logs BEGIN SELECT RAISE (ABORT, \'audit_is_immutable\');END',
      'audit_no_delete');
  late final AppLicenses appLicenses = AppLicenses(this);
  late final BackupHistory backupHistory = BackupHistory(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        gymSettings,
        users,
        members,
        membersNoDelete,
        membersName,
        membersPhone,
        subscriptionPlans,
        dailyRates,
        paymentMethods,
        payments,
        paymentsDate,
        paymentsMember,
        paymentsReversalValid,
        paymentsNoUpdate,
        paymentsNoDelete,
        subscriptions,
        subscriptionsMember,
        subscriptionsNoDelete,
        membershipCards,
        oneActiveCard,
        cardsNeedSubscription,
        cardsNoDelete,
        dailyVisits,
        attendanceLogs,
        attendanceDate,
        attendanceCard,
        expenses,
        cashSessions,
        oneOpenSession,
        sessionsNoDelete,
        cashTransactions,
        cashClosedNoInsert,
        cashTxNoUpdate,
        cashTxNoDelete,
        expensesClosedNoUpdate,
        expensesNoDelete,
        auditLogs,
        auditNoUpdate,
        auditNoDelete,
        appLicenses,
        backupHistory
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('members',
                limitUpdateKind: UpdateKind.delete),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('payments',
                limitUpdateKind: UpdateKind.insert),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('payments',
                limitUpdateKind: UpdateKind.update),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('payments',
                limitUpdateKind: UpdateKind.delete),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('subscriptions',
                limitUpdateKind: UpdateKind.delete),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('membership_cards',
                limitUpdateKind: UpdateKind.insert),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('membership_cards',
                limitUpdateKind: UpdateKind.delete),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('cash_sessions',
                limitUpdateKind: UpdateKind.delete),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('cash_transactions',
                limitUpdateKind: UpdateKind.insert),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('cash_transactions',
                limitUpdateKind: UpdateKind.update),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('cash_transactions',
                limitUpdateKind: UpdateKind.delete),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('expenses',
                limitUpdateKind: UpdateKind.update),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('expenses',
                limitUpdateKind: UpdateKind.delete),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('audit_logs',
                limitUpdateKind: UpdateKind.update),
            result: [],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('audit_logs',
                limitUpdateKind: UpdateKind.delete),
            result: [],
          ),
        ],
      );
}

typedef $GymSettingsCreateCompanionBuilder = GymSettingsCompanion Function({
  Value<int> id,
  required String gymName,
  Value<String?> logoPath,
  Value<String?> phone,
  Value<int> duplicateCardFee,
  Value<int> lockAfterSeconds,
});
typedef $GymSettingsUpdateCompanionBuilder = GymSettingsCompanion Function({
  Value<int> id,
  Value<String> gymName,
  Value<String?> logoPath,
  Value<String?> phone,
  Value<int> duplicateCardFee,
  Value<int> lockAfterSeconds,
});

class $GymSettingsFilterComposer extends Composer<_$AppDatabase, GymSettings> {
  $GymSettingsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gymName => $composableBuilder(
      column: $table.gymName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get logoPath => $composableBuilder(
      column: $table.logoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get duplicateCardFee => $composableBuilder(
      column: $table.duplicateCardFee,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lockAfterSeconds => $composableBuilder(
      column: $table.lockAfterSeconds,
      builder: (column) => ColumnFilters(column));
}

class $GymSettingsOrderingComposer
    extends Composer<_$AppDatabase, GymSettings> {
  $GymSettingsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gymName => $composableBuilder(
      column: $table.gymName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get logoPath => $composableBuilder(
      column: $table.logoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get duplicateCardFee => $composableBuilder(
      column: $table.duplicateCardFee,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lockAfterSeconds => $composableBuilder(
      column: $table.lockAfterSeconds,
      builder: (column) => ColumnOrderings(column));
}

class $GymSettingsAnnotationComposer
    extends Composer<_$AppDatabase, GymSettings> {
  $GymSettingsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get gymName =>
      $composableBuilder(column: $table.gymName, builder: (column) => column);

  GeneratedColumn<String> get logoPath =>
      $composableBuilder(column: $table.logoPath, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<int> get duplicateCardFee => $composableBuilder(
      column: $table.duplicateCardFee, builder: (column) => column);

  GeneratedColumn<int> get lockAfterSeconds => $composableBuilder(
      column: $table.lockAfterSeconds, builder: (column) => column);
}

class $GymSettingsTableManager extends RootTableManager<
    _$AppDatabase,
    GymSettings,
    GymSetting,
    $GymSettingsFilterComposer,
    $GymSettingsOrderingComposer,
    $GymSettingsAnnotationComposer,
    $GymSettingsCreateCompanionBuilder,
    $GymSettingsUpdateCompanionBuilder,
    (GymSetting, BaseReferences<_$AppDatabase, GymSettings, GymSetting>),
    GymSetting,
    PrefetchHooks Function()> {
  $GymSettingsTableManager(_$AppDatabase db, GymSettings table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $GymSettingsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $GymSettingsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $GymSettingsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> gymName = const Value.absent(),
            Value<String?> logoPath = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<int> duplicateCardFee = const Value.absent(),
            Value<int> lockAfterSeconds = const Value.absent(),
          }) =>
              GymSettingsCompanion(
            id: id,
            gymName: gymName,
            logoPath: logoPath,
            phone: phone,
            duplicateCardFee: duplicateCardFee,
            lockAfterSeconds: lockAfterSeconds,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String gymName,
            Value<String?> logoPath = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<int> duplicateCardFee = const Value.absent(),
            Value<int> lockAfterSeconds = const Value.absent(),
          }) =>
              GymSettingsCompanion.insert(
            id: id,
            gymName: gymName,
            logoPath: logoPath,
            phone: phone,
            duplicateCardFee: duplicateCardFee,
            lockAfterSeconds: lockAfterSeconds,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $GymSettingsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    GymSettings,
    GymSetting,
    $GymSettingsFilterComposer,
    $GymSettingsOrderingComposer,
    $GymSettingsAnnotationComposer,
    $GymSettingsCreateCompanionBuilder,
    $GymSettingsUpdateCompanionBuilder,
    (GymSetting, BaseReferences<_$AppDatabase, GymSettings, GymSetting>),
    GymSetting,
    PrefetchHooks Function()>;
typedef $UsersCreateCompanionBuilder = UsersCompanion Function({
  Value<int> id,
  required String fullName,
  required String pinHash,
  required String pinSalt,
  Value<int> failedAttempts,
  Value<DateTime?> lockedUntil,
  Value<bool> isActive,
  required DateTime createdAt,
});
typedef $UsersUpdateCompanionBuilder = UsersCompanion Function({
  Value<int> id,
  Value<String> fullName,
  Value<String> pinHash,
  Value<String> pinSalt,
  Value<int> failedAttempts,
  Value<DateTime?> lockedUntil,
  Value<bool> isActive,
  Value<DateTime> createdAt,
});

final class $UsersReferences
    extends BaseReferences<_$AppDatabase, Users, User> {
  $UsersReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<Payments, List<Payment>> _paymentsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.payments,
          aliasName: $_aliasNameGenerator(db.users.id, db.payments.userId));

  $PaymentsProcessedTableManager get paymentsRefs {
    final manager = $PaymentsTableManager($_db, $_db.payments)
        .filter((f) => f.userId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<AuditLogs, List<AuditLog>> _auditLogsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.auditLogs,
          aliasName: $_aliasNameGenerator(db.users.id, db.auditLogs.userId));

  $AuditLogsProcessedTableManager get auditLogsRefs {
    final manager = $AuditLogsTableManager($_db, $_db.auditLogs)
        .filter((f) => f.userId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_auditLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $UsersFilterComposer extends Composer<_$AppDatabase, Users> {
  $UsersFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pinHash => $composableBuilder(
      column: $table.pinHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pinSalt => $composableBuilder(
      column: $table.pinSalt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get failedAttempts => $composableBuilder(
      column: $table.failedAttempts,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lockedUntil => $composableBuilder(
      column: $table.lockedUntil, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> paymentsRefs(
      Expression<bool> Function($PaymentsFilterComposer f) f) {
    final $PaymentsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsFilterComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> auditLogsRefs(
      Expression<bool> Function($AuditLogsFilterComposer f) f) {
    final $AuditLogsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.auditLogs,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $AuditLogsFilterComposer(
              $db: $db,
              $table: $db.auditLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $UsersOrderingComposer extends Composer<_$AppDatabase, Users> {
  $UsersOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pinHash => $composableBuilder(
      column: $table.pinHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pinSalt => $composableBuilder(
      column: $table.pinSalt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get failedAttempts => $composableBuilder(
      column: $table.failedAttempts,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lockedUntil => $composableBuilder(
      column: $table.lockedUntil, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $UsersAnnotationComposer extends Composer<_$AppDatabase, Users> {
  $UsersAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<String> get pinSalt =>
      $composableBuilder(column: $table.pinSalt, builder: (column) => column);

  GeneratedColumn<int> get failedAttempts => $composableBuilder(
      column: $table.failedAttempts, builder: (column) => column);

  GeneratedColumn<DateTime> get lockedUntil => $composableBuilder(
      column: $table.lockedUntil, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> paymentsRefs<T extends Object>(
      Expression<T> Function($PaymentsAnnotationComposer a) f) {
    final $PaymentsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsAnnotationComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> auditLogsRefs<T extends Object>(
      Expression<T> Function($AuditLogsAnnotationComposer a) f) {
    final $AuditLogsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.auditLogs,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $AuditLogsAnnotationComposer(
              $db: $db,
              $table: $db.auditLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $UsersTableManager extends RootTableManager<
    _$AppDatabase,
    Users,
    User,
    $UsersFilterComposer,
    $UsersOrderingComposer,
    $UsersAnnotationComposer,
    $UsersCreateCompanionBuilder,
    $UsersUpdateCompanionBuilder,
    (User, $UsersReferences),
    User,
    PrefetchHooks Function({bool paymentsRefs, bool auditLogsRefs})> {
  $UsersTableManager(_$AppDatabase db, Users table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $UsersFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $UsersOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $UsersAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> fullName = const Value.absent(),
            Value<String> pinHash = const Value.absent(),
            Value<String> pinSalt = const Value.absent(),
            Value<int> failedAttempts = const Value.absent(),
            Value<DateTime?> lockedUntil = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              UsersCompanion(
            id: id,
            fullName: fullName,
            pinHash: pinHash,
            pinSalt: pinSalt,
            failedAttempts: failedAttempts,
            lockedUntil: lockedUntil,
            isActive: isActive,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String fullName,
            required String pinHash,
            required String pinSalt,
            Value<int> failedAttempts = const Value.absent(),
            Value<DateTime?> lockedUntil = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            required DateTime createdAt,
          }) =>
              UsersCompanion.insert(
            id: id,
            fullName: fullName,
            pinHash: pinHash,
            pinSalt: pinSalt,
            failedAttempts: failedAttempts,
            lockedUntil: lockedUntil,
            isActive: isActive,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), $UsersReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {paymentsRefs = false, auditLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (paymentsRefs) db.payments,
                if (auditLogsRefs) db.auditLogs
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (paymentsRefs)
                    await $_getPrefetchedData<User, Users, Payment>(
                        currentTable: table,
                        referencedTable:
                            $UsersReferences._paymentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $UsersReferences(db, table, p0).paymentsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.userId == item.id),
                        typedResults: items),
                  if (auditLogsRefs)
                    await $_getPrefetchedData<User, Users, AuditLog>(
                        currentTable: table,
                        referencedTable:
                            $UsersReferences._auditLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $UsersReferences(db, table, p0).auditLogsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.userId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $UsersProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    Users,
    User,
    $UsersFilterComposer,
    $UsersOrderingComposer,
    $UsersAnnotationComposer,
    $UsersCreateCompanionBuilder,
    $UsersUpdateCompanionBuilder,
    (User, $UsersReferences),
    User,
    PrefetchHooks Function({bool paymentsRefs, bool auditLogsRefs})>;
typedef $MembersCreateCompanionBuilder = MembersCompanion Function({
  Value<int> id,
  required String memberCode,
  required String firstName,
  required String lastName,
  required String phone,
  Value<String?> email,
  Value<String?> photoPath,
  Value<bool> isActive,
  required DateTime registeredAt,
  Value<DateTime?> deletedAt,
});
typedef $MembersUpdateCompanionBuilder = MembersCompanion Function({
  Value<int> id,
  Value<String> memberCode,
  Value<String> firstName,
  Value<String> lastName,
  Value<String> phone,
  Value<String?> email,
  Value<String?> photoPath,
  Value<bool> isActive,
  Value<DateTime> registeredAt,
  Value<DateTime?> deletedAt,
});

final class $MembersReferences
    extends BaseReferences<_$AppDatabase, Members, Member> {
  $MembersReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<Payments, List<Payment>> _paymentsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.payments,
          aliasName: $_aliasNameGenerator(db.members.id, db.payments.memberId));

  $PaymentsProcessedTableManager get paymentsRefs {
    final manager = $PaymentsTableManager($_db, $_db.payments)
        .filter((f) => f.memberId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<Subscriptions, List<Subscription>>
      _subscriptionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.subscriptions,
              aliasName: $_aliasNameGenerator(
                  db.members.id, db.subscriptions.memberId));

  $SubscriptionsProcessedTableManager get subscriptionsRefs {
    final manager = $SubscriptionsTableManager($_db, $_db.subscriptions)
        .filter((f) => f.memberId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_subscriptionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<MembershipCards, List<MembershipCard>>
      _membershipCardsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.membershipCards,
              aliasName: $_aliasNameGenerator(
                  db.members.id, db.membershipCards.memberId));

  $MembershipCardsProcessedTableManager get membershipCardsRefs {
    final manager = $MembershipCardsTableManager($_db, $_db.membershipCards)
        .filter((f) => f.memberId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_membershipCardsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<AttendanceLogs, List<AttendanceLog>>
      _attendanceLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.attendanceLogs,
              aliasName: $_aliasNameGenerator(
                  db.members.id, db.attendanceLogs.memberId));

  $AttendanceLogsProcessedTableManager get attendanceLogsRefs {
    final manager = $AttendanceLogsTableManager($_db, $_db.attendanceLogs)
        .filter((f) => f.memberId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_attendanceLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $MembersFilterComposer extends Composer<_$AppDatabase, Members> {
  $MembersFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get memberCode => $composableBuilder(
      column: $table.memberCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get firstName => $composableBuilder(
      column: $table.firstName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastName => $composableBuilder(
      column: $table.lastName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get registeredAt => $composableBuilder(
      column: $table.registeredAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> paymentsRefs(
      Expression<bool> Function($PaymentsFilterComposer f) f) {
    final $PaymentsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsFilterComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> subscriptionsRefs(
      Expression<bool> Function($SubscriptionsFilterComposer f) f) {
    final $SubscriptionsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.subscriptions,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $SubscriptionsFilterComposer(
              $db: $db,
              $table: $db.subscriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> membershipCardsRefs(
      Expression<bool> Function($MembershipCardsFilterComposer f) f) {
    final $MembershipCardsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.membershipCards,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembershipCardsFilterComposer(
              $db: $db,
              $table: $db.membershipCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> attendanceLogsRefs(
      Expression<bool> Function($AttendanceLogsFilterComposer f) f) {
    final $AttendanceLogsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attendanceLogs,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $AttendanceLogsFilterComposer(
              $db: $db,
              $table: $db.attendanceLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $MembersOrderingComposer extends Composer<_$AppDatabase, Members> {
  $MembersOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get memberCode => $composableBuilder(
      column: $table.memberCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get firstName => $composableBuilder(
      column: $table.firstName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastName => $composableBuilder(
      column: $table.lastName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get registeredAt => $composableBuilder(
      column: $table.registeredAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));
}

class $MembersAnnotationComposer extends Composer<_$AppDatabase, Members> {
  $MembersAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get memberCode => $composableBuilder(
      column: $table.memberCode, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get registeredAt => $composableBuilder(
      column: $table.registeredAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> paymentsRefs<T extends Object>(
      Expression<T> Function($PaymentsAnnotationComposer a) f) {
    final $PaymentsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsAnnotationComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> subscriptionsRefs<T extends Object>(
      Expression<T> Function($SubscriptionsAnnotationComposer a) f) {
    final $SubscriptionsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.subscriptions,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $SubscriptionsAnnotationComposer(
              $db: $db,
              $table: $db.subscriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> membershipCardsRefs<T extends Object>(
      Expression<T> Function($MembershipCardsAnnotationComposer a) f) {
    final $MembershipCardsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.membershipCards,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembershipCardsAnnotationComposer(
              $db: $db,
              $table: $db.membershipCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> attendanceLogsRefs<T extends Object>(
      Expression<T> Function($AttendanceLogsAnnotationComposer a) f) {
    final $AttendanceLogsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attendanceLogs,
        getReferencedColumn: (t) => t.memberId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $AttendanceLogsAnnotationComposer(
              $db: $db,
              $table: $db.attendanceLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $MembersTableManager extends RootTableManager<
    _$AppDatabase,
    Members,
    Member,
    $MembersFilterComposer,
    $MembersOrderingComposer,
    $MembersAnnotationComposer,
    $MembersCreateCompanionBuilder,
    $MembersUpdateCompanionBuilder,
    (Member, $MembersReferences),
    Member,
    PrefetchHooks Function(
        {bool paymentsRefs,
        bool subscriptionsRefs,
        bool membershipCardsRefs,
        bool attendanceLogsRefs})> {
  $MembersTableManager(_$AppDatabase db, Members table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MembersFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MembersOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MembersAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> memberCode = const Value.absent(),
            Value<String> firstName = const Value.absent(),
            Value<String> lastName = const Value.absent(),
            Value<String> phone = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> registeredAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
          }) =>
              MembersCompanion(
            id: id,
            memberCode: memberCode,
            firstName: firstName,
            lastName: lastName,
            phone: phone,
            email: email,
            photoPath: photoPath,
            isActive: isActive,
            registeredAt: registeredAt,
            deletedAt: deletedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String memberCode,
            required String firstName,
            required String lastName,
            required String phone,
            Value<String?> email = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            required DateTime registeredAt,
            Value<DateTime?> deletedAt = const Value.absent(),
          }) =>
              MembersCompanion.insert(
            id: id,
            memberCode: memberCode,
            firstName: firstName,
            lastName: lastName,
            phone: phone,
            email: email,
            photoPath: photoPath,
            isActive: isActive,
            registeredAt: registeredAt,
            deletedAt: deletedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map(
                  (e) => (e.readTable(table), $MembersReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {paymentsRefs = false,
              subscriptionsRefs = false,
              membershipCardsRefs = false,
              attendanceLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (paymentsRefs) db.payments,
                if (subscriptionsRefs) db.subscriptions,
                if (membershipCardsRefs) db.membershipCards,
                if (attendanceLogsRefs) db.attendanceLogs
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (paymentsRefs)
                    await $_getPrefetchedData<Member, Members, Payment>(
                        currentTable: table,
                        referencedTable:
                            $MembersReferences._paymentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $MembersReferences(db, table, p0).paymentsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.memberId == item.id),
                        typedResults: items),
                  if (subscriptionsRefs)
                    await $_getPrefetchedData<Member, Members, Subscription>(
                        currentTable: table,
                        referencedTable:
                            $MembersReferences._subscriptionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $MembersReferences(db, table, p0).subscriptionsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.memberId == item.id),
                        typedResults: items),
                  if (membershipCardsRefs)
                    await $_getPrefetchedData<Member, Members, MembershipCard>(
                        currentTable: table,
                        referencedTable:
                            $MembersReferences._membershipCardsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $MembersReferences(db, table, p0)
                                .membershipCardsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.memberId == item.id),
                        typedResults: items),
                  if (attendanceLogsRefs)
                    await $_getPrefetchedData<Member, Members, AttendanceLog>(
                        currentTable: table,
                        referencedTable:
                            $MembersReferences._attendanceLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $MembersReferences(db, table, p0)
                                .attendanceLogsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.memberId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $MembersProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    Members,
    Member,
    $MembersFilterComposer,
    $MembersOrderingComposer,
    $MembersAnnotationComposer,
    $MembersCreateCompanionBuilder,
    $MembersUpdateCompanionBuilder,
    (Member, $MembersReferences),
    Member,
    PrefetchHooks Function(
        {bool paymentsRefs,
        bool subscriptionsRefs,
        bool membershipCardsRefs,
        bool attendanceLogsRefs})>;
typedef $SubscriptionPlansCreateCompanionBuilder = SubscriptionPlansCompanion
    Function({
  Value<int> id,
  required String name,
  required int durationValue,
  required String durationUnit,
  required int price,
  Value<String?> description,
  Value<bool> isActive,
});
typedef $SubscriptionPlansUpdateCompanionBuilder = SubscriptionPlansCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<int> durationValue,
  Value<String> durationUnit,
  Value<int> price,
  Value<String?> description,
  Value<bool> isActive,
});

final class $SubscriptionPlansReferences
    extends BaseReferences<_$AppDatabase, SubscriptionPlans, SubscriptionPlan> {
  $SubscriptionPlansReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<Subscriptions, List<Subscription>>
      _subscriptionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.subscriptions,
              aliasName: $_aliasNameGenerator(
                  db.subscriptionPlans.id, db.subscriptions.planId));

  $SubscriptionsProcessedTableManager get subscriptionsRefs {
    final manager = $SubscriptionsTableManager($_db, $_db.subscriptions)
        .filter((f) => f.planId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_subscriptionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $SubscriptionPlansFilterComposer
    extends Composer<_$AppDatabase, SubscriptionPlans> {
  $SubscriptionPlansFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationValue => $composableBuilder(
      column: $table.durationValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get durationUnit => $composableBuilder(
      column: $table.durationUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  Expression<bool> subscriptionsRefs(
      Expression<bool> Function($SubscriptionsFilterComposer f) f) {
    final $SubscriptionsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.subscriptions,
        getReferencedColumn: (t) => t.planId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $SubscriptionsFilterComposer(
              $db: $db,
              $table: $db.subscriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $SubscriptionPlansOrderingComposer
    extends Composer<_$AppDatabase, SubscriptionPlans> {
  $SubscriptionPlansOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationValue => $composableBuilder(
      column: $table.durationValue,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get durationUnit => $composableBuilder(
      column: $table.durationUnit,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));
}

class $SubscriptionPlansAnnotationComposer
    extends Composer<_$AppDatabase, SubscriptionPlans> {
  $SubscriptionPlansAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get durationValue => $composableBuilder(
      column: $table.durationValue, builder: (column) => column);

  GeneratedColumn<String> get durationUnit => $composableBuilder(
      column: $table.durationUnit, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> subscriptionsRefs<T extends Object>(
      Expression<T> Function($SubscriptionsAnnotationComposer a) f) {
    final $SubscriptionsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.subscriptions,
        getReferencedColumn: (t) => t.planId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $SubscriptionsAnnotationComposer(
              $db: $db,
              $table: $db.subscriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $SubscriptionPlansTableManager extends RootTableManager<
    _$AppDatabase,
    SubscriptionPlans,
    SubscriptionPlan,
    $SubscriptionPlansFilterComposer,
    $SubscriptionPlansOrderingComposer,
    $SubscriptionPlansAnnotationComposer,
    $SubscriptionPlansCreateCompanionBuilder,
    $SubscriptionPlansUpdateCompanionBuilder,
    (SubscriptionPlan, $SubscriptionPlansReferences),
    SubscriptionPlan,
    PrefetchHooks Function({bool subscriptionsRefs})> {
  $SubscriptionPlansTableManager(_$AppDatabase db, SubscriptionPlans table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $SubscriptionPlansFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $SubscriptionPlansOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $SubscriptionPlansAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> durationValue = const Value.absent(),
            Value<String> durationUnit = const Value.absent(),
            Value<int> price = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
          }) =>
              SubscriptionPlansCompanion(
            id: id,
            name: name,
            durationValue: durationValue,
            durationUnit: durationUnit,
            price: price,
            description: description,
            isActive: isActive,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required int durationValue,
            required String durationUnit,
            required int price,
            Value<String?> description = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
          }) =>
              SubscriptionPlansCompanion.insert(
            id: id,
            name: name,
            durationValue: durationValue,
            durationUnit: durationUnit,
            price: price,
            description: description,
            isActive: isActive,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $SubscriptionPlansReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({subscriptionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (subscriptionsRefs) db.subscriptions
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (subscriptionsRefs)
                    await $_getPrefetchedData<SubscriptionPlan, SubscriptionPlans,
                            Subscription>(
                        currentTable: table,
                        referencedTable: $SubscriptionPlansReferences
                            ._subscriptionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $SubscriptionPlansReferences(db, table, p0)
                                .subscriptionsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.planId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $SubscriptionPlansProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    SubscriptionPlans,
    SubscriptionPlan,
    $SubscriptionPlansFilterComposer,
    $SubscriptionPlansOrderingComposer,
    $SubscriptionPlansAnnotationComposer,
    $SubscriptionPlansCreateCompanionBuilder,
    $SubscriptionPlansUpdateCompanionBuilder,
    (SubscriptionPlan, $SubscriptionPlansReferences),
    SubscriptionPlan,
    PrefetchHooks Function({bool subscriptionsRefs})>;
typedef $DailyRatesCreateCompanionBuilder = DailyRatesCompanion Function({
  Value<int> id,
  required String name,
  required int price,
  Value<bool> isActive,
});
typedef $DailyRatesUpdateCompanionBuilder = DailyRatesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> price,
  Value<bool> isActive,
});

final class $DailyRatesReferences
    extends BaseReferences<_$AppDatabase, DailyRates, DailyRate> {
  $DailyRatesReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<DailyVisits, List<DailyVisit>>
      _dailyVisitsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.dailyVisits,
          aliasName:
              $_aliasNameGenerator(db.dailyRates.id, db.dailyVisits.rateId));

  $DailyVisitsProcessedTableManager get dailyVisitsRefs {
    final manager = $DailyVisitsTableManager($_db, $_db.dailyVisits)
        .filter((f) => f.rateId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dailyVisitsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $DailyRatesFilterComposer extends Composer<_$AppDatabase, DailyRates> {
  $DailyRatesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  Expression<bool> dailyVisitsRefs(
      Expression<bool> Function($DailyVisitsFilterComposer f) f) {
    final $DailyVisitsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.dailyVisits,
        getReferencedColumn: (t) => t.rateId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $DailyVisitsFilterComposer(
              $db: $db,
              $table: $db.dailyVisits,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $DailyRatesOrderingComposer extends Composer<_$AppDatabase, DailyRates> {
  $DailyRatesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));
}

class $DailyRatesAnnotationComposer
    extends Composer<_$AppDatabase, DailyRates> {
  $DailyRatesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> dailyVisitsRefs<T extends Object>(
      Expression<T> Function($DailyVisitsAnnotationComposer a) f) {
    final $DailyVisitsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.dailyVisits,
        getReferencedColumn: (t) => t.rateId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $DailyVisitsAnnotationComposer(
              $db: $db,
              $table: $db.dailyVisits,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $DailyRatesTableManager extends RootTableManager<
    _$AppDatabase,
    DailyRates,
    DailyRate,
    $DailyRatesFilterComposer,
    $DailyRatesOrderingComposer,
    $DailyRatesAnnotationComposer,
    $DailyRatesCreateCompanionBuilder,
    $DailyRatesUpdateCompanionBuilder,
    (DailyRate, $DailyRatesReferences),
    DailyRate,
    PrefetchHooks Function({bool dailyVisitsRefs})> {
  $DailyRatesTableManager(_$AppDatabase db, DailyRates table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $DailyRatesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $DailyRatesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $DailyRatesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> price = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
          }) =>
              DailyRatesCompanion(
            id: id,
            name: name,
            price: price,
            isActive: isActive,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required int price,
            Value<bool> isActive = const Value.absent(),
          }) =>
              DailyRatesCompanion.insert(
            id: id,
            name: name,
            price: price,
            isActive: isActive,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $DailyRatesReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({dailyVisitsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (dailyVisitsRefs) db.dailyVisits],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (dailyVisitsRefs)
                    await $_getPrefetchedData<DailyRate, DailyRates,
                            DailyVisit>(
                        currentTable: table,
                        referencedTable:
                            $DailyRatesReferences._dailyVisitsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $DailyRatesReferences(db, table, p0)
                                .dailyVisitsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.rateId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $DailyRatesProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    DailyRates,
    DailyRate,
    $DailyRatesFilterComposer,
    $DailyRatesOrderingComposer,
    $DailyRatesAnnotationComposer,
    $DailyRatesCreateCompanionBuilder,
    $DailyRatesUpdateCompanionBuilder,
    (DailyRate, $DailyRatesReferences),
    DailyRate,
    PrefetchHooks Function({bool dailyVisitsRefs})>;
typedef $PaymentMethodsCreateCompanionBuilder = PaymentMethodsCompanion
    Function({
  Value<int> id,
  required String name,
  Value<bool> isCash,
  Value<bool> isActive,
  Value<String?> logoPath,
});
typedef $PaymentMethodsUpdateCompanionBuilder = PaymentMethodsCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<bool> isCash,
  Value<bool> isActive,
  Value<String?> logoPath,
});

final class $PaymentMethodsReferences
    extends BaseReferences<_$AppDatabase, PaymentMethods, PaymentMethod> {
  $PaymentMethodsReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<Payments, List<Payment>> _paymentsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.payments,
          aliasName:
              $_aliasNameGenerator(db.paymentMethods.id, db.payments.methodId));

  $PaymentsProcessedTableManager get paymentsRefs {
    final manager = $PaymentsTableManager($_db, $_db.payments)
        .filter((f) => f.methodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<Expenses, List<Expense>> _expensesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.expenses,
          aliasName:
              $_aliasNameGenerator(db.paymentMethods.id, db.expenses.methodId));

  $ExpensesProcessedTableManager get expensesRefs {
    final manager = $ExpensesTableManager($_db, $_db.expenses)
        .filter((f) => f.methodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $PaymentMethodsFilterComposer
    extends Composer<_$AppDatabase, PaymentMethods> {
  $PaymentMethodsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCash => $composableBuilder(
      column: $table.isCash, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get logoPath => $composableBuilder(
      column: $table.logoPath, builder: (column) => ColumnFilters(column));

  Expression<bool> paymentsRefs(
      Expression<bool> Function($PaymentsFilterComposer f) f) {
    final $PaymentsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.methodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsFilterComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> expensesRefs(
      Expression<bool> Function($ExpensesFilterComposer f) f) {
    final $ExpensesFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.methodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ExpensesFilterComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $PaymentMethodsOrderingComposer
    extends Composer<_$AppDatabase, PaymentMethods> {
  $PaymentMethodsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCash => $composableBuilder(
      column: $table.isCash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get logoPath => $composableBuilder(
      column: $table.logoPath, builder: (column) => ColumnOrderings(column));
}

class $PaymentMethodsAnnotationComposer
    extends Composer<_$AppDatabase, PaymentMethods> {
  $PaymentMethodsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isCash =>
      $composableBuilder(column: $table.isCash, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get logoPath =>
      $composableBuilder(column: $table.logoPath, builder: (column) => column);

  Expression<T> paymentsRefs<T extends Object>(
      Expression<T> Function($PaymentsAnnotationComposer a) f) {
    final $PaymentsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.methodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsAnnotationComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> expensesRefs<T extends Object>(
      Expression<T> Function($ExpensesAnnotationComposer a) f) {
    final $ExpensesAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.methodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ExpensesAnnotationComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $PaymentMethodsTableManager extends RootTableManager<
    _$AppDatabase,
    PaymentMethods,
    PaymentMethod,
    $PaymentMethodsFilterComposer,
    $PaymentMethodsOrderingComposer,
    $PaymentMethodsAnnotationComposer,
    $PaymentMethodsCreateCompanionBuilder,
    $PaymentMethodsUpdateCompanionBuilder,
    (PaymentMethod, $PaymentMethodsReferences),
    PaymentMethod,
    PrefetchHooks Function({bool paymentsRefs, bool expensesRefs})> {
  $PaymentMethodsTableManager(_$AppDatabase db, PaymentMethods table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PaymentMethodsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PaymentMethodsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PaymentMethodsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<bool> isCash = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<String?> logoPath = const Value.absent(),
          }) =>
              PaymentMethodsCompanion(
            id: id,
            name: name,
            isCash: isCash,
            isActive: isActive,
            logoPath: logoPath,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<bool> isCash = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<String?> logoPath = const Value.absent(),
          }) =>
              PaymentMethodsCompanion.insert(
            id: id,
            name: name,
            isCash: isCash,
            isActive: isActive,
            logoPath: logoPath,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $PaymentMethodsReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {paymentsRefs = false, expensesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (paymentsRefs) db.payments,
                if (expensesRefs) db.expenses
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (paymentsRefs)
                    await $_getPrefetchedData<PaymentMethod, PaymentMethods,
                            Payment>(
                        currentTable: table,
                        referencedTable:
                            $PaymentMethodsReferences._paymentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $PaymentMethodsReferences(db, table, p0)
                                .paymentsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.methodId == item.id),
                        typedResults: items),
                  if (expensesRefs)
                    await $_getPrefetchedData<PaymentMethod, PaymentMethods,
                            Expense>(
                        currentTable: table,
                        referencedTable:
                            $PaymentMethodsReferences._expensesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $PaymentMethodsReferences(db, table, p0)
                                .expensesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.methodId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $PaymentMethodsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    PaymentMethods,
    PaymentMethod,
    $PaymentMethodsFilterComposer,
    $PaymentMethodsOrderingComposer,
    $PaymentMethodsAnnotationComposer,
    $PaymentMethodsCreateCompanionBuilder,
    $PaymentMethodsUpdateCompanionBuilder,
    (PaymentMethod, $PaymentMethodsReferences),
    PaymentMethod,
    PrefetchHooks Function({bool paymentsRefs, bool expensesRefs})>;
typedef $PaymentsCreateCompanionBuilder = PaymentsCompanion Function({
  Value<int> id,
  required String transactionNumber,
  required String idempotencyKey,
  required String kind,
  required String purpose,
  required int amount,
  Value<int?> memberId,
  required int methodId,
  Value<int?> userId,
  Value<String?> externalReference,
  Value<int?> reversesPaymentId,
  Value<String?> reason,
  required DateTime createdAt,
});
typedef $PaymentsUpdateCompanionBuilder = PaymentsCompanion Function({
  Value<int> id,
  Value<String> transactionNumber,
  Value<String> idempotencyKey,
  Value<String> kind,
  Value<String> purpose,
  Value<int> amount,
  Value<int?> memberId,
  Value<int> methodId,
  Value<int?> userId,
  Value<String?> externalReference,
  Value<int?> reversesPaymentId,
  Value<String?> reason,
  Value<DateTime> createdAt,
});

final class $PaymentsReferences
    extends BaseReferences<_$AppDatabase, Payments, Payment> {
  $PaymentsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Members _memberIdTable(_$AppDatabase db) => db.members
      .createAlias($_aliasNameGenerator(db.payments.memberId, db.members.id));

  $MembersProcessedTableManager? get memberId {
    final $_column = $_itemColumn<int>('member_id');
    if ($_column == null) return null;
    final manager = $MembersTableManager($_db, $_db.members)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static PaymentMethods _methodIdTable(_$AppDatabase db) =>
      db.paymentMethods.createAlias(
          $_aliasNameGenerator(db.payments.methodId, db.paymentMethods.id));

  $PaymentMethodsProcessedTableManager get methodId {
    final $_column = $_itemColumn<int>('method_id')!;

    final manager = $PaymentMethodsTableManager($_db, $_db.paymentMethods)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_methodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static Users _userIdTable(_$AppDatabase db) => db.users
      .createAlias($_aliasNameGenerator(db.payments.userId, db.users.id));

  $UsersProcessedTableManager? get userId {
    final $_column = $_itemColumn<int>('user_id');
    if ($_column == null) return null;
    final manager = $UsersTableManager($_db, $_db.users)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<Subscriptions, List<Subscription>>
      _subscriptionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.subscriptions,
              aliasName: $_aliasNameGenerator(
                  db.payments.id, db.subscriptions.paymentId));

  $SubscriptionsProcessedTableManager get subscriptionsRefs {
    final manager = $SubscriptionsTableManager($_db, $_db.subscriptions)
        .filter((f) => f.paymentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_subscriptionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<DailyVisits, List<DailyVisit>>
      _dailyVisitsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.dailyVisits,
          aliasName:
              $_aliasNameGenerator(db.payments.id, db.dailyVisits.paymentId));

  $DailyVisitsProcessedTableManager get dailyVisitsRefs {
    final manager = $DailyVisitsTableManager($_db, $_db.dailyVisits)
        .filter((f) => f.paymentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dailyVisitsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<CashTransactions, List<CashTransaction>>
      _cashTransactionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.cashTransactions,
              aliasName: $_aliasNameGenerator(
                  db.payments.id, db.cashTransactions.paymentId));

  $CashTransactionsProcessedTableManager get cashTransactionsRefs {
    final manager = $CashTransactionsTableManager($_db, $_db.cashTransactions)
        .filter((f) => f.paymentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_cashTransactionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $PaymentsFilterComposer extends Composer<_$AppDatabase, Payments> {
  $PaymentsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transactionNumber => $composableBuilder(
      column: $table.transactionNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get purpose => $composableBuilder(
      column: $table.purpose, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get externalReference => $composableBuilder(
      column: $table.externalReference,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reversesPaymentId => $composableBuilder(
      column: $table.reversesPaymentId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $MembersFilterComposer get memberId {
    final $MembersFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersFilterComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentMethodsFilterComposer get methodId {
    final $PaymentMethodsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.methodId,
        referencedTable: $db.paymentMethods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentMethodsFilterComposer(
              $db: $db,
              $table: $db.paymentMethods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UsersFilterComposer get userId {
    final $UsersFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> subscriptionsRefs(
      Expression<bool> Function($SubscriptionsFilterComposer f) f) {
    final $SubscriptionsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.subscriptions,
        getReferencedColumn: (t) => t.paymentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $SubscriptionsFilterComposer(
              $db: $db,
              $table: $db.subscriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> dailyVisitsRefs(
      Expression<bool> Function($DailyVisitsFilterComposer f) f) {
    final $DailyVisitsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.dailyVisits,
        getReferencedColumn: (t) => t.paymentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $DailyVisitsFilterComposer(
              $db: $db,
              $table: $db.dailyVisits,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> cashTransactionsRefs(
      Expression<bool> Function($CashTransactionsFilterComposer f) f) {
    final $CashTransactionsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cashTransactions,
        getReferencedColumn: (t) => t.paymentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $CashTransactionsFilterComposer(
              $db: $db,
              $table: $db.cashTransactions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $PaymentsOrderingComposer extends Composer<_$AppDatabase, Payments> {
  $PaymentsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transactionNumber => $composableBuilder(
      column: $table.transactionNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get purpose => $composableBuilder(
      column: $table.purpose, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get externalReference => $composableBuilder(
      column: $table.externalReference,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reversesPaymentId => $composableBuilder(
      column: $table.reversesPaymentId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $MembersOrderingComposer get memberId {
    final $MembersOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersOrderingComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentMethodsOrderingComposer get methodId {
    final $PaymentMethodsOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.methodId,
        referencedTable: $db.paymentMethods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentMethodsOrderingComposer(
              $db: $db,
              $table: $db.paymentMethods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UsersOrderingComposer get userId {
    final $UsersOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $PaymentsAnnotationComposer extends Composer<_$AppDatabase, Payments> {
  $PaymentsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get transactionNumber => $composableBuilder(
      column: $table.transactionNumber, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get purpose =>
      $composableBuilder(column: $table.purpose, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get externalReference => $composableBuilder(
      column: $table.externalReference, builder: (column) => column);

  GeneratedColumn<int> get reversesPaymentId => $composableBuilder(
      column: $table.reversesPaymentId, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $MembersAnnotationComposer get memberId {
    final $MembersAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersAnnotationComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentMethodsAnnotationComposer get methodId {
    final $PaymentMethodsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.methodId,
        referencedTable: $db.paymentMethods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentMethodsAnnotationComposer(
              $db: $db,
              $table: $db.paymentMethods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UsersAnnotationComposer get userId {
    final $UsersAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> subscriptionsRefs<T extends Object>(
      Expression<T> Function($SubscriptionsAnnotationComposer a) f) {
    final $SubscriptionsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.subscriptions,
        getReferencedColumn: (t) => t.paymentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $SubscriptionsAnnotationComposer(
              $db: $db,
              $table: $db.subscriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> dailyVisitsRefs<T extends Object>(
      Expression<T> Function($DailyVisitsAnnotationComposer a) f) {
    final $DailyVisitsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.dailyVisits,
        getReferencedColumn: (t) => t.paymentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $DailyVisitsAnnotationComposer(
              $db: $db,
              $table: $db.dailyVisits,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> cashTransactionsRefs<T extends Object>(
      Expression<T> Function($CashTransactionsAnnotationComposer a) f) {
    final $CashTransactionsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cashTransactions,
        getReferencedColumn: (t) => t.paymentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $CashTransactionsAnnotationComposer(
              $db: $db,
              $table: $db.cashTransactions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $PaymentsTableManager extends RootTableManager<
    _$AppDatabase,
    Payments,
    Payment,
    $PaymentsFilterComposer,
    $PaymentsOrderingComposer,
    $PaymentsAnnotationComposer,
    $PaymentsCreateCompanionBuilder,
    $PaymentsUpdateCompanionBuilder,
    (Payment, $PaymentsReferences),
    Payment,
    PrefetchHooks Function(
        {bool memberId,
        bool methodId,
        bool userId,
        bool subscriptionsRefs,
        bool dailyVisitsRefs,
        bool cashTransactionsRefs})> {
  $PaymentsTableManager(_$AppDatabase db, Payments table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PaymentsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PaymentsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PaymentsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> transactionNumber = const Value.absent(),
            Value<String> idempotencyKey = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String> purpose = const Value.absent(),
            Value<int> amount = const Value.absent(),
            Value<int?> memberId = const Value.absent(),
            Value<int> methodId = const Value.absent(),
            Value<int?> userId = const Value.absent(),
            Value<String?> externalReference = const Value.absent(),
            Value<int?> reversesPaymentId = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              PaymentsCompanion(
            id: id,
            transactionNumber: transactionNumber,
            idempotencyKey: idempotencyKey,
            kind: kind,
            purpose: purpose,
            amount: amount,
            memberId: memberId,
            methodId: methodId,
            userId: userId,
            externalReference: externalReference,
            reversesPaymentId: reversesPaymentId,
            reason: reason,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String transactionNumber,
            required String idempotencyKey,
            required String kind,
            required String purpose,
            required int amount,
            Value<int?> memberId = const Value.absent(),
            required int methodId,
            Value<int?> userId = const Value.absent(),
            Value<String?> externalReference = const Value.absent(),
            Value<int?> reversesPaymentId = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            required DateTime createdAt,
          }) =>
              PaymentsCompanion.insert(
            id: id,
            transactionNumber: transactionNumber,
            idempotencyKey: idempotencyKey,
            kind: kind,
            purpose: purpose,
            amount: amount,
            memberId: memberId,
            methodId: methodId,
            userId: userId,
            externalReference: externalReference,
            reversesPaymentId: reversesPaymentId,
            reason: reason,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $PaymentsReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {memberId = false,
              methodId = false,
              userId = false,
              subscriptionsRefs = false,
              dailyVisitsRefs = false,
              cashTransactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (subscriptionsRefs) db.subscriptions,
                if (dailyVisitsRefs) db.dailyVisits,
                if (cashTransactionsRefs) db.cashTransactions
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (memberId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.memberId,
                    referencedTable: $PaymentsReferences._memberIdTable(db),
                    referencedColumn: $PaymentsReferences._memberIdTable(db).id,
                  ) as T;
                }
                if (methodId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.methodId,
                    referencedTable: $PaymentsReferences._methodIdTable(db),
                    referencedColumn: $PaymentsReferences._methodIdTable(db).id,
                  ) as T;
                }
                if (userId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userId,
                    referencedTable: $PaymentsReferences._userIdTable(db),
                    referencedColumn: $PaymentsReferences._userIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (subscriptionsRefs)
                    await $_getPrefetchedData<Payment, Payments, Subscription>(
                        currentTable: table,
                        referencedTable:
                            $PaymentsReferences._subscriptionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $PaymentsReferences(db, table, p0)
                                .subscriptionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.paymentId == item.id),
                        typedResults: items),
                  if (dailyVisitsRefs)
                    await $_getPrefetchedData<Payment, Payments, DailyVisit>(
                        currentTable: table,
                        referencedTable:
                            $PaymentsReferences._dailyVisitsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $PaymentsReferences(db, table, p0).dailyVisitsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.paymentId == item.id),
                        typedResults: items),
                  if (cashTransactionsRefs)
                    await $_getPrefetchedData<Payment, Payments,
                            CashTransaction>(
                        currentTable: table,
                        referencedTable:
                            $PaymentsReferences._cashTransactionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $PaymentsReferences(db, table, p0)
                                .cashTransactionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.paymentId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $PaymentsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    Payments,
    Payment,
    $PaymentsFilterComposer,
    $PaymentsOrderingComposer,
    $PaymentsAnnotationComposer,
    $PaymentsCreateCompanionBuilder,
    $PaymentsUpdateCompanionBuilder,
    (Payment, $PaymentsReferences),
    Payment,
    PrefetchHooks Function(
        {bool memberId,
        bool methodId,
        bool userId,
        bool subscriptionsRefs,
        bool dailyVisitsRefs,
        bool cashTransactionsRefs})>;
typedef $SubscriptionsCreateCompanionBuilder = SubscriptionsCompanion Function({
  Value<int> id,
  required int memberId,
  required int planId,
  required int paymentId,
  required int price,
  required String startDate,
  required String endDate,
  Value<String> status,
  required DateTime createdAt,
  Value<String?> suspendedOn,
});
typedef $SubscriptionsUpdateCompanionBuilder = SubscriptionsCompanion Function({
  Value<int> id,
  Value<int> memberId,
  Value<int> planId,
  Value<int> paymentId,
  Value<int> price,
  Value<String> startDate,
  Value<String> endDate,
  Value<String> status,
  Value<DateTime> createdAt,
  Value<String?> suspendedOn,
});

final class $SubscriptionsReferences
    extends BaseReferences<_$AppDatabase, Subscriptions, Subscription> {
  $SubscriptionsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Members _memberIdTable(_$AppDatabase db) => db.members.createAlias(
      $_aliasNameGenerator(db.subscriptions.memberId, db.members.id));

  $MembersProcessedTableManager get memberId {
    final $_column = $_itemColumn<int>('member_id')!;

    final manager = $MembersTableManager($_db, $_db.members)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static SubscriptionPlans _planIdTable(_$AppDatabase db) =>
      db.subscriptionPlans.createAlias($_aliasNameGenerator(
          db.subscriptions.planId, db.subscriptionPlans.id));

  $SubscriptionPlansProcessedTableManager get planId {
    final $_column = $_itemColumn<int>('plan_id')!;

    final manager = $SubscriptionPlansTableManager($_db, $_db.subscriptionPlans)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static Payments _paymentIdTable(_$AppDatabase db) => db.payments.createAlias(
      $_aliasNameGenerator(db.subscriptions.paymentId, db.payments.id));

  $PaymentsProcessedTableManager get paymentId {
    final $_column = $_itemColumn<int>('payment_id')!;

    final manager = $PaymentsTableManager($_db, $_db.payments)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_paymentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $SubscriptionsFilterComposer
    extends Composer<_$AppDatabase, Subscriptions> {
  $SubscriptionsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get suspendedOn => $composableBuilder(
      column: $table.suspendedOn, builder: (column) => ColumnFilters(column));

  $MembersFilterComposer get memberId {
    final $MembersFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersFilterComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $SubscriptionPlansFilterComposer get planId {
    final $SubscriptionPlansFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.planId,
        referencedTable: $db.subscriptionPlans,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $SubscriptionPlansFilterComposer(
              $db: $db,
              $table: $db.subscriptionPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentsFilterComposer get paymentId {
    final $PaymentsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsFilterComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $SubscriptionsOrderingComposer
    extends Composer<_$AppDatabase, Subscriptions> {
  $SubscriptionsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get suspendedOn => $composableBuilder(
      column: $table.suspendedOn, builder: (column) => ColumnOrderings(column));

  $MembersOrderingComposer get memberId {
    final $MembersOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersOrderingComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $SubscriptionPlansOrderingComposer get planId {
    final $SubscriptionPlansOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.planId,
        referencedTable: $db.subscriptionPlans,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $SubscriptionPlansOrderingComposer(
              $db: $db,
              $table: $db.subscriptionPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentsOrderingComposer get paymentId {
    final $PaymentsOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsOrderingComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $SubscriptionsAnnotationComposer
    extends Composer<_$AppDatabase, Subscriptions> {
  $SubscriptionsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get suspendedOn => $composableBuilder(
      column: $table.suspendedOn, builder: (column) => column);

  $MembersAnnotationComposer get memberId {
    final $MembersAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersAnnotationComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $SubscriptionPlansAnnotationComposer get planId {
    final $SubscriptionPlansAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.planId,
        referencedTable: $db.subscriptionPlans,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $SubscriptionPlansAnnotationComposer(
              $db: $db,
              $table: $db.subscriptionPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentsAnnotationComposer get paymentId {
    final $PaymentsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsAnnotationComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $SubscriptionsTableManager extends RootTableManager<
    _$AppDatabase,
    Subscriptions,
    Subscription,
    $SubscriptionsFilterComposer,
    $SubscriptionsOrderingComposer,
    $SubscriptionsAnnotationComposer,
    $SubscriptionsCreateCompanionBuilder,
    $SubscriptionsUpdateCompanionBuilder,
    (Subscription, $SubscriptionsReferences),
    Subscription,
    PrefetchHooks Function({bool memberId, bool planId, bool paymentId})> {
  $SubscriptionsTableManager(_$AppDatabase db, Subscriptions table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $SubscriptionsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $SubscriptionsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $SubscriptionsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> memberId = const Value.absent(),
            Value<int> planId = const Value.absent(),
            Value<int> paymentId = const Value.absent(),
            Value<int> price = const Value.absent(),
            Value<String> startDate = const Value.absent(),
            Value<String> endDate = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String?> suspendedOn = const Value.absent(),
          }) =>
              SubscriptionsCompanion(
            id: id,
            memberId: memberId,
            planId: planId,
            paymentId: paymentId,
            price: price,
            startDate: startDate,
            endDate: endDate,
            status: status,
            createdAt: createdAt,
            suspendedOn: suspendedOn,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int memberId,
            required int planId,
            required int paymentId,
            required int price,
            required String startDate,
            required String endDate,
            Value<String> status = const Value.absent(),
            required DateTime createdAt,
            Value<String?> suspendedOn = const Value.absent(),
          }) =>
              SubscriptionsCompanion.insert(
            id: id,
            memberId: memberId,
            planId: planId,
            paymentId: paymentId,
            price: price,
            startDate: startDate,
            endDate: endDate,
            status: status,
            createdAt: createdAt,
            suspendedOn: suspendedOn,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $SubscriptionsReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {memberId = false, planId = false, paymentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (memberId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.memberId,
                    referencedTable:
                        $SubscriptionsReferences._memberIdTable(db),
                    referencedColumn:
                        $SubscriptionsReferences._memberIdTable(db).id,
                  ) as T;
                }
                if (planId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.planId,
                    referencedTable: $SubscriptionsReferences._planIdTable(db),
                    referencedColumn:
                        $SubscriptionsReferences._planIdTable(db).id,
                  ) as T;
                }
                if (paymentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.paymentId,
                    referencedTable:
                        $SubscriptionsReferences._paymentIdTable(db),
                    referencedColumn:
                        $SubscriptionsReferences._paymentIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $SubscriptionsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    Subscriptions,
    Subscription,
    $SubscriptionsFilterComposer,
    $SubscriptionsOrderingComposer,
    $SubscriptionsAnnotationComposer,
    $SubscriptionsCreateCompanionBuilder,
    $SubscriptionsUpdateCompanionBuilder,
    (Subscription, $SubscriptionsReferences),
    Subscription,
    PrefetchHooks Function({bool memberId, bool planId, bool paymentId})>;
typedef $MembershipCardsCreateCompanionBuilder = MembershipCardsCompanion
    Function({
  Value<int> id,
  required int memberId,
  required String cardNumber,
  required String token,
  Value<String> status,
  required DateTime issuedAt,
  Value<DateTime?> revokedAt,
});
typedef $MembershipCardsUpdateCompanionBuilder = MembershipCardsCompanion
    Function({
  Value<int> id,
  Value<int> memberId,
  Value<String> cardNumber,
  Value<String> token,
  Value<String> status,
  Value<DateTime> issuedAt,
  Value<DateTime?> revokedAt,
});

final class $MembershipCardsReferences
    extends BaseReferences<_$AppDatabase, MembershipCards, MembershipCard> {
  $MembershipCardsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Members _memberIdTable(_$AppDatabase db) => db.members.createAlias(
      $_aliasNameGenerator(db.membershipCards.memberId, db.members.id));

  $MembersProcessedTableManager get memberId {
    final $_column = $_itemColumn<int>('member_id')!;

    final manager = $MembersTableManager($_db, $_db.members)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<AttendanceLogs, List<AttendanceLog>>
      _attendanceLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.attendanceLogs,
              aliasName: $_aliasNameGenerator(
                  db.membershipCards.id, db.attendanceLogs.cardId));

  $AttendanceLogsProcessedTableManager get attendanceLogsRefs {
    final manager = $AttendanceLogsTableManager($_db, $_db.attendanceLogs)
        .filter((f) => f.cardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_attendanceLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $MembershipCardsFilterComposer
    extends Composer<_$AppDatabase, MembershipCards> {
  $MembershipCardsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cardNumber => $composableBuilder(
      column: $table.cardNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get token => $composableBuilder(
      column: $table.token, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get issuedAt => $composableBuilder(
      column: $table.issuedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get revokedAt => $composableBuilder(
      column: $table.revokedAt, builder: (column) => ColumnFilters(column));

  $MembersFilterComposer get memberId {
    final $MembersFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersFilterComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> attendanceLogsRefs(
      Expression<bool> Function($AttendanceLogsFilterComposer f) f) {
    final $AttendanceLogsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attendanceLogs,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $AttendanceLogsFilterComposer(
              $db: $db,
              $table: $db.attendanceLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $MembershipCardsOrderingComposer
    extends Composer<_$AppDatabase, MembershipCards> {
  $MembershipCardsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cardNumber => $composableBuilder(
      column: $table.cardNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get token => $composableBuilder(
      column: $table.token, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get issuedAt => $composableBuilder(
      column: $table.issuedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get revokedAt => $composableBuilder(
      column: $table.revokedAt, builder: (column) => ColumnOrderings(column));

  $MembersOrderingComposer get memberId {
    final $MembersOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersOrderingComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $MembershipCardsAnnotationComposer
    extends Composer<_$AppDatabase, MembershipCards> {
  $MembershipCardsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cardNumber => $composableBuilder(
      column: $table.cardNumber, builder: (column) => column);

  GeneratedColumn<String> get token =>
      $composableBuilder(column: $table.token, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get issuedAt =>
      $composableBuilder(column: $table.issuedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get revokedAt =>
      $composableBuilder(column: $table.revokedAt, builder: (column) => column);

  $MembersAnnotationComposer get memberId {
    final $MembersAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersAnnotationComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> attendanceLogsRefs<T extends Object>(
      Expression<T> Function($AttendanceLogsAnnotationComposer a) f) {
    final $AttendanceLogsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attendanceLogs,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $AttendanceLogsAnnotationComposer(
              $db: $db,
              $table: $db.attendanceLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $MembershipCardsTableManager extends RootTableManager<
    _$AppDatabase,
    MembershipCards,
    MembershipCard,
    $MembershipCardsFilterComposer,
    $MembershipCardsOrderingComposer,
    $MembershipCardsAnnotationComposer,
    $MembershipCardsCreateCompanionBuilder,
    $MembershipCardsUpdateCompanionBuilder,
    (MembershipCard, $MembershipCardsReferences),
    MembershipCard,
    PrefetchHooks Function({bool memberId, bool attendanceLogsRefs})> {
  $MembershipCardsTableManager(_$AppDatabase db, MembershipCards table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MembershipCardsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MembershipCardsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MembershipCardsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> memberId = const Value.absent(),
            Value<String> cardNumber = const Value.absent(),
            Value<String> token = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> issuedAt = const Value.absent(),
            Value<DateTime?> revokedAt = const Value.absent(),
          }) =>
              MembershipCardsCompanion(
            id: id,
            memberId: memberId,
            cardNumber: cardNumber,
            token: token,
            status: status,
            issuedAt: issuedAt,
            revokedAt: revokedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int memberId,
            required String cardNumber,
            required String token,
            Value<String> status = const Value.absent(),
            required DateTime issuedAt,
            Value<DateTime?> revokedAt = const Value.absent(),
          }) =>
              MembershipCardsCompanion.insert(
            id: id,
            memberId: memberId,
            cardNumber: cardNumber,
            token: token,
            status: status,
            issuedAt: issuedAt,
            revokedAt: revokedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $MembershipCardsReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {memberId = false, attendanceLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (attendanceLogsRefs) db.attendanceLogs
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (memberId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.memberId,
                    referencedTable:
                        $MembershipCardsReferences._memberIdTable(db),
                    referencedColumn:
                        $MembershipCardsReferences._memberIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (attendanceLogsRefs)
                    await $_getPrefetchedData<MembershipCard, MembershipCards,
                            AttendanceLog>(
                        currentTable: table,
                        referencedTable: $MembershipCardsReferences
                            ._attendanceLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $MembershipCardsReferences(db, table, p0)
                                .attendanceLogsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.cardId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $MembershipCardsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    MembershipCards,
    MembershipCard,
    $MembershipCardsFilterComposer,
    $MembershipCardsOrderingComposer,
    $MembershipCardsAnnotationComposer,
    $MembershipCardsCreateCompanionBuilder,
    $MembershipCardsUpdateCompanionBuilder,
    (MembershipCard, $MembershipCardsReferences),
    MembershipCard,
    PrefetchHooks Function({bool memberId, bool attendanceLogsRefs})>;
typedef $DailyVisitsCreateCompanionBuilder = DailyVisitsCompanion Function({
  Value<int> id,
  required String receiptNumber,
  Value<String?> clientName,
  Value<String?> clientPhone,
  required int rateId,
  required int paymentId,
  required DateTime createdAt,
});
typedef $DailyVisitsUpdateCompanionBuilder = DailyVisitsCompanion Function({
  Value<int> id,
  Value<String> receiptNumber,
  Value<String?> clientName,
  Value<String?> clientPhone,
  Value<int> rateId,
  Value<int> paymentId,
  Value<DateTime> createdAt,
});

final class $DailyVisitsReferences
    extends BaseReferences<_$AppDatabase, DailyVisits, DailyVisit> {
  $DailyVisitsReferences(super.$_db, super.$_table, super.$_typedResult);

  static DailyRates _rateIdTable(_$AppDatabase db) => db.dailyRates.createAlias(
      $_aliasNameGenerator(db.dailyVisits.rateId, db.dailyRates.id));

  $DailyRatesProcessedTableManager get rateId {
    final $_column = $_itemColumn<int>('rate_id')!;

    final manager = $DailyRatesTableManager($_db, $_db.dailyRates)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rateIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static Payments _paymentIdTable(_$AppDatabase db) => db.payments.createAlias(
      $_aliasNameGenerator(db.dailyVisits.paymentId, db.payments.id));

  $PaymentsProcessedTableManager get paymentId {
    final $_column = $_itemColumn<int>('payment_id')!;

    final manager = $PaymentsTableManager($_db, $_db.payments)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_paymentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<AttendanceLogs, List<AttendanceLog>>
      _attendanceLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.attendanceLogs,
              aliasName: $_aliasNameGenerator(
                  db.dailyVisits.id, db.attendanceLogs.dailyVisitId));

  $AttendanceLogsProcessedTableManager get attendanceLogsRefs {
    final manager = $AttendanceLogsTableManager($_db, $_db.attendanceLogs)
        .filter((f) => f.dailyVisitId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_attendanceLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $DailyVisitsFilterComposer extends Composer<_$AppDatabase, DailyVisits> {
  $DailyVisitsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get receiptNumber => $composableBuilder(
      column: $table.receiptNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clientName => $composableBuilder(
      column: $table.clientName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clientPhone => $composableBuilder(
      column: $table.clientPhone, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $DailyRatesFilterComposer get rateId {
    final $DailyRatesFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rateId,
        referencedTable: $db.dailyRates,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $DailyRatesFilterComposer(
              $db: $db,
              $table: $db.dailyRates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentsFilterComposer get paymentId {
    final $PaymentsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsFilterComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> attendanceLogsRefs(
      Expression<bool> Function($AttendanceLogsFilterComposer f) f) {
    final $AttendanceLogsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attendanceLogs,
        getReferencedColumn: (t) => t.dailyVisitId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $AttendanceLogsFilterComposer(
              $db: $db,
              $table: $db.attendanceLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $DailyVisitsOrderingComposer
    extends Composer<_$AppDatabase, DailyVisits> {
  $DailyVisitsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get receiptNumber => $composableBuilder(
      column: $table.receiptNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clientName => $composableBuilder(
      column: $table.clientName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clientPhone => $composableBuilder(
      column: $table.clientPhone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $DailyRatesOrderingComposer get rateId {
    final $DailyRatesOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rateId,
        referencedTable: $db.dailyRates,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $DailyRatesOrderingComposer(
              $db: $db,
              $table: $db.dailyRates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentsOrderingComposer get paymentId {
    final $PaymentsOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsOrderingComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $DailyVisitsAnnotationComposer
    extends Composer<_$AppDatabase, DailyVisits> {
  $DailyVisitsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get receiptNumber => $composableBuilder(
      column: $table.receiptNumber, builder: (column) => column);

  GeneratedColumn<String> get clientName => $composableBuilder(
      column: $table.clientName, builder: (column) => column);

  GeneratedColumn<String> get clientPhone => $composableBuilder(
      column: $table.clientPhone, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $DailyRatesAnnotationComposer get rateId {
    final $DailyRatesAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rateId,
        referencedTable: $db.dailyRates,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $DailyRatesAnnotationComposer(
              $db: $db,
              $table: $db.dailyRates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentsAnnotationComposer get paymentId {
    final $PaymentsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsAnnotationComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> attendanceLogsRefs<T extends Object>(
      Expression<T> Function($AttendanceLogsAnnotationComposer a) f) {
    final $AttendanceLogsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attendanceLogs,
        getReferencedColumn: (t) => t.dailyVisitId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $AttendanceLogsAnnotationComposer(
              $db: $db,
              $table: $db.attendanceLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $DailyVisitsTableManager extends RootTableManager<
    _$AppDatabase,
    DailyVisits,
    DailyVisit,
    $DailyVisitsFilterComposer,
    $DailyVisitsOrderingComposer,
    $DailyVisitsAnnotationComposer,
    $DailyVisitsCreateCompanionBuilder,
    $DailyVisitsUpdateCompanionBuilder,
    (DailyVisit, $DailyVisitsReferences),
    DailyVisit,
    PrefetchHooks Function(
        {bool rateId, bool paymentId, bool attendanceLogsRefs})> {
  $DailyVisitsTableManager(_$AppDatabase db, DailyVisits table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $DailyVisitsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $DailyVisitsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $DailyVisitsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> receiptNumber = const Value.absent(),
            Value<String?> clientName = const Value.absent(),
            Value<String?> clientPhone = const Value.absent(),
            Value<int> rateId = const Value.absent(),
            Value<int> paymentId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              DailyVisitsCompanion(
            id: id,
            receiptNumber: receiptNumber,
            clientName: clientName,
            clientPhone: clientPhone,
            rateId: rateId,
            paymentId: paymentId,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String receiptNumber,
            Value<String?> clientName = const Value.absent(),
            Value<String?> clientPhone = const Value.absent(),
            required int rateId,
            required int paymentId,
            required DateTime createdAt,
          }) =>
              DailyVisitsCompanion.insert(
            id: id,
            receiptNumber: receiptNumber,
            clientName: clientName,
            clientPhone: clientPhone,
            rateId: rateId,
            paymentId: paymentId,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $DailyVisitsReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {rateId = false, paymentId = false, attendanceLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (attendanceLogsRefs) db.attendanceLogs
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (rateId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.rateId,
                    referencedTable: $DailyVisitsReferences._rateIdTable(db),
                    referencedColumn:
                        $DailyVisitsReferences._rateIdTable(db).id,
                  ) as T;
                }
                if (paymentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.paymentId,
                    referencedTable: $DailyVisitsReferences._paymentIdTable(db),
                    referencedColumn:
                        $DailyVisitsReferences._paymentIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (attendanceLogsRefs)
                    await $_getPrefetchedData<DailyVisit, DailyVisits,
                            AttendanceLog>(
                        currentTable: table,
                        referencedTable:
                            $DailyVisitsReferences._attendanceLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $DailyVisitsReferences(db, table, p0)
                                .attendanceLogsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.dailyVisitId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $DailyVisitsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    DailyVisits,
    DailyVisit,
    $DailyVisitsFilterComposer,
    $DailyVisitsOrderingComposer,
    $DailyVisitsAnnotationComposer,
    $DailyVisitsCreateCompanionBuilder,
    $DailyVisitsUpdateCompanionBuilder,
    (DailyVisit, $DailyVisitsReferences),
    DailyVisit,
    PrefetchHooks Function(
        {bool rateId, bool paymentId, bool attendanceLogsRefs})>;
typedef $AttendanceLogsCreateCompanionBuilder = AttendanceLogsCompanion
    Function({
  Value<int> id,
  Value<int?> memberId,
  Value<int?> cardId,
  Value<int?> dailyVisitId,
  required String result,
  required String deviceId,
  required DateTime scannedAt,
});
typedef $AttendanceLogsUpdateCompanionBuilder = AttendanceLogsCompanion
    Function({
  Value<int> id,
  Value<int?> memberId,
  Value<int?> cardId,
  Value<int?> dailyVisitId,
  Value<String> result,
  Value<String> deviceId,
  Value<DateTime> scannedAt,
});

final class $AttendanceLogsReferences
    extends BaseReferences<_$AppDatabase, AttendanceLogs, AttendanceLog> {
  $AttendanceLogsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Members _memberIdTable(_$AppDatabase db) => db.members.createAlias(
      $_aliasNameGenerator(db.attendanceLogs.memberId, db.members.id));

  $MembersProcessedTableManager? get memberId {
    final $_column = $_itemColumn<int>('member_id');
    if ($_column == null) return null;
    final manager = $MembersTableManager($_db, $_db.members)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MembershipCards _cardIdTable(_$AppDatabase db) =>
      db.membershipCards.createAlias($_aliasNameGenerator(
          db.attendanceLogs.cardId, db.membershipCards.id));

  $MembershipCardsProcessedTableManager? get cardId {
    final $_column = $_itemColumn<int>('card_id');
    if ($_column == null) return null;
    final manager = $MembershipCardsTableManager($_db, $_db.membershipCards)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static DailyVisits _dailyVisitIdTable(_$AppDatabase db) =>
      db.dailyVisits.createAlias($_aliasNameGenerator(
          db.attendanceLogs.dailyVisitId, db.dailyVisits.id));

  $DailyVisitsProcessedTableManager? get dailyVisitId {
    final $_column = $_itemColumn<int>('daily_visit_id');
    if ($_column == null) return null;
    final manager = $DailyVisitsTableManager($_db, $_db.dailyVisits)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dailyVisitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $AttendanceLogsFilterComposer
    extends Composer<_$AppDatabase, AttendanceLogs> {
  $AttendanceLogsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get result => $composableBuilder(
      column: $table.result, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get scannedAt => $composableBuilder(
      column: $table.scannedAt, builder: (column) => ColumnFilters(column));

  $MembersFilterComposer get memberId {
    final $MembersFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersFilterComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $MembershipCardsFilterComposer get cardId {
    final $MembershipCardsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.membershipCards,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembershipCardsFilterComposer(
              $db: $db,
              $table: $db.membershipCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $DailyVisitsFilterComposer get dailyVisitId {
    final $DailyVisitsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.dailyVisitId,
        referencedTable: $db.dailyVisits,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $DailyVisitsFilterComposer(
              $db: $db,
              $table: $db.dailyVisits,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $AttendanceLogsOrderingComposer
    extends Composer<_$AppDatabase, AttendanceLogs> {
  $AttendanceLogsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get result => $composableBuilder(
      column: $table.result, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get scannedAt => $composableBuilder(
      column: $table.scannedAt, builder: (column) => ColumnOrderings(column));

  $MembersOrderingComposer get memberId {
    final $MembersOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersOrderingComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $MembershipCardsOrderingComposer get cardId {
    final $MembershipCardsOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.membershipCards,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembershipCardsOrderingComposer(
              $db: $db,
              $table: $db.membershipCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $DailyVisitsOrderingComposer get dailyVisitId {
    final $DailyVisitsOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.dailyVisitId,
        referencedTable: $db.dailyVisits,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $DailyVisitsOrderingComposer(
              $db: $db,
              $table: $db.dailyVisits,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $AttendanceLogsAnnotationComposer
    extends Composer<_$AppDatabase, AttendanceLogs> {
  $AttendanceLogsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get scannedAt =>
      $composableBuilder(column: $table.scannedAt, builder: (column) => column);

  $MembersAnnotationComposer get memberId {
    final $MembersAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.memberId,
        referencedTable: $db.members,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembersAnnotationComposer(
              $db: $db,
              $table: $db.members,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $MembershipCardsAnnotationComposer get cardId {
    final $MembershipCardsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.membershipCards,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $MembershipCardsAnnotationComposer(
              $db: $db,
              $table: $db.membershipCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $DailyVisitsAnnotationComposer get dailyVisitId {
    final $DailyVisitsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.dailyVisitId,
        referencedTable: $db.dailyVisits,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $DailyVisitsAnnotationComposer(
              $db: $db,
              $table: $db.dailyVisits,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $AttendanceLogsTableManager extends RootTableManager<
    _$AppDatabase,
    AttendanceLogs,
    AttendanceLog,
    $AttendanceLogsFilterComposer,
    $AttendanceLogsOrderingComposer,
    $AttendanceLogsAnnotationComposer,
    $AttendanceLogsCreateCompanionBuilder,
    $AttendanceLogsUpdateCompanionBuilder,
    (AttendanceLog, $AttendanceLogsReferences),
    AttendanceLog,
    PrefetchHooks Function({bool memberId, bool cardId, bool dailyVisitId})> {
  $AttendanceLogsTableManager(_$AppDatabase db, AttendanceLogs table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $AttendanceLogsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $AttendanceLogsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $AttendanceLogsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> memberId = const Value.absent(),
            Value<int?> cardId = const Value.absent(),
            Value<int?> dailyVisitId = const Value.absent(),
            Value<String> result = const Value.absent(),
            Value<String> deviceId = const Value.absent(),
            Value<DateTime> scannedAt = const Value.absent(),
          }) =>
              AttendanceLogsCompanion(
            id: id,
            memberId: memberId,
            cardId: cardId,
            dailyVisitId: dailyVisitId,
            result: result,
            deviceId: deviceId,
            scannedAt: scannedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> memberId = const Value.absent(),
            Value<int?> cardId = const Value.absent(),
            Value<int?> dailyVisitId = const Value.absent(),
            required String result,
            required String deviceId,
            required DateTime scannedAt,
          }) =>
              AttendanceLogsCompanion.insert(
            id: id,
            memberId: memberId,
            cardId: cardId,
            dailyVisitId: dailyVisitId,
            result: result,
            deviceId: deviceId,
            scannedAt: scannedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $AttendanceLogsReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {memberId = false, cardId = false, dailyVisitId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (memberId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.memberId,
                    referencedTable:
                        $AttendanceLogsReferences._memberIdTable(db),
                    referencedColumn:
                        $AttendanceLogsReferences._memberIdTable(db).id,
                  ) as T;
                }
                if (cardId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.cardId,
                    referencedTable: $AttendanceLogsReferences._cardIdTable(db),
                    referencedColumn:
                        $AttendanceLogsReferences._cardIdTable(db).id,
                  ) as T;
                }
                if (dailyVisitId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.dailyVisitId,
                    referencedTable:
                        $AttendanceLogsReferences._dailyVisitIdTable(db),
                    referencedColumn:
                        $AttendanceLogsReferences._dailyVisitIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $AttendanceLogsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    AttendanceLogs,
    AttendanceLog,
    $AttendanceLogsFilterComposer,
    $AttendanceLogsOrderingComposer,
    $AttendanceLogsAnnotationComposer,
    $AttendanceLogsCreateCompanionBuilder,
    $AttendanceLogsUpdateCompanionBuilder,
    (AttendanceLog, $AttendanceLogsReferences),
    AttendanceLog,
    PrefetchHooks Function({bool memberId, bool cardId, bool dailyVisitId})>;
typedef $ExpensesCreateCompanionBuilder = ExpensesCompanion Function({
  Value<int> id,
  required String label,
  required int amount,
  required String category,
  required int methodId,
  required String spentOn,
  Value<String?> note,
  Value<String?> attachmentPath,
  Value<DateTime?> cancelledAt,
  Value<String?> cancelReason,
});
typedef $ExpensesUpdateCompanionBuilder = ExpensesCompanion Function({
  Value<int> id,
  Value<String> label,
  Value<int> amount,
  Value<String> category,
  Value<int> methodId,
  Value<String> spentOn,
  Value<String?> note,
  Value<String?> attachmentPath,
  Value<DateTime?> cancelledAt,
  Value<String?> cancelReason,
});

final class $ExpensesReferences
    extends BaseReferences<_$AppDatabase, Expenses, Expense> {
  $ExpensesReferences(super.$_db, super.$_table, super.$_typedResult);

  static PaymentMethods _methodIdTable(_$AppDatabase db) =>
      db.paymentMethods.createAlias(
          $_aliasNameGenerator(db.expenses.methodId, db.paymentMethods.id));

  $PaymentMethodsProcessedTableManager get methodId {
    final $_column = $_itemColumn<int>('method_id')!;

    final manager = $PaymentMethodsTableManager($_db, $_db.paymentMethods)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_methodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<CashTransactions, List<CashTransaction>>
      _cashTransactionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.cashTransactions,
              aliasName: $_aliasNameGenerator(
                  db.expenses.id, db.cashTransactions.expenseId));

  $CashTransactionsProcessedTableManager get cashTransactionsRefs {
    final manager = $CashTransactionsTableManager($_db, $_db.cashTransactions)
        .filter((f) => f.expenseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_cashTransactionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $ExpensesFilterComposer extends Composer<_$AppDatabase, Expenses> {
  $ExpensesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get spentOn => $composableBuilder(
      column: $table.spentOn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get attachmentPath => $composableBuilder(
      column: $table.attachmentPath,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get cancelledAt => $composableBuilder(
      column: $table.cancelledAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cancelReason => $composableBuilder(
      column: $table.cancelReason, builder: (column) => ColumnFilters(column));

  $PaymentMethodsFilterComposer get methodId {
    final $PaymentMethodsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.methodId,
        referencedTable: $db.paymentMethods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentMethodsFilterComposer(
              $db: $db,
              $table: $db.paymentMethods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> cashTransactionsRefs(
      Expression<bool> Function($CashTransactionsFilterComposer f) f) {
    final $CashTransactionsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cashTransactions,
        getReferencedColumn: (t) => t.expenseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $CashTransactionsFilterComposer(
              $db: $db,
              $table: $db.cashTransactions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $ExpensesOrderingComposer extends Composer<_$AppDatabase, Expenses> {
  $ExpensesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get spentOn => $composableBuilder(
      column: $table.spentOn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get attachmentPath => $composableBuilder(
      column: $table.attachmentPath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get cancelledAt => $composableBuilder(
      column: $table.cancelledAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cancelReason => $composableBuilder(
      column: $table.cancelReason,
      builder: (column) => ColumnOrderings(column));

  $PaymentMethodsOrderingComposer get methodId {
    final $PaymentMethodsOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.methodId,
        referencedTable: $db.paymentMethods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentMethodsOrderingComposer(
              $db: $db,
              $table: $db.paymentMethods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $ExpensesAnnotationComposer extends Composer<_$AppDatabase, Expenses> {
  $ExpensesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get spentOn =>
      $composableBuilder(column: $table.spentOn, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get attachmentPath => $composableBuilder(
      column: $table.attachmentPath, builder: (column) => column);

  GeneratedColumn<DateTime> get cancelledAt => $composableBuilder(
      column: $table.cancelledAt, builder: (column) => column);

  GeneratedColumn<String> get cancelReason => $composableBuilder(
      column: $table.cancelReason, builder: (column) => column);

  $PaymentMethodsAnnotationComposer get methodId {
    final $PaymentMethodsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.methodId,
        referencedTable: $db.paymentMethods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentMethodsAnnotationComposer(
              $db: $db,
              $table: $db.paymentMethods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> cashTransactionsRefs<T extends Object>(
      Expression<T> Function($CashTransactionsAnnotationComposer a) f) {
    final $CashTransactionsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cashTransactions,
        getReferencedColumn: (t) => t.expenseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $CashTransactionsAnnotationComposer(
              $db: $db,
              $table: $db.cashTransactions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $ExpensesTableManager extends RootTableManager<
    _$AppDatabase,
    Expenses,
    Expense,
    $ExpensesFilterComposer,
    $ExpensesOrderingComposer,
    $ExpensesAnnotationComposer,
    $ExpensesCreateCompanionBuilder,
    $ExpensesUpdateCompanionBuilder,
    (Expense, $ExpensesReferences),
    Expense,
    PrefetchHooks Function({bool methodId, bool cashTransactionsRefs})> {
  $ExpensesTableManager(_$AppDatabase db, Expenses table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ExpensesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ExpensesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ExpensesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> label = const Value.absent(),
            Value<int> amount = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<int> methodId = const Value.absent(),
            Value<String> spentOn = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String?> attachmentPath = const Value.absent(),
            Value<DateTime?> cancelledAt = const Value.absent(),
            Value<String?> cancelReason = const Value.absent(),
          }) =>
              ExpensesCompanion(
            id: id,
            label: label,
            amount: amount,
            category: category,
            methodId: methodId,
            spentOn: spentOn,
            note: note,
            attachmentPath: attachmentPath,
            cancelledAt: cancelledAt,
            cancelReason: cancelReason,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String label,
            required int amount,
            required String category,
            required int methodId,
            required String spentOn,
            Value<String?> note = const Value.absent(),
            Value<String?> attachmentPath = const Value.absent(),
            Value<DateTime?> cancelledAt = const Value.absent(),
            Value<String?> cancelReason = const Value.absent(),
          }) =>
              ExpensesCompanion.insert(
            id: id,
            label: label,
            amount: amount,
            category: category,
            methodId: methodId,
            spentOn: spentOn,
            note: note,
            attachmentPath: attachmentPath,
            cancelledAt: cancelledAt,
            cancelReason: cancelReason,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $ExpensesReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {methodId = false, cashTransactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (cashTransactionsRefs) db.cashTransactions
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (methodId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.methodId,
                    referencedTable: $ExpensesReferences._methodIdTable(db),
                    referencedColumn: $ExpensesReferences._methodIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (cashTransactionsRefs)
                    await $_getPrefetchedData<Expense, Expenses,
                            CashTransaction>(
                        currentTable: table,
                        referencedTable:
                            $ExpensesReferences._cashTransactionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $ExpensesReferences(db, table, p0)
                                .cashTransactionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.expenseId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $ExpensesProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    Expenses,
    Expense,
    $ExpensesFilterComposer,
    $ExpensesOrderingComposer,
    $ExpensesAnnotationComposer,
    $ExpensesCreateCompanionBuilder,
    $ExpensesUpdateCompanionBuilder,
    (Expense, $ExpensesReferences),
    Expense,
    PrefetchHooks Function({bool methodId, bool cashTransactionsRefs})>;
typedef $CashSessionsCreateCompanionBuilder = CashSessionsCompanion Function({
  Value<int> id,
  required DateTime openedAt,
  required int openedBy,
  Value<int> openingFloat,
  Value<bool> isOpen,
  Value<DateTime?> closedAt,
  Value<int?> closedBy,
  Value<int?> theoreticalCash,
  Value<int?> countedCash,
});
typedef $CashSessionsUpdateCompanionBuilder = CashSessionsCompanion Function({
  Value<int> id,
  Value<DateTime> openedAt,
  Value<int> openedBy,
  Value<int> openingFloat,
  Value<bool> isOpen,
  Value<DateTime?> closedAt,
  Value<int?> closedBy,
  Value<int?> theoreticalCash,
  Value<int?> countedCash,
});

final class $CashSessionsReferences
    extends BaseReferences<_$AppDatabase, CashSessions, CashSession> {
  $CashSessionsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Users _openedByTable(_$AppDatabase db) => db.users
      .createAlias($_aliasNameGenerator(db.cashSessions.openedBy, db.users.id));

  $UsersProcessedTableManager get openedBy {
    final $_column = $_itemColumn<int>('opened_by')!;

    final manager = $UsersTableManager($_db, $_db.users)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_openedByTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static Users _closedByTable(_$AppDatabase db) => db.users
      .createAlias($_aliasNameGenerator(db.cashSessions.closedBy, db.users.id));

  $UsersProcessedTableManager? get closedBy {
    final $_column = $_itemColumn<int>('closed_by');
    if ($_column == null) return null;
    final manager = $UsersTableManager($_db, $_db.users)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_closedByTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<CashTransactions, List<CashTransaction>>
      _cashTransactionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.cashTransactions,
              aliasName: $_aliasNameGenerator(
                  db.cashSessions.id, db.cashTransactions.sessionId));

  $CashTransactionsProcessedTableManager get cashTransactionsRefs {
    final manager = $CashTransactionsTableManager($_db, $_db.cashTransactions)
        .filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_cashTransactionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $CashSessionsFilterComposer
    extends Composer<_$AppDatabase, CashSessions> {
  $CashSessionsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get openedAt => $composableBuilder(
      column: $table.openedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get openingFloat => $composableBuilder(
      column: $table.openingFloat, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isOpen => $composableBuilder(
      column: $table.isOpen, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get closedAt => $composableBuilder(
      column: $table.closedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get theoreticalCash => $composableBuilder(
      column: $table.theoreticalCash,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get countedCash => $composableBuilder(
      column: $table.countedCash, builder: (column) => ColumnFilters(column));

  $UsersFilterComposer get openedBy {
    final $UsersFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.openedBy,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UsersFilterComposer get closedBy {
    final $UsersFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.closedBy,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> cashTransactionsRefs(
      Expression<bool> Function($CashTransactionsFilterComposer f) f) {
    final $CashTransactionsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cashTransactions,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $CashTransactionsFilterComposer(
              $db: $db,
              $table: $db.cashTransactions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $CashSessionsOrderingComposer
    extends Composer<_$AppDatabase, CashSessions> {
  $CashSessionsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get openedAt => $composableBuilder(
      column: $table.openedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get openingFloat => $composableBuilder(
      column: $table.openingFloat,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isOpen => $composableBuilder(
      column: $table.isOpen, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get closedAt => $composableBuilder(
      column: $table.closedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get theoreticalCash => $composableBuilder(
      column: $table.theoreticalCash,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get countedCash => $composableBuilder(
      column: $table.countedCash, builder: (column) => ColumnOrderings(column));

  $UsersOrderingComposer get openedBy {
    final $UsersOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.openedBy,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UsersOrderingComposer get closedBy {
    final $UsersOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.closedBy,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $CashSessionsAnnotationComposer
    extends Composer<_$AppDatabase, CashSessions> {
  $CashSessionsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get openedAt =>
      $composableBuilder(column: $table.openedAt, builder: (column) => column);

  GeneratedColumn<int> get openingFloat => $composableBuilder(
      column: $table.openingFloat, builder: (column) => column);

  GeneratedColumn<bool> get isOpen =>
      $composableBuilder(column: $table.isOpen, builder: (column) => column);

  GeneratedColumn<DateTime> get closedAt =>
      $composableBuilder(column: $table.closedAt, builder: (column) => column);

  GeneratedColumn<int> get theoreticalCash => $composableBuilder(
      column: $table.theoreticalCash, builder: (column) => column);

  GeneratedColumn<int> get countedCash => $composableBuilder(
      column: $table.countedCash, builder: (column) => column);

  $UsersAnnotationComposer get openedBy {
    final $UsersAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.openedBy,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $UsersAnnotationComposer get closedBy {
    final $UsersAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.closedBy,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> cashTransactionsRefs<T extends Object>(
      Expression<T> Function($CashTransactionsAnnotationComposer a) f) {
    final $CashTransactionsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cashTransactions,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $CashTransactionsAnnotationComposer(
              $db: $db,
              $table: $db.cashTransactions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $CashSessionsTableManager extends RootTableManager<
    _$AppDatabase,
    CashSessions,
    CashSession,
    $CashSessionsFilterComposer,
    $CashSessionsOrderingComposer,
    $CashSessionsAnnotationComposer,
    $CashSessionsCreateCompanionBuilder,
    $CashSessionsUpdateCompanionBuilder,
    (CashSession, $CashSessionsReferences),
    CashSession,
    PrefetchHooks Function(
        {bool openedBy, bool closedBy, bool cashTransactionsRefs})> {
  $CashSessionsTableManager(_$AppDatabase db, CashSessions table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $CashSessionsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $CashSessionsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $CashSessionsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> openedAt = const Value.absent(),
            Value<int> openedBy = const Value.absent(),
            Value<int> openingFloat = const Value.absent(),
            Value<bool> isOpen = const Value.absent(),
            Value<DateTime?> closedAt = const Value.absent(),
            Value<int?> closedBy = const Value.absent(),
            Value<int?> theoreticalCash = const Value.absent(),
            Value<int?> countedCash = const Value.absent(),
          }) =>
              CashSessionsCompanion(
            id: id,
            openedAt: openedAt,
            openedBy: openedBy,
            openingFloat: openingFloat,
            isOpen: isOpen,
            closedAt: closedAt,
            closedBy: closedBy,
            theoreticalCash: theoreticalCash,
            countedCash: countedCash,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime openedAt,
            required int openedBy,
            Value<int> openingFloat = const Value.absent(),
            Value<bool> isOpen = const Value.absent(),
            Value<DateTime?> closedAt = const Value.absent(),
            Value<int?> closedBy = const Value.absent(),
            Value<int?> theoreticalCash = const Value.absent(),
            Value<int?> countedCash = const Value.absent(),
          }) =>
              CashSessionsCompanion.insert(
            id: id,
            openedAt: openedAt,
            openedBy: openedBy,
            openingFloat: openingFloat,
            isOpen: isOpen,
            closedAt: closedAt,
            closedBy: closedBy,
            theoreticalCash: theoreticalCash,
            countedCash: countedCash,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $CashSessionsReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {openedBy = false,
              closedBy = false,
              cashTransactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (cashTransactionsRefs) db.cashTransactions
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (openedBy) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.openedBy,
                    referencedTable: $CashSessionsReferences._openedByTable(db),
                    referencedColumn:
                        $CashSessionsReferences._openedByTable(db).id,
                  ) as T;
                }
                if (closedBy) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.closedBy,
                    referencedTable: $CashSessionsReferences._closedByTable(db),
                    referencedColumn:
                        $CashSessionsReferences._closedByTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (cashTransactionsRefs)
                    await $_getPrefetchedData<CashSession, CashSessions,
                            CashTransaction>(
                        currentTable: table,
                        referencedTable: $CashSessionsReferences
                            ._cashTransactionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $CashSessionsReferences(db, table, p0)
                                .cashTransactionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.sessionId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $CashSessionsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    CashSessions,
    CashSession,
    $CashSessionsFilterComposer,
    $CashSessionsOrderingComposer,
    $CashSessionsAnnotationComposer,
    $CashSessionsCreateCompanionBuilder,
    $CashSessionsUpdateCompanionBuilder,
    (CashSession, $CashSessionsReferences),
    CashSession,
    PrefetchHooks Function(
        {bool openedBy, bool closedBy, bool cashTransactionsRefs})>;
typedef $CashTransactionsCreateCompanionBuilder = CashTransactionsCompanion
    Function({
  Value<int> id,
  required int sessionId,
  Value<int?> paymentId,
  Value<int?> expenseId,
});
typedef $CashTransactionsUpdateCompanionBuilder = CashTransactionsCompanion
    Function({
  Value<int> id,
  Value<int> sessionId,
  Value<int?> paymentId,
  Value<int?> expenseId,
});

final class $CashTransactionsReferences
    extends BaseReferences<_$AppDatabase, CashTransactions, CashTransaction> {
  $CashTransactionsReferences(super.$_db, super.$_table, super.$_typedResult);

  static CashSessions _sessionIdTable(_$AppDatabase db) =>
      db.cashSessions.createAlias($_aliasNameGenerator(
          db.cashTransactions.sessionId, db.cashSessions.id));

  $CashSessionsProcessedTableManager get sessionId {
    final $_column = $_itemColumn<int>('session_id')!;

    final manager = $CashSessionsTableManager($_db, $_db.cashSessions)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static Payments _paymentIdTable(_$AppDatabase db) => db.payments.createAlias(
      $_aliasNameGenerator(db.cashTransactions.paymentId, db.payments.id));

  $PaymentsProcessedTableManager? get paymentId {
    final $_column = $_itemColumn<int>('payment_id');
    if ($_column == null) return null;
    final manager = $PaymentsTableManager($_db, $_db.payments)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_paymentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static Expenses _expenseIdTable(_$AppDatabase db) => db.expenses.createAlias(
      $_aliasNameGenerator(db.cashTransactions.expenseId, db.expenses.id));

  $ExpensesProcessedTableManager? get expenseId {
    final $_column = $_itemColumn<int>('expense_id');
    if ($_column == null) return null;
    final manager = $ExpensesTableManager($_db, $_db.expenses)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_expenseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $CashTransactionsFilterComposer
    extends Composer<_$AppDatabase, CashTransactions> {
  $CashTransactionsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  $CashSessionsFilterComposer get sessionId {
    final $CashSessionsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.cashSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $CashSessionsFilterComposer(
              $db: $db,
              $table: $db.cashSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentsFilterComposer get paymentId {
    final $PaymentsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsFilterComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $ExpensesFilterComposer get expenseId {
    final $ExpensesFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.expenseId,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ExpensesFilterComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $CashTransactionsOrderingComposer
    extends Composer<_$AppDatabase, CashTransactions> {
  $CashTransactionsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  $CashSessionsOrderingComposer get sessionId {
    final $CashSessionsOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.cashSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $CashSessionsOrderingComposer(
              $db: $db,
              $table: $db.cashSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentsOrderingComposer get paymentId {
    final $PaymentsOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsOrderingComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $ExpensesOrderingComposer get expenseId {
    final $ExpensesOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.expenseId,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ExpensesOrderingComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $CashTransactionsAnnotationComposer
    extends Composer<_$AppDatabase, CashTransactions> {
  $CashTransactionsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $CashSessionsAnnotationComposer get sessionId {
    final $CashSessionsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.cashSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $CashSessionsAnnotationComposer(
              $db: $db,
              $table: $db.cashSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $PaymentsAnnotationComposer get paymentId {
    final $PaymentsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.paymentId,
        referencedTable: $db.payments,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PaymentsAnnotationComposer(
              $db: $db,
              $table: $db.payments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $ExpensesAnnotationComposer get expenseId {
    final $ExpensesAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.expenseId,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $ExpensesAnnotationComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $CashTransactionsTableManager extends RootTableManager<
    _$AppDatabase,
    CashTransactions,
    CashTransaction,
    $CashTransactionsFilterComposer,
    $CashTransactionsOrderingComposer,
    $CashTransactionsAnnotationComposer,
    $CashTransactionsCreateCompanionBuilder,
    $CashTransactionsUpdateCompanionBuilder,
    (CashTransaction, $CashTransactionsReferences),
    CashTransaction,
    PrefetchHooks Function({bool sessionId, bool paymentId, bool expenseId})> {
  $CashTransactionsTableManager(_$AppDatabase db, CashTransactions table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $CashTransactionsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $CashTransactionsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $CashTransactionsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> sessionId = const Value.absent(),
            Value<int?> paymentId = const Value.absent(),
            Value<int?> expenseId = const Value.absent(),
          }) =>
              CashTransactionsCompanion(
            id: id,
            sessionId: sessionId,
            paymentId: paymentId,
            expenseId: expenseId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int sessionId,
            Value<int?> paymentId = const Value.absent(),
            Value<int?> expenseId = const Value.absent(),
          }) =>
              CashTransactionsCompanion.insert(
            id: id,
            sessionId: sessionId,
            paymentId: paymentId,
            expenseId: expenseId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $CashTransactionsReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {sessionId = false, paymentId = false, expenseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (sessionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sessionId,
                    referencedTable:
                        $CashTransactionsReferences._sessionIdTable(db),
                    referencedColumn:
                        $CashTransactionsReferences._sessionIdTable(db).id,
                  ) as T;
                }
                if (paymentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.paymentId,
                    referencedTable:
                        $CashTransactionsReferences._paymentIdTable(db),
                    referencedColumn:
                        $CashTransactionsReferences._paymentIdTable(db).id,
                  ) as T;
                }
                if (expenseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.expenseId,
                    referencedTable:
                        $CashTransactionsReferences._expenseIdTable(db),
                    referencedColumn:
                        $CashTransactionsReferences._expenseIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $CashTransactionsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    CashTransactions,
    CashTransaction,
    $CashTransactionsFilterComposer,
    $CashTransactionsOrderingComposer,
    $CashTransactionsAnnotationComposer,
    $CashTransactionsCreateCompanionBuilder,
    $CashTransactionsUpdateCompanionBuilder,
    (CashTransaction, $CashTransactionsReferences),
    CashTransaction,
    PrefetchHooks Function({bool sessionId, bool paymentId, bool expenseId})>;
typedef $AuditLogsCreateCompanionBuilder = AuditLogsCompanion Function({
  Value<int> id,
  Value<int?> userId,
  required String actionName,
  Value<String?> oldValue,
  Value<String?> newValue,
  Value<String?> reason,
  required DateTime createdAt,
});
typedef $AuditLogsUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<int> id,
  Value<int?> userId,
  Value<String> actionName,
  Value<String?> oldValue,
  Value<String?> newValue,
  Value<String?> reason,
  Value<DateTime> createdAt,
});

final class $AuditLogsReferences
    extends BaseReferences<_$AppDatabase, AuditLogs, AuditLog> {
  $AuditLogsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Users _userIdTable(_$AppDatabase db) => db.users
      .createAlias($_aliasNameGenerator(db.auditLogs.userId, db.users.id));

  $UsersProcessedTableManager? get userId {
    final $_column = $_itemColumn<int>('user_id');
    if ($_column == null) return null;
    final manager = $UsersTableManager($_db, $_db.users)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $AuditLogsFilterComposer extends Composer<_$AppDatabase, AuditLogs> {
  $AuditLogsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get actionName => $composableBuilder(
      column: $table.actionName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get oldValue => $composableBuilder(
      column: $table.oldValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get newValue => $composableBuilder(
      column: $table.newValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $UsersFilterComposer get userId {
    final $UsersFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $AuditLogsOrderingComposer extends Composer<_$AppDatabase, AuditLogs> {
  $AuditLogsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get actionName => $composableBuilder(
      column: $table.actionName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get oldValue => $composableBuilder(
      column: $table.oldValue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get newValue => $composableBuilder(
      column: $table.newValue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $UsersOrderingComposer get userId {
    final $UsersOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $AuditLogsAnnotationComposer extends Composer<_$AppDatabase, AuditLogs> {
  $AuditLogsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get actionName => $composableBuilder(
      column: $table.actionName, builder: (column) => column);

  GeneratedColumn<String> get oldValue =>
      $composableBuilder(column: $table.oldValue, builder: (column) => column);

  GeneratedColumn<String> get newValue =>
      $composableBuilder(column: $table.newValue, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $UsersAnnotationComposer get userId {
    final $UsersAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $UsersAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $AuditLogsTableManager extends RootTableManager<
    _$AppDatabase,
    AuditLogs,
    AuditLog,
    $AuditLogsFilterComposer,
    $AuditLogsOrderingComposer,
    $AuditLogsAnnotationComposer,
    $AuditLogsCreateCompanionBuilder,
    $AuditLogsUpdateCompanionBuilder,
    (AuditLog, $AuditLogsReferences),
    AuditLog,
    PrefetchHooks Function({bool userId})> {
  $AuditLogsTableManager(_$AppDatabase db, AuditLogs table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $AuditLogsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $AuditLogsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $AuditLogsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> userId = const Value.absent(),
            Value<String> actionName = const Value.absent(),
            Value<String?> oldValue = const Value.absent(),
            Value<String?> newValue = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              AuditLogsCompanion(
            id: id,
            userId: userId,
            actionName: actionName,
            oldValue: oldValue,
            newValue: newValue,
            reason: reason,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> userId = const Value.absent(),
            required String actionName,
            Value<String?> oldValue = const Value.absent(),
            Value<String?> newValue = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            required DateTime createdAt,
          }) =>
              AuditLogsCompanion.insert(
            id: id,
            userId: userId,
            actionName: actionName,
            oldValue: oldValue,
            newValue: newValue,
            reason: reason,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $AuditLogsReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (userId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userId,
                    referencedTable: $AuditLogsReferences._userIdTable(db),
                    referencedColumn: $AuditLogsReferences._userIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $AuditLogsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    AuditLogs,
    AuditLog,
    $AuditLogsFilterComposer,
    $AuditLogsOrderingComposer,
    $AuditLogsAnnotationComposer,
    $AuditLogsCreateCompanionBuilder,
    $AuditLogsUpdateCompanionBuilder,
    (AuditLog, $AuditLogsReferences),
    AuditLog,
    PrefetchHooks Function({bool userId})>;
typedef $AppLicensesCreateCompanionBuilder = AppLicensesCompanion Function({
  required String licenseId,
  required String signedPayload,
  required String licenseType,
  required String deviceId,
  required DateTime activatedAt,
  Value<DateTime?> expiresAt,
  Value<int> rowid,
});
typedef $AppLicensesUpdateCompanionBuilder = AppLicensesCompanion Function({
  Value<String> licenseId,
  Value<String> signedPayload,
  Value<String> licenseType,
  Value<String> deviceId,
  Value<DateTime> activatedAt,
  Value<DateTime?> expiresAt,
  Value<int> rowid,
});

class $AppLicensesFilterComposer extends Composer<_$AppDatabase, AppLicenses> {
  $AppLicensesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get licenseId => $composableBuilder(
      column: $table.licenseId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get signedPayload => $composableBuilder(
      column: $table.signedPayload, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get licenseType => $composableBuilder(
      column: $table.licenseType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get activatedAt => $composableBuilder(
      column: $table.activatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnFilters(column));
}

class $AppLicensesOrderingComposer
    extends Composer<_$AppDatabase, AppLicenses> {
  $AppLicensesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get licenseId => $composableBuilder(
      column: $table.licenseId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get signedPayload => $composableBuilder(
      column: $table.signedPayload,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get licenseType => $composableBuilder(
      column: $table.licenseType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get activatedAt => $composableBuilder(
      column: $table.activatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnOrderings(column));
}

class $AppLicensesAnnotationComposer
    extends Composer<_$AppDatabase, AppLicenses> {
  $AppLicensesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get licenseId =>
      $composableBuilder(column: $table.licenseId, builder: (column) => column);

  GeneratedColumn<String> get signedPayload => $composableBuilder(
      column: $table.signedPayload, builder: (column) => column);

  GeneratedColumn<String> get licenseType => $composableBuilder(
      column: $table.licenseType, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get activatedAt => $composableBuilder(
      column: $table.activatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);
}

class $AppLicensesTableManager extends RootTableManager<
    _$AppDatabase,
    AppLicenses,
    AppLicense,
    $AppLicensesFilterComposer,
    $AppLicensesOrderingComposer,
    $AppLicensesAnnotationComposer,
    $AppLicensesCreateCompanionBuilder,
    $AppLicensesUpdateCompanionBuilder,
    (AppLicense, BaseReferences<_$AppDatabase, AppLicenses, AppLicense>),
    AppLicense,
    PrefetchHooks Function()> {
  $AppLicensesTableManager(_$AppDatabase db, AppLicenses table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $AppLicensesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $AppLicensesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $AppLicensesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> licenseId = const Value.absent(),
            Value<String> signedPayload = const Value.absent(),
            Value<String> licenseType = const Value.absent(),
            Value<String> deviceId = const Value.absent(),
            Value<DateTime> activatedAt = const Value.absent(),
            Value<DateTime?> expiresAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppLicensesCompanion(
            licenseId: licenseId,
            signedPayload: signedPayload,
            licenseType: licenseType,
            deviceId: deviceId,
            activatedAt: activatedAt,
            expiresAt: expiresAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String licenseId,
            required String signedPayload,
            required String licenseType,
            required String deviceId,
            required DateTime activatedAt,
            Value<DateTime?> expiresAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppLicensesCompanion.insert(
            licenseId: licenseId,
            signedPayload: signedPayload,
            licenseType: licenseType,
            deviceId: deviceId,
            activatedAt: activatedAt,
            expiresAt: expiresAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $AppLicensesProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    AppLicenses,
    AppLicense,
    $AppLicensesFilterComposer,
    $AppLicensesOrderingComposer,
    $AppLicensesAnnotationComposer,
    $AppLicensesCreateCompanionBuilder,
    $AppLicensesUpdateCompanionBuilder,
    (AppLicense, BaseReferences<_$AppDatabase, AppLicenses, AppLicense>),
    AppLicense,
    PrefetchHooks Function()>;
typedef $BackupHistoryCreateCompanionBuilder = BackupHistoryCompanion Function({
  Value<int> id,
  required String fileName,
  required String checksum,
  required bool isAutomatic,
  required DateTime createdAt,
});
typedef $BackupHistoryUpdateCompanionBuilder = BackupHistoryCompanion Function({
  Value<int> id,
  Value<String> fileName,
  Value<String> checksum,
  Value<bool> isAutomatic,
  Value<DateTime> createdAt,
});

class $BackupHistoryFilterComposer
    extends Composer<_$AppDatabase, BackupHistory> {
  $BackupHistoryFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fileName => $composableBuilder(
      column: $table.fileName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get checksum => $composableBuilder(
      column: $table.checksum, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isAutomatic => $composableBuilder(
      column: $table.isAutomatic, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $BackupHistoryOrderingComposer
    extends Composer<_$AppDatabase, BackupHistory> {
  $BackupHistoryOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fileName => $composableBuilder(
      column: $table.fileName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get checksum => $composableBuilder(
      column: $table.checksum, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isAutomatic => $composableBuilder(
      column: $table.isAutomatic, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $BackupHistoryAnnotationComposer
    extends Composer<_$AppDatabase, BackupHistory> {
  $BackupHistoryAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get checksum =>
      $composableBuilder(column: $table.checksum, builder: (column) => column);

  GeneratedColumn<bool> get isAutomatic => $composableBuilder(
      column: $table.isAutomatic, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $BackupHistoryTableManager extends RootTableManager<
    _$AppDatabase,
    BackupHistory,
    BackupRecord,
    $BackupHistoryFilterComposer,
    $BackupHistoryOrderingComposer,
    $BackupHistoryAnnotationComposer,
    $BackupHistoryCreateCompanionBuilder,
    $BackupHistoryUpdateCompanionBuilder,
    (BackupRecord, BaseReferences<_$AppDatabase, BackupHistory, BackupRecord>),
    BackupRecord,
    PrefetchHooks Function()> {
  $BackupHistoryTableManager(_$AppDatabase db, BackupHistory table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $BackupHistoryFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $BackupHistoryOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $BackupHistoryAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> fileName = const Value.absent(),
            Value<String> checksum = const Value.absent(),
            Value<bool> isAutomatic = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              BackupHistoryCompanion(
            id: id,
            fileName: fileName,
            checksum: checksum,
            isAutomatic: isAutomatic,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String fileName,
            required String checksum,
            required bool isAutomatic,
            required DateTime createdAt,
          }) =>
              BackupHistoryCompanion.insert(
            id: id,
            fileName: fileName,
            checksum: checksum,
            isAutomatic: isAutomatic,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $BackupHistoryProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    BackupHistory,
    BackupRecord,
    $BackupHistoryFilterComposer,
    $BackupHistoryOrderingComposer,
    $BackupHistoryAnnotationComposer,
    $BackupHistoryCreateCompanionBuilder,
    $BackupHistoryUpdateCompanionBuilder,
    (BackupRecord, BaseReferences<_$AppDatabase, BackupHistory, BackupRecord>),
    BackupRecord,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $GymSettingsTableManager get gymSettings =>
      $GymSettingsTableManager(_db, _db.gymSettings);
  $UsersTableManager get users => $UsersTableManager(_db, _db.users);
  $MembersTableManager get members => $MembersTableManager(_db, _db.members);
  $SubscriptionPlansTableManager get subscriptionPlans =>
      $SubscriptionPlansTableManager(_db, _db.subscriptionPlans);
  $DailyRatesTableManager get dailyRates =>
      $DailyRatesTableManager(_db, _db.dailyRates);
  $PaymentMethodsTableManager get paymentMethods =>
      $PaymentMethodsTableManager(_db, _db.paymentMethods);
  $PaymentsTableManager get payments =>
      $PaymentsTableManager(_db, _db.payments);
  $SubscriptionsTableManager get subscriptions =>
      $SubscriptionsTableManager(_db, _db.subscriptions);
  $MembershipCardsTableManager get membershipCards =>
      $MembershipCardsTableManager(_db, _db.membershipCards);
  $DailyVisitsTableManager get dailyVisits =>
      $DailyVisitsTableManager(_db, _db.dailyVisits);
  $AttendanceLogsTableManager get attendanceLogs =>
      $AttendanceLogsTableManager(_db, _db.attendanceLogs);
  $ExpensesTableManager get expenses =>
      $ExpensesTableManager(_db, _db.expenses);
  $CashSessionsTableManager get cashSessions =>
      $CashSessionsTableManager(_db, _db.cashSessions);
  $CashTransactionsTableManager get cashTransactions =>
      $CashTransactionsTableManager(_db, _db.cashTransactions);
  $AuditLogsTableManager get auditLogs =>
      $AuditLogsTableManager(_db, _db.auditLogs);
  $AppLicensesTableManager get appLicenses =>
      $AppLicensesTableManager(_db, _db.appLicenses);
  $BackupHistoryTableManager get backupHistory =>
      $BackupHistoryTableManager(_db, _db.backupHistory);
}
