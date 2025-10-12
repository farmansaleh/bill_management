// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Invoice _$InvoiceFromJson(Map<String, dynamic> json) {
  return _Invoice.fromJson(json);
}

/// @nodoc
mixin _$Invoice {
  @HiveField(0)
  String get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String get invoiceNumber => throw _privateConstructorUsedError;
  @HiveField(2)
  Customer get customer => throw _privateConstructorUsedError;
  @HiveField(3)
  List<InvoiceItem> get items => throw _privateConstructorUsedError;
  @HiveField(4)
  DateTime get issueDate => throw _privateConstructorUsedError;
  @HiveField(5)
  DateTime? get dueDate => throw _privateConstructorUsedError;
  @HiveField(6)
  PaymentStatus get paymentStatus => throw _privateConstructorUsedError;
  @HiveField(7)
  double get subtotal => throw _privateConstructorUsedError;
  @HiveField(8)
  double get taxRate => throw _privateConstructorUsedError;
  @HiveField(9)
  double get taxAmount => throw _privateConstructorUsedError;
  @HiveField(10)
  double get discountAmount => throw _privateConstructorUsedError;
  @HiveField(11)
  double get totalAmount => throw _privateConstructorUsedError;
  @HiveField(12)
  String? get notes => throw _privateConstructorUsedError;
  @HiveField(13)
  String? get terms => throw _privateConstructorUsedError;
  @HiveField(14)
  String? get paymentTerms => throw _privateConstructorUsedError;
  @HiveField(15)
  DateTime? get paidDate => throw _privateConstructorUsedError;
  @HiveField(16)
  String? get paymentMethod => throw _privateConstructorUsedError;
  @HiveField(17)
  String? get reference => throw _privateConstructorUsedError;
  @HiveField(18)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @HiveField(19)
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @HiveField(20)
  int get revision => throw _privateConstructorUsedError;
  @HiveField(21)
  String? get pdfPath => throw _privateConstructorUsedError;

  /// Serializes this Invoice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceCopyWith<Invoice> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceCopyWith<$Res> {
  factory $InvoiceCopyWith(Invoice value, $Res Function(Invoice) then) =
      _$InvoiceCopyWithImpl<$Res, Invoice>;
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) String invoiceNumber,
      @HiveField(2) Customer customer,
      @HiveField(3) List<InvoiceItem> items,
      @HiveField(4) DateTime issueDate,
      @HiveField(5) DateTime? dueDate,
      @HiveField(6) PaymentStatus paymentStatus,
      @HiveField(7) double subtotal,
      @HiveField(8) double taxRate,
      @HiveField(9) double taxAmount,
      @HiveField(10) double discountAmount,
      @HiveField(11) double totalAmount,
      @HiveField(12) String? notes,
      @HiveField(13) String? terms,
      @HiveField(14) String? paymentTerms,
      @HiveField(15) DateTime? paidDate,
      @HiveField(16) String? paymentMethod,
      @HiveField(17) String? reference,
      @HiveField(18) DateTime createdAt,
      @HiveField(19) DateTime updatedAt,
      @HiveField(20) int revision,
      @HiveField(21) String? pdfPath});

  $CustomerCopyWith<$Res> get customer;
}

/// @nodoc
class _$InvoiceCopyWithImpl<$Res, $Val extends Invoice>
    implements $InvoiceCopyWith<$Res> {
  _$InvoiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceNumber = null,
    Object? customer = null,
    Object? items = null,
    Object? issueDate = null,
    Object? dueDate = freezed,
    Object? paymentStatus = null,
    Object? subtotal = null,
    Object? taxRate = null,
    Object? taxAmount = null,
    Object? discountAmount = null,
    Object? totalAmount = null,
    Object? notes = freezed,
    Object? terms = freezed,
    Object? paymentTerms = freezed,
    Object? paidDate = freezed,
    Object? paymentMethod = freezed,
    Object? reference = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? revision = null,
    Object? pdfPath = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNumber: null == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      customer: null == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as Customer,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<InvoiceItem>,
      issueDate: null == issueDate
          ? _value.issueDate
          : issueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as PaymentStatus,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      taxRate: null == taxRate
          ? _value.taxRate
          : taxRate // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _value.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      terms: freezed == terms
          ? _value.terms
          : terms // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentTerms: freezed == paymentTerms
          ? _value.paymentTerms
          : paymentTerms // ignore: cast_nullable_to_non_nullable
              as String?,
      paidDate: freezed == paidDate
          ? _value.paidDate
          : paidDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      reference: freezed == reference
          ? _value.reference
          : reference // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      revision: null == revision
          ? _value.revision
          : revision // ignore: cast_nullable_to_non_nullable
              as int,
      pdfPath: freezed == pdfPath
          ? _value.pdfPath
          : pdfPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomerCopyWith<$Res> get customer {
    return $CustomerCopyWith<$Res>(_value.customer, (value) {
      return _then(_value.copyWith(customer: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InvoiceImplCopyWith<$Res> implements $InvoiceCopyWith<$Res> {
  factory _$$InvoiceImplCopyWith(
          _$InvoiceImpl value, $Res Function(_$InvoiceImpl) then) =
      __$$InvoiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) String invoiceNumber,
      @HiveField(2) Customer customer,
      @HiveField(3) List<InvoiceItem> items,
      @HiveField(4) DateTime issueDate,
      @HiveField(5) DateTime? dueDate,
      @HiveField(6) PaymentStatus paymentStatus,
      @HiveField(7) double subtotal,
      @HiveField(8) double taxRate,
      @HiveField(9) double taxAmount,
      @HiveField(10) double discountAmount,
      @HiveField(11) double totalAmount,
      @HiveField(12) String? notes,
      @HiveField(13) String? terms,
      @HiveField(14) String? paymentTerms,
      @HiveField(15) DateTime? paidDate,
      @HiveField(16) String? paymentMethod,
      @HiveField(17) String? reference,
      @HiveField(18) DateTime createdAt,
      @HiveField(19) DateTime updatedAt,
      @HiveField(20) int revision,
      @HiveField(21) String? pdfPath});

  @override
  $CustomerCopyWith<$Res> get customer;
}

/// @nodoc
class __$$InvoiceImplCopyWithImpl<$Res>
    extends _$InvoiceCopyWithImpl<$Res, _$InvoiceImpl>
    implements _$$InvoiceImplCopyWith<$Res> {
  __$$InvoiceImplCopyWithImpl(
      _$InvoiceImpl _value, $Res Function(_$InvoiceImpl) _then)
      : super(_value, _then);

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceNumber = null,
    Object? customer = null,
    Object? items = null,
    Object? issueDate = null,
    Object? dueDate = freezed,
    Object? paymentStatus = null,
    Object? subtotal = null,
    Object? taxRate = null,
    Object? taxAmount = null,
    Object? discountAmount = null,
    Object? totalAmount = null,
    Object? notes = freezed,
    Object? terms = freezed,
    Object? paymentTerms = freezed,
    Object? paidDate = freezed,
    Object? paymentMethod = freezed,
    Object? reference = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? revision = null,
    Object? pdfPath = freezed,
  }) {
    return _then(_$InvoiceImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNumber: null == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      customer: null == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as Customer,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<InvoiceItem>,
      issueDate: null == issueDate
          ? _value.issueDate
          : issueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as PaymentStatus,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      taxRate: null == taxRate
          ? _value.taxRate
          : taxRate // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _value.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      terms: freezed == terms
          ? _value.terms
          : terms // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentTerms: freezed == paymentTerms
          ? _value.paymentTerms
          : paymentTerms // ignore: cast_nullable_to_non_nullable
              as String?,
      paidDate: freezed == paidDate
          ? _value.paidDate
          : paidDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      reference: freezed == reference
          ? _value.reference
          : reference // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      revision: null == revision
          ? _value.revision
          : revision // ignore: cast_nullable_to_non_nullable
              as int,
      pdfPath: freezed == pdfPath
          ? _value.pdfPath
          : pdfPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoiceImpl implements _Invoice {
  const _$InvoiceImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) required this.invoiceNumber,
      @HiveField(2) required this.customer,
      @HiveField(3) required final List<InvoiceItem> items,
      @HiveField(4) required this.issueDate,
      @HiveField(5) this.dueDate,
      @HiveField(6) this.paymentStatus = PaymentStatus.pending,
      @HiveField(7) this.subtotal = 0.0,
      @HiveField(8) this.taxRate = 0.0,
      @HiveField(9) this.taxAmount = 0.0,
      @HiveField(10) this.discountAmount = 0.0,
      @HiveField(11) this.totalAmount = 0.0,
      @HiveField(12) this.notes,
      @HiveField(13) this.terms,
      @HiveField(14) this.paymentTerms,
      @HiveField(15) this.paidDate,
      @HiveField(16) this.paymentMethod,
      @HiveField(17) this.reference,
      @HiveField(18) required this.createdAt,
      @HiveField(19) required this.updatedAt,
      @HiveField(20) this.revision = 0,
      @HiveField(21) this.pdfPath})
      : _items = items;

  factory _$InvoiceImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceImplFromJson(json);

  @override
  @HiveField(0)
  final String id;
  @override
  @HiveField(1)
  final String invoiceNumber;
  @override
  @HiveField(2)
  final Customer customer;
  final List<InvoiceItem> _items;
  @override
  @HiveField(3)
  List<InvoiceItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @HiveField(4)
  final DateTime issueDate;
  @override
  @HiveField(5)
  final DateTime? dueDate;
  @override
  @JsonKey()
  @HiveField(6)
  final PaymentStatus paymentStatus;
  @override
  @JsonKey()
  @HiveField(7)
  final double subtotal;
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
  final double discountAmount;
  @override
  @JsonKey()
  @HiveField(11)
  final double totalAmount;
  @override
  @HiveField(12)
  final String? notes;
  @override
  @HiveField(13)
  final String? terms;
  @override
  @HiveField(14)
  final String? paymentTerms;
  @override
  @HiveField(15)
  final DateTime? paidDate;
  @override
  @HiveField(16)
  final String? paymentMethod;
  @override
  @HiveField(17)
  final String? reference;
  @override
  @HiveField(18)
  final DateTime createdAt;
  @override
  @HiveField(19)
  final DateTime updatedAt;
  @override
  @JsonKey()
  @HiveField(20)
  final int revision;
  @override
  @HiveField(21)
  final String? pdfPath;

  @override
  String toString() {
    return 'Invoice(id: $id, invoiceNumber: $invoiceNumber, customer: $customer, items: $items, issueDate: $issueDate, dueDate: $dueDate, paymentStatus: $paymentStatus, subtotal: $subtotal, taxRate: $taxRate, taxAmount: $taxAmount, discountAmount: $discountAmount, totalAmount: $totalAmount, notes: $notes, terms: $terms, paymentTerms: $paymentTerms, paidDate: $paidDate, paymentMethod: $paymentMethod, reference: $reference, createdAt: $createdAt, updatedAt: $updatedAt, revision: $revision, pdfPath: $pdfPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.invoiceNumber, invoiceNumber) ||
                other.invoiceNumber == invoiceNumber) &&
            (identical(other.customer, customer) ||
                other.customer == customer) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.issueDate, issueDate) ||
                other.issueDate == issueDate) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.taxRate, taxRate) || other.taxRate == taxRate) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.terms, terms) || other.terms == terms) &&
            (identical(other.paymentTerms, paymentTerms) ||
                other.paymentTerms == paymentTerms) &&
            (identical(other.paidDate, paidDate) ||
                other.paidDate == paidDate) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.reference, reference) ||
                other.reference == reference) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.revision, revision) ||
                other.revision == revision) &&
            (identical(other.pdfPath, pdfPath) || other.pdfPath == pdfPath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        invoiceNumber,
        customer,
        const DeepCollectionEquality().hash(_items),
        issueDate,
        dueDate,
        paymentStatus,
        subtotal,
        taxRate,
        taxAmount,
        discountAmount,
        totalAmount,
        notes,
        terms,
        paymentTerms,
        paidDate,
        paymentMethod,
        reference,
        createdAt,
        updatedAt,
        revision,
        pdfPath
      ]);

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceImplCopyWith<_$InvoiceImpl> get copyWith =>
      __$$InvoiceImplCopyWithImpl<_$InvoiceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceImplToJson(
      this,
    );
  }
}

abstract class _Invoice implements Invoice {
  const factory _Invoice(
      {@HiveField(0) required final String id,
      @HiveField(1) required final String invoiceNumber,
      @HiveField(2) required final Customer customer,
      @HiveField(3) required final List<InvoiceItem> items,
      @HiveField(4) required final DateTime issueDate,
      @HiveField(5) final DateTime? dueDate,
      @HiveField(6) final PaymentStatus paymentStatus,
      @HiveField(7) final double subtotal,
      @HiveField(8) final double taxRate,
      @HiveField(9) final double taxAmount,
      @HiveField(10) final double discountAmount,
      @HiveField(11) final double totalAmount,
      @HiveField(12) final String? notes,
      @HiveField(13) final String? terms,
      @HiveField(14) final String? paymentTerms,
      @HiveField(15) final DateTime? paidDate,
      @HiveField(16) final String? paymentMethod,
      @HiveField(17) final String? reference,
      @HiveField(18) required final DateTime createdAt,
      @HiveField(19) required final DateTime updatedAt,
      @HiveField(20) final int revision,
      @HiveField(21) final String? pdfPath}) = _$InvoiceImpl;

  factory _Invoice.fromJson(Map<String, dynamic> json) = _$InvoiceImpl.fromJson;

  @override
  @HiveField(0)
  String get id;
  @override
  @HiveField(1)
  String get invoiceNumber;
  @override
  @HiveField(2)
  Customer get customer;
  @override
  @HiveField(3)
  List<InvoiceItem> get items;
  @override
  @HiveField(4)
  DateTime get issueDate;
  @override
  @HiveField(5)
  DateTime? get dueDate;
  @override
  @HiveField(6)
  PaymentStatus get paymentStatus;
  @override
  @HiveField(7)
  double get subtotal;
  @override
  @HiveField(8)
  double get taxRate;
  @override
  @HiveField(9)
  double get taxAmount;
  @override
  @HiveField(10)
  double get discountAmount;
  @override
  @HiveField(11)
  double get totalAmount;
  @override
  @HiveField(12)
  String? get notes;
  @override
  @HiveField(13)
  String? get terms;
  @override
  @HiveField(14)
  String? get paymentTerms;
  @override
  @HiveField(15)
  DateTime? get paidDate;
  @override
  @HiveField(16)
  String? get paymentMethod;
  @override
  @HiveField(17)
  String? get reference;
  @override
  @HiveField(18)
  DateTime get createdAt;
  @override
  @HiveField(19)
  DateTime get updatedAt;
  @override
  @HiveField(20)
  int get revision;
  @override
  @HiveField(21)
  String? get pdfPath;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceImplCopyWith<_$InvoiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
