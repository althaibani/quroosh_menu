class AppDataModel {
    var id;
    var apiKey;
    var warehouseCode;
    var billerId;
    var userId;
    var userName;
    var warehouseId;
    var maxDiscount;
    var firstName;
    var salesmanId;
    bool isPrintInvoices;
    bool overselling;
    bool editPrice;
    bool allowDiscount;
    bool isTobacco;
    var vatRegNo;
    var crNo;
    var phone;
    var warehousesName;
    var warehouseAddress;
    var logoImageUrl;
    var defaultPriceGroupId;
    bool itemAddition;
    var siteName;
    var defaultCurrency;
    var symbolLogoUrl;
    var logoImage2;
    var logoImage;
    bool isStation;
    bool isLaundry;
    var returnPrefix;
    var paymentPrefix;
    var salesPrefix;
    var defaultBiller;
    bool isRestaurant;
    bool deleteFromCart;
    bool plusMinusFromCart;
    var defaultCustomerPhone;
    var defaultCustomerName;
    var defaultCustomerId;
    var waiterId;
    var tobaccoTax;

    AppDataModel({
        this.id,
        this.apiKey,
        this.warehouseCode,
        this.billerId,
        this.userId,
        this.userName,
        this.warehouseId,
        this.maxDiscount,
        this.firstName,
        this.salesmanId,
        this.waiterId,
        this.isPrintInvoices=false,
        this.editPrice=false,
        this.allowDiscount=false,
        this.isTobacco=false,
        this.vatRegNo,
        this.crNo,
        this.phone,
        this.overselling=false,
        this.warehousesName,
        this.warehouseAddress,
        this.logoImageUrl,
        this.defaultPriceGroupId,
        this.itemAddition=false,
        this.siteName,
        this.defaultCurrency,
        this.tobaccoTax,
        this.logoImage,
        this.logoImage2,
        this.isStation=false,
        this.isLaundry=false,
        this.returnPrefix,
        this.paymentPrefix,
        this.salesPrefix,
        this.defaultBiller,
        this.symbolLogoUrl,
        this.isRestaurant=false,
        this.deleteFromCart=true,
        this.plusMinusFromCart=true,
        this.defaultCustomerPhone,
        this.defaultCustomerName,
        this.defaultCustomerId,
    });

    factory AppDataModel.fromMap(Map<String, dynamic> map) {
        return AppDataModel(
            id: map['id'],
            apiKey: map['api_key'],
            warehouseCode: map['warehouse_code'],
            billerId: map['biller_id'],
            userId: map['user_id'],
            userName: map['user_name'],
            warehouseId: map['warehouse_id'],
            maxDiscount: map['max_discount'],
            firstName: map['first_name'],
            salesmanId: map['salesman_id'],
            isPrintInvoices: map['is_print_invoices']==1?true:false,
            editPrice: map['edit_price']==1?true:false,
            allowDiscount: map['allow_discount']==1?true:false,
            isTobacco: map['isTobacco']==1?true:false,
            vatRegNo: map['vatRegNo'],
            waiterId: map['waiter_id'],
            tobaccoTax: map['tobacco_tax'],
            crNo: map['crNo'],
            phone: map['phone'],
            warehousesName: map['warehouses_name'],
            warehouseAddress: map['warehouse_address'],
            logoImageUrl: map['logo_image_url'],
            defaultPriceGroupId: map['default_price_group_id'],
            itemAddition: map['item_addition']==1?true:false,
            siteName: map['site_name'],
            defaultCurrency: map['default_currency'],
            logoImage2: map['logo2'],
            symbolLogoUrl: map['symbol_logo_url'],
            logoImage: map['logo'],
            isStation: map['isStation']==1?true:false,
            overselling: map['overselling']==1?true:false,
            isLaundry: map['IsLundry']==1?true:false,
            returnPrefix: map['return_prefix'],
            paymentPrefix: map['payment_prefix'],
            salesPrefix: map['sales_prefix'],
            defaultBiller: map['default_biller'],
            isRestaurant: map['IsResturant']==1?true:false,
            plusMinusFromCart: map['plus_minus_from_cart']==1?true:false,
            deleteFromCart: map['delete_from_cart']==1?true:false,
            defaultCustomerPhone: map['default_customer_phone'],
            defaultCustomerName: map['default_customer_name'],
            defaultCustomerId: map['default_customer_id'],
        );
    }

    Map<String, dynamic> toMap() {
        return {
            'id': id,
            'api_key': apiKey,
            'warehouse_code': warehouseCode,
            'biller_id': billerId,
            'user_id': userId,
            'user_name': userName,
            'warehouse_id': warehouseId,
            'max_discount': maxDiscount,
            'first_name': firstName,
            'salesman_id': salesmanId,
            'is_print_invoices': isPrintInvoices?1:0,
            'edit_price': editPrice?1:0,
            'allow_discount': allowDiscount?1:0,
            'isTobacco': isTobacco?1:0,
            'vatRegNo': vatRegNo,
            'crNo': crNo,
            'phone': phone,
            'warehouses_name': warehousesName,
            'warehouse_address': warehouseAddress,
            'logo_image_url': logoImageUrl,
            'waiter_id': waiterId,
            'default_price_group_id': defaultPriceGroupId,
            'item_addition': itemAddition?1:0,
            'site_name': siteName,
            'default_currency': defaultCurrency,
            'logo2': logoImage2,
            'logo': logoImage,
            'symbol_logo_url': symbolLogoUrl,
            'tobacco_tax': tobaccoTax,
            'isStation': isStation?1:0,
            'IsLundry': isLaundry?1:0,
            'return_prefix': returnPrefix,
            'payment_prefix': paymentPrefix,
            'sales_prefix': salesPrefix,
            'default_biller': defaultBiller,
            'IsResturant': isRestaurant?1:0,
            'overselling': overselling?1:0,
            'delete_from_cart': deleteFromCart?1:0,
            'plus_minus_from_cart': plusMinusFromCart?1:0,
            'default_customer_phone': defaultCustomerPhone,
            'default_customer_name': defaultCustomerName,
            'default_customer_id': defaultCustomerId,
        };
    }
}