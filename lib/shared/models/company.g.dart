// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CompanyAdapter extends TypeAdapter<Company> {
  @override
  final int typeId = 12;

  @override
  Company read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Company(
      id: fields[0] as String,
      name: fields[1] as String,
      legalName: fields[2] as String?,
      tagline: fields[3] as String?,
      description: fields[4] as String?,
      email: fields[5] as String?,
      phone: fields[6] as String?,
      website: fields[7] as String?,
      address: fields[8] as String?,
      city: fields[9] as String?,
      state: fields[10] as String?,
      zipCode: fields[11] as String?,
      country: fields[12] as String?,
      taxId: fields[13] as String?,
      registrationNumber: fields[14] as String?,
      logoUrl: fields[15] as String?,
      logoPath: fields[16] as String?,
      type: fields[17] as CompanyType,
      status: fields[18] as CompanyStatus,
      createdAt: fields[19] as DateTime,
      updatedAt: fields[20] as DateTime,
      bankName: fields[21] as String?,
      bankAccount: fields[22] as String?,
      bankRouting: fields[23] as String?,
      termsAndConditions: fields[24] as String?,
      privacyPolicy: fields[25] as String?,
      defaultPaymentTerms: fields[26] as int,
      defaultTaxRate: fields[27] as double,
      currency: fields[28] as String?,
      timezone: fields[29] as String?,
      language: fields[30] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Company obj) {
    writer
      ..writeByte(31)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.legalName)
      ..writeByte(3)
      ..write(obj.tagline)
      ..writeByte(4)
      ..write(obj.description)
      ..writeByte(5)
      ..write(obj.email)
      ..writeByte(6)
      ..write(obj.phone)
      ..writeByte(7)
      ..write(obj.website)
      ..writeByte(8)
      ..write(obj.address)
      ..writeByte(9)
      ..write(obj.city)
      ..writeByte(10)
      ..write(obj.state)
      ..writeByte(11)
      ..write(obj.zipCode)
      ..writeByte(12)
      ..write(obj.country)
      ..writeByte(13)
      ..write(obj.taxId)
      ..writeByte(14)
      ..write(obj.registrationNumber)
      ..writeByte(15)
      ..write(obj.logoUrl)
      ..writeByte(16)
      ..write(obj.logoPath)
      ..writeByte(17)
      ..write(obj.type)
      ..writeByte(18)
      ..write(obj.status)
      ..writeByte(19)
      ..write(obj.createdAt)
      ..writeByte(20)
      ..write(obj.updatedAt)
      ..writeByte(21)
      ..write(obj.bankName)
      ..writeByte(22)
      ..write(obj.bankAccount)
      ..writeByte(23)
      ..write(obj.bankRouting)
      ..writeByte(24)
      ..write(obj.termsAndConditions)
      ..writeByte(25)
      ..write(obj.privacyPolicy)
      ..writeByte(26)
      ..write(obj.defaultPaymentTerms)
      ..writeByte(27)
      ..write(obj.defaultTaxRate)
      ..writeByte(28)
      ..write(obj.currency)
      ..writeByte(29)
      ..write(obj.timezone)
      ..writeByte(30)
      ..write(obj.language);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CompanyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CompanyTypeAdapter extends TypeAdapter<CompanyType> {
  @override
  final int typeId = 13;

  @override
  CompanyType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return CompanyType.soleProprietorship;
      case 1:
        return CompanyType.partnership;
      case 2:
        return CompanyType.llc;
      case 3:
        return CompanyType.corporation;
      case 4:
        return CompanyType.sCorporation;
      case 5:
        return CompanyType.nonprofit;
      default:
        return CompanyType.soleProprietorship;
    }
  }

  @override
  void write(BinaryWriter writer, CompanyType obj) {
    switch (obj) {
      case CompanyType.soleProprietorship:
        writer.writeByte(0);
        break;
      case CompanyType.partnership:
        writer.writeByte(1);
        break;
      case CompanyType.llc:
        writer.writeByte(2);
        break;
      case CompanyType.corporation:
        writer.writeByte(3);
        break;
      case CompanyType.sCorporation:
        writer.writeByte(4);
        break;
      case CompanyType.nonprofit:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CompanyTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CompanyStatusAdapter extends TypeAdapter<CompanyStatus> {
  @override
  final int typeId = 14;

  @override
  CompanyStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return CompanyStatus.active;
      case 1:
        return CompanyStatus.inactive;
      case 2:
        return CompanyStatus.suspended;
      case 3:
        return CompanyStatus.dissolved;
      default:
        return CompanyStatus.active;
    }
  }

  @override
  void write(BinaryWriter writer, CompanyStatus obj) {
    switch (obj) {
      case CompanyStatus.active:
        writer.writeByte(0);
        break;
      case CompanyStatus.inactive:
        writer.writeByte(1);
        break;
      case CompanyStatus.suspended:
        writer.writeByte(2);
        break;
      case CompanyStatus.dissolved:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CompanyStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompanyImpl _$$CompanyImplFromJson(Map<String, dynamic> json) =>
    _$CompanyImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      legalName: json['legalName'] as String?,
      tagline: json['tagline'] as String?,
      description: json['description'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      website: json['website'] as String?,
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      zipCode: json['zipCode'] as String?,
      country: json['country'] as String?,
      taxId: json['taxId'] as String?,
      registrationNumber: json['registrationNumber'] as String?,
      logoUrl: json['logoUrl'] as String?,
      logoPath: json['logoPath'] as String?,
      type: $enumDecodeNullable(_$CompanyTypeEnumMap, json['type']) ??
          CompanyType.llc,
      status: $enumDecodeNullable(_$CompanyStatusEnumMap, json['status']) ??
          CompanyStatus.active,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      bankName: json['bankName'] as String?,
      bankAccount: json['bankAccount'] as String?,
      bankRouting: json['bankRouting'] as String?,
      termsAndConditions: json['termsAndConditions'] as String?,
      privacyPolicy: json['privacyPolicy'] as String?,
      defaultPaymentTerms: (json['defaultPaymentTerms'] as num?)?.toInt() ?? 30,
      defaultTaxRate: (json['defaultTaxRate'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency'] as String?,
      timezone: json['timezone'] as String?,
      language: json['language'] as String?,
    );

Map<String, dynamic> _$$CompanyImplToJson(_$CompanyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'legalName': instance.legalName,
      'tagline': instance.tagline,
      'description': instance.description,
      'email': instance.email,
      'phone': instance.phone,
      'website': instance.website,
      'address': instance.address,
      'city': instance.city,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'country': instance.country,
      'taxId': instance.taxId,
      'registrationNumber': instance.registrationNumber,
      'logoUrl': instance.logoUrl,
      'logoPath': instance.logoPath,
      'type': _$CompanyTypeEnumMap[instance.type]!,
      'status': _$CompanyStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'bankName': instance.bankName,
      'bankAccount': instance.bankAccount,
      'bankRouting': instance.bankRouting,
      'termsAndConditions': instance.termsAndConditions,
      'privacyPolicy': instance.privacyPolicy,
      'defaultPaymentTerms': instance.defaultPaymentTerms,
      'defaultTaxRate': instance.defaultTaxRate,
      'currency': instance.currency,
      'timezone': instance.timezone,
      'language': instance.language,
    };

const _$CompanyTypeEnumMap = {
  CompanyType.soleProprietorship: 'soleProprietorship',
  CompanyType.partnership: 'partnership',
  CompanyType.llc: 'llc',
  CompanyType.corporation: 'corporation',
  CompanyType.sCorporation: 'sCorporation',
  CompanyType.nonprofit: 'nonprofit',
};

const _$CompanyStatusEnumMap = {
  CompanyStatus.active: 'active',
  CompanyStatus.inactive: 'inactive',
  CompanyStatus.suspended: 'suspended',
  CompanyStatus.dissolved: 'dissolved',
};
