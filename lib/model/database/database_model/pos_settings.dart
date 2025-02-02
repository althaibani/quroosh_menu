class  PosSettings {
    var pos_id;
    var cat_limit;
    var pro_limit;
    var default_category;
    var default_customer;
    var default_biller;
    String? display_time;
    String? cf_title1;
    String? cf_title2;
    String? cf_value1;
    String? cf_value2;
    String? receipt_printer;
    String? cash_drawer_codes;
    String? focus_add_item;
    String? add_manual_product;
    String? customer_selection;
    String? add_customer;
    String? toggle_category_slider;
    String? toggle_subcategory_slider;
    String? cancel_sale;
    String? suspend_sale;
    String? print_items_list;
    String? finalize_sale;
    String? today_sale;
    String? open_hold_bills;
    String? close_register;
    var keyboard,slip_pin_code;
    String? pos_printers;
    var java_applet;
    String? product_button_color;
    var tooltips;
    var paypal_pro;
    var stripe;
    var rounding;
    var char_per_line;
    String? pin_code;
    String? report_pin_code;
    String? purchase_code;
    String? envato_username;
    String? version;
    var after_sale_page;
    var item_order;
    var authorize;
    String? toggle_brands_slider;
    var remote_printing;
    var printer;
    String? order_printers;
    var auto_print;
    var customer_details;
    var local_printers;
    var ShowClientScreen;
    var Scale;
    var scale_type;
    var LenScaleCode1;
    var LenScaleCode2;
    String? cf_title3;
    String? cf_title4;
    String? cf_footer1;
    String? cf_footer2;
    String? cf_footer3;
    var NumberOfProductes;
    var IsResturant;
    var pos_screen_style;
    var show_product_code_on_slaes;
    var show_tables;
    var show_dept;
    var show_emp;
    var show_order_type;
    var ShowLogoOnReciept;
    var ShowCompanyNameOnReciept;
    var ShowProductImage;
    var openDrawerByKF9ey;
    String? defaultImageProduct;
    var pos_reciept_a4_page_size;
    var scale_corrent_no;
    var scale_decimal_number;
    var a4_invoice_sample;
    var a4Printer;
    var pos_invoice_800,
        DeleteFromBaskerPinCode,
        AnyUserCanPlusMinusFromBasket,
        AnyUserCanDeleteFromBasket;
    String? pos_skin;

    PosSettings(
        {this.pos_id, this.cat_limit, this.pro_limit, this.default_category, this.default_customer, this.default_biller,
            this.display_time, this.cf_title1, this.cf_title2, this.cf_value1, this.cf_value2, this.receipt_printer,
            this.cash_drawer_codes, this.focus_add_item, this.add_manual_product, this.customer_selection, this.add_customer, this.finalize_sale,
            this.toggle_category_slider, this.toggle_subcategory_slider, this.cancel_sale, this.suspend_sale, this.print_items_list, this.today_sale,
            this.open_hold_bills, this.close_register, this.keyboard, this.pos_printers, this.java_applet, this.product_button_color,
            this.tooltips, this.paypal_pro, this.stripe, this.rounding, this.char_per_line, this.pin_code,
            this.report_pin_code, this.purchase_code, this.envato_username, this.version, this.after_sale_page, this.item_order,
            this.authorize, this.toggle_brands_slider, this.remote_printing, this.printer, this.order_printers, this.auto_print,
            this.customer_details, this.local_printers, this.ShowClientScreen, this.Scale, this.scale_type, this.LenScaleCode1,
            this.LenScaleCode2, this.cf_title3, this.cf_title4, this.cf_footer1, this.cf_footer2, this.cf_footer3,
            this.NumberOfProductes, this.IsResturant, this.pos_screen_style, this.show_product_code_on_slaes, this.show_tables, this.show_dept,
            this.show_emp, this.show_order_type, this.ShowLogoOnReciept, this.ShowCompanyNameOnReciept, this.ShowProductImage, this.openDrawerByKF9ey,
            this.defaultImageProduct, this.pos_reciept_a4_page_size, this.scale_corrent_no, this.scale_decimal_number, this.a4_invoice_sample, this.a4Printer,
            this.pos_invoice_800, this.pos_skin,this.slip_pin_code,this.AnyUserCanDeleteFromBasket,
            this.AnyUserCanPlusMinusFromBasket,this.DeleteFromBaskerPinCode,
        });

    factory PosSettings.fromMap(Map<String, dynamic> json) =>
        PosSettings(
            pos_id: json["pos_id"],
            cat_limit: json["cat_limit"],
            pro_limit: json["pro_limit"],
            default_category: json["default_category"],
            default_customer: json["default_customer"],
            default_biller: json["default_biller"],
            display_time: json["display_time"],
            cf_title1: json["cf_title1"],
            cf_title2: json["cf_title2"],
            cf_value1: json["cf_value1"],
            slip_pin_code: json["slip_pin_code"],
            cf_value2: json["cf_value2"],
            receipt_printer: json["receipt_printer"],
            cash_drawer_codes: json["cash_drawer_codes"],
            focus_add_item: json["focus_add_item"],
            add_manual_product: json["add_manual_product"],
            customer_selection: json["customer_selection"],
            add_customer: json["add_customer"],
            toggle_category_slider: json["toggle_category_slider"],
            toggle_subcategory_slider: json["toggle_subcategory_slider"],
            cancel_sale: json["cancel_sale"],
            suspend_sale: json["suspend_sale"],
            print_items_list: json["print_items_list"],
            finalize_sale: json["finalize_sale"],
            today_sale: json["today_sale"],
            open_hold_bills: json["open_hold_bills"],
            close_register: json["close_register"],
            keyboard: json["keyboard"],
            pos_printers: json["pos_printers"],
            AnyUserCanPlusMinusFromBasket: json["AnyUserCanPlusMinusFromBasket"],
            DeleteFromBaskerPinCode: json["DeleteFromBaskerPinCode"],
            AnyUserCanDeleteFromBasket: json["AnyUserCanDeleteFromBasket"],
            java_applet: json["java_applet"],
            product_button_color: json["product_button_color"],
            a4_invoice_sample:json["a4_invoice_sample"],
            a4Printer: json["a4Printer"],
            after_sale_page: json["after_sale_page"],
            authorize: json["authorize"],
            auto_print: json["auto_print"],
            pos_reciept_a4_page_size: json["pos_reciept_a4_page_size"],
            char_per_line: json["char_per_line"],
            customer_details: json["customer_details"],
            defaultImageProduct: json["defaultImageProduct"],
            envato_username: json["envato_username"],
            local_printers: json["local_printers"],
            openDrawerByKF9ey:json["openDrawerByKF9ey"],
            paypal_pro:json["paypal_pro"],
            purchase_code: json["purchase_code"],
            scale_corrent_no: json["scale_corrent_no"],
            scale_decimal_number:json["scale_decimal_number"],
            scale_type: json["scale_type"],
            show_product_code_on_slaes: json["show_product_code_on_slaes"],
            show_tables: json["show_tables"],
            toggle_brands_slider: json["toggle_brands_slider"],
            show_dept: json["show_dept"],
            show_emp: json["show_emp"],
            show_order_type: json["show_order_type"],
            stripe: json["stripe"],
            order_printers: json["order_printers"],
            tooltips: json["tooltips"],
            pos_invoice_800: json["pos_invoice_800"],
            pos_screen_style:json["pos_screen_style"],
            cf_footer1: json["cf_footer1"],
            pos_skin: json["pos_skin"],
            cf_footer2: json["cf_footer2"],
            cf_footer3: json["cf_footer3"],
            cf_title3: json["cf_title3"],
            cf_title4: json["cf_title4"],
            pin_code: json["pin_code"],
            report_pin_code: json["report_pin_code"],
            version: json["version"],
            item_order: json["item_order"],
            rounding: json["rounding"],
            printer:json["printer"],
            remote_printing: json["remote_printing"],
            Scale: json["Scale"],
            ShowClientScreen: json["ShowClientScreen"],
            ShowCompanyNameOnReciept:json["ShowCompanyNameOnReciept"],
            ShowLogoOnReciept: json["ShowLogoOnReciept"],
            ShowProductImage: json["ShowProductImage"],
            LenScaleCode1: json["LenScaleCode1"],
            LenScaleCode2: json["LenScaleCode2"],
            NumberOfProductes: json["NumberOfProductes"],
            IsResturant: json["IsResturant"]

        );

    Map<String, dynamic> toMap() {
        return {
            'pos_id': pos_id,
            'cat_limit': cat_limit,
            'pro_limit': pro_limit,
            "default_category": default_category,
            "default_customer": default_customer,
            "default_biller": default_biller,
            "display_time": display_time,
            "cf_title1": cf_title1,
            "cf_title2": cf_title2,
            'cf_value1': cf_value1,
            'cf_value2': cf_value2,
            'receipt_printer': receipt_printer,
            "cash_drawer_codes": cash_drawer_codes,
            "focus_add_item": focus_add_item,
            "add_manual_product": add_manual_product,
            "customer_selection": customer_selection,
            "add_customer": add_customer,
            "toggle_category_slider": toggle_category_slider,
            'cancel_sale': cancel_sale,
            'suspend_sale': suspend_sale,
            'print_items_list': print_items_list,
            "finalize_sale": finalize_sale,
            "today_sale": today_sale,
            "open_hold_bills": open_hold_bills,
            "close_register": close_register,
            "keyboard": keyboard,
            "pos_printers": pos_printers,
            "java_applet": java_applet,
            "product_button_color": product_button_color,
            "a4_invoice_sample": a4_invoice_sample,
            "a4Printer": a4Printer,
            "after_sale_page": after_sale_page,
            "authorize": authorize,
            "auto_print": auto_print,
            "pos_reciept_a4_page_size": pos_reciept_a4_page_size,
            "char_per_line": char_per_line,
            "customer_details": customer_details,
            "defaultImageProduct": defaultImageProduct,
            "envato_username": envato_username,
            "local_printers": local_printers,
            "openDrawerByKF9ey": openDrawerByKF9ey,
            "paypal_pro": paypal_pro,
            "purchase_code": purchase_code,
            "scale_corrent_no": scale_corrent_no,
            "scale_decimal_number": scale_decimal_number,
            "scale_type": scale_type,
            "show_product_code_on_slaes": show_product_code_on_slaes,
            "show_tables": show_tables,
            "toggle_brands_slider": toggle_brands_slider,
            "show_dept": show_dept,
            "show_emp": show_emp,
            "show_order_type": show_order_type,
            "stripe": stripe,
            "order_printers": order_printers,
            "tooltips": tooltips,
            "pos_invoice_800": pos_invoice_800,
            "pos_screen_style": pos_screen_style,
            "cf_footer1": cf_footer1,
            "pos_skin": pos_skin,
            "cf_footer2": cf_footer2,
            "cf_footer3": cf_footer3,
            "cf_title3": cf_title3,
            "cf_title4": cf_title4,
            "pin_code": pin_code,
            "report_pin_code": report_pin_code,
            "version": version,
            "item_order": item_order,
            "rounding": rounding,
            "printer": printer,
            "remote_printing": remote_printing,
            "AnyUserCanPlusMinusFromBasket": AnyUserCanPlusMinusFromBasket,
            "AnyUserCanDeleteFromBasket": AnyUserCanDeleteFromBasket,
            "DeleteFromBaskerPinCode": DeleteFromBaskerPinCode,
            "Scale": Scale,
            "ShowClientScreen": ShowClientScreen,
            "ShowCompanyNameOnReciept": ShowCompanyNameOnReciept,
            "ShowLogoOnReciept": ShowLogoOnReciept,
            "ShowProductImage": ShowProductImage,
            "LenScaleCode1": LenScaleCode1,
            "LenScaleCode2": LenScaleCode2,
            "NumberOfProductes": NumberOfProductes,
            "IsResturant": IsResturant,
            "slip_pin_code": slip_pin_code};
    }
    Map<String, dynamic> toMapUpdate() {
        return {
            'cat_limit': cat_limit??'',
            'pro_limit': pro_limit??'',
            "default_category": default_category??'',
            "default_customer": default_customer??'',
            "default_biller": default_biller??'',
            "display_time": display_time??'',
            "cf_title1": cf_title1??'',
            "cf_title2": cf_title2??'',
            'cf_value1': cf_value1??'',
            'cf_value2': cf_value2??'',
            'receipt_printer': receipt_printer??'',
            "cash_drawer_codes": cash_drawer_codes??'',
            "focus_add_item": focus_add_item??'',
            "add_manual_product": add_manual_product??'',
            "customer_selection": customer_selection??'',
            "add_customer": add_customer??'',
            "toggle_category_slider": toggle_category_slider??'',
            'cancel_sale': cancel_sale??'',
            'suspend_sale': suspend_sale??'',
            'print_items_list': print_items_list??'',
            "finalize_sale": finalize_sale??'',
            "today_sale": today_sale??'',
            "open_hold_bills": open_hold_bills??'',
            "close_register": close_register??'',
            "keyboard": keyboard??'',
            "pos_printers": pos_printers??'',
            "java_applet": java_applet??'',
            "product_button_color": product_button_color??'',
            "a4_invoice_sample": a4_invoice_sample??'',
            "a4Printer": a4Printer??'',
            "after_sale_page": after_sale_page??'',
            "authorize": authorize??'',
            "auto_print": auto_print??'',
            "pos_reciept_a4_page_size": pos_reciept_a4_page_size??'',
            "char_per_line": char_per_line??'',
            "customer_details": customer_details??'',
            "defaultImageProduct": defaultImageProduct??'',
            "envato_username": envato_username??'',
            "local_printers": local_printers??'',
            "openDrawerByKF9ey": openDrawerByKF9ey??'',
            "paypal_pro": paypal_pro??'',
            "purchase_code": purchase_code??'',
            "scale_corrent_no": scale_corrent_no??'',
            "scale_decimal_number": scale_decimal_number??'',
            "scale_type": scale_type??'',
            "show_product_code_on_slaes": show_product_code_on_slaes??'',
            "show_tables": show_tables??'',
            "toggle_brands_slider": toggle_brands_slider??'',
            "show_dept": show_dept??'',
            "show_emp": show_emp??'',
            "show_order_type": show_order_type??'',
            "stripe": stripe??'',
            "order_printers": order_printers??'',
            "tooltips": tooltips??'',
            "pos_invoice_800": pos_invoice_800??'',
            "pos_screen_style": pos_screen_style??'',
            "cf_footer1": cf_footer1??'',
            "pos_skin": pos_skin??'',
            "cf_footer2": cf_footer2??'',
            "cf_footer3": cf_footer3??'',
            "cf_title3": cf_title3??'',
            "cf_title4": cf_title4??'',
            "pin_code": pin_code??'',
            "report_pin_code": report_pin_code??'',
            "version": version??'',
            "item_order": item_order??'',
            "rounding": rounding??'',
            "printer": printer??'',
            "remote_printing": remote_printing??'',
            "Scale": Scale??'',
            "ShowClientScreen": ShowClientScreen??'',
            "ShowCompanyNameOnReciept": ShowCompanyNameOnReciept??'',
            "ShowLogoOnReciept": ShowLogoOnReciept??'',
            "ShowProductImage": ShowProductImage??'',
            "LenScaleCode1": LenScaleCode1??'',
            "LenScaleCode2": LenScaleCode2??'',
            "NumberOfProductes": NumberOfProductes??'',
            "IsResturant": IsResturant??"0",
            "AnyUserCanPlusMinusFromBasket": AnyUserCanPlusMinusFromBasket,
            "AnyUserCanDeleteFromBasket": AnyUserCanDeleteFromBasket,
            "DeleteFromBaskerPinCode": DeleteFromBaskerPinCode,
            "slip_pin_code": slip_pin_code??''
        };
    }
}