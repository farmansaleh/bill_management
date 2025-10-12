// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CustomerAdapter extends TypeAdapter<Customer> {
  @override
  final int typeId = 0;

  @override
  Customer read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Customer(
      id: fields[0] as String,
      name: fields[1] as String,
      mobile: fields[2] as String,
      email: fields[3] as String?,
      notes: fields[4] as String?,
      status: fields[5] as CustomerStatus,
      createdAt: fields[6] as DateTime,
      updatedAt: fields[7] as DateTime,
      totalInvoices: fields[8] as int,
      totalAmount: fields[9] as double,
      address: fields[10] as String?,
      city: fields[11] as String?,
      state: fields[12] as String?,
      zipCode: fields[13] as String?,
      country: fields[14] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Customer obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.mobile)
      ..writeByte(3)
      ..write(obj.email)
      ..writeByte(4)
      ..write(obj.notes)
      ..writeByte(5)
      ..write(obj.status)
      ..writeByte(6)
      ..write(obj.createdAt)
      ..writeByte(7)
      ..write(obj.updatedAt)
      ..writeByte(8)
      ..write(obj.totalInvoices)
      ..writeByte(9)
      ..write(obj.totalAmount)
      ..writeByte(10)
      ..write(obj.address)
      ..writeByte(11)
      ..write(obj.city)
      ..writeByte(12)
      ..write(obj.state)
      ..writeByte(13)
      ..write(obj.zipCode)
      ..writeByte(14)
      ..write(obj.country);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CustomerAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CustomerStatusAdapter extends TypeAdapter<CustomerStatus> {
  @override
  final int typeId = 1;

  @override
  CustomerStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return CustomerStatus.active;
      case 1:
        return CustomerStatus.inactive;
      case 2:
        return CustomerStatus.suspended;
      default:
        return CustomerStatus.active;
    }
  }

  @override
  void write(BinaryWriter writer, CustomerStatus obj) {
    switch (obj) {
      case CustomerStatus.active:
        writer.writeByte(0);
        break;
      case CustomerStatus.inactive:
        writer.writeByte(1);
        break;
      case CustomerStatus.suspended:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CustomerStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CustomerImpl _$$CustomerImplFromJson(Map<String, dynamic> json) =>
    _$CustomerImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      mobile: json['mobile'] as String,
      email: json['email'] as String?,
      notes: json['notes'] as String?,
      status: $enumDecodeNullable(_$CustomerStatusEnumMap, json['status']) ??
          CustomerStatus.active,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      totalInvoices: (json['totalInvoices'] as num?)?.toInt() ?? 0,
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      zipCode: json['zipCode'] as String?,
      country: json['country'] as String?,
    );

Map<String, dynamic> _$$CustomerImplToJson(_$CustomerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'mobile': instance.mobile,
      'email': instance.email,
      'notes': instance.notes,
      'status': _$CustomerStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'totalInvoices': instance.totalInvoices,
      'totalAmount': instance.totalAmount,
      'address': instance.address,
      'city': instance.city,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'country': instance.country,
    };

const _$CustomerStatusEnumMap = {
  CustomerStatus.active: 'active',
  CustomerStatus.inactive: 'inactive',
  CustomerStatus.suspended: 'suspended',
};
