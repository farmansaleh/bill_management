// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_item.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class InvoiceItemAdapter extends TypeAdapter<InvoiceItem> {
  @override
  final int typeId = 10;

  @override
  InvoiceItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InvoiceItem(
      id: fields[0] as String,
      product: fields[1] as Product,
      quantity: fields[2] as double,
      unitPrice: fields[3] as double,
      width: fields[4] as double,
      height: fields[5] as double,
      area: fields[6] as double,
      discount: fields[7] as double,
      taxRate: fields[8] as double,
      taxAmount: fields[9] as double,
      totalAmount: fields[10] as double,
      description: fields[11] as String?,
      notes: fields[12] as String?,
      status: fields[13] as InvoiceItemStatus,
      createdAt: fields[14] as DateTime,
      updatedAt: fields[15] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, InvoiceItem obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.product)
      ..writeByte(2)
      ..write(obj.quantity)
      ..writeByte(3)
      ..write(obj.unitPrice)
      ..writeByte(4)
      ..write(obj.width)
      ..writeByte(5)
      ..write(obj.height)
      ..writeByte(6)
      ..write(obj.area)
      ..writeByte(7)
      ..write(obj.discount)
      ..writeByte(8)
      ..write(obj.taxRate)
      ..writeByte(9)
      ..write(obj.taxAmount)
      ..writeByte(10)
      ..write(obj.totalAmount)
      ..writeByte(11)
      ..write(obj.description)
      ..writeByte(12)
      ..write(obj.notes)
      ..writeByte(13)
      ..write(obj.status)
      ..writeByte(14)
      ..write(obj.createdAt)
      ..writeByte(15)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InvoiceItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class InvoiceItemStatusAdapter extends TypeAdapter<InvoiceItemStatus> {
  @override
  final int typeId = 11;

  @override
  InvoiceItemStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return InvoiceItemStatus.active;
      case 1:
        return InvoiceItemStatus.removed;
      case 2:
        return InvoiceItemStatus.modified;
      default:
        return InvoiceItemStatus.active;
    }
  }

  @override
  void write(BinaryWriter writer, InvoiceItemStatus obj) {
    switch (obj) {
      case InvoiceItemStatus.active:
        writer.writeByte(0);
        break;
      case InvoiceItemStatus.removed:
        writer.writeByte(1);
        break;
      case InvoiceItemStatus.modified:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InvoiceItemStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceItemImpl _$$InvoiceItemImplFromJson(Map<String, dynamic> json) =>
    _$InvoiceItemImpl(
      id: json['id'] as String,
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
      quantity: (json['quantity'] as num).toDouble(),
      unitPrice: (json['unitPrice'] as num).toDouble(),
      width: (json['width'] as num?)?.toDouble() ?? 0.0,
      height: (json['height'] as num?)?.toDouble() ?? 0.0,
      area: (json['area'] as num?)?.toDouble() ?? 0.0,
      discount: (json['discount'] as num?)?.toDouble() ?? 0.0,
      taxRate: (json['taxRate'] as num?)?.toDouble() ?? 0.0,
      taxAmount: (json['taxAmount'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] as String?,
      notes: json['notes'] as String?,
      status: $enumDecodeNullable(_$InvoiceItemStatusEnumMap, json['status']) ??
          InvoiceItemStatus.active,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$InvoiceItemImplToJson(_$InvoiceItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product': instance.product,
      'quantity': instance.quantity,
      'unitPrice': instance.unitPrice,
      'width': instance.width,
      'height': instance.height,
      'area': instance.area,
      'discount': instance.discount,
      'taxRate': instance.taxRate,
      'taxAmount': instance.taxAmount,
      'totalAmount': instance.totalAmount,
      'description': instance.description,
      'notes': instance.notes,
      'status': _$InvoiceItemStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$InvoiceItemStatusEnumMap = {
  InvoiceItemStatus.active: 'active',
  InvoiceItemStatus.removed: 'removed',
  InvoiceItemStatus.modified: 'modified',
};
