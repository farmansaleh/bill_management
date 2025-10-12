// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Company _$CompanyFromJson(Map<String, dynamic> json) {
  return _Company.fromJson(json);
}

/// @nodoc
mixin _$Company {
  @HiveField(0)
  String get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String get name => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get legalName => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get tagline => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get description => throw _privateConstructorUsedError;
  @HiveField(5)
  String? get email => throw _privateConstructorUsedError;
  @HiveField(6)
  String? get phone => throw _privateConstructorUsedError;
  @HiveField(7)
  String? get website => throw _privateConstructorUsedError;
  @HiveField(8)
  String? get address => throw _privateConstructorUsedError;
  @HiveField(9)
  String? get city => throw _privateConstructorUsedError;
  @HiveField(10)
  String? get state => throw _privateConstructorUsedError;
  @HiveField(11)
  String? get zipCode => throw _privateConstructorUsedError;
  @HiveField(12)
  String? get country => throw _privateConstructorUsedError;
  @HiveField(13)
  String? get taxId => throw _privateConstructorUsedError;
  @HiveField(14)
  String? get registrationNumber => throw _privateConstructorUsedError;
  @HiveField(15)
  String? get logoUrl => throw _privateConstructorUsedError;
  @HiveField(16)
  String? get logoPath => throw _privateConstructorUsedError;
  @HiveField(17)
  CompanyType get type => throw _privateConstructorUsedError;
  @HiveField(18)
  CompanyStatus get status => throw _privateConstructorUsedError;
  @HiveField(19)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @HiveField(20)
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @HiveField(21)
  String? get bankName => throw _privateConstructorUsedError;
  @HiveField(22)
  String? get bankAccount => throw _privateConstructorUsedError;
  @HiveField(23)
  String? get bankRouting => throw _privateConstructorUsedError;
  @HiveField(24)
  String? get termsAndConditions => throw _privateConstructorUsedError;
  @HiveField(25)
  String? get privacyPolicy => throw _privateConstructorUsedError;
  @HiveField(26)
  int get defaultPaymentTerms => throw _privateConstructorUsedError;
  @HiveField(27)
  double get defaultTaxRate => throw _privateConstructorUsedError;
  @HiveField(28)
  String? get currency => throw _privateConstructorUsedError;
  @HiveField(29)
  String? get timezone => throw _privateConstructorUsedError;
  @HiveField(30)
  String? get language => throw _privateConstructorUsedError;

  /// Serializes this Company to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Company
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompanyCopyWith<Company> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompanyCopyWith<$Res> {
  factory $CompanyCopyWith(Company value, $Res Function(Company) then) =
      _$CompanyCopyWithImpl<$Res, Company>;
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) String name,
      @HiveField(2) String? legalName,
      @HiveField(3) String? tagline,
      @HiveField(4) String? description,
      @HiveField(5) String? email,
      @HiveField(6) String? phone,
      @HiveField(7) String? website,
      @HiveField(8) String? address,
      @HiveField(9) String? city,
      @HiveField(10) String? state,
      @HiveField(11) String? zipCode,
      @HiveField(12) String? country,
      @HiveField(13) String? taxId,
      @HiveField(14) String? registrationNumber,
      @HiveField(15) String? logoUrl,
      @HiveField(16) String? logoPath,
      @HiveField(17) CompanyType type,
      @HiveField(18) CompanyStatus status,
      @HiveField(19) DateTime createdAt,
      @HiveField(20) DateTime updatedAt,
      @HiveField(21) String? bankName,
      @HiveField(22) String? bankAccount,
      @HiveField(23) String? bankRouting,
      @HiveField(24) String? termsAndConditions,
      @HiveField(25) String? privacyPolicy,
      @HiveField(26) int defaultPaymentTerms,
      @HiveField(27) double defaultTaxRate,
      @HiveField(28) String? currency,
      @HiveField(29) String? timezone,
      @HiveField(30) String? language});
}

/// @nodoc
class _$CompanyCopyWithImpl<$Res, $Val extends Company>
    implements $CompanyCopyWith<$Res> {
  _$CompanyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Company
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? legalName = freezed,
    Object? tagline = freezed,
    Object? description = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? website = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? state = freezed,
    Object? zipCode = freezed,
    Object? country = freezed,
    Object? taxId = freezed,
    Object? registrationNumber = freezed,
    Object? logoUrl = freezed,
    Object? logoPath = freezed,
    Object? type = null,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? bankName = freezed,
    Object? bankAccount = freezed,
    Object? bankRouting = freezed,
    Object? termsAndConditions = freezed,
    Object? privacyPolicy = freezed,
    Object? defaultPaymentTerms = null,
    Object? defaultTaxRate = null,
    Object? currency = freezed,
    Object? timezone = freezed,
    Object? language = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      legalName: freezed == legalName
          ? _value.legalName
          : legalName // ignore: cast_nullable_to_non_nullable
              as String?,
      tagline: freezed == tagline
          ? _value.tagline
          : tagline // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      website: freezed == website
          ? _value.website
          : website // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      zipCode: freezed == zipCode
          ? _value.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      taxId: freezed == taxId
          ? _value.taxId
          : taxId // ignore: cast_nullable_to_non_nullable
              as String?,
      registrationNumber: freezed == registrationNumber
          ? _value.registrationNumber
          : registrationNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      logoUrl: freezed == logoUrl
          ? _value.logoUrl
          : logoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      logoPath: freezed == logoPath
          ? _value.logoPath
          : logoPath // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as CompanyType,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as CompanyStatus,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      bankName: freezed == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String?,
      bankAccount: freezed == bankAccount
          ? _value.bankAccount
          : bankAccount // ignore: cast_nullable_to_non_nullable
              as String?,
      bankRouting: freezed == bankRouting
          ? _value.bankRouting
          : bankRouting // ignore: cast_nullable_to_non_nullable
              as String?,
      termsAndConditions: freezed == termsAndConditions
          ? _value.termsAndConditions
          : termsAndConditions // ignore: cast_nullable_to_non_nullable
              as String?,
      privacyPolicy: freezed == privacyPolicy
          ? _value.privacyPolicy
          : privacyPolicy // ignore: cast_nullable_to_non_nullable
              as String?,
      defaultPaymentTerms: null == defaultPaymentTerms
          ? _value.defaultPaymentTerms
          : defaultPaymentTerms // ignore: cast_nullable_to_non_nullable
              as int,
      defaultTaxRate: null == defaultTaxRate
          ? _value.defaultTaxRate
          : defaultTaxRate // ignore: cast_nullable_to_non_nullable
              as double,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      timezone: freezed == timezone
          ? _value.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String?,
      language: freezed == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompanyImplCopyWith<$Res> implements $CompanyCopyWith<$Res> {
  factory _$$CompanyImplCopyWith(
          _$CompanyImpl value, $Res Function(_$CompanyImpl) then) =
      __$$CompanyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) String name,
      @HiveField(2) String? legalName,
      @HiveField(3) String? tagline,
      @HiveField(4) String? description,
      @HiveField(5) String? email,
      @HiveField(6) String? phone,
      @HiveField(7) String? website,
      @HiveField(8) String? address,
      @HiveField(9) String? city,
      @HiveField(10) String? state,
      @HiveField(11) String? zipCode,
      @HiveField(12) String? country,
      @HiveField(13) String? taxId,
      @HiveField(14) String? registrationNumber,
      @HiveField(15) String? logoUrl,
      @HiveField(16) String? logoPath,
      @HiveField(17) CompanyType type,
      @HiveField(18) CompanyStatus status,
      @HiveField(19) DateTime createdAt,
      @HiveField(20) DateTime updatedAt,
      @HiveField(21) String? bankName,
      @HiveField(22) String? bankAccount,
      @HiveField(23) String? bankRouting,
      @HiveField(24) String? termsAndConditions,
      @HiveField(25) String? privacyPolicy,
      @HiveField(26) int defaultPaymentTerms,
      @HiveField(27) double defaultTaxRate,
      @HiveField(28) String? currency,
      @HiveField(29) String? timezone,
      @HiveField(30) String? language});
}

/// @nodoc
class __$$CompanyImplCopyWithImpl<$Res>
    extends _$CompanyCopyWithImpl<$Res, _$CompanyImpl>
    implements _$$CompanyImplCopyWith<$Res> {
  __$$CompanyImplCopyWithImpl(
      _$CompanyImpl _value, $Res Function(_$CompanyImpl) _then)
      : super(_value, _then);

  /// Create a copy of Company
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? legalName = freezed,
    Object? tagline = freezed,
    Object? description = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? website = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? state = freezed,
    Object? zipCode = freezed,
    Object? country = freezed,
    Object? taxId = freezed,
    Object? registrationNumber = freezed,
    Object? logoUrl = freezed,
    Object? logoPath = freezed,
    Object? type = null,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? bankName = freezed,
    Object? bankAccount = freezed,
    Object? bankRouting = freezed,
    Object? termsAndConditions = freezed,
    Object? privacyPolicy = freezed,
    Object? defaultPaymentTerms = null,
    Object? defaultTaxRate = null,
    Object? currency = freezed,
    Object? timezone = freezed,
    Object? language = freezed,
  }) {
    return _then(_$CompanyImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      legalName: freezed == legalName
          ? _value.legalName
          : legalName // ignore: cast_nullable_to_non_nullable
              as String?,
      tagline: freezed == tagline
          ? _value.tagline
          : tagline // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      website: freezed == website
          ? _value.website
          : website // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      zipCode: freezed == zipCode
          ? _value.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      taxId: freezed == taxId
          ? _value.taxId
          : taxId // ignore: cast_nullable_to_non_nullable
              as String?,
      registrationNumber: freezed == registrationNumber
          ? _value.registrationNumber
          : registrationNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      logoUrl: freezed == logoUrl
          ? _value.logoUrl
          : logoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      logoPath: freezed == logoPath
          ? _value.logoPath
          : logoPath // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as CompanyType,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as CompanyStatus,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      bankName: freezed == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String?,
      bankAccount: freezed == bankAccount
          ? _value.bankAccount
          : bankAccount // ignore: cast_nullable_to_non_nullable
              as String?,
      bankRouting: freezed == bankRouting
          ? _value.bankRouting
          : bankRouting // ignore: cast_nullable_to_non_nullable
              as String?,
      termsAndConditions: freezed == termsAndConditions
          ? _value.termsAndConditions
          : termsAndConditions // ignore: cast_nullable_to_non_nullable
              as String?,
      privacyPolicy: freezed == privacyPolicy
          ? _value.privacyPolicy
          : privacyPolicy // ignore: cast_nullable_to_non_nullable
              as String?,
      defaultPaymentTerms: null == defaultPaymentTerms
          ? _value.defaultPaymentTerms
          : defaultPaymentTerms // ignore: cast_nullable_to_non_nullable
              as int,
      defaultTaxRate: null == defaultTaxRate
          ? _value.defaultTaxRate
          : defaultTaxRate // ignore: cast_nullable_to_non_nullable
              as double,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      timezone: freezed == timezone
          ? _value.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String?,
      language: freezed == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompanyImpl implements _Company {
  const _$CompanyImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) required this.name,
      @HiveField(2) this.legalName,
      @HiveField(3) this.tagline,
      @HiveField(4) this.description,
      @HiveField(5) this.email,
      @HiveField(6) this.phone,
      @HiveField(7) this.website,
      @HiveField(8) this.address,
      @HiveField(9) this.city,
      @HiveField(10) this.state,
      @HiveField(11) this.zipCode,
      @HiveField(12) this.country,
      @HiveField(13) this.taxId,
      @HiveField(14) this.registrationNumber,
      @HiveField(15) this.logoUrl,
      @HiveField(16) this.logoPath,
      @HiveField(17) this.type = CompanyType.llc,
      @HiveField(18) this.status = CompanyStatus.active,
      @HiveField(19) required this.createdAt,
      @HiveField(20) required this.updatedAt,
      @HiveField(21) this.bankName,
      @HiveField(22) this.bankAccount,
      @HiveField(23) this.bankRouting,
      @HiveField(24) this.termsAndConditions,
      @HiveField(25) this.privacyPolicy,
      @HiveField(26) this.defaultPaymentTerms = 30,
      @HiveField(27) this.defaultTaxRate = 0.0,
      @HiveField(28) this.currency,
      @HiveField(29) this.timezone,
      @HiveField(30) this.language});

  factory _$CompanyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompanyImplFromJson(json);

  @override
  @HiveField(0)
  final String id;
  @override
  @HiveField(1)
  final String name;
  @override
  @HiveField(2)
  final String? legalName;
  @override
  @HiveField(3)
  final String? tagline;
  @override
  @HiveField(4)
  final String? description;
  @override
  @HiveField(5)
  final String? email;
  @override
  @HiveField(6)
  final String? phone;
  @override
  @HiveField(7)
  final String? website;
  @override
  @HiveField(8)
  final String? address;
  @override
  @HiveField(9)
  final String? city;
  @override
  @HiveField(10)
  final String? state;
  @override
  @HiveField(11)
  final String? zipCode;
  @override
  @HiveField(12)
  final String? country;
  @override
  @HiveField(13)
  final String? taxId;
  @override
  @HiveField(14)
  final String? registrationNumber;
  @override
  @HiveField(15)
  final String? logoUrl;
  @override
  @HiveField(16)
  final String? logoPath;
  @override
  @JsonKey()
  @HiveField(17)
  final CompanyType type;
  @override
  @JsonKey()
  @HiveField(18)
  final CompanyStatus status;
  @override
  @HiveField(19)
  final DateTime createdAt;
  @override
  @HiveField(20)
  final DateTime updatedAt;
  @override
  @HiveField(21)
  final String? bankName;
  @override
  @HiveField(22)
  final String? bankAccount;
  @override
  @HiveField(23)
  final String? bankRouting;
  @override
  @HiveField(24)
  final String? termsAndConditions;
  @override
  @HiveField(25)
  final String? privacyPolicy;
  @override
  @JsonKey()
  @HiveField(26)
  final int defaultPaymentTerms;
  @override
  @JsonKey()
  @HiveField(27)
  final double defaultTaxRate;
  @override
  @HiveField(28)
  final String? currency;
  @override
  @HiveField(29)
  final String? timezone;
  @override
  @HiveField(30)
  final String? language;

  @override
  String toString() {
    return 'Company(id: $id, name: $name, legalName: $legalName, tagline: $tagline, description: $description, email: $email, phone: $phone, website: $website, address: $address, city: $city, state: $state, zipCode: $zipCode, country: $country, taxId: $taxId, registrationNumber: $registrationNumber, logoUrl: $logoUrl, logoPath: $logoPath, type: $type, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, bankName: $bankName, bankAccount: $bankAccount, bankRouting: $bankRouting, termsAndConditions: $termsAndConditions, privacyPolicy: $privacyPolicy, defaultPaymentTerms: $defaultPaymentTerms, defaultTaxRate: $defaultTaxRate, currency: $currency, timezone: $timezone, language: $language)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompanyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.legalName, legalName) ||
                other.legalName == legalName) &&
            (identical(other.tagline, tagline) || other.tagline == tagline) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.website, website) || other.website == website) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.zipCode, zipCode) || other.zipCode == zipCode) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.taxId, taxId) || other.taxId == taxId) &&
            (identical(other.registrationNumber, registrationNumber) ||
                other.registrationNumber == registrationNumber) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            (identical(other.logoPath, logoPath) ||
                other.logoPath == logoPath) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.bankAccount, bankAccount) ||
                other.bankAccount == bankAccount) &&
            (identical(other.bankRouting, bankRouting) ||
                other.bankRouting == bankRouting) &&
            (identical(other.termsAndConditions, termsAndConditions) ||
                other.termsAndConditions == termsAndConditions) &&
            (identical(other.privacyPolicy, privacyPolicy) ||
                other.privacyPolicy == privacyPolicy) &&
            (identical(other.defaultPaymentTerms, defaultPaymentTerms) ||
                other.defaultPaymentTerms == defaultPaymentTerms) &&
            (identical(other.defaultTaxRate, defaultTaxRate) ||
                other.defaultTaxRate == defaultTaxRate) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.language, language) ||
                other.language == language));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        name,
        legalName,
        tagline,
        description,
        email,
        phone,
        website,
        address,
        city,
        state,
        zipCode,
        country,
        taxId,
        registrationNumber,
        logoUrl,
        logoPath,
        type,
        status,
        createdAt,
        updatedAt,
        bankName,
        bankAccount,
        bankRouting,
        termsAndConditions,
        privacyPolicy,
        defaultPaymentTerms,
        defaultTaxRate,
        currency,
        timezone,
        language
      ]);

  /// Create a copy of Company
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompanyImplCopyWith<_$CompanyImpl> get copyWith =>
      __$$CompanyImplCopyWithImpl<_$CompanyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompanyImplToJson(
      this,
    );
  }
}

abstract class _Company implements Company {
  const factory _Company(
      {@HiveField(0) required final String id,
      @HiveField(1) required final String name,
      @HiveField(2) final String? legalName,
      @HiveField(3) final String? tagline,
      @HiveField(4) final String? description,
      @HiveField(5) final String? email,
      @HiveField(6) final String? phone,
      @HiveField(7) final String? website,
      @HiveField(8) final String? address,
      @HiveField(9) final String? city,
      @HiveField(10) final String? state,
      @HiveField(11) final String? zipCode,
      @HiveField(12) final String? country,
      @HiveField(13) final String? taxId,
      @HiveField(14) final String? registrationNumber,
      @HiveField(15) final String? logoUrl,
      @HiveField(16) final String? logoPath,
      @HiveField(17) final CompanyType type,
      @HiveField(18) final CompanyStatus status,
      @HiveField(19) required final DateTime createdAt,
      @HiveField(20) required final DateTime updatedAt,
      @HiveField(21) final String? bankName,
      @HiveField(22) final String? bankAccount,
      @HiveField(23) final String? bankRouting,
      @HiveField(24) final String? termsAndConditions,
      @HiveField(25) final String? privacyPolicy,
      @HiveField(26) final int defaultPaymentTerms,
      @HiveField(27) final double defaultTaxRate,
      @HiveField(28) final String? currency,
      @HiveField(29) final String? timezone,
      @HiveField(30) final String? language}) = _$CompanyImpl;

  factory _Company.fromJson(Map<String, dynamic> json) = _$CompanyImpl.fromJson;

  @override
  @HiveField(0)
  String get id;
  @override
  @HiveField(1)
  String get name;
  @override
  @HiveField(2)
  String? get legalName;
  @override
  @HiveField(3)
  String? get tagline;
  @override
  @HiveField(4)
  String? get description;
  @override
  @HiveField(5)
  String? get email;
  @override
  @HiveField(6)
  String? get phone;
  @override
  @HiveField(7)
  String? get website;
  @override
  @HiveField(8)
  String? get address;
  @override
  @HiveField(9)
  String? get city;
  @override
  @HiveField(10)
  String? get state;
  @override
  @HiveField(11)
  String? get zipCode;
  @override
  @HiveField(12)
  String? get country;
  @override
  @HiveField(13)
  String? get taxId;
  @override
  @HiveField(14)
  String? get registrationNumber;
  @override
  @HiveField(15)
  String? get logoUrl;
  @override
  @HiveField(16)
  String? get logoPath;
  @override
  @HiveField(17)
  CompanyType get type;
  @override
  @HiveField(18)
  CompanyStatus get status;
  @override
  @HiveField(19)
  DateTime get createdAt;
  @override
  @HiveField(20)
  DateTime get updatedAt;
  @override
  @HiveField(21)
  String? get bankName;
  @override
  @HiveField(22)
  String? get bankAccount;
  @override
  @HiveField(23)
  String? get bankRouting;
  @override
  @HiveField(24)
  String? get termsAndConditions;
  @override
  @HiveField(25)
  String? get privacyPolicy;
  @override
  @HiveField(26)
  int get defaultPaymentTerms;
  @override
  @HiveField(27)
  double get defaultTaxRate;
  @override
  @HiveField(28)
  String? get currency;
  @override
  @HiveField(29)
  String? get timezone;
  @override
  @HiveField(30)
  String? get language;

  /// Create a copy of Company
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompanyImplCopyWith<_$CompanyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
