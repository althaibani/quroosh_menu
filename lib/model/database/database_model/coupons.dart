class Coupons {
  var id,couponGenNo,discountType,couponAmount,description,customerId,customer,usageLimit,minimumAmount,
      maximumAmount,couponStartDate, couponExpiryDate,status,usageCount,createdBy,createdAt,updatedBy,updatedAt;
  List<CouponsCategories>? couponsCategories;
  List<CouponsProducts>? couponsProducts;
  List<CouponsCode>? couponsCode;

  Coupons({
    this.id,
    this.couponGenNo,
    this.discountType,
    this.couponAmount,
    this.description,
    this.customerId,
    this.customer,
    this.usageLimit,
    this.minimumAmount,
    this.maximumAmount,
    this.couponStartDate,
    this.couponExpiryDate,
    this.status,
    this.usageCount,
    this.createdBy,
    this.createdAt,
    this.updatedBy,
    this.couponsCode,
    this.couponsCategories,
    this.couponsProducts,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'coupon_gen_no': couponGenNo,
      'discount_type': discountType,
      'coupon_amount': couponAmount,
      'description': description,
      'customer_id': customerId,
      'customer': customer,
      'usage_limit': usageLimit,
      'minimum_amount': minimumAmount,
      'maximum_amount': maximumAmount,
      'coupon_start_date': couponStartDate,
      'coupon_expiry_date': couponExpiryDate,
      'status': status,
      'usage_count': usageCount,
      'created_by': createdBy,
      'created_at': createdAt,
      'updated_by': updatedBy,
      'updated_at': updatedAt,
    };
  }

  factory Coupons.fromMap(Map<String, dynamic> map) => Coupons(
    id: map['id'],
    couponGenNo: map['coupon_gen_no'],
    discountType: map['discount_type'],
    couponAmount: map['coupon_amount'],
    description: map['description'],
    customerId: map['customer_id'],
    customer: map['customer'],
    usageLimit: map['usage_limit'],
    minimumAmount: map['minimum_amount'],
    maximumAmount: map['maximum_amount'],
    couponStartDate: map['coupon_start_date'],
    couponExpiryDate: map['coupon_expiry_date'],
    status: map['status'],
    usageCount: map['usage_count'],
    createdBy: map['created_by'],
    createdAt: map['created_at'],
    updatedBy: map['updated_by'],
    updatedAt: map['updated_at'],
  );
  factory Coupons.fromJson(Map<String, dynamic> map) {
    return Coupons(
      id: map['id'],
      couponGenNo: map['coupon_gen_no'],
      discountType: map['discount_type'],
      couponAmount: map['coupon_amount'],
      description: map['description'],
      customerId: map['customer_id'],
      customer: map['customer'],
      usageLimit: map['usage_limit'],
      minimumAmount: map['minimum_amount'],
      maximumAmount: map['maximum_amount'],
      couponStartDate: map['coupon_start_date'],
      couponExpiryDate: map['coupon_expiry_date'],
      status: map['status'],
      usageCount: map['usage_count'],
      createdBy: map['created_by'],
      createdAt: map['created_at'],
      updatedBy: map['updated_by'],
      couponsCategories: map['product_categories'] != null &&
          map['product_categories'] is List &&
          map['product_categories'].isNotEmpty
          ? List<CouponsCategories>.from(map['product_categories'].map((x) => CouponsCategories.fromJson(x,map['id'])))
          : null,
      couponsCode: map['coupon_code'] != null &&
          map['coupon_code'] is List &&
          map['coupon_code'].isNotEmpty
          ? List<CouponsCode>.from(map['coupon_code'].map((x) => CouponsCode.fromJson(x,map['id'])))
          : null,
      couponsProducts: map['products_code'] != null &&
          map['products_code'] is List &&
          map['products_code'].isNotEmpty
          ? List<CouponsProducts>.from(map['products_code'].map((x) => CouponsProducts.fromJson(x,map['id'])))
          : null,
      updatedAt: map['updated_at'],
    );
  }
}


class CouponsCode {
  var id,couponCode,couponId;

  CouponsCode({
    this.id,
    this.couponCode,
    this.couponId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'coupon_id': couponId,
      'coupon_code': couponCode,
    };
  }

  factory CouponsCode.fromMap(Map<String, dynamic> map) => CouponsCode(
    id: map['id'],
    couponId: map['coupon_id'],
    couponCode: map['coupon_code'],
  );
  factory CouponsCode.fromJson(var couponCode,var couponId) => CouponsCode(
    couponId: couponId,
    couponCode: couponCode,
  );


}
class CouponsCategories {
  var id,categoryId,couponId;

  CouponsCategories({
    this.id,
    this.categoryId,
    this.couponId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'coupon_id': couponId,
      'category_id': categoryId,
    };
  }

  factory CouponsCategories.fromMap(Map<String, dynamic> map) => CouponsCategories(
    id: map['id'],
    couponId: map['coupon_id'],
    categoryId: map['category_id'],
  );

  factory CouponsCategories.fromJson(var categoryId,var couponId) => CouponsCategories(
    couponId: couponId,
    categoryId: categoryId,
  );

}
class CouponsProducts {
  var id,productCode,couponId;

  CouponsProducts({
    this.id,
    this.productCode,
    this.couponId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'coupon_id': couponId,
      'product_code': productCode,
    };
  }

  factory CouponsProducts.fromMap(Map<String, dynamic> map) => CouponsProducts(
    id: map['id'],
    couponId: map['coupon_id'],
    productCode: map['product_code'],
  );
  factory CouponsProducts.fromJson(var productCode,var couponId) => CouponsProducts(
    couponId: couponId,
    productCode: productCode,
  );


}
