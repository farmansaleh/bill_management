// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class InvoiceAdapter extends TypeAdapter<Invoice> {
  @override
  final int typeId = 7;

  @override
  Invoice read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Invoice(
      id: fields[0] as String,
      invoiceNumber: fields[1] as String,
      customer: fields[2] as Customer,
      items: (fields[3] as List).cast<InvoiceItem>(),
      issueDate: fields[4] as DateTime,
      subtotal: fields[7] as double,
      taxRate: fields[8] as double,
      taxAmount: fields[9] as double,
      discountAmount: fields[10] as double,
      totalAmount: fields[11] as double,
      notes: fields[12] as String?,
      terms: fields[13] as String?,
      paymentTerms: fields[14] as String?,
      paymentMethod: fields[16] as String?,
      reference: fields[17] as String?,
      createdAt: fields[18] as DateTime,
      updatedAt: fields[19] as DateTime,
      revision: fields[20] as int,
      pdfPath: fields[21] as String?,
      specifications: (fields[22] as List).cast<Specification>(),
      deliveryAddress: fields[23] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Invoice obj) {
    writer
      ..writeByte(21)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.invoiceNumber)
      ..writeByte(2)
      ..write(obj.customer)
      ..writeByte(3)
      ..write(obj.items)
      ..writeByte(4)
      ..write(obj.issueDate)
      ..writeByte(7)
      ..write(obj.subtotal)
      ..writeByte(8)
      ..write(obj.taxRate)
      ..writeByte(9)
      ..write(obj.taxAmount)
      ..writeByte(10)
      ..write(obj.discountAmount)
      ..writeByte(11)
      ..write(obj.totalAmount)
      ..writeByte(12)
      ..write(obj.notes)
      ..writeByte(13)
      ..write(obj.terms)
      ..writeByte(14)
      ..write(obj.paymentTerms)
      ..writeByte(16)
      ..write(obj.paymentMethod)
      ..writeByte(17)
      ..write(obj.reference)
      ..writeByte(18)
      ..write(obj.createdAt)
      ..writeByte(19)
      ..write(obj.updatedAt)
      ..writeByte(20)
      ..write(obj.revision)
      ..writeByte(21)
      ..write(obj.pdfPath)
      ..writeByte(22)
      ..write(obj.specifications)
      ..writeByte(23)
      ..write(obj.deliveryAddress);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InvoiceAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceImpl _$$InvoiceImplFromJson(Map<String, dynamic> json) =>
    _$InvoiceImpl(
      id: json['id'] as String,
      invoiceNumber: json['invoiceNumber'] as String,
      customer: Customer.fromJson(json['customer'] as Map<String, dynamic>),
      items: (json['items'] as List<dynamic>)
          .map((e) => InvoiceItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      issueDate: DateTime.parse(json['issueDate'] as String),
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
      taxRate: (json['taxRate'] as num?)?.toDouble() ?? 0.0,
      taxAmount: (json['taxAmount'] as num?)?.toDouble() ?? 0.0,
      discountAmount: (json['discountAmount'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      notes: json['notes'] as String?,
      terms: json['terms'] as String?,
      paymentTerms: json['paymentTerms'] as String?,
      paymentMethod: json['paymentMethod'] as String?,
      reference: json['reference'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      revision: (json['revision'] as num?)?.toInt() ?? 0,
      pdfPath: json['pdfPath'] as String?,
      specifications: (json['specifications'] as List<dynamic>?)
              ?.map((e) => Specification.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      deliveryAddress: json['deliveryAddress'] as String?,
    );

Map<String, dynamic> _$$InvoiceImplToJson(_$InvoiceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'invoiceNumber': instance.invoiceNumber,
      'customer': instance.customer,
      'items': instance.items,
      'issueDate': instance.issueDate.toIso8601String(),
      'subtotal': instance.subtotal,
      'taxRate': instance.taxRate,
      'taxAmount': instance.taxAmount,
      'discountAmount': instance.discountAmount,
      'totalAmount': instance.totalAmount,
      'notes': instance.notes,
      'terms': instance.terms,
      'paymentTerms': instance.paymentTerms,
      'paymentMethod': instance.paymentMethod,
      'reference': instance.reference,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'revision': instance.revision,
      'pdfPath': instance.pdfPath,
      'specifications': instance.specifications,
      'deliveryAddress': instance.deliveryAddress,
    };
