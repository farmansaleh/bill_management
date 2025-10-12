// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoiceItem _$InvoiceItemFromJson(Map<String, dynamic> json) {
  return _InvoiceItem.fromJson(json);
}

/// @nodoc
mixin _$InvoiceItem {
  @HiveField(0)
  String get id => throw _privateConstructorUsedError;
  @HiveField(1)
  Product get product => throw _privateConstructorUsedError;
  @HiveField(2)
  double get quantity => throw _privateConstructorUsedError;
  @HiveField(3)
  double get unitPrice => throw _privateConstructorUsedError;
  @HiveField(4)
  double get width => throw _privateConstructorUsedError;
  @HiveField(5)
  double get height => throw _privateConstructorUsedError;
  @HiveField(6)
  double get area => throw _privateConstructorUsedError;
  @HiveField(7)
  double get discount => throw _privateConstructorUsedError;
  @HiveField(8)
  double get taxRate => throw _privateConstructorUsedError;
  @HiveField(9)
  double get taxAmount => throw _privateConstructorUsedError;
  @HiveField(10)
  double get totalAmount => throw _privateConstructorUsedError;
  @HiveField(11)
  String? get description => throw _privateConstructorUsedError;
  @HiveField(12)
  String? get notes => throw _privateConstructorUsedError;
  @HiveField(13)
  InvoiceItemStatus get status => throw _privateConstructorUsedError;
  @HiveField(14)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @HiveField(15)
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this InvoiceItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceItemCopyWith<InvoiceItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceItemCopyWith<$Res> {
  factory $InvoiceItemCopyWith(
          InvoiceItem value, $Res Function(InvoiceItem) then) =
      _$InvoiceItemCopyWithImpl<$Res, InvoiceItem>;
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) Product product,
      @HiveField(2) double quantity,
      @HiveField(3) double unitPrice,
      @HiveField(4) double width,
      @HiveField(5) double height,
      @HiveField(6) double area,
      @HiveField(7) double discount,
      @HiveField(8) double taxRate,
      @HiveField(9) double taxAmount,
      @HiveField(10) double totalAmount,
      @HiveField(11) String? description,
      @HiveField(12) String? notes,
      @HiveField(13) InvoiceItemStatus status,
      @HiveField(14) DateTime createdAt,
      @HiveField(15) DateTime updatedAt});

  $ProductCopyWith<$Res> get product;
}

/// @nodoc
class _$InvoiceItemCopyWithImpl<$Res, $Val extends InvoiceItem>
    implements $InvoiceItemCopyWith<$Res> {
  _$InvoiceItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? product = null,
    Object? quantity = null,
    Object? unitPrice = null,
    Object? width = null,
    Object? height = null,
    Object? area = null,
    Object? discount = null,
    Object? taxRate = null,
    Object? taxAmount = null,
    Object? totalAmount = null,
    Object? description = freezed,
    Object? notes = freezed,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as Product,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      area: null == area
          ? _value.area
          : area // ignore: cast_nullable_to_non_nullable
              as double,
      discount: null == discount
          ? _value.discount
          : discount // ignore: cast_nullable_to_non_nullable
              as double,
      taxRate: null == taxRate
          ? _value.taxRate
          : taxRate // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as InvoiceItemStatus,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  /// Create a copy of InvoiceItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProductCopyWith<$Res> get product {
    return $ProductCopyWith<$Res>(_value.product, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InvoiceItemImplCopyWith<$Res>
    implements $InvoiceItemCopyWith<$Res> {
  factory _$$InvoiceItemImplCopyWith(
          _$InvoiceItemImpl value, $Res Function(_$InvoiceItemImpl) then) =
      __$$InvoiceItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) Product product,
      @HiveField(2) double quantity,
      @HiveField(3) double unitPrice,
      @HiveField(4) double width,
      @HiveField(5) double height,
      @HiveField(6) double area,
      @HiveField(7) double discount,
      @HiveField(8) double taxRate,
      @HiveField(9) double taxAmount,
      @HiveField(10) double totalAmount,
      @HiveField(11) String? description,
      @HiveField(12) String? notes,
      @HiveField(13) InvoiceItemStatus status,
      @HiveField(14) DateTime createdAt,
      @HiveField(15) DateTime updatedAt});

  @override
  $ProductCopyWith<$Res> get product;
}

/// @nodoc
class __$$InvoiceItemImplCopyWithImpl<$Res>
    extends _$InvoiceItemCopyWithImpl<$Res, _$InvoiceItemImpl>
    implements _$$InvoiceItemImplCopyWith<$Res> {
  __$$InvoiceItemImplCopyWithImpl(
      _$InvoiceItemImpl _value, $Res Function(_$InvoiceItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? product = null,
    Object? quantity = null,
    Object? unitPrice = null,
    Object? width = null,
    Object? height = null,
    Object? area = null,
    Object? discount = null,
    Object? taxRate = null,
    Object? taxAmount = null,
    Object? totalAmount = null,
    Object? description = freezed,
    Object? notes = freezed,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$InvoiceItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as Product,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      area: null == area
          ? _value.area
          : area // ignore: cast_nullable_to_non_nullable
              as double,
      discount: null == discount
          ? _value.discount
          : discount // ignore: cast_nullable_to_non_nullable
              as double,
      taxRate: null == taxRate
          ? _value.taxRate
          : taxRate // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as InvoiceItemStatus,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoiceItemImpl implements _InvoiceItem {
  const _$InvoiceItemImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) required this.product,
      @HiveField(2) required this.quantity,
      @HiveField(3) required this.unitPrice,
      @HiveField(4) this.width = 0.0,
      @HiveField(5) this.height = 0.0,
      @HiveField(6) this.area = 0.0,
      @HiveField(7) this.discount = 0.0,
      @HiveField(8) this.taxRate = 0.0,
      @HiveField(9) this.taxAmount = 0.0,
      @HiveField(10) this.totalAmount = 0.0,
      @HiveField(11) this.description,
      @HiveField(12) this.notes,
      @HiveField(13) this.status = InvoiceItemStatus.active,
      @HiveField(14) required this.createdAt,
      @HiveField(15) required this.updatedAt});

  factory _$InvoiceItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceItemImplFromJson(json);

  @override
  @HiveField(0)
  final String id;
  @override
  @HiveField(1)
  final Product product;
  @override
  @HiveField(2)
  final double quantity;
  @override
  @HiveField(3)
  final double unitPrice;
  @override
  @JsonKey()
  @HiveField(4)
  final double width;
  @override
  @JsonKey()
  @HiveField(5)
  final double height;
  @override
  @JsonKey()
  @HiveField(6)
  final double area;
  @override
  @JsonKey()
  @HiveField(7)
  final double discount;
  @override
  @JsonKey()
  @HiveField(8)
  final double taxRate;
  @override
  @JsonKey()
  @HiveField(9)
  final double taxAmount;
  @override
  @JsonKey()
  @HiveField(10)
  final double totalAmount;
  @override
  @HiveField(11)
  final String? description;
  @override
  @HiveField(12)
  final String? notes;
  @override
  @JsonKey()
  @HiveField(13)
  final InvoiceItemStatus status;
  @override
  @HiveField(14)
  final DateTime createdAt;
  @override
  @HiveField(15)
  final DateTime updatedAt;

  @override
  String toString() {
    return 'InvoiceItem(id: $id, product: $product, quantity: $quantity, unitPrice: $unitPrice, width: $width, height: $height, area: $area, discount: $discount, taxRate: $taxRate, taxAmount: $taxAmount, totalAmount: $totalAmount, description: $description, notes: $notes, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.area, area) || other.area == area) &&
            (identical(other.discount, discount) ||
                other.discount == discount) &&
            (identical(other.taxRate, taxRate) || other.taxRate == taxRate) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      product,
      quantity,
      unitPrice,
      width,
      height,
      area,
      discount,
      taxRate,
      taxAmount,
      totalAmount,
      description,
      notes,
      status,
      createdAt,
      updatedAt);

  /// Create a copy of InvoiceItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceItemImplCopyWith<_$InvoiceItemImpl> get copyWith =>
      __$$InvoiceItemImplCopyWithImpl<_$InvoiceItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceItemImplToJson(
      this,
    );
  }
}

abstract class _InvoiceItem implements InvoiceItem {
  const factory _InvoiceItem(
      {@HiveField(0) required final String id,
      @HiveField(1) required final Product product,
      @HiveField(2) required final double quantity,
      @HiveField(3) required final double unitPrice,
      @HiveField(4) final double width,
      @HiveField(5) final double height,
      @HiveField(6) final double area,
      @HiveField(7) final double discount,
      @HiveField(8) final double taxRate,
      @HiveField(9) final double taxAmount,
      @HiveField(10) final double totalAmount,
      @HiveField(11) final String? description,
      @HiveField(12) final String? notes,
      @HiveField(13) final InvoiceItemStatus status,
      @HiveField(14) required final DateTime createdAt,
      @HiveField(15) required final DateTime updatedAt}) = _$InvoiceItemImpl;

  factory _InvoiceItem.fromJson(Map<String, dynamic> json) =
      _$InvoiceItemImpl.fromJson;

  @override
  @HiveField(0)
  String get id;
  @override
  @HiveField(1)
  Product get product;
  @override
  @HiveField(2)
  double get quantity;
  @override
  @HiveField(3)
  double get unitPrice;
  @override
  @HiveField(4)
  double get width;
  @override
  @HiveField(5)
  double get height;
  @override
  @HiveField(6)
  double get area;
  @override
  @HiveField(7)
  double get discount;
  @override
  @HiveField(8)
  double get taxRate;
  @override
  @HiveField(9)
  double get taxAmount;
  @override
  @HiveField(10)
  double get totalAmount;
  @override
  @HiveField(11)
  String? get description;
  @override
  @HiveField(12)
  String? get notes;
  @override
  @HiveField(13)
  InvoiceItemStatus get status;
  @override
  @HiveField(14)
  DateTime get createdAt;
  @override
  @HiveField(15)
  DateTime get updatedAt;

  /// Create a copy of InvoiceItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceItemImplCopyWith<_$InvoiceItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
