// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetSubscriptionModelCollection on Isar {
  IsarCollection<SubscriptionModel> get subscriptionModels => this.collection();
}

const SubscriptionModelSchema = CollectionSchema(
  name: r'SubscriptionModel',
  id: 1910962846492805114,
  properties: {
    r'amount': PropertySchema(id: 0, name: r'amount', type: IsarType.double),
    r'billingCycle': PropertySchema(
      id: 1,
      name: r'billingCycle',
      type: IsarType.byte,
      enumMap: _SubscriptionModelbillingCycleEnumValueMap,
    ),
    r'category': PropertySchema(
      id: 2,
      name: r'category',
      type: IsarType.byte,
      enumMap: _SubscriptionModelcategoryEnumValueMap,
    ),
    r'colorValue': PropertySchema(
      id: 3,
      name: r'colorValue',
      type: IsarType.long,
    ),
    r'createdAt': PropertySchema(
      id: 4,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'currency': PropertySchema(
      id: 5,
      name: r'currency',
      type: IsarType.string,
    ),
    r'customCycleDays': PropertySchema(
      id: 6,
      name: r'customCycleDays',
      type: IsarType.long,
    ),
    r'icon': PropertySchema(id: 7, name: r'icon', type: IsarType.string),
    r'name': PropertySchema(id: 8, name: r'name', type: IsarType.string),
    r'nextRenewalDate': PropertySchema(
      id: 9,
      name: r'nextRenewalDate',
      type: IsarType.dateTime,
    ),
    r'notes': PropertySchema(id: 10, name: r'notes', type: IsarType.string),
    r'paymentMethod': PropertySchema(
      id: 11,
      name: r'paymentMethod',
      type: IsarType.byte,
      enumMap: _SubscriptionModelpaymentMethodEnumValueMap,
    ),
    r'reminderDays': PropertySchema(
      id: 12,
      name: r'reminderDays',
      type: IsarType.longList,
    ),
    r'startDate': PropertySchema(
      id: 13,
      name: r'startDate',
      type: IsarType.dateTime,
    ),
    r'status': PropertySchema(
      id: 14,
      name: r'status',
      type: IsarType.byte,
      enumMap: _SubscriptionModelstatusEnumValueMap,
    ),
    r'updatedAt': PropertySchema(
      id: 15,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _subscriptionModelEstimateSize,
  serialize: _subscriptionModelSerialize,
  deserialize: _subscriptionModelDeserialize,
  deserializeProp: _subscriptionModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _subscriptionModelGetId,
  getLinks: _subscriptionModelGetLinks,
  attach: _subscriptionModelAttach,
  version: '3.3.2',
);

int _subscriptionModelEstimateSize(
  SubscriptionModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.currency.length * 3;
  {
    final value = object.icon;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.name.length * 3;
  {
    final value = object.notes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.reminderDays.length * 8;
  return bytesCount;
}

void _subscriptionModelSerialize(
  SubscriptionModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.amount);
  writer.writeByte(offsets[1], object.billingCycle.index);
  writer.writeByte(offsets[2], object.category.index);
  writer.writeLong(offsets[3], object.colorValue);
  writer.writeDateTime(offsets[4], object.createdAt);
  writer.writeString(offsets[5], object.currency);
  writer.writeLong(offsets[6], object.customCycleDays);
  writer.writeString(offsets[7], object.icon);
  writer.writeString(offsets[8], object.name);
  writer.writeDateTime(offsets[9], object.nextRenewalDate);
  writer.writeString(offsets[10], object.notes);
  writer.writeByte(offsets[11], object.paymentMethod.index);
  writer.writeLongList(offsets[12], object.reminderDays);
  writer.writeDateTime(offsets[13], object.startDate);
  writer.writeByte(offsets[14], object.status.index);
  writer.writeDateTime(offsets[15], object.updatedAt);
}

SubscriptionModel _subscriptionModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = SubscriptionModel();
  object.amount = reader.readDouble(offsets[0]);
  object.billingCycle =
      _SubscriptionModelbillingCycleValueEnumMap[reader.readByteOrNull(
        offsets[1],
      )] ??
      BillingCycle.weekly;
  object.category =
      _SubscriptionModelcategoryValueEnumMap[reader.readByteOrNull(
        offsets[2],
      )] ??
      SubscriptionCategory.entertainment;
  object.colorValue = reader.readLong(offsets[3]);
  object.createdAt = reader.readDateTime(offsets[4]);
  object.currency = reader.readString(offsets[5]);
  object.customCycleDays = reader.readLongOrNull(offsets[6]);
  object.icon = reader.readStringOrNull(offsets[7]);
  object.id = id;
  object.name = reader.readString(offsets[8]);
  object.nextRenewalDate = reader.readDateTime(offsets[9]);
  object.notes = reader.readStringOrNull(offsets[10]);
  object.paymentMethod =
      _SubscriptionModelpaymentMethodValueEnumMap[reader.readByteOrNull(
        offsets[11],
      )] ??
      PaymentMethod.creditCard;
  object.reminderDays = reader.readLongList(offsets[12]) ?? [];
  object.startDate = reader.readDateTime(offsets[13]);
  object.status =
      _SubscriptionModelstatusValueEnumMap[reader.readByteOrNull(
        offsets[14],
      )] ??
      SubscriptionStatus.active;
  object.updatedAt = reader.readDateTime(offsets[15]);
  return object;
}

P _subscriptionModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (_SubscriptionModelbillingCycleValueEnumMap[reader.readByteOrNull(
                offset,
              )] ??
              BillingCycle.weekly)
          as P;
    case 2:
      return (_SubscriptionModelcategoryValueEnumMap[reader.readByteOrNull(
                offset,
              )] ??
              SubscriptionCategory.entertainment)
          as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readLongOrNull(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readDateTime(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (_SubscriptionModelpaymentMethodValueEnumMap[reader.readByteOrNull(
                offset,
              )] ??
              PaymentMethod.creditCard)
          as P;
    case 12:
      return (reader.readLongList(offset) ?? []) as P;
    case 13:
      return (reader.readDateTime(offset)) as P;
    case 14:
      return (_SubscriptionModelstatusValueEnumMap[reader.readByteOrNull(
                offset,
              )] ??
              SubscriptionStatus.active)
          as P;
    case 15:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _SubscriptionModelbillingCycleEnumValueMap = {
  'weekly': 0,
  'monthly': 1,
  'quarterly': 2,
  'halfYearly': 3,
  'yearly': 4,
  'custom': 5,
};
const _SubscriptionModelbillingCycleValueEnumMap = {
  0: BillingCycle.weekly,
  1: BillingCycle.monthly,
  2: BillingCycle.quarterly,
  3: BillingCycle.halfYearly,
  4: BillingCycle.yearly,
  5: BillingCycle.custom,
};
const _SubscriptionModelcategoryEnumValueMap = {
  'entertainment': 0,
  'streaming': 1,
  'aiTools': 2,
  'internet': 3,
  'mobile': 4,
  'education': 5,
  'healthAndFitness': 6,
  'productivity': 7,
  'cloudStorage': 8,
  'finance': 9,
  'gaming': 10,
  'other': 11,
};
const _SubscriptionModelcategoryValueEnumMap = {
  0: SubscriptionCategory.entertainment,
  1: SubscriptionCategory.streaming,
  2: SubscriptionCategory.aiTools,
  3: SubscriptionCategory.internet,
  4: SubscriptionCategory.mobile,
  5: SubscriptionCategory.education,
  6: SubscriptionCategory.healthAndFitness,
  7: SubscriptionCategory.productivity,
  8: SubscriptionCategory.cloudStorage,
  9: SubscriptionCategory.finance,
  10: SubscriptionCategory.gaming,
  11: SubscriptionCategory.other,
};
const _SubscriptionModelpaymentMethodEnumValueMap = {
  'creditCard': 0,
  'debitCard': 1,
  'payPal': 2,
  'cash': 3,
  'bankTransfer': 4,
  'other': 5,
};
const _SubscriptionModelpaymentMethodValueEnumMap = {
  0: PaymentMethod.creditCard,
  1: PaymentMethod.debitCard,
  2: PaymentMethod.payPal,
  3: PaymentMethod.cash,
  4: PaymentMethod.bankTransfer,
  5: PaymentMethod.other,
};
const _SubscriptionModelstatusEnumValueMap = {
  'active': 0,
  'paused': 1,
  'expired': 2,
};
const _SubscriptionModelstatusValueEnumMap = {
  0: SubscriptionStatus.active,
  1: SubscriptionStatus.paused,
  2: SubscriptionStatus.expired,
};

Id _subscriptionModelGetId(SubscriptionModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _subscriptionModelGetLinks(
  SubscriptionModel object,
) {
  return [];
}

void _subscriptionModelAttach(
  IsarCollection<dynamic> col,
  Id id,
  SubscriptionModel object,
) {
  object.id = id;
}

extension SubscriptionModelQueryWhereSort
    on QueryBuilder<SubscriptionModel, SubscriptionModel, QWhere> {
  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension SubscriptionModelQueryWhere
    on QueryBuilder<SubscriptionModel, SubscriptionModel, QWhereClause> {
  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterWhereClause>
  idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension SubscriptionModelQueryFilter
    on QueryBuilder<SubscriptionModel, SubscriptionModel, QFilterCondition> {
  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  amountEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'amount',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  amountGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'amount',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  amountLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'amount',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  amountBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'amount',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  billingCycleEqualTo(BillingCycle value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'billingCycle', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  billingCycleGreaterThan(BillingCycle value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'billingCycle',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  billingCycleLessThan(BillingCycle value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'billingCycle',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  billingCycleBetween(
    BillingCycle lower,
    BillingCycle upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'billingCycle',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  categoryEqualTo(SubscriptionCategory value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'category', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  categoryGreaterThan(SubscriptionCategory value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'category',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  categoryLessThan(SubscriptionCategory value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'category',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  categoryBetween(
    SubscriptionCategory lower,
    SubscriptionCategory upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'category',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  colorValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'colorValue', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  colorValueGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'colorValue',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  colorValueLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'colorValue',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  colorValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'colorValue',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  currencyEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'currency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  currencyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'currency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  currencyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'currency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  currencyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'currency',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  currencyStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'currency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  currencyEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'currency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  currencyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'currency',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  currencyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'currency',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  currencyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'currency', value: ''),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  currencyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'currency', value: ''),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  customCycleDaysIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'customCycleDays'),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  customCycleDaysIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'customCycleDays'),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  customCycleDaysEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'customCycleDays', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  customCycleDaysGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'customCycleDays',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  customCycleDaysLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'customCycleDays',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  customCycleDaysBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'customCycleDays',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'icon'),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'icon'),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'icon',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'icon',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'icon',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'icon',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'icon',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'icon',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'icon',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'icon',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'icon', value: ''),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  iconIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'icon', value: ''),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'name',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'name',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nextRenewalDateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'nextRenewalDate', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nextRenewalDateGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'nextRenewalDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nextRenewalDateLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'nextRenewalDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  nextRenewalDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'nextRenewalDate',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'notes'),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'notes'),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'notes',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'notes',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'notes',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'notes', value: ''),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  notesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'notes', value: ''),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  paymentMethodEqualTo(PaymentMethod value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'paymentMethod', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  paymentMethodGreaterThan(PaymentMethod value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'paymentMethod',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  paymentMethodLessThan(PaymentMethod value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'paymentMethod',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  paymentMethodBetween(
    PaymentMethod lower,
    PaymentMethod upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'paymentMethod',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  reminderDaysElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'reminderDays', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  reminderDaysElementGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'reminderDays',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  reminderDaysElementLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'reminderDays',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  reminderDaysElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'reminderDays',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  reminderDaysLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'reminderDays', length, true, length, true);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  reminderDaysIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'reminderDays', 0, true, 0, true);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  reminderDaysIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'reminderDays', 0, false, 999999, true);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  reminderDaysLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'reminderDays', 0, true, length, include);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  reminderDaysLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'reminderDays', length, include, 999999, true);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  reminderDaysLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'reminderDays',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  startDateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'startDate', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  startDateGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'startDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  startDateLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'startDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  startDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'startDate',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  statusEqualTo(SubscriptionStatus value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  statusGreaterThan(SubscriptionStatus value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'status',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  statusLessThan(SubscriptionStatus value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'status',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  statusBetween(
    SubscriptionStatus lower,
    SubscriptionStatus upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'status',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension SubscriptionModelQueryObject
    on QueryBuilder<SubscriptionModel, SubscriptionModel, QFilterCondition> {}

extension SubscriptionModelQueryLinks
    on QueryBuilder<SubscriptionModel, SubscriptionModel, QFilterCondition> {}

extension SubscriptionModelQuerySortBy
    on QueryBuilder<SubscriptionModel, SubscriptionModel, QSortBy> {
  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByBillingCycle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'billingCycle', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByBillingCycleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'billingCycle', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByColorValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'colorValue', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByColorValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'colorValue', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByCurrency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currency', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByCurrencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currency', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByCustomCycleDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customCycleDays', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByCustomCycleDaysDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customCycleDays', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByIcon() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icon', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByIconDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icon', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByNextRenewalDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nextRenewalDate', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByNextRenewalDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nextRenewalDate', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByPaymentMethod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paymentMethod', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByPaymentMethodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paymentMethod', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension SubscriptionModelQuerySortThenBy
    on QueryBuilder<SubscriptionModel, SubscriptionModel, QSortThenBy> {
  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByBillingCycle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'billingCycle', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByBillingCycleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'billingCycle', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByColorValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'colorValue', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByColorValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'colorValue', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByCurrency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currency', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByCurrencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currency', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByCustomCycleDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customCycleDays', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByCustomCycleDaysDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customCycleDays', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByIcon() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icon', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByIconDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icon', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByNextRenewalDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nextRenewalDate', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByNextRenewalDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nextRenewalDate', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByPaymentMethod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paymentMethod', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByPaymentMethodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'paymentMethod', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension SubscriptionModelQueryWhereDistinct
    on QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct> {
  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'amount');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByBillingCycle() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'billingCycle');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'category');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByColorValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'colorValue');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByCurrency({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currency', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByCustomCycleDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'customCycleDays');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct> distinctByIcon({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'icon', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByNextRenewalDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nextRenewalDate');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByNotes({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByPaymentMethod() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'paymentMethod');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByReminderDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'reminderDays');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startDate');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionModel, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension SubscriptionModelQueryProperty
    on QueryBuilder<SubscriptionModel, SubscriptionModel, QQueryProperty> {
  QueryBuilder<SubscriptionModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<SubscriptionModel, double, QQueryOperations> amountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'amount');
    });
  }

  QueryBuilder<SubscriptionModel, BillingCycle, QQueryOperations>
  billingCycleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'billingCycle');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionCategory, QQueryOperations>
  categoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'category');
    });
  }

  QueryBuilder<SubscriptionModel, int, QQueryOperations> colorValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'colorValue');
    });
  }

  QueryBuilder<SubscriptionModel, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<SubscriptionModel, String, QQueryOperations> currencyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currency');
    });
  }

  QueryBuilder<SubscriptionModel, int?, QQueryOperations>
  customCycleDaysProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'customCycleDays');
    });
  }

  QueryBuilder<SubscriptionModel, String?, QQueryOperations> iconProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'icon');
    });
  }

  QueryBuilder<SubscriptionModel, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<SubscriptionModel, DateTime, QQueryOperations>
  nextRenewalDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nextRenewalDate');
    });
  }

  QueryBuilder<SubscriptionModel, String?, QQueryOperations> notesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notes');
    });
  }

  QueryBuilder<SubscriptionModel, PaymentMethod, QQueryOperations>
  paymentMethodProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'paymentMethod');
    });
  }

  QueryBuilder<SubscriptionModel, List<int>, QQueryOperations>
  reminderDaysProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'reminderDays');
    });
  }

  QueryBuilder<SubscriptionModel, DateTime, QQueryOperations>
  startDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startDate');
    });
  }

  QueryBuilder<SubscriptionModel, SubscriptionStatus, QQueryOperations>
  statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<SubscriptionModel, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}
