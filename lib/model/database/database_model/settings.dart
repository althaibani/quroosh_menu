//settings
class  Settings {
    var setting_id;
    String? logo;
    String? logo2;
    String? site_name;
    String? site_ename;
    String? language;
    var default_warehouse;
    var accounting_method;
    String? default_currency;
    var default_tax_rate;
    var rows_per_page;
    String? version;
    var default_tax_rate2;
    var dateformat;
    String? sales_prefix;
    String? quote_prefix;
    String? purchase_prefix;
    String? transfer_prefix;
    String? delivery_prefix;
    String? payment_prefix;
    String? return_prefix;
    String? returnp_prefix;
    String? expense_prefix;
    var item_addition;
    String? theme;
    var product_serial;
    var default_discount;
    var product_discount;
    var discount_method;
    var tax1,isStation;
    var tax2;
    var overselling;
    var restrict_user;
    var restrict_calendar;
    String? timezone;
    var iwidth;
    var iheight;
    var twidth;
    var theight;
    var watermark;
    var reg_ver;
    var allow_reg;
    var reg_notification;
    var auto_reg;
    String? protocol;
    String? mailpath;
    String? smtp_host;
    String? smtp_user;
    String? smtp_pass;
    String? smtp_port;
    String? smtp_crypto;
    var corn,tobaccoTax;
    var customer_group;
    String? default_email;
    var mmode;
    var bc_fix;
    var auto_detect_barcode;
    var captcha;
    var reference_format;
    var racks;
    var attributes;
    var product_expiry;
    var decimals;
    var qty_decimals;
    String? decimals_sep;
    String? thousands_sep;
    var invoice_view;
    var default_biller;
    String? envato_username;
    String? purchase_code;
    var rtl;
    var each_spent;
    var ca_point;
    var each_sale;
    var sa_point;
    var update;
    var sac;
    var display_all_products;
    var display_symbol;
    String? symbol;
    var remove_expired;
    String? barcode_separator;
    var set_focus;
    var price_group;
    var barcode_img;
    String? ppayment_prefix;
    var disable_editing;
    String? qa_prefix;
    var update_cost;
    var apis;
    String? state;
    String? pdf_lib;
    var use_code_for_slug;
    String? backup_path;
    var BackupOnClose;
    var ClientScreenHieght;
    var ClientScreenWidth;
    String? ClientScreenLogo;
    var ViewType;
    var Issync;
    var syncEveryMinues;
    String? company;
    var IsServices;
    var accounting;
    var IsLundry;
    var DefaultPayType,effectiveEndDate,sunmi_version,IsResturant,active,tobacco_tax;

    Settings({this.setting_id, this.logo, this.logo2, this.site_name,
        this.site_ename, this.language, this.default_warehouse,this.active,
        this.accounting_method, this.default_currency, this.default_tax_rate,
        this.rows_per_page, this.version, this.default_tax_rate2,
        this.dateformat, this.sales_prefix, this.quote_prefix,
        this.purchase_prefix, this.transfer_prefix, this.delivery_prefix,
        this.payment_prefix, this.return_prefix, this.returnp_prefix,
        this.expense_prefix, this.item_addition, this.theme,
        this.product_serial, this.default_discount, this.product_discount,
        this.discount_method, this.tax1, this.tax2, this.overselling,
        this.restrict_user, this.restrict_calendar, this.timezone, this.iwidth,
        this.iheight, this.twidth, this.theight, this.watermark, this.reg_ver,
        this.allow_reg, this.reg_notification, this.auto_reg, this.protocol,
        this.mailpath, this.smtp_host, this.smtp_user, this.smtp_pass,
        this.smtp_port, this.smtp_crypto, this.corn, this.customer_group,
        this.default_email,this.tobaccoTax, this.mmode, this.bc_fix, this.auto_detect_barcode,
        this.captcha, this.reference_format, this.racks, this.attributes,
        this.product_expiry, this.decimals, this.qty_decimals,
        this.decimals_sep, this.thousands_sep, this.invoice_view,
        this.default_biller, this.envato_username, this.purchase_code, this.rtl,
        this.each_spent, this.ca_point, this.each_sale, this.sa_point,
        this.update, this.sac, this.display_all_products, this.display_symbol,
        this.symbol, this.remove_expired, this.barcode_separator,
        this.set_focus, this.price_group, this.barcode_img,
        this.ppayment_prefix, this.disable_editing, this.qa_prefix,
        this.update_cost, this.apis, this.state, this.pdf_lib,
        this.use_code_for_slug, this.backup_path, this.BackupOnClose,
        this.ClientScreenHieght, this.ClientScreenWidth, this.ClientScreenLogo,
        this.ViewType, this.Issync, this.syncEveryMinues, this.company,
        this.IsServices, this.accounting, this.IsLundry,this.isStation,
        this.DefaultPayType,this.effectiveEndDate,this.sunmi_version,this.IsResturant,this.tobacco_tax});
    factory Settings.fromMap(Map<String, dynamic> json) => Settings(
        setting_id: json["setting_id"],
        accounting:json["accounting"],
        accounting_method: json["accounting_method"],
        allow_reg: json["allow_reg"],
        apis:json["apis"],
        attributes:json["attributes"],
        auto_detect_barcode: json["auto_detect_barcode"],
        auto_reg: json["auto_reg"],
        item_addition: json["item_addition"],
        purchase_code: json["purchase_code"],
        envato_username: json["envato_username"],
        company: json["company"],
        state: json["state"],
        site_name: json["site_name"],
        tobaccoTax: json["tobacco_tax"],
        update: json["update"],
        backup_path: json["backup_path"],
        barcode_img: json["barcode_img"],
        barcode_separator: json["barcode_separator"],
        ca_point:json["ca_point"],
        captcha: json["captcha"],
        dateformat: json["dateformat"],
        decimals: json["decimals"],
        decimals_sep: json["decimals_sep"],
        default_currency: json["default_currency"],
        default_biller: json["default_biller"],
        default_email: json["default_email"],
        default_discount: json["default_discount"],
        default_tax_rate: json["default_tax_rate"],
        default_warehouse: json["default_warehouse"],
        default_tax_rate2: json["default_tax_rate2"],
        disable_editing: json["disable_editing"],
        display_all_products: json["display_all_products"],
        display_symbol: json["display_symbol"],
        each_spent: json["each_spent"],
        each_sale: json["each_sale"],
        language: json["language"],
        mailpath: json["mailpath"],
        ppayment_prefix: json["ppayment_prefix"],
        active: json["active"],
        payment_prefix: json["payment_prefix"],
        product_serial: json["product_serial"],
        purchase_prefix: json["purchase_prefix"],
        qa_prefix: json["qa_prefix"],
        qty_decimals:json["qty_decimals"],
        racks: json["racks"],
        isStation: json["isStation"],
        reference_format: json["reference_format"],
        reg_notification: json["reg_notification"],
        restrict_calendar: json["restrict_calendar"],
        rows_per_page: json["rows_per_page"],
        sac:json["sac"],
        sa_point: json["sa_point"],
        sales_prefix: json["sales_prefix"],
        site_ename: json["site_ename"],
        smtp_pass: json["smtp_pass"],
        tax1: json["tax1"],
        tax2: json["tax2"],
        thousands_sep: json["thousands_sep"],
        tobacco_tax: json["tobacco_tax"],
        transfer_prefix: json["transfer_prefix"],
        update_cost: json["update_cost"],
        watermark: json["watermark"],
        set_focus: json["set_focus"],
        smtp_host: json["smtp_host"],
        smtp_crypto: json["smtp_crypto"],
        smtp_port: json["smtp_port"],
        smtp_user: json["smtp_user"],
        symbol: json["symbol"],
        syncEveryMinues: json["syncEveryMinues"],
        version: json["version"],
        product_discount: json["product_discount"],
        customer_group: json["customer_group"],
        discount_method: json["discount_method"],
        expense_prefix: json["expense_prefix"],
        overselling: json["overselling"],
        restrict_user: json["restrict_user"],
        use_code_for_slug: json["use_code_for_slug"],
        timezone: json["timezone"],
        return_prefix: json["return_prefix"],
        bc_fix: json["bc_fix"],
        delivery_prefix: json["delivery_prefix"],
        quote_prefix: json["quote_prefix"],
        remove_expired: json["remove_expired"],
        returnp_prefix: json["returnp_prefix"],
        product_expiry: json["product_expiry"],
        theme: json["theme"],
        mmode:json["mmode"],
        corn: json["corn"],
        reg_ver: json["reg_ver"],
        invoice_view: json["invoice_view"],
        price_group: json["price_group"],
        iwidth: json["iwidth"],
        twidth: json["twidth"],
        iheight: json["iheight"],
        theight: json["theight"],
        rtl: json["rtl"],
        protocol: json["protocol"],
        pdf_lib: json["pdf_lib"],
        logo: json["logo_image_url"],
        logo2: json["logo2"],
        DefaultPayType:json["DefaultPayType"],
        ClientScreenHieght: json["ClientScreenHieght"],
        ClientScreenLogo: json["ClientScreenLogo"],
        ClientScreenWidth: json["ClientScreenWidth"],
        BackupOnClose: json["BackupOnClose"],
        IsLundry: json["IsLundry"],
        IsServices: json["IsServices"],
        Issync: json["Issync"],
        ViewType: json["ViewType"],
        IsResturant: json["IsResturant"],
        effectiveEndDate: json["effectiveEndDate"],
        sunmi_version: json["sunmi_version"]
    );
    Map<String, dynamic> toMap() {
        return {
            "setting_id":setting_id,
            "accounting":accounting,
            "accounting_method":accounting_method,
            "allow_reg":allow_reg,
            "apis":apis,
            "attributes":attributes,
            "auto_detect_barcode":auto_detect_barcode,
            "auto_reg": auto_reg,
            "item_addition": item_addition,
            "purchase_code": purchase_code,
            "envato_username": envato_username,
            "company": company,
            "state": state,
            "site_name": site_name,
            "update": update,
            "backup_path": backup_path,
            "barcode_img": barcode_img,
            "barcode_separator":barcode_separator,
            "ca_point": ca_point,
            "captcha": captcha,
            "dateformat": dateformat,
            "decimals": decimals,
            "decimals_sep": decimals_sep,
            "default_currency": default_currency,
            "default_biller": default_biller,
            "default_email": default_email,
            "default_discount": default_discount,
            "tobacco_tax": tobacco_tax,
            "default_tax_rate": default_tax_rate,
            "default_warehouse":default_warehouse,
            "default_tax_rate2":default_tax_rate2,
            "disable_editing": disable_editing,
            "display_all_products": display_all_products,
            "tobacco_tax": tobaccoTax,
            "display_symbol":display_symbol,
            "each_spent":each_spent,
            "each_sale": each_sale,
            "language": language,
            "mailpath": mailpath,
            "ppayment_prefix": ppayment_prefix,
            "payment_prefix":payment_prefix,
            "product_serial": product_serial,
            "purchase_prefix": purchase_prefix,
            "qa_prefix": qa_prefix,
            "qty_decimals": qty_decimals,
            "racks": racks,
            "reference_format": reference_format,
            "reg_notification": reg_notification,
            "restrict_calendar": restrict_calendar,
            "rows_per_page": rows_per_page,
            "sac": sac,
            "sa_point": sa_point,
            "sales_prefix": sales_prefix,
            "site_ename":site_ename,
            "smtp_pass": smtp_pass,
            "tax1":tax1,
            "tax2": tax2,
            "thousands_sep": thousands_sep,
            "transfer_prefix":transfer_prefix ,
            "update_cost": update_cost,
            "watermark":watermark,
            "set_focus": set_focus,
            "smtp_host": smtp_host,
            "smtp_crypto": smtp_crypto,
            "smtp_port": smtp_port,
            "smtp_user": smtp_user,
            "IsResturant": IsResturant,
            "symbol": symbol,
            "syncEveryMinues": syncEveryMinues,
            "version": version,
            "product_discount": product_discount,
            "customer_group": customer_group,
            "discount_method": discount_method,
            "expense_prefix":expense_prefix,
            "overselling": overselling,
            "restrict_user": restrict_user,
            "use_code_for_slug": use_code_for_slug,
            "timezone": timezone,
            "return_prefix": return_prefix,
            "bc_fix": bc_fix,
            "delivery_prefix": delivery_prefix,
            "quote_prefix": quote_prefix,
            "remove_expired": remove_expired,
            "returnp_prefix": returnp_prefix,
            "product_expiry": product_expiry,
            "theme": theme,
            "mmode": mmode,
            "corn": corn,
            "reg_ver": reg_ver,
            "invoice_view": invoice_view,
            "price_group": price_group,
            "iwidth": iwidth,
            "twidth": twidth,
            "iheight":iheight,
            "theight": theight,
            "rtl":rtl,
            "protocol":protocol,
            "pdf_lib": pdf_lib,
            "logo": logo,
            "logo2": logo2,
            "DefaultPayType":DefaultPayType,
            "ClientScreenHieght": ClientScreenHieght,
            "ClientScreenLogo": ClientScreenLogo,
            "ClientScreenWidth": ClientScreenWidth,
            "BackupOnClose": BackupOnClose,
            "IsLundry": IsLundry,
            "IsServices": IsServices,
            "Issync": Issync,
            "ViewType": ViewType,
            "isStation": isStation
        };
    }
    Map<String, dynamic> toMapUpdate() {
        return {
            "accounting":accounting??'',
            "accounting_method":accounting_method??'',
            "allow_reg":allow_reg??'',
            "apis":apis??'',
            "attributes":attributes??'',
            "auto_detect_barcode":auto_detect_barcode??'',
            "auto_reg": auto_reg??'',
            "item_addition": item_addition??'',
            "purchase_code": purchase_code??'',
            "envato_username": envato_username??'',
            "company": company??'',
            "state": state??'',
            "site_name": site_name??'',
            "update": update??'',
            "backup_path": backup_path??'',
            "barcode_img": barcode_img??'',
            "barcode_separator":barcode_separator??'',
            "ca_point": ca_point??'',
            "captcha": captcha??'',
            "dateformat": dateformat??'',
            "decimals": decimals??'',
            "decimals_sep": decimals_sep??'',
            "default_currency": default_currency??'',
            "default_biller": default_biller??'',
            "default_email": default_email??'',
            "default_discount": default_discount??'',
            "default_tax_rate": default_tax_rate??'',
            "default_warehouse":default_warehouse??'',
            "default_tax_rate2":default_tax_rate2??'',
            "disable_editing": disable_editing??'',
            "display_all_products": display_all_products??'',
            "display_symbol":display_symbol??'',
            "each_spent":each_spent??'',
            "each_sale": each_sale??'',
            "language": language??'',
            "mailpath": mailpath??'',
            "ppayment_prefix": ppayment_prefix??'',
            "payment_prefix":payment_prefix??'',
            "product_serial": product_serial??'',
            "purchase_prefix": purchase_prefix??'',
            "qa_prefix": qa_prefix??'',
            "qty_decimals": qty_decimals??'',
            "racks": racks??'',
            "reference_format": reference_format??'',
            "reg_notification": reg_notification??'',
            "restrict_calendar": restrict_calendar??'',
            "rows_per_page": rows_per_page??'',
            "sac": sac??'',
            "sa_point": sa_point??'',
            "sales_prefix": sales_prefix??'',
            "site_ename":site_ename??'',
            "smtp_pass": smtp_pass??'',
            "tax1":tax1??'',
            "tax2": tax2??'',
            "tobacco_tax": tobacco_tax,
            "thousands_sep": thousands_sep??'',
            "transfer_prefix":transfer_prefix ??'',
            "update_cost": update_cost??'',
            "watermark":watermark??'',
            "set_focus": set_focus??'',
            "smtp_host": smtp_host??'',
            "smtp_crypto": smtp_crypto??'',
            "smtp_port": smtp_port??'',
            "smtp_user": smtp_user??'',
            "symbol": symbol??'',
            "syncEveryMinues": syncEveryMinues??'',
            "version": version??'',
            "product_discount": product_discount??'',
            "customer_group": customer_group??'',
            "discount_method": discount_method??'',
            "expense_prefix":expense_prefix??'',
            "overselling": overselling??'',
            "restrict_user": restrict_user??'',
            "use_code_for_slug": use_code_for_slug??'',
            "timezone": timezone??'',
            "return_prefix": return_prefix??'',
            "bc_fix": bc_fix??'',
            "delivery_prefix": delivery_prefix??'',
            "quote_prefix": quote_prefix??'',
            "remove_expired": remove_expired??'',
            "returnp_prefix": returnp_prefix??'',
            "product_expiry": product_expiry??'',
            "theme": theme??'',
            "mmode": mmode??'',
            "corn": corn??'',
            "reg_ver": reg_ver??'',
            "invoice_view": invoice_view??'',
            "price_group": price_group??'',
            "iwidth": iwidth??'',
            "twidth": twidth??'',
            "iheight":iheight??'',
            "theight": theight??'',
            "rtl":rtl??'',
            "protocol":protocol??'',
            "pdf_lib": pdf_lib??'',
            "logo": logo??'',
            "logo2": logo2??'',
            "DefaultPayType":DefaultPayType??'',
            "ClientScreenHieght": ClientScreenHieght??'',
            "ClientScreenLogo": ClientScreenLogo??'',
            "ClientScreenWidth": ClientScreenWidth??'',
            "BackupOnClose": BackupOnClose??'',
            "IsLundry": IsLundry??'',
            "IsServices": IsServices??'',
            "Issync": Issync??'',
            "ViewType": ViewType??'',
            "isStation": isStation??''
        };
    }
}