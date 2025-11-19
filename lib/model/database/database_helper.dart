import 'dart:io';
import 'package:quroosh_menu/model/database/database_model/api_keys.dart';
import 'package:path_provider/path_provider.dart';
import 'package:quroosh_menu/model/database/database_model/categories.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'database_model/Printers.dart';
import 'database_model/app_data_model.dart';
import 'database_model/bluetooth_device.dart';
import 'database_model/catch_receipt.dart';
import 'database_model/combo_items.dart';
import 'database_model/companies.dart';
import 'database_model/connect_cashier.dart';
import 'database_model/coupons.dart';
import 'database_model/currencies.dart';
import 'database_model/dept.dart';
import 'database_model/expense_categories.dart';
import 'database_model/expenses.dart';
import 'database_model/modifiers.dart';
import 'database_model/order_items.dart';
import 'database_model/payment_type.dart';
import 'database_model/payments.dart';
import 'database_model/pos_settings.dart';
import 'database_model/printing_stream.dart';
import 'database_model/printing_stream_categories_and_products.dart';
import 'database_model/product_prices.dart';
import 'database_model/product_variants.dart';
import 'database_model/products.dart';
import 'database_model/products.dart';
import 'database_model/promo.dart';
import 'database_model/promo_details.dart';
import 'database_model/resturant_emp.dart';
import 'database_model/resturant_emp_types.dart';
import 'database_model/resturant_tables.dart';
import 'database_model/sale_items.dart';
import 'database_model/sales.dart';
import 'database_model/settings.dart';
import 'database_model/sma_pos_register.dart';
import 'database_model/tax_rates.dart';
import 'database_model/units.dart';
import 'database_model/users.dart';
import 'database_model/warehouses.dart';
import 'database_model/warehouses_products.dart';
import 'package:path/path.dart' as path;
import 'package:html/parser.dart';


class DatabaseHelper {

  //Future<Database> db = openDatabase(paths, onCreate: (db, version) {

  Future<Database> initializeRestaurantDb() async {
    Future<Database> db = openDatabase(
        join(await getDatabasesPath(), 'arkan_waiter.db'), onCreate: (db, version) {
      //final externalStorageDir = await getExternalStorageDirectory();
      //final backupFolderPath = path.join(externalStorageDir!.path, 'backupDatabase');
      //String paths = join(backupFolderPath, 'backup_2023_5.db');
      //Future<Database> db = openDatabase(paths, onCreate: (db, version) {
      db.execute(
          '''
   CREATE TABLE `offline_settings` (
  `id` INTEGER NOT NULL primary key autoincrement,
  `pos_secreen_style` tinyint(1) DEFAULT '1',
  `sh_product_image` tinyint(1) DEFAULT '1',
  `sh_item_code_inv` tinyint(1) DEFAULT '0',
  `sh_en_item_name_pos` tinyint(1) DEFAULT '1',
  `sh_en_item_name_inv` tinyint(1) DEFAULT '1',
  `cashier_start_time` int DEFAULT '6',
  `cashier_end_time` int DEFAULT '23',
  `sh_order_no` tinyint(1) DEFAULT '0',
  `night_style` tinyint(1) DEFAULT '0',
  `item_pos_hieght` int DEFAULT '100',
  `defaullt_invoice_print_copy_count` int NOT NULL DEFAULT '1',
  `order_no_start_num` int NOT NULL DEFAULT '1',
  `dotSecondScreen` tinyint(1) DEFAULT '0',
  `dotSecondPort` varchar(50) DEFAULT 'COM1'
)'''
      );
      db.execute(
          '''CREATE TABLE `productcategory` (
  `id` int NOT NULL,
  `CategoryName` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
)
  '''
      );

      db.execute(
          '''CREATE TABLE `sma_addresses` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `company_id` int NOT NULL,
  `line1` varchar(50) NOT NULL,
  `line2` varchar(50) DEFAULT NULL,
  `city` varchar(25) NOT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `state` varchar(25) NOT NULL,
  `country` varchar(50) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `updated_at` TIMESTAMP DATETIME DEFAULT(STRFTIME('%Y-%m-%d %H:%M:%f', 'NOW'))

)'''
      );
      db.execute(
          '''
        CREATE INDEX `sma_addresses_company_id` ON `sma_addresses` (`company_id`);
        '''
      );

      db.execute(
          '''CREATE TABLE `sma_adjustment_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `adjustment_id` int NOT NULL,
  `product_id` int NOT NULL,
  `option_id` int DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `type` varchar(20) NOT NULL
)'''
      );
      db.execute(
          '''
        CREATE INDEX `sma_adjustment_items_adjustment_id` ON `sma_adjustment_items` (`adjustment_id`);
        '''
      );
      db.execute(
          '''CREATE TABLE `sma_adjustments` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` TIMESTAMP DATETIME DEFAULT(STRFTIME('%Y-%m-%d %H:%M:%f', 'NOW'))  ,
  `reference_no` varchar(55) NOT NULL,
  `warehouse_id` int NOT NULL,
  `note` text,
  `attachment` varchar(55) DEFAULT NULL,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `count_id` int DEFAULT NULL
)'''
      );
      db.execute(
          '''
        CREATE INDEX `sma_adjustments_warehouse_id` ON `sma_adjustments` (`warehouse_id`);
        '''
      );

      db.execute(
          '''CREATE TABLE `sma_api_keys` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `user_id` int NOT NULL,
  `reference` varchar(40) NOT NULL,
  `key` varchar(40) NOT NULL,
  `level` int NOT NULL,
  `ignore_limits` tinyint(1) NOT NULL DEFAULT '0',
  `is_private_key` tinyint(1) NOT NULL DEFAULT '0',
  `ip_addresses` text,
  `date_created` int NOT NULL
)'''
      );
      db.execute(
          '''
        CREATE TABLE `sma_api_limits` (
  `id`  INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `uri` varchar(255) NOT NULL,
  `count` int NOT NULL,
  `hour_started` int NOT NULL,
  `api_key` varchar(40) NOT NULL
)
        '''
      );
      db.execute(
          '''
        INSERT INTO `sma_api_limits` VALUES (1,'uri:api/v1/products/index:get',6,1611591348,'8osgcws48ssgcsgk8cso88wowk8k4wwgwgs8co80'),(2,'uri:api/v1/warehouses/index:get',1,1611592491,'8osgcws48ssgcsgk8cso88wowk8k4wwgwgs8co80'),(3,'uri:api/v1/sales/index:get',1,1611592818,'8osgcws48ssgcsgk8cso88wowk8k4wwgwgs8co80');
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_api_logs` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `uri` varchar(255) NOT NULL,
  `method` varchar(6) NOT NULL,
  `params` text,
  `api_key` varchar(40) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `time` int NOT NULL,
  `rtime` float DEFAULT NULL,
  `authorized` varchar(1) NOT NULL,
  `response_code` smallint DEFAULT '0'
  )
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_brands` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `code` varchar(20) DEFAULT NULL,
  `name` varchar(50) NOT NULL,
  `image` varchar(50) DEFAULT NULL,
  `slug` varchar(55) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_brands_name` ON `sma_brands` (`name`);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_calendar` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `title` varchar(55) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `start` datetime NOT NULL,
  `end` datetime DEFAULT NULL,
  `color` varchar(7) NOT NULL,
  `user_id` int DEFAULT NULL
)
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_captcha` (
  `captcha_id`   integer NOT NULL PRIMARY KEY AUTOINCREMENT CHECK(captcha_id >= 0),
  `captcha_time` int unsigned NOT NULL,
  `ip_address` varchar(16) NOT NULL DEFAULT '0',
  `word` varchar(20)  NOT NULL
  
)

        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_captcha_word` ON `sma_captcha` (`word`);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_cart` (
  `id` varchar(40) NOT NULL,
  `time` varchar(30) NOT NULL,
  `user_id` int DEFAULT NULL,
  `data` text,
  PRIMARY KEY (`id`)
)
        '''
      );
      db.execute(
          '''
 CREATE TABLE `sma_categories` (
  `id` int NOT NULL,
  `code` varchar(55) NOT NULL,
  `name` varchar(55) NOT NULL,
  `image` varchar(55) DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `slug` varchar(55) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `hide_pos` tinyint(1) NOT NULL,
  `scale` tinyint(1) NOT NULL DEFAULT '0',
  `api` tinyint(1) NOT NULL DEFAULT '0',
  `isTobacco` TINYINT(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
)       
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_categories_id` ON `sma_categories` (`id`);
        '''
      );
      /*db.execute(
        '''
        INSERT INTO `sma_categories` VALUES (1,'C1','Ø§ÙÙØ­ÙÙ ',NULL,0,'Ø§ÙÙØ­ÙÙ','Ø§ÙÙØ­ÙÙ',0,0,1),(2,'C2','Ø§ÙØ¯Ø¬Ø§Ø¬',NULL,0,'Ø§ÙØ¯Ø¬Ø§Ø¬','Ø§ÙØ¯Ø¬Ø§Ø¬',0,0,1),(3,'C3','Ø§ÙØ³ÙØ·Ø§Øª ÙØ§ÙØ§ÙØ¯Ø§ÙØ§Øª',NULL,0,'Ø§ÙØ³ÙØ·Ø§Øª-ÙØ§ÙØ§ÙØ¯Ø§ÙØ§Øª','Ø³ÙØ·Ø§Øª ÙØ§ÙØ¯Ø§ÙØ§Øª',0,0,1),(4,'C4','Ø§ÙÙØ´Ø±ÙØ¨Ø§Øª',NULL,0,'Ø§ÙÙØ´Ø±ÙØ¨Ø§Øª','ÙØ´Ø±ÙØ¨Ø§Øª',0,0,1),(5,'C5','Ø­ÙÙÙØ§Øª',NULL,0,'Ø­ÙÙÙØ§Øª','Ø­ÙÙÙØ§Øª',0,0,1),(6,'C6','Ø§ÙÙØ­Ù',NULL,2,'Ø§ÙÙØ­Ù','Ø¯Ø¬Ø§Ø¬ Ø¹ÙÙ Ø§ÙÙØ­Ù',0,0,1),(7,'C7','Ø§ÙÙØ¸Ø¨Ù',NULL,2,'Ø§ÙÙØ¸Ø¨Ù','Ø¯Ø¬Ø§Ø¬ ÙØ¸Ø¨Ù',0,0,1),(8,'C8','Ø§ÙÙØ´ÙÙ',NULL,2,'Ø§ÙÙØ´ÙÙ','Ø¯Ø¬Ø§Ø¬ ÙØ´ÙÙ',0,0,1),(9,'C9','Ø§ÙÙÙØ¯Ù',NULL,2,'Ø§ÙÙÙØ¯Ù','Ø¯Ø¬Ø§Ø¬ ÙÙØ¯Ù',0,0,1),(10,'C10','Ø§ÙØ­ÙÙØ°',NULL,2,'Ø§ÙØ­ÙÙØ°','Ø¯Ø¬Ø§Ø¬ Ø­ÙÙØ°',0,0,1),(11,'C11','Ø¨Ø±ÙØ§ÙÙ',NULL,2,'Ø§ÙØ¨Ø±ÙØ§ÙÙ','Ø¯Ø¬Ø§Ø¬ Ø¨Ø±ÙØ§ÙÙ',0,0,1),(12,'12345','ÙØ³ÙÙÙ',NULL,2,'ÙØ³ÙÙÙ','ÙØ³ÙÙÙ',0,0,1),(21,'051','Ø³ÙÙ ÙØ´ÙÙ ',NULL,20,'Ø³ÙÙ-ÙØ´ÙÙ','Ø³ÙÙ ÙØ´ÙÙ',0,0,1),(22,'052','Ø³ÙÙ ÙÙÙÙ ',NULL,20,'Ø³ÙÙ-ÙÙÙÙ','Ø³ÙÙ ÙÙÙÙ',0,0,1),(25,'01010','Service',NULL,0,'Service','Service',0,0,1),(27,'C155','Ø§ÙØ§ Ø³ÙØ§Ù',NULL,0,'Ø§ÙØ§-Ø³ÙØ§Ù','Ø§Ø³ÙØ§Ù',0,0,1),(32,'7777777','Ø³Ø§ÙØ¯ÙÙØ´Ø§Øª ',NULL,0,'Ø³Ø§ÙØ¯ÙÙØ´Ø§Øª','Ø³Ø§ÙØ¯ÙÙØ´',0,0,1),(33,'666','Ø®Ø¨Ø² ØµØ§ÙÙÙÙ ',NULL,32,'Ø®Ø¨Ø² ØµØ§ÙÙÙÙ ','Ø®Ø¨Ø² ØµØ§ÙÙÙÙ',0,0,1),(34,'444','Ø®Ø¨Ø² ÙØ¯ÙØ± ',NULL,32,'Ø®Ø¨Ø²-ÙØ¯ÙØ±','Ø®Ø¨Ø² ÙØ¯ÙØ±',0,0,1),(36,'00999','Testing 1',NULL,0,'testing-1','test',0,0,1),(38,'0333','Ø®Ø¨Ø² Ø§Ø³ÙØ± ',NULL,32,'Ø®Ø¨Ø²-Ø§Ø³ÙØ±','Ø®Ø¨Ø² Ø§Ø³ÙØ±',0,0,1),(39,'04444','Ø®Ø¨Ø² Ø§Ø¨ÙØ¶ ',NULL,32,'Ø®Ø¨Ø²-Ø§Ø¨ÙØ¶','Ø®Ø¨Ø² Ø§Ø¨ÙØ¶',0,0,1),(44,'0303','test1',NULL,0,'test1','test1',0,0,1),(45,'03033','test2',NULL,44,'test2','test2',0,0,1),(46,'456','Biryani Mutton Tasty',NULL,0,'biryani-mutton-tasty','Biryani',0,0,1),(47,'86546','Digital Items',NULL,0,'digital-items','Digital Items',0,0,1),(48,'100002','Test Category',NULL,0,'test-category','Test',0,0,1),(49,'01012','Printers',NULL,0,'printers','Printers',0,0,1),(50,'Ø´ÙØ±ÙØ§Ø¡','Ø´ÙØ±ÙØ§Ø¡',NULL,0,'Ø´ÙØ±ÙØ§Ø¡','Ø´ÙØ±ÙØ§Ø¡',0,0,1),(51,'2345678','Ø´ÙØ§Ø±ÙØ§ Ø¨Ø§ÙÙØ­Ù',NULL,50,'Ø´ÙØ§Ø±ÙØ§-Ø¨Ø§ÙÙØ­Ù','Ø´ÙØ§Ø±ÙØ§ Ø¨Ø§ÙÙØ­Ù',0,0,1),(52,'876543','Ø´ÙØ§Ø±ÙØ§ Ø¨Ø§ÙØ¯Ø¬Ø§Ø¬',NULL,50,'Ø´ÙØ§Ø±ÙØ§-Ø¨Ø§ÙØ¯Ø¬Ø§Ø¬','Ø´ÙØ§Ø±ÙØ§ Ø¨Ø§ÙØ¯Ø¬Ø§Ø¬',0,0,1);
        '''
    );*/
      db.execute(
          '''
        CREATE TABLE `sma_combo_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `product_id` int NOT NULL,
  `item_code` varchar(20) NOT NULL,
  `quantity` decimal(12,4) NOT NULL,
  `unit_price` decimal(25,4) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_companies` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `group_id` int unsigned DEFAULT NULL,
  `group_name` varchar(20) NOT NULL,
  `customer_group_id` int DEFAULT NULL,
  `customer_group_name` varchar(100) DEFAULT NULL,
  `name` varchar(55) NOT NULL,
  `company` varchar(255) NOT NULL,
  `vat_no` varchar(100) DEFAULT NULL,
  `cr_no` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(55) DEFAULT NULL,
  `state` varchar(55) DEFAULT NULL,
  `postal_code` varchar(8) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `code` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `cf1` varchar(100) DEFAULT NULL,
  `cf2` varchar(100) DEFAULT NULL,
  `cf3` varchar(100) DEFAULT NULL,
  `cf4` varchar(100) DEFAULT NULL,
  `cf5` varchar(100) DEFAULT NULL,
  `cf6` varchar(100) DEFAULT NULL,
  `invoice_footer` text,
  `payment_term` int DEFAULT '0',
  `logo` varchar(255) DEFAULT 'logo.png',
  `award_points` int DEFAULT '0',
  `deposit_amount` decimal(25,4) DEFAULT NULL,
  `price_group_id` int DEFAULT NULL,
  `price_group_name` varchar(50) DEFAULT NULL,
  `gst_no` varchar(100) DEFAULT NULL,
  `api` tinyint(1) NOT NULL DEFAULT '0',
  `updated` tinyint(1) NOT NULL DEFAULT '1',
  `hide_in_pos` tinyint(1) DEFAULT '0'
)
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_companies_group_id` ON `sma_companies` (`group_id`);
        '''
      );

      db.execute(
          '''
      CREATE INDEX `sma_companies_group_id_2` ON `sma_companies` (`group_id`);  
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_costing` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` date NOT NULL,
  `product_id` int DEFAULT NULL,
  `sale_item_id` int NOT NULL,
  `sale_id` int DEFAULT NULL,
  `purchase_item_id` int DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `purchase_net_unit_cost` decimal(25,4) DEFAULT NULL,
  `purchase_unit_cost` decimal(25,4) DEFAULT NULL,
  `sale_net_unit_price` decimal(25,4) NOT NULL,
  `sale_unit_price` decimal(25,4) NOT NULL,
  `quantity_balance` decimal(15,4) DEFAULT NULL,
  `inventory` tinyint(1) DEFAULT '0',
  `overselling` tinyint(1) DEFAULT '0',
  `option_id` int DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_currencies` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `code` varchar(5) NOT NULL,
  `name` varchar(55) NOT NULL,
  `rate` decimal(12,4) NOT NULL,
  `auto_update` tinyint(1) NOT NULL DEFAULT '0',
  `symbol_logo_url` text DEFAULT null,
  `symbol` varchar(50) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        INSERT INTO `sma_currencies` VALUES (3,'Ø±.Ø³','Ø±ÙØ§Ù Ø³Ø¹ÙØ¯Ù',1.0000,0,'Ø±.Ø³');
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_customer_groups` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` varchar(100) NOT NULL,
  `percent` int NOT NULL
)
        '''
      );

      db.execute(
          '''
      CREATE TABLE `sma_date_format` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `js` varchar(20) NOT NULL,
  `php` varchar(20) NOT NULL,
  `sql` varchar(20) DEFAULT NULL
)  
        '''
      );
      db.execute(
          '''
 INSERT INTO `sma_date_format` VALUES (1,'mm-dd-yyyy','m-d-Y','%m-%d-%Y'),(2,'mm/dd/yyyy','m/d/Y','%m/%d/%Y'),(3,'mm.dd.yyyy','m.d.Y','%m.%d.%Y'),(4,'dd-mm-yyyy','d-m-Y','%d-%m-%Y'),(5,'dd/mm/yyyy','d/m/Y','%d/%m/%Y'),(6,'dd.mm.yyyy','d.m.Y','%d.%m.%Y');       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_deliveries` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sale_id` int NOT NULL,
  `do_reference_no` varchar(50) NOT NULL,
  `sale_reference_no` varchar(50) NOT NULL,
  `customer` varchar(55) NOT NULL,
  `address` varchar(1000) NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `status` varchar(15) DEFAULT NULL,
  `attachment` varchar(50) DEFAULT NULL,
  `delivered_by` varchar(50) DEFAULT NULL,
  `received_by` varchar(50) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_deposits` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `company_id` int NOT NULL,
  `amount` decimal(25,4) NOT NULL,
  `paid_by` varchar(50) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_by` int NOT NULL,
  `updated_by` int NOT NULL,
  `updated_at` datetime DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_dept` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `code` varchar(55) NOT NULL,
  `name` varchar(100) NOT NULL,
  `parent` int NOT NULL DEFAULT '0',
  `desc` varchar(20) DEFAULT NULL,
  `location` int DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `createdby` int DEFAULT NULL,
  `creation_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deactiveby` int DEFAULT NULL,
  `decative_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_expense_categories` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `code` varchar(55) NOT NULL,
  `name` varchar(55) NOT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_expense_categories_id` ON `sma_expense_categories` (`id`);
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_expenses` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reference` varchar(50) NOT NULL,
  `amount` decimal(25,4) NOT NULL,
  `total` decimal(25,4) NOT NULL,
  `order_tax_id` int DEFAULT NULL,
  `total_tax` decimal(25,4) DEFAULT '0.0000',
  `grand_total` decimal(25,4) NOT NULL,
  `paid` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `payment_status` varchar(20) DEFAULT 'pending',
  `note` varchar(1000) DEFAULT NULL,
  `created_by` varchar(55) NOT NULL,
  `attachment` varchar(55) DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `warehouse_id` int DEFAULT NULL,
  `other` tinyint(1) NOT NULL DEFAULT '0',
  `api` tinyint(1) NOT NULL DEFAULT '0',
  `warehouse_code` varchar(100) DEFAULT NULL
  )
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_gift_card_topups` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` TIMESTAMP DATETIME DEFAULT(STRFTIME('%Y-%m-%d %H:%M:%f', 'NOW')) ,
  `card_id` int NOT NULL,
  `amount` decimal(15,4) NOT NULL,
  `created_by` int NOT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_gift_card_topups_card_id` ON `sma_gift_card_topups` (`card_id`);
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_gift_cards` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `card_no` varchar(20) NOT NULL,
  `value` decimal(25,4) NOT NULL,
  `customer_id` int DEFAULT NULL,
  `customer` varchar(255) DEFAULT NULL,
  `balance` decimal(25,4) NOT NULL,
  `expiry` date DEFAULT NULL,
  `created_by` varchar(55) NOT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE UNIQUE INDEX `sma_gift_cards_card_no` ON `sma_gift_cards` (`card_no`);
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_gl_accounts` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `accountID` bigint NOT NULL,
  `userID` bigint NOT NULL,
  `accountName` text NOT NULL,
  `accountNameEn` text,
  `accountCategory` varchar(50) NOT NULL,
  `accountCategorySub` varchar(50) DEFAULT NULL,
  `parent_id` int NOT NULL DEFAULT '0',
  `master_account` tinyint(1) NOT NULL DEFAULT '0',
  `accountSide` varchar(25) DEFAULT NULL,
  `accountBalance` decimal(10,2) DEFAULT NULL,
  `openingBalance` decimal(10,2) NOT NULL DEFAULT '0.00',
  `accountDebit` decimal(10,2) DEFAULT NULL,
  `accountCredit` decimal(10,2) DEFAULT NULL,
  `accountOrder` int DEFAULT NULL,
  `accountStatus` int NOT NULL DEFAULT '1',
  `accountStatement` varchar(50) DEFAULT NULL,
  `accountCreationDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `account_type` varchar(20) DEFAULT NULL,
  `account_ref_id` int DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_gl_accounts_categories` (
  `categoryID` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `categoryName` varchar(50)  NOT NULL,
  `categoryNameEn` varchar(50)  DEFAULT NULL,
  `categoryDescription` text 
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_gl_accounts_settings` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `sales_acct` int NOT NULL,
  `sales_boxes_acct` int NOT NULL,
  `sales_return_acct` int NOT NULL,
  `sales_vat_acct` int NOT NULL,
  `sales_discount_acct` int NOT NULL,
  `sales_extra_charge_acct` int NOT NULL,
  `purchases_acct` int NOT NULL,
  `purchases_return_acct` int NOT NULL,
  `purchases_vat_acct` int NOT NULL,
  `purchases_discount_acct` int NOT NULL,
  `purchases_foreign_orders_acct` int NOT NULL,
  `expenses_shipping_acct` int NOT NULL,
  `warehouses_acct` int NOT NULL,
  `warehouses_products_beginning_period_acct` int NOT NULL,
  `warehouses_products_ending_period_acct` int NOT NULL,
  `accounts_main_boxes_acct` int NOT NULL,
  `accounts_main_banks_acct` int NOT NULL,
  `accounts_loans_acct` int NOT NULL,
  `accounts_customers_acct` int NOT NULL,
  `accounts_suppliers_acct` int NOT NULL,
  `accounts_bank_acct` int NOT NULL,
  `accounts_ready_funds_acct` int NOT NULL,
  `accounts_operating_expenses_acct` int NOT NULL,
  `accounts_marketing_expenses_acct` int NOT NULL,
  `accounts_general_expenses_acct` int NOT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_gl_catch_receipts` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `bond_no` varchar(20) NOT NULL,
  `reference_no` varchar(55) NOT NULL,
  `date` timestamp NOT NULL,
  `amount` decimal(25,4) NOT NULL,
  `paid_by` varchar(20) NOT NULL,
  `cc_type` varchar(20) DEFAULT NULL,
  `toAccountID` bigint NOT NULL,
  `fromAccountID` bigint NOT NULL,
  `receipt_name` varchar(255) DEFAULT NULL,
  `cost_center` varchar(55) DEFAULT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `created_by` int NOT NULL,
  `attachment` varchar(100) DEFAULT NULL
  )
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_gl_entries` (
  `entryID` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `userID` bigint NOT NULL,
  `entryDescription` text NOT NULL,
  `entryType` varchar(20) NOT NULL,
  `entryDebitAccount` text NOT NULL,
  `entryDebitBalance` text NOT NULL,
  `entryCreditAccount` text NOT NULL,
  `entryCreditBalance` text NOT NULL,
  `entryStatus` int NOT NULL DEFAULT '0',
  `entryStatusComment` text,
  `created_by` int DEFAULT NULL,
  `entryCreateDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reference_no` varchar(55) DEFAULT NULL,
  `entryDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_gl_opening_balance` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `openingDate` datetime NOT NULL,
  `note` text NOT NULL,
  `userID` bigint NOT NULL,
  `openingCreationDate` timestamp NOT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_gl_opening_balance_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `openingId` int NOT NULL,
  `accountID` bigint NOT NULL,
  `debit` decimal(10,2) NOT NULL DEFAULT '0.00',
  `credit` decimal(10,2) NOT NULL DEFAULT '0.00',
  `balance` decimal(10,2) NOT NULL DEFAULT '0.00',
  `cost_center` varchar(50) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_gl_payment_methods` (
  `id` int NOT NULL,
  `payment_name` varchar(250) NOT NULL,
  `payment_ename` varchar(250) NOT NULL,
  `commisson_perc` decimal(10,2) NOT NULL,
  `payment_account` int NOT NULL,
  `commisson_account` int NOT NULL,
  `description` varchar(500) NOT NULL,
  `payment_cc_id` int NOT NULL DEFAULT '0',
  `payment_type` varchar(100) NOT NULL,
  `tax_rate` int NOT NULL,
  `casher_id` int NOT NULL,
  `payment_account_name` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`)
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_gl_receipts` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `bond_no` varchar(20) NOT NULL,
  `reference_no` varchar(55) NOT NULL,
  `date` timestamp NOT NULL,
  `amount` decimal(25,4) NOT NULL,
  `paid_by` varchar(20) NOT NULL,
  `cc_type` varchar(20) DEFAULT NULL,
  `toAccountID` bigint NOT NULL,
  `fromAccountID` bigint NOT NULL,
  `receipt_name` varchar(255) DEFAULT NULL,
  `cost_center` varchar(55) DEFAULT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `created_by` int NOT NULL,
  `attachment` varchar(100) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_gl_refunding_bonds` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `bond_no` varchar(20) NOT NULL,
  `reference_no` varchar(55) NOT NULL,
  `date` timestamp NOT NULL,
  `amount` decimal(25,4) NOT NULL,
  `paid_by` varchar(20) NOT NULL,
  `cc_type` varchar(20) DEFAULT NULL,
  `toAccountID` bigint NOT NULL,
  `fromAccountID` bigint NOT NULL,
  `receipt_name` varchar(255) DEFAULT NULL,
  `cost_center` varchar(55) DEFAULT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `created_by` int NOT NULL,
  `attachment` varchar(100) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_groups` (
  `id` INTEGER  NOT NULL PRIMARY KEY autoincrement CHECK(id >= 0),
  `name` varchar(20) NOT NULL,
  `description` varchar(100) NOT NULL
)
        '''
      );
      db.execute(
          '''
 INSERT INTO `sma_groups` VALUES (1,'owner','Owner'),(2,'admin','Administrator'),(3,'customer','Customer'),(4,'supplier','Supplier'),(5,'sales','Sales Staff');       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_login_attempts` (
  `id` INTEGER  NOT NULL PRIMARY KEY autoincrement CHECK(id >= 0),
  `ip_address` varbinary(16) NOT NULL,
  `login` varchar(100) NOT NULL,
  `time` int unsigned DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_migrations` (
  `version` bigint NOT NULL,
  PRIMARY KEY (`version`)
)
        '''
      );
      db.execute(
          '''
 INSERT INTO `sma_migrations` VALUES (315);       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_notifications` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `comment` text NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `from_date` datetime DEFAULT NULL,
  `till_date` datetime DEFAULT NULL,
  `scope` tinyint(1) NOT NULL DEFAULT '3'
)
        '''
      );
      db.execute(
          '''
        INSERT INTO `sma_notifications` VALUES (1,'<p>Thank you for purchasing Stock Manager Advance. Please do not forget to check the documentation in help folder. If you find any error/bug, please email to support@tecdiary.com with details. You can send us your valued suggestions/feedback too.</p><p>Please rate Stock Manager Advance on your download page of codecanyon.net</p>','2021-05-11 00:50:01','2015-01-01 00:00:00','2017-01-01 00:00:00',1);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_order_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `sale_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(20) DEFAULT NULL,
  `option_id` int DEFAULT NULL,
  `net_unit_price` decimal(25,4) NOT NULL,
  `unit_price` decimal(25,4) DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `discount` varchar(55) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `real_unit_price` decimal(25,4) DEFAULT NULL,
  `sale_item_id` int DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL,
  `warehouse_code` varchar(100) DEFAULT NULL,
  `tempPRoductCode` varchar(50) DEFAULT NULL,
    `area` decimal(25,4) DEFAULT NULL,
  `length` decimal(25,4) DEFAULT NULL,
  `width` decimal(25,4) DEFAULT NULL,
  `isTobacco` TINYINT(1) NOT NULL DEFAULT '0',
  `promo_free` tinyint(1) NOT NULL DEFAULT '0'
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_order_items_sale_id` ON `sma_order_items` (`sale_id`);
        '''
      );
      db.execute(
          '''
CREATE INDEX `sma_order_items_product_id` ON `sma_order_items` (`product_id`);        
        '''
      );
      db.execute(
          '''
CREATE INDEX `sma_order_items_product_id_2` ON `sma_order_items` (`product_id`);
        '''
      );
      db.execute(
          '''
CREATE INDEX `sma_order_items_sale_id_2` ON `sma_order_items` (`sale_id`);               
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_order_ref` (
  `ref_id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` date NOT NULL,
  `so` int NOT NULL DEFAULT '1',
  `qu` int NOT NULL DEFAULT '1',
  `po` int NOT NULL DEFAULT '1',
  `to` int NOT NULL DEFAULT '1',
  `pos` int NOT NULL DEFAULT '1',
  `do` int NOT NULL DEFAULT '1',
  `pay` int NOT NULL DEFAULT '1',
  `re` int NOT NULL DEFAULT '1',
  `rep` int NOT NULL DEFAULT '1',
  `ex` int NOT NULL DEFAULT '1',
  `ppay` int NOT NULL DEFAULT '1',
  `qa` int DEFAULT '1'
)
        '''
      );
      db.execute(
          '''
        INSERT INTO `sma_order_ref` VALUES (1,'2015-03-01',1,1,1,1,288,1,288,1,1,1,1,1);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_order_type` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` varchar(150) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1'
)
        '''
      );
      db.execute(
          '''
        INSERT INTO `sma_order_type` VALUES (1,'ÙØ­ÙÙ',1),(2,'Ø³ÙØ±Ù',1),(3,'ØªÙØµÙÙ',1);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_orders` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reference_no` varchar(55) NOT NULL,
  `customer_id` int NOT NULL,
  `customer` varchar(55) NOT NULL,
  `biller_id` int NOT NULL,
  `biller` varchar(55) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `staff_note` varchar(1000) DEFAULT NULL,
  `total` decimal(25,4) NOT NULL,
  `product_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount_id` varchar(20) DEFAULT NULL,
  `total_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount` decimal(25,4) DEFAULT '0.0000',
  `product_tax` decimal(25,4) DEFAULT '0.0000',
  `order_tax_id` int DEFAULT NULL,
  `order_tax` decimal(25,4) DEFAULT '0.0000',
  `total_tax` decimal(25,4) DEFAULT '0.0000',
  `shipping` decimal(25,4) DEFAULT '0.0000',
  `grand_total` decimal(25,4) NOT NULL,
  `sale_status` varchar(20) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `payment_term` tinyint DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total_items` smallint DEFAULT NULL,
  `pos` tinyint(1) NOT NULL DEFAULT '0',
  `paid` decimal(25,4) DEFAULT '0.0000',
  `return_id` int DEFAULT NULL,
  `surcharge` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `attachment` varchar(55) DEFAULT NULL,
  `return_sale_ref` varchar(55) DEFAULT NULL,
  `sale_id` int DEFAULT NULL,
  `return_sale_total` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `rounding` decimal(10,4) DEFAULT NULL,
  `suspend_note` varchar(255) DEFAULT NULL,
  `api` tinyint(1) DEFAULT '0',
  `shop` tinyint(1) DEFAULT '0',
  `address_id` int DEFAULT NULL,
  `reserve_id` int DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL,
  `manual_payment` varchar(55) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL,
  `payment_method` varchar(55) DEFAULT NULL,
  `table_id` int DEFAULT NULL,
  `waiter_id` int DEFAULT NULL,
  `emp_id` int DEFAULT NULL,
  `order_type` int DEFAULT NULL,
  `online_id` int DEFAULT NULL,
  `warehouse_code` varchar(100) DEFAULT NULL,
  `dept` int NOT NULL DEFAULT '0',
  `table_no` int NOT NULL DEFAULT '0',
  `emp_type` int DEFAULT NULL,
  `accepted` int NOT NULL DEFAULT '0',
  `sent` tinyint(1) NOT NULL DEFAULT '0',
  `server_order_id` int DEFAULT NULL,
  `plate_no` varchar(50) DEFAULT NULL,
  `exit_date` datetime DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_orders_id` ON `sma_orders` (`id`);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_pages` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` varchar(15) NOT NULL,
  `title` varchar(60) NOT NULL,
  `description` varchar(180) NOT NULL,
  `slug` varchar(55) DEFAULT NULL,
  `body` text NOT NULL,
  `active` tinyint(1) NOT NULL,
  `updated_at` TIMESTAMP DATETIME DEFAULT(STRFTIME('%Y-%m-%d %H:%M:%f', 'NOW'))  ,
  `order_no` tinyint DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_payment_type` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `second_name` varchar(50) DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `icon` blob,
  `isCredit` tinyint(1) NOT NULL DEFAULT '0',
  `code` varchar(20) NOT NULL,
  `ischeque` tinyint(1) NOT NULL DEFAULT '0',
  `isCC` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
)
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_payments` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `sale_id` int DEFAULT NULL,
  `return_id` int DEFAULT NULL,
  `purchase_id` int DEFAULT NULL,
  `reference_no` varchar(50) NOT NULL,
  `transaction_id` varchar(50) DEFAULT NULL,
  `paid_by` varchar(20) NOT NULL,
  `cheque_no` varchar(20) DEFAULT NULL,
  `cc_no` varchar(20) DEFAULT NULL,
  `cc_holder` varchar(25) DEFAULT NULL,
  `cc_month` varchar(2) DEFAULT NULL,
  `cc_year` varchar(4) DEFAULT NULL,
  `cc_type` varchar(20) DEFAULT NULL,
  `gl_payment_method_id` int NOT NULL DEFAULT '0',
  `amount` decimal(25,4) NOT NULL,
  `currency` varchar(3) DEFAULT NULL,
  `created_by` int NOT NULL,
  `attachment` varchar(55) DEFAULT NULL,
  `type` varchar(20) NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `pos_paid` decimal(25,4) DEFAULT '0.0000',
  `pos_balance` decimal(25,4) DEFAULT '0.0000',
  `approval_code` varchar(50) DEFAULT NULL,
  `pay_type_id` int DEFAULT NULL,
  `tran_data` text DEFAULT NULL,
  `track_id` text DEFAULT NULL,
  `payment_id` int DEFAULT NULL,
  `api` tinyint(1) NOT NULL DEFAULT '1',
  `payment_account_name` varchar(150) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
       CREATE INDEX `sma_payments_sale_idpk` ON `sma_payments` (`sale_id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_payments_p_date` ON `sma_payments` (`date`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_payments_p_create_by` ON `sma_payments` (`created_by`); 
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_paypal` (
  `id` int NOT NULL,
  `active` tinyint NOT NULL,
  `account_email` varchar(255) NOT NULL,
  `paypal_currency` varchar(3) NOT NULL DEFAULT 'USD',
  `fixed_charges` decimal(25,4) NOT NULL DEFAULT '2.0000',
  `extra_charges_my` decimal(25,4) NOT NULL DEFAULT '3.9000',
  `extra_charges_other` decimal(25,4) NOT NULL DEFAULT '4.4000',
  PRIMARY KEY (`id`)
)
        '''
      );
      db.execute(
          '''
 INSERT INTO `sma_paypal` VALUES (1,1,'mypaypal@paypal.com','USD',0.0000,0.0000,0.0000);       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_permissions` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `group_id` int NOT NULL,
  `products-index` tinyint(1) DEFAULT '0',
  `products-add` tinyint(1) DEFAULT '0',
  `products-edit` tinyint(1) DEFAULT '0',
  `products-delete` tinyint(1) DEFAULT '0',
  `products-cost` tinyint(1) DEFAULT '0',
  `products-price` tinyint(1) DEFAULT '0',
  `quotes-index` tinyint(1) DEFAULT '0',
  `quotes-add` tinyint(1) DEFAULT '0',
  `quotes-edit` tinyint(1) DEFAULT '0',
  `quotes-pdf` tinyint(1) DEFAULT '0',
  `quotes-email` tinyint(1) DEFAULT '0',
  `quotes-delete` tinyint(1) DEFAULT '0',
  `sales-index` tinyint(1) DEFAULT '0',
  `sales-add` tinyint(1) DEFAULT '0',
  `sales-edit` tinyint(1) DEFAULT '0',
  `sales-pdf` tinyint(1) DEFAULT '0',
  `sales-email` tinyint(1) DEFAULT '0',
  `sales-delete` tinyint(1) DEFAULT '0',
  `purchases-index` tinyint(1) DEFAULT '0',
  `purchases-add` tinyint(1) DEFAULT '0',
  `purchases-edit` tinyint(1) DEFAULT '0',
  `purchases-pdf` tinyint(1) DEFAULT '0',
  `purchases-email` tinyint(1) DEFAULT '0',
  `purchases-delete` tinyint(1) DEFAULT '0',
  `transfers-index` tinyint(1) DEFAULT '0',
  `transfers-add` tinyint(1) DEFAULT '0',
  `transfers-edit` tinyint(1) DEFAULT '0',
  `transfers-pdf` tinyint(1) DEFAULT '0',
  `transfers-email` tinyint(1) DEFAULT '0',
  `transfers-delete` tinyint(1) DEFAULT '0',
  `customers-index` tinyint(1) DEFAULT '0',
  `customers-add` tinyint(1) DEFAULT '0',
  `customers-edit` tinyint(1) DEFAULT '0',
  `customers-delete` tinyint(1) DEFAULT '0',
  `suppliers-index` tinyint(1) DEFAULT '0',
  `suppliers-add` tinyint(1) DEFAULT '0',
  `suppliers-edit` tinyint(1) DEFAULT '0',
  `suppliers-delete` tinyint(1) DEFAULT '0',
  `sales-deliveries` tinyint(1) DEFAULT '0',
  `sales-add_delivery` tinyint(1) DEFAULT '0',
  `sales-edit_delivery` tinyint(1) DEFAULT '0',
  `sales-delete_delivery` tinyint(1) DEFAULT '0',
  `sales-email_delivery` tinyint(1) DEFAULT '0',
  `sales-pdf_delivery` tinyint(1) DEFAULT '0',
  `sales-gift_cards` tinyint(1) DEFAULT '0',
  `sales-add_gift_card` tinyint(1) DEFAULT '0',
  `sales-edit_gift_card` tinyint(1) DEFAULT '0',
  `sales-delete_gift_card` tinyint(1) DEFAULT '0',
  `pos-index` tinyint(1) DEFAULT '0',
  `sales-return_sales` tinyint(1) DEFAULT '0',
  `reports-index` tinyint(1) DEFAULT '0',
  `reports-warehouse_stock` tinyint(1) DEFAULT '0',
  `reports-quantity_alerts` tinyint(1) DEFAULT '0',
  `reports-expiry_alerts` tinyint(1) DEFAULT '0',
  `reports-products` tinyint(1) DEFAULT '0',
  `reports-daily_sales` tinyint(1) DEFAULT '0',
  `reports-monthly_sales` tinyint(1) DEFAULT '0',
  `reports-sales` tinyint(1) DEFAULT '0',
  `reports-payments` tinyint(1) DEFAULT '0',
  `reports-purchases` tinyint(1) DEFAULT '0',
  `reports-profit_loss` tinyint(1) DEFAULT '0',
  `reports-customers` tinyint(1) DEFAULT '0',
  `reports-suppliers` tinyint(1) DEFAULT '0',
  `reports-staff` tinyint(1) DEFAULT '0',
  `reports-register` tinyint(1) DEFAULT '0',
  `sales-payments` tinyint(1) DEFAULT '0',
  `purchases-payments` tinyint(1) DEFAULT '0',
  `purchases-expenses` tinyint(1) DEFAULT '0',
  `products-adjustments` tinyint(1) NOT NULL DEFAULT '0',
  `bulk_actions` tinyint(1) NOT NULL DEFAULT '0',
  `customers-deposits` tinyint(1) NOT NULL DEFAULT '0',
  `customers-delete_deposit` tinyint(1) NOT NULL DEFAULT '0',
  `products-barcode` tinyint(1) NOT NULL DEFAULT '0',
  `purchases-return_purchases` tinyint(1) NOT NULL DEFAULT '0',
  `reports-expenses` tinyint(1) NOT NULL DEFAULT '0',
  `reports-daily_purchases` tinyint(1) DEFAULT '0',
  `reports-monthly_purchases` tinyint(1) DEFAULT '0',
  `products-stock_count` tinyint(1) DEFAULT '0',
  `edit_price` tinyint(1) DEFAULT '0',
  `returns-index` tinyint(1) DEFAULT '0',
  `returns-add` tinyint(1) DEFAULT '0',
  `returns-edit` tinyint(1) DEFAULT '0',
  `returns-delete` tinyint(1) DEFAULT '0',
  `returns-email` tinyint(1) DEFAULT '0',
  `returns-pdf` tinyint(1) DEFAULT '0',
  `reports-tax` tinyint(1) DEFAULT '0',
  `sales-reports` tinyint(1) DEFAULT '1'
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_pos_register` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int NOT NULL,
  `cash_in_hand` decimal(25,4) NOT NULL,
  `status` varchar(10) NOT NULL,
  `total_cash` decimal(25,4) DEFAULT NULL,
  `total_cheques` int DEFAULT NULL,
  `total_cc_slips` int DEFAULT NULL,
  `total_cash_submitted` decimal(25,4) DEFAULT NULL,
  `total_cheques_submitted` int DEFAULT NULL,
  `total_cc_slips_submitted` int DEFAULT NULL,
  `note` text,
  `closed_at` timestamp NULL DEFAULT NULL,
  `transfer_opened_bills` varchar(50) DEFAULT NULL,
  `closed_by` int DEFAULT NULL,
  `api` tinyint(1) NOT NULL DEFAULT '0',
  `total_cc` decimal(25,4) DEFAULT '0.0000',
  `invoice_count` int DEFAULT '0',
  `cash_in_hand_clearance` tinyint(1) DEFAULT '1'
)
        '''
      );
      db.execute(
          '''
 CREATE TABLE `sma_pos_settings` (
  `pos_id` int NOT NULL,
  `cat_limit` int NOT NULL,
  `pro_limit` int NOT NULL,
  `default_category` int NOT NULL,
  `default_customer` int NOT NULL,
  `default_biller` int NOT NULL,
  `display_time` varchar(3) NOT NULL DEFAULT 'yes',
  `cf_title1` varchar(255) DEFAULT NULL,
  `cf_title2` varchar(255) DEFAULT NULL,
  `cf_value1` varchar(255) DEFAULT NULL,
  `cf_value2` varchar(255) DEFAULT NULL,
  `receipt_printer` varchar(55) DEFAULT NULL,
  `cash_drawer_codes` varchar(55) DEFAULT NULL,
  `focus_add_item` varchar(55) DEFAULT NULL,
  `add_manual_product` varchar(55) DEFAULT NULL,
  `customer_selection` varchar(55) DEFAULT NULL,
  `add_customer` varchar(55) DEFAULT NULL,
  `toggle_category_slider` varchar(55) DEFAULT NULL,
  `toggle_subcategory_slider` varchar(55) DEFAULT NULL,
  `cancel_sale` varchar(55) DEFAULT NULL,
  `suspend_sale` varchar(55) DEFAULT NULL,
  `print_items_list` varchar(55) DEFAULT NULL,
  `finalize_sale` varchar(55) DEFAULT NULL,
  `today_sale` varchar(55) DEFAULT NULL,
  `open_hold_bills` varchar(55) DEFAULT NULL,
  `close_register` varchar(55) DEFAULT NULL,
  `keyboard` tinyint(1) NOT NULL,
  `pos_printers` varchar(255) DEFAULT NULL,
  `java_applet` tinyint(1) NOT NULL,
  `product_button_color` varchar(20) NOT NULL DEFAULT 'default',
  `tooltips` tinyint(1) DEFAULT '1',
  `paypal_pro` tinyint(1) DEFAULT '0',
  `stripe` tinyint(1) DEFAULT '0',
  `rounding` tinyint(1) DEFAULT '0',
  `char_per_line` tinyint DEFAULT '42',
  `pin_code` varchar(20) DEFAULT NULL,
  `slip_pin_code` varchar(20) DEFAULT NULL,
  `report_pin_code` varchar(20) DEFAULT NULL,
  `purchase_code` varchar(100) DEFAULT 'purchase_code',
  `envato_username` varchar(50) DEFAULT 'envato_username',
  `version` varchar(10) DEFAULT '3.4.35',
  `after_sale_page` tinyint(1) DEFAULT '0',
  `item_order` tinyint(1) DEFAULT '0',
  `authorize` tinyint(1) DEFAULT '0',
  `toggle_brands_slider` varchar(55) DEFAULT NULL,
  `remote_printing` tinyint(1) DEFAULT '1',
  `printer` int DEFAULT NULL,
  `order_printers` varchar(55) DEFAULT NULL,
  `auto_print` tinyint(1) DEFAULT '0',
  `customer_details` tinyint(1) DEFAULT NULL,
  `local_printers` tinyint(1) DEFAULT NULL,
  `ShowClientScreen` tinyint(1) DEFAULT '0',
  `Scale` tinyint(1) DEFAULT '0',
  `scale_type` int NOT NULL DEFAULT '0',
  `LenScaleCode1` int DEFAULT '0',
  `LenScaleCode2` int DEFAULT '0',
  `cf_title3` varchar(255) DEFAULT NULL,
  `cf_title4` varchar(255) DEFAULT NULL,
  `cf_footer1` varchar(1000) DEFAULT NULL,
  `cf_footer2` varchar(1000) DEFAULT NULL,
  `cf_footer3` varchar(1000) DEFAULT NULL,
  `NumberOfProductes` int NOT NULL DEFAULT '0',
  `IsResturant` tinyint(1) NOT NULL DEFAULT '0',
  `pos_screen_style` int NOT NULL DEFAULT '1',
  `show_product_code_on_slaes` tinyint(1) NOT NULL DEFAULT '0',
  `show_tables` tinyint(1) NOT NULL DEFAULT '0',
  `show_dept` tinyint(1) NOT NULL DEFAULT '0',
  `show_emp` tinyint(1) NOT NULL DEFAULT '0',
  `show_order_type` tinyint(1) NOT NULL DEFAULT '0',
  `ShowLogoOnReciept` tinyint(1) NOT NULL DEFAULT '1',
  `ShowCompanyNameOnReciept` tinyint(1) NOT NULL DEFAULT '1',
  `ShowProductImage` tinyint(1) NOT NULL DEFAULT '0',
  `openDrawerByKF9ey` tinyint(1) NOT NULL DEFAULT '1',
  `defaultImageProduct` longblob,
  `pos_reciept_a4_page_size` tinyint(1) DEFAULT '0',
  `scale_corrent_no` int DEFAULT '3',
  `scale_decimal_number` int DEFAULT '3',
  `a4_invoice_sample` int NOT NULL DEFAULT '1',
  `a4Printer` int DEFAULT NULL,
  `pos_invoice_800` tinyint(1) DEFAULT '0',
  `AnyUserCanDeleteFromBasket` tinyint(1) DEFAULT '1',
  `AnyUserCanPlusMinusFromBasket` tinyint(1) DEFAULT '1',
  `DeleteFromBaskerPinCode` varchar(20) DEFAULT NULL,
  `pos_skin` varchar(300) DEFAULT '.\\Skins\\DarkMode.xaml',
  PRIMARY KEY (`pos_id`)
)       
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_price_groups` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_price_groups_name` ON `sma_price_groups` (`name`);
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_printers` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `title` varchar(55) NOT NULL,
  `type` varchar(25) NOT NULL,
  `profile` varchar(25) NOT NULL,
  `char_per_line` tinyint unsigned DEFAULT NULL,
  `path` varchar(255) DEFAULT NULL,
  `ip_address` varbinary(45) DEFAULT NULL,
    `paper_size` int DEFAULT '1',
  `port` varchar(10) DEFAULT NULL,
  `IsDefualt` tinyint(1) DEFAULT '0',
  `SecondPrinter` tinyint(1) NOT NULL DEFAULT '0',
  `ReportsPrinter` tinyint(1) DEFAULT '0'
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_product_favorites` (
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_product_photos` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `product_id` int NOT NULL,
  `photo` varchar(100) NOT NULL
)
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_product_prices` (
`id` int NOT NULL,
`product_id` int NOT NULL,
`product_unit_id` int DEFAULT NULL,
`price_group_id` int NOT NULL,
`price` decimal(25,4) NOT NULL,
`product_code` TEXT NOT NULL,
PRIMARY KEY (`id`)
)

        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_product_variants` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `product_id` int NOT NULL,
  `name` varchar(55) NOT NULL,
  `cost` decimal(25,4) DEFAULT NULL,
  `price` decimal(25,4) DEFAULT NULL,
    `code` varchar(55) NOT NULL,
  `quantity` decimal(15,4) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_products` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `code` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `unit` int DEFAULT NULL,
  `cost` decimal(25,4) DEFAULT NULL,
  `price` decimal(25,4) NOT NULL,
  `alert_quantity` decimal(15,4) DEFAULT '20.0000',
  `image` longblob,
  `category_id` int NOT NULL,
  `subcategory_id` int DEFAULT NULL,
  `cf1` varchar(255) DEFAULT NULL,
  `cf2` varchar(255) DEFAULT NULL,
  `cf3` varchar(255) DEFAULT NULL,
  `cf4` varchar(255) DEFAULT NULL,
  `cf5` varchar(255) DEFAULT NULL,
  `cf6` varchar(255) DEFAULT NULL,
  `quantity` decimal(15,4) DEFAULT '0.0000',
  `tax_rate` int DEFAULT NULL,
  `track_quantity` tinyint(1) DEFAULT '1',
  `details` varchar(1000) DEFAULT NULL,
  `warehouse` int DEFAULT NULL,
  `barcode_symbology` varchar(55) NOT NULL DEFAULT 'code128',
  `file` varchar(100) DEFAULT NULL,
  `product_details` text,
  `tax_method` tinyint(1) DEFAULT '0',
  `type` varchar(55) NOT NULL DEFAULT 'standard',
  `supplier1` int DEFAULT NULL,
  `supplier1price` decimal(25,4) DEFAULT NULL,
  `supplier2` int DEFAULT NULL,
  `supplier2price` decimal(25,4) DEFAULT NULL,
  `supplier3` int DEFAULT NULL,
  `supplier3price` decimal(25,4) DEFAULT NULL,
  `supplier4` int DEFAULT NULL,
  `supplier4price` decimal(25,4) DEFAULT NULL,
  `supplier5` int DEFAULT NULL,
  `supplier5price` decimal(25,4) DEFAULT NULL,
  `promotion` tinyint(1) DEFAULT '0',
  `promo_price` decimal(25,4) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `supplier1_part_no` varchar(50) DEFAULT NULL,
  `supplier2_part_no` varchar(50) DEFAULT NULL,
  `supplier3_part_no` varchar(50) DEFAULT NULL,
  `supplier4_part_no` varchar(50) DEFAULT NULL,
  `supplier5_part_no` varchar(50) DEFAULT NULL,
  `sale_unit` int DEFAULT NULL,
  `purchase_unit` int DEFAULT NULL,
  `brand` int DEFAULT NULL,
  `slug` varchar(55) DEFAULT NULL,
  `featured` tinyint(1) DEFAULT NULL,
  `weight` decimal(10,4) DEFAULT NULL,
  `hsn_code` int DEFAULT NULL,
  `views` int NOT NULL DEFAULT '0',
  `hide` tinyint(1) NOT NULL DEFAULT '0',
  `second_name` varchar(255) DEFAULT NULL,
  `hide_pos` tinyint(1) NOT NULL DEFAULT '0',
  `Scale` tinyint(1) DEFAULT '0',
  `isFavorite` tinyint(1) DEFAULT '0',
  `api` tinyint(1) NOT NULL DEFAULT '0',
  `updated` tinyint(1) NOT NULL DEFAULT '1'
  )
        '''
      );
      db.execute(
          '''
CREATE UNIQUE INDEX `sma_products_code` ON `sma_products` (`code`);        
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_products_category_id` ON `sma_products` (`category_id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_products_id` ON `sma_products` (`id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_products_id_2` ON `sma_products` (`id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_products_category_id_2` ON `sma_products` (`category_id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_products_unit` ON `sma_products` (`unit`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_products_brand` ON `sma_products` (`brand`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_products_nameindex` ON `sma_products` (`name`);
        '''
      );
      /*db.execute(
        '''
        INSERT INTO `sma_products` VALUES (1,'09161506','ÙØ§Ø¡ ØµØºÙØ± ',1,NULL,0.5000,0.0000,NULL,4,NULL,'','','','','','',-683.0000,5,1,'d:\\ProductImages\\1.png',NULL,'code128',NULL,'d:\\ProductImages\\1.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'ÙØ§Ø¡-ØµØºÙØ±',1,0.0000,NULL,0,0,'Small water',0,NULL,1),(2,'87004867','ÙØ¨Ù ÙØ¨ÙØ± ',1,8.0000,10.4000,0.0000,NULL,4,NULL,'','','','','','',-1250.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'ÙØ¨Ù-ÙØ¨ÙØ±',1,0.0000,NULL,0,0,'LARGE MILK',0,NULL,1),(3,'02503701','Ø­Ø¬Ù Ø¹Ø§Ø¦ÙÙ',1,NULL,9.0000,0.0000,NULL,4,NULL,'','','','','','',-284.0000,5,1,'d:\\ProductImages\\3.png',NULL,'code128',NULL,'d:\\ProductImages\\3.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¬Ù-Ø¹Ø§Ø¦ÙÙ',1,0.0000,NULL,0,0,'FAMILY SIZE',0,NULL,1),(4,'46191406','Ø­ÙØ¶ÙØ§Øª 360 ÙÙ',1,15.0000,3.5000,0.0000,NULL,4,NULL,'','','','','','',-805.0000,5,1,'d:\\ProductImages\\4.png',NULL,'code128',NULL,'d:\\ProductImages\\4.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­ÙØ¶ÙØ§Øª-360-ÙÙ',1,0.0000,NULL,0,0,'CITRUS 360 ML',0,NULL,1),(5,'27941968','ÙØ¨Ù ØµØºÙØ± ',1,1.5000,1.5000,0.0000,NULL,4,NULL,'','','','','','',-2106.0000,5,1,'d:\\ProductImages\\5.png',NULL,'code128',NULL,'d:\\ProductImages\\5.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'ÙØ¨Ù-ØµØºÙØ±',1,0.0000,NULL,0,0,'SMALL MILK',0,NULL,1),(6,'52309124','ÙØ§Ø¡ ÙØ¨ÙØ± ',1,0.5000,1.0000,0.0000,NULL,4,NULL,'','','','','','',-783.0000,5,1,'d:\\ProductImages\\6.png',NULL,'code128',NULL,'d:\\ProductImages\\6.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'ÙØ§Ø¡-ÙØ¨ÙØ±',1,0.0000,NULL,0,0,'LARGE WATER',0,NULL,1),(7,'52602697','.Ø²Ø¨Ø§Ø¯Ù ',1,1.5000,1.5000,0.0000,NULL,4,NULL,'','','','','','',-527.0000,5,1,'d:\\ProductImages\\7.png',NULL,'code128',NULL,'d:\\ProductImages\\7.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø²Ø¨Ø§Ø¯Ù',1,0.0000,NULL,0,0,'ZABBADI',0,NULL,1),(8,'31029594','ÙØ±ØªÙÙ ÙØ§Ø¡ ',2,0.0000,24.0000,0.0000,NULL,4,NULL,'','','','','','',-121.0000,5,1,'d:\\ProductImages\\8.png',NULL,'code128',NULL,'d:\\ProductImages\\8.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙØ±ØªÙÙ-ÙØ§Ø¡',1,0.0000,NULL,0,0,'WATER CARTOON',0,NULL,1),(9,'48275681','Ø³ÙÙ Ø§Ø¨',1,1.0000,3.5000,0.0000,NULL,4,NULL,'','','','','','',-834.0000,5,1,'d:\\ProductImages\\9.png',NULL,'code128',NULL,'d:\\ProductImages\\9.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø³ÙÙ-Ø§Ø¨-7',1,0.0000,NULL,0,0,'7 UP',0,NULL,1),(10,'34706437','Ø¨Ø§Ø±Ø¯ ÙØ³Ø· ',1,NULL,5.0000,0.0000,NULL,4,NULL,'','','','','','',-279.0000,5,1,'d:\\ProductImages\\10.png',NULL,'code128',NULL,'d:\\ProductImages\\10.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø¨Ø§Ø±Ø¯-ÙØ³Ø·',1,0.0000,NULL,0,0,'MIDDLE COOL',0,NULL,1),(11,'94087496','Ø¯ÙÙ ',1,NULL,3.5000,0.0000,NULL,4,NULL,'','','','','','',-304.0000,5,1,'d:\\ProductImages\\11.png',NULL,'code128',NULL,'d:\\ProductImages\\11.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø¯ÙÙ',1,0.0000,NULL,0,0,'DEW',0,NULL,1),(12,'01776864','Ø¨ÙØ¨Ø³Ù Ø¯Ø§ÙØª',1,NULL,3.5000,0.0000,NULL,4,NULL,'','','','','','',-304.0000,5,1,'d:\\ProductImages\\12.png',NULL,'code128',NULL,'d:\\ProductImages\\12.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø¨ÙØ¨Ø³Ù-Ø¯Ø§ÙØª',1,0.0000,NULL,0,0,'DITE',0,NULL,1),(13,'06878692','Ø¨ÙØ¨Ø³Ù 360 ÙÙ',1,NULL,3.5000,0.0000,NULL,4,NULL,'','','','','','',-3048.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø¨ÙØ¨Ø³Ù-360-ÙÙ',1,0.0000,NULL,0,0,'PEPSI 360 ML',0,NULL,1),(14,'06089376','ÙÙØ± ÙØ­Ù Ø­ÙÙØ° Ø¨Ø¯ÙÙ Ø±Ø²',2,NULL,70.0000,0.0000,NULL,1,NULL,'','','','','','',-142.0000,5,1,'d:\\ProductImages\\14.png',NULL,'code128',NULL,'d:\\ProductImages\\14.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙÙØ±-ÙØ­Ù-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'APERSON OF MEAT NO RISE',0,NULL,1),(15,'98284889','ÙÙØ± ÙØ­Ù ÙÙØ¯Ù Ø¨Ø¯ÙÙ Ø±Ø²',2,NULL,75.0000,0.0000,NULL,1,NULL,'','','','','','',-425.0000,5,1,'d:\\ProductImages\\15.png',NULL,'code128',NULL,'d:\\ProductImages\\15.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙÙØ±-ÙØ­Ù-ØªÙØ³-ÙÙØ¯Ù',1,0.0000,NULL,0,0,'GOAT MEAT MANDI',0,NULL,1),(16,'50473740','ÙÙØ± ÙØ¨Ø¯Ø©',2,NULL,44.0000,0.0000,NULL,1,NULL,'','','','','','',-74.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙÙØ±-ÙØ¨Ø¯Ø©',1,0.0000,NULL,0,0,'LIVER',0,NULL,1),(17,'98994410','Ø±Ø§Ø³ Ø°Ø¨ÙØ­Ø© Ø¨Ø¯ÙÙ Ø±Ø²',2,NULL,17.0000,0.0000,NULL,1,NULL,'','','','','','',-66.0000,5,1,'d:\\ProductImages\\17.png',NULL,'code128',NULL,'d:\\ProductImages\\17.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø±Ø§Ø³-Ø°Ø¨ÙØ­Ø©',1,0.0000,NULL,0,0,'HEAD OF SACRIFICE',0,NULL,1),(18,'86874778','Ø±Ø§Ø³ Ø°Ø¨ÙØ­Ø© ÙØ¹ Ø§ÙØ±Ø²',1,NULL,22.0000,0.0000,NULL,1,NULL,'','','','','','',-99.0000,5,1,'d:\\ProductImages\\18.png',NULL,'code128',NULL,'d:\\ProductImages\\18.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø±Ø§Ø³-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'HEAD WHITHOUT RICE',0,NULL,1),(19,'59780897','Ø¯ÙÙØ³ ÙØ¨ÙØ±',2,NULL,5.0000,0.0000,NULL,3,NULL,'','','','','','',-129.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø¯ÙÙØ³-ÙØ¨ÙØ±',1,0.0000,NULL,0,0,'LARGE DAGGOSE',0,NULL,1),(20,'92648400','Ø¯ÙÙØ³ ØµØºÙØ±',2,NULL,2.0000,0.0000,NULL,3,NULL,'','','','','','',-340.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø¯ÙÙØ³-ØµØºÙØ±',1,0.0000,NULL,0,0,'SMALL DAGGOSE',0,NULL,1),(21,'87852723','Ø´Ø·Ø© Ø­Ø§Ø±Ø©',1,NULL,3.0000,0.0000,NULL,3,NULL,'','','','','','',-27.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø´Ø·Ø©-Ø­Ø§Ø±Ø©',1,0.0000,NULL,0,0,'HOT SAUCE',0,NULL,1),(22,'57127665','Ø³ÙÙØ·Ø±Ø© ',1,NULL,4.0000,0.0000,NULL,3,NULL,'','','','','','',-23.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø³ÙÙØ·Ø±Ø©',1,0.0000,NULL,0,0,'SOMITRA',0,NULL,1),(23,'44613660','Ø³ÙØ·Ø© Ø®ÙØ§Ø± Ø¨Ø§ÙÙØ¨Ù ',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-356.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø³ÙØ·Ø©-Ø®ÙØ§Ø±-Ø¨Ø§ÙÙØ¨Ù',1,0.0000,NULL,0,0,'',0,NULL,1),(24,'87724285','ÙØµÙØ¹',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-209.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙØµÙØ¹',1,0.0000,NULL,0,0,'MASAGAA',0,NULL,1),(25,'76233344','Ø¨Ø§ÙÙØ©',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-13.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø¨Ø§ÙÙØ©',1,0.0000,NULL,0,0,'BAMIA',0,NULL,1),(26,'84758243','ÙÙÙØ®ÙØ©',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-10.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙÙÙØ®ÙØ©',1,0.0000,NULL,0,0,'MALLOKHIA',0,NULL,1),(27,'16164839','Ø·Ø­ÙÙØ©',1,NULL,2.0000,0.0000,NULL,3,NULL,'','','','','','',-632.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø·Ø­ÙÙØ©',1,0.0000,NULL,0,0,'TAHINA',0,NULL,1),(28,'15372072','ÙÙÙØ¨ÙØ© ',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-16.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙÙÙØ¨ÙØ©',1,0.0000,NULL,0,0,'MAHALABIA',0,NULL,1),(29,'69718784','Ø³ÙØ·Ø© Ø­Ø§Ø±Ø© ',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-135.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø³ÙØ·Ø©-Ø­Ø§Ø±Ø©',1,0.0000,NULL,0,0,'SALLATA HARRA',0,NULL,1),(30,'07257497','ÙØ´ÙÙ Ø®Ø¶Ø§Ø±',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-121.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙØ´ÙÙ-Ø®Ø¶Ø§Ø±',1,0.0000,NULL,0,0,'VEGETABLE MIX',0,NULL,1),(31,'20672071','ÙÙØ±ÙÙØ© ',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-7.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙÙØ±ÙÙØ©',1,0.0000,NULL,0,0,'MAKARONA',0,NULL,1),(32,'90302968','Ø³ÙØ·Ø© Ø®Ø¶Ø±Ø§Ø¡ ',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-119.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø³ÙØ·Ø©-Ø®Ø¶Ø±Ø§Ø¡',1,0.0000,NULL,0,0,'',0,NULL,1),(33,'26361502','Ø­Ø´Ù Ø²ÙØ§Ø¯Ø© ',2,NULL,5.0000,0.0000,NULL,3,NULL,'','','','','','',-16.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø­Ø´Ù-Ø²ÙØ§Ø¯Ø©',1,0.0000,NULL,0,0,'',0,NULL,1),(34,'67894862','ÙØ±ØµØ§Ù ',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-6.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙØ±ØµØ§Ù',1,0.0000,NULL,0,0,'GORSAN',0,NULL,1),(35,'56780462','Ø¬Ø±ÙØ´',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-9.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø¬Ø±ÙØ´',1,0.0000,NULL,0,0,'GAREESH',0,NULL,1),(36,'46207494','Ø·Ø­ÙÙØ© ÙØ¨ÙØ±Ø© ',2,NULL,6.0000,0.0000,NULL,3,NULL,'','','','','','',-255.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø·Ø­ÙÙØ©-ÙØ¨ÙØ±Ø©',1,0.0000,NULL,0,0,'LARGE TAHINA',0,NULL,1),(37,'37676603','ÙØµÙ Ø¯Ø¬Ø§Ø¬ Ø­ÙÙØ° ÙØ¹ Ø§ÙØ±Ø² ',5,NULL,15.0000,0.0000,NULL,2,10,'','','','','','',-505.0000,5,1,'d:\\ProductImages\\37.png',NULL,'code128',NULL,'d:\\ProductImages\\37.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø¯Ø¬Ø§Ø¬-Ø­ÙÙØ°-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'HALF CHICKEN WITHOUT RICE',0,NULL,1),(38,'90298088','Ø±Ø¨Ø¹ Ø¯Ø¬Ø§Ø¬ ÙØ¹ Ø§ÙØ±Ø² ',6,NULL,10.0000,0.0000,NULL,2,NULL,'','','','','','',-415.0000,5,1,'d:\\ProductImages\\38.png',NULL,'code128',NULL,'d:\\ProductImages\\38.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø¯Ø¬Ø§Ø¬-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'AQUARTER CHICKEN WITH OUT RICE',0,NULL,1),(39,'81916584','Ø­Ø¨Ø© Ø¯Ø¬Ø§Ø¬ Ø­ÙÙØ° ÙØ¹ Ø§ÙØ±Ø² ',1,NULL,40.0000,0.0000,NULL,2,10,'','','','','','',-311.0000,5,1,'d:\\ProductImages\\39.png',NULL,'code128',NULL,'d:\\ProductImages\\39.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø¯Ø¬Ø§Ø¬-Ø­ÙÙØ°-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'ONE PEACE CHICKEN WITH OUT RICE',0,NULL,1),(41,'93703551','ÙØµÙ Ø­Ø¨Ø© ÙÙØ¯Ù Ø¨Ø¯ÙÙ Ø±Ø² ',5,NULL,18.0000,0.0000,NULL,2,9,'','','','','','',-169.0000,5,1,'d:\\ProductImages\\41.png',NULL,'code128',NULL,'d:\\ProductImages\\41.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø­Ø¨Ø©-ÙÙØ¯Ù-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(42,'12690907','ÙØµÙ Ø¯Ø¬Ø§Ø¬ ÙØ¶ØºÙØ· ÙØ¹ Ø§ÙØ±Ø²',5,10.0000,20.0000,0.0000,NULL,2,NULL,'','','','','','',-76.0000,5,1,'d:\\ProductImages\\42.png',NULL,'code128',NULL,'d:\\ProductImages\\42.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø¯Ø¬Ø§Ø¬-ÙØ¶ØºÙØ·-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(43,'37838993','Ø­Ø¨Ø© Ø¯Ø¬Ø§Ø¬ ÙØ¶ØºÙØ· ÙØ¹ Ø§ÙØ±Ø² ',2,NULL,40.0000,0.0000,NULL,2,NULL,'','','','','','',-147.0000,5,1,'d:\\ProductImages\\43.png',NULL,'code128',NULL,'d:\\ProductImages\\43.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'Ø­Ø¨Ø©-Ø¯Ø¬Ø§Ø¬-ÙØ¶ØºÙØ·-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(44,'87099736','Ø±Ø¨Ø¹ Ø¯Ø¬Ø§Ø¬ Ø´ÙØ§ÙØ© ÙØ¹ Ø§ÙØ±Ø² ',6,NULL,11.0000,0.0000,NULL,2,8,'','','','','','',-306.0000,5,1,'d:\\ProductImages\\44.png',NULL,'code128',NULL,'d:\\ProductImages\\44.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø¯Ø¬Ø§Ø¬-Ø´ÙØ§ÙØ©-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(45,'39905563','ÙØµÙ Ø¯Ø¬Ø§Ø¬ Ø´ÙØ§ÙØ© ÙØ¹ Ø§ÙØ±Ø² ',5,NULL,20.0000,0.0000,NULL,2,8,'','','','','','',-297.0000,5,1,'d:\\ProductImages\\45.png',NULL,'code128',NULL,'d:\\ProductImages\\45.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø¯Ø¬Ø§Ø¬-Ø´ÙØ§ÙØ©-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(46,'94623275','Ø­Ø¨Ø© Ø¯Ø¬Ø§Ø¬ Ø´ÙØ§ÙØ© ÙØ¹ Ø§ÙØ±Ø² ',1,NULL,38.0000,0.0000,NULL,2,8,'','','','','','',-255.0000,5,1,'d:\\ProductImages\\46.png',NULL,'code128',NULL,'d:\\ProductImages\\46.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø¯Ø¬Ø§Ø¬-Ø´ÙØ§ÙØ©-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(47,'10831794','ÙØµÙ Ø¯Ø¬Ø§Ø¬ ÙØ¸Ø¨Ù ÙØ¹ Ø§ÙØ±Ø² ',5,NULL,20.0000,0.0000,NULL,2,7,'','','','','','',-1085.0000,5,1,'d:\\ProductImages\\47.png',NULL,'code128',NULL,'d:\\ProductImages\\47.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø¯Ø¬Ø§Ø¬-ÙØ¸Ø¨Ù-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(48,'74469775','Ø­Ø¨Ø© Ø¯Ø¬Ø§Ø¬ ÙØ¸Ø¨Ù ÙØ¹ Ø§ÙØ±Ø²',1,NULL,40.0000,0.0000,NULL,2,7,'','','','','','',-953.0000,5,1,'d:\\ProductImages\\48.png',NULL,'code128',NULL,'d:\\ProductImages\\48.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø¯Ø¬Ø§Ø¬-ÙØ¸Ø¨Ù-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(49,'97082921','Ø±Ø¨Ø¹ Ø¯Ø¬Ø§Ø¬ ÙØ¸Ø¨Ù ÙØ¹ Ø§ÙØ±Ø²',6,NULL,11.0000,0.0000,NULL,2,7,'','','','','','',-293.0000,5,1,'d:\\ProductImages\\49.png',NULL,'code128',NULL,'d:\\ProductImages\\49.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø¯Ø¬Ø§Ø¬-ÙØ¸Ø¨Ù-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(50,'45097451','Ø­Ø¨Ø© Ø§ÙØ³ÙØ± Ø§ÙØ®Ø§Øµ',1,NULL,68.0000,0.0000,NULL,2,NULL,'','','','','','',-145.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø§ÙØ³ÙØ±-Ø§ÙØ®Ø§Øµ',1,0.0000,NULL,0,0,'',0,NULL,1),(51,'38213515','ÙØµÙ Ø§ÙØ³ÙØ± Ø§ÙØ®Ø§Øµ',5,NULL,25.0000,0.0000,NULL,2,NULL,'','','','','','',-172.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø§ÙØ³ÙØ±-Ø§ÙØ®Ø§Øµ',1,0.0000,NULL,0,0,'',0,NULL,1),(52,'91787728','ÙÙØ± Ø±Ø²',3,NULL,6.0000,0.0000,NULL,2,7,'','','','','','',-334.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,3,3,0,'ÙÙØ±-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(53,'51273417','Ø±Ø¨Ø¹ Ø¯Ø¬Ø§Ø¬ ØµØ¯Ø±',6,NULL,11.0000,0.0000,NULL,2,NULL,'','','','','','',-200.0000,5,1,'d:\\ProductImages\\53.png',NULL,'code128',NULL,'d:\\ProductImages\\53.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø¯Ø¬Ø§Ø¬-ØµØ¯Ø±',1,0.0000,NULL,0,0,'',0,NULL,1),(54,'16802126','Ø±Ø¨Ø¹ Ø­Ø¨Ø© Ø¨Ø¯ÙÙ Ø±Ø²',6,NULL,8.0000,0.0000,NULL,2,NULL,'','','','','','',-211.0000,5,1,'d:\\ProductImages\\54.png',NULL,'code128',NULL,'d:\\ProductImages\\54.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø­Ø¨Ø©-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(55,'25995727','Ø­Ø¨Ø© Ø¨Ø±ÙØ§ÙÙ ',1,NULL,40.0000,0.0000,NULL,2,11,'','','','','','',-220.0000,5,1,'d:\\ProductImages\\55.png',NULL,'code128',NULL,'d:\\ProductImages\\55.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø¨Ø±ÙØ§ÙÙ',1,0.0000,NULL,0,0,'',0,NULL,1),(56,'39989166','Ø±Ø¨Ø¹ Ø¨Ø±ÙØ§ÙÙ ',6,NULL,11.0000,0.0000,NULL,2,11,'','','','','','',-236.0000,5,1,'d:\\ProductImages\\56.png',NULL,'code128',NULL,'d:\\ProductImages\\56.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø¨Ø±ÙØ§ÙÙ',1,0.0000,NULL,0,0,'',0,NULL,1),(57,'42085237','ÙØµÙ Ø¨Ø±ÙØ§ÙÙ ',5,NULL,20.0000,0.0000,NULL,2,11,'','','','','','',-118.0000,5,1,'d:\\ProductImages\\57.png',NULL,'code128',NULL,'d:\\ProductImages\\57.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø¨Ø±ÙØ§ÙÙ',1,0.0000,NULL,0,0,'Half Biryani',0,NULL,1),(59,'24855199','ÙØµÙ Ø¹ÙÙ Ø§ÙÙØ­Ù ÙØ¹ Ø§ÙØ±Ø²',5,NULL,20.0000,0.0000,NULL,2,6,'','','','','','',-924.0000,5,1,'d:\\ProductImages\\59.png',NULL,'code128',NULL,'d:\\ProductImages\\59.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø¹ÙÙ-Ø§ÙÙØ­Ù',1,0.0000,NULL,0,0,'',0,NULL,1),(60,'06068934','Ø­Ø¨Ø© Ø¹ÙÙ Ø§ÙÙØ­Ù ÙØ¹ Ø§ÙØ±Ø²',1,NULL,40.0000,0.0000,NULL,2,6,'','','','','','',-577.0000,5,1,'d:\\ProductImages\\60.png',NULL,'code128',NULL,'d:\\ProductImages\\60.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø¹ÙÙ-Ø§ÙÙØ­Ù',1,0.0000,NULL,0,0,'',0,NULL,1),(61,'09245883','Ø­Ø¨Ø© Ø¨Ø¯ÙÙ Ø±Ø² ',1,NULL,35.0000,0.0000,NULL,2,NULL,'','','','','','',-118.0000,5,1,'d:\\ProductImages\\61.png',NULL,'code128',NULL,'d:\\ProductImages\\61.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(62,'87661842','Ø±Ø¨Ø¹ Ø¯Ø¬Ø§Ø¬ ÙÙØ¯Ù ÙØ¹ Ø§ÙØ±Ø²',6,NULL,11.0000,0.0000,NULL,2,9,'','','','','','',-431.0000,5,1,'d:\\ProductImages\\62.png',NULL,'code128',NULL,'d:\\ProductImages\\62.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø¯Ø¬Ø§Ø¬-ÙÙØ¯Ù-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(63,'37550099','ÙØµÙ Ø¯Ø¬Ø§Ø¬ ÙÙØ¯Ù ÙØ¹ Ø§ÙØ±Ø²',5,NULL,20.0000,0.0000,NULL,2,9,'','','','','','',-529.0000,5,1,'d:\\ProductImages\\63.png',NULL,'code128',NULL,'d:\\ProductImages\\63.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø¯Ø¬Ø§Ø¬-ÙÙØ¯Ù-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(64,'31416542','Ø­Ø¨Ø© Ø¯Ø¬Ø§Ø¬ ÙÙØ¯Ù ÙØ¹ Ø§ÙØ±Ø² ',1,NULL,38.0000,0.0000,NULL,2,9,'','','','','','',-314.0000,5,1,'d:\\ProductImages\\64.png',NULL,'code128',NULL,'d:\\ProductImages\\64.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø¯Ø¬Ø§Ø¬-ÙÙØ¯Ù-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(65,'59664037','Ø­Ø¨Ø© ÙÙØ¯Ù Ø¨Ø¯ÙÙ Ø±Ø²',1,NULL,35.0000,0.0000,NULL,2,9,'','','','','','',-139.0000,5,1,'d:\\ProductImages\\65.png',NULL,'code128',NULL,'d:\\ProductImages\\65.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-ÙÙØ¯Ù-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(66,'88413676','ÙÙØ± ÙØ­Ù ÙÙØ¯Ù ÙØ¹ Ø§ÙØ±Ø²',1,NULL,75.0000,0.0000,NULL,1,NULL,'','','','','','',-80.0000,5,1,'d:\\ProductImages\\66.png',NULL,'code128',NULL,'d:\\ProductImages\\66.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'ÙÙØ±-ÙØ­Ù-ÙÙØ¯Ù',1,0.0000,NULL,0,0,'',0,NULL,1),(67,'66837659','ÙÙØ± Ø­ÙÙØ° ÙØ¹ Ø§ÙØ±Ø²',1,NULL,75.0000,0.0000,NULL,1,NULL,'','','','','','',-882.0000,5,1,'d:\\ProductImages\\67.png',NULL,'code128',NULL,'d:\\ProductImages\\67.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'ÙÙØ±-Ø­ÙÙØ°',1,0.0000,NULL,0,0,'',0,NULL,1),(68,'03267071','ÙÙØ§ÙØ©',1,NULL,8.0000,0.0000,NULL,5,NULL,'','','','','','',-39.0000,5,1,'d:\\ProductImages\\68.png',NULL,'code128',NULL,'d:\\ProductImages\\68.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'ÙÙØ§ÙØ©',1,0.0000,NULL,0,0,'',0,NULL,1),(69,'12782003','Ø­ÙØ§ ÙØ´ÙÙ',1,NULL,6.0000,0.0000,NULL,5,NULL,'','','','','','',-115.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­ÙØ§-ÙØ´ÙÙ ÙØ¨ÙØ±',1,0.0000,NULL,0,0,'',0,NULL,1),(70,'95560332','Ø­ÙØ§ ÙØ´ÙÙ ØµØºÙØ±',1,NULL,4.0000,0.0000,NULL,5,NULL,'','','','','','',-67.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­ÙØ§-ÙØ´ÙÙ-ØµØºÙØ±',1,0.0000,NULL,0,0,'',0,NULL,1),(71,'36905515','ÙØ¨Ø¯Ø© ÙØ§ÙÙØ© Ø¨Ø¯ÙÙ Ø·Ø¨Ø®',2,NULL,30.0000,0.0000,NULL,1,NULL,'','','','','','',-27.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙØ¨Ø¯Ø©-ÙØ§ÙÙØ©-Ø¨Ø¯ÙÙ-Ø·Ø¨Ø®',1,0.0000,NULL,0,0,'',0,NULL,1),(72,'01557731','Ø³ÙÙ Ø§Ø¨ Ø¯Ø§ÙØª',1,NULL,3.5000,0.0000,NULL,4,NULL,'','','','','','',-61.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø³ÙÙ-Ø§Ø¨-Ø¯Ø§ÙØª',1,0.0000,NULL,0,0,'',0,NULL,1),(73,'42791821','ÙØ¨Ø¯Ø© ÙØ§ÙÙØ© ÙØ¹ Ø§ÙØ·Ø¨Ø®',2,NULL,45.0000,0.0000,NULL,1,NULL,'','','','','','',-65.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙØ¨Ø¯Ø©-ÙØ§ÙÙØ©-ÙØ¹-Ø§ÙØ·Ø¨Ø®',1,0.0000,NULL,0,0,'',0,NULL,1),(74,'27694483','Ø­Ø¨Ø© Ø­ÙÙØ° Ø¨Ø¯ÙÙ Ø±Ø²',1,NULL,35.0000,0.0000,NULL,2,10,'','','','','','',-77.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø­ÙÙØ°-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(75,'16998874','ÙØµÙ Ø­Ø¨Ø© Ø­ÙÙØ° Ø¨Ø¯ÙÙ Ø±Ø²',5,NULL,18.0000,0.0000,NULL,2,10,'','','','','','',-107.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø­Ø¨Ø©-Ø­ÙÙØ°-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(76,'00636443','Ø±Ø¨Ø¹ Ø­Ø¨Ø© Ø­ÙÙØ° ÙØ¹ Ø§ÙØ±Ø²',6,NULL,11.0000,0.0000,NULL,2,10,'','','','','','',-166.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø­Ø¨Ø©-Ø­ÙÙØ°-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(77,'45788075','Ø±Ø¨Ø¹ Ø­Ø¨Ø© Ø­ÙÙØ° Ø¨Ø¯ÙÙ Ø±Ø²',6,NULL,8.0000,0.0000,NULL,2,10,'','','','','','',-97.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø­Ø¨Ø©-Ø­ÙÙØ°-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(78,'42478584','Ø±Ø¨Ø¹ Ø­Ø¨Ø© ÙÙØ¯Ù Ø¨Ø¯ÙÙ Ø§ÙØ±Ø²',6,NULL,8.0000,0.0000,NULL,2,9,'','','','','','',-94.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø­Ø¨Ø©-ÙÙØ¯Ù-Ø¨Ø¯ÙÙ-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(79,'84854334','Ø­Ø¨Ø© ÙØ¸Ø¨Ù Ø¨Ø¯ÙÙ Ø±Ø²',1,NULL,35.0000,0.0000,NULL,2,7,'','','','','','',-75.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-ÙØ¸Ø¨Ù-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(80,'30696733','ÙØµÙ Ø­Ø¨Ø© ÙØ¸Ø¨Ù Ø¨Ø¯ÙÙ Ø±Ø²',5,NULL,18.0000,0.0000,NULL,2,7,'','','','','','',-116.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø­Ø¨Ø©-ÙØ¸Ø¨Ù-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(81,'10858724','Ø±Ø¨Ø¹ Ø­Ø¨Ø© ÙØ¸Ø¨Ù Ø¨Ø¯ÙÙ Ø±Ø²',6,NULL,8.0000,0.0000,NULL,2,7,'','','','','','',-74.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø­Ø¨Ø©-ÙØ¸Ø¨Ù-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(82,'13625307','Ø­Ø¨Ø© Ø¹ÙÙ Ø§ÙÙØ­Ù Ø¨Ø¯ÙÙ Ø±Ø²',1,NULL,35.0000,0.0000,NULL,2,6,'','','','','','',-125.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø¹ÙÙ-Ø§ÙÙØ­Ù-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(83,'18451997','ÙØµÙ Ø­Ø¨Ø© ÙØ­Ù Ø¨Ø¯ÙÙ Ø±Ø²',5,NULL,18.0000,0.0000,NULL,2,6,'','','','','','',-109.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø­Ø¨Ø©-ÙØ­Ù-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(84,'92644862','Ø±Ø¨Ø¹ Ø­Ø¨Ø© ÙØ­Ù ÙØ¹ Ø§ÙØ±Ø²',6,NULL,10.0000,0.0000,NULL,2,6,'','','','','','',-743.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø­Ø¨Ø©-ÙØ­Ù-ÙØ¹-Ø§ÙØ±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(85,'82786043','Ø±Ø¨Ø¹ Ø­Ø¨Ø© ÙØ­Ù Ø¨Ø¯ÙÙ Ø±Ø²',6,NULL,8.0000,0.0000,NULL,2,6,'','','','','','',-127.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø­Ø¨Ø©-ÙØ­Ù-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(86,'19855552','Ø­Ø¨Ø© Ø´ÙØ§ÙØ© Ø¨Ø¯ÙÙ Ø±Ø²',1,NULL,35.0000,0.0000,NULL,2,8,'','','','','','',-35.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ø©-Ø´ÙØ§ÙØ©-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(87,'84449187','ÙØµÙ Ø­Ø¨Ø© Ø´ÙØ§ÙØ© Ø¨Ø¯ÙÙ Ø±Ø²',5,NULL,18.0000,0.0000,NULL,2,8,'','','','','','',-48.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,5,5,0,'ÙØµÙ-Ø­Ø¨Ø©-Ø´ÙØ§ÙØ©-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(88,'02343113','Ø±Ø¨Ø¹ Ø­Ø¨Ø© Ø´ÙØ§ÙØ© Ø¨Ø¯ÙÙ Ø±Ø²',6,NULL,8.0000,0.0000,NULL,2,8,'','','','','','',-53.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,6,6,0,'Ø±Ø¨Ø¹-Ø­Ø¨Ø©-Ø´ÙØ§ÙØ©-Ø¨Ø¯ÙÙ-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(89,'39748508','ÙÙØ± Ø±Ø²',3,NULL,60.0000,0.0000,NULL,2,7,'','','','','','',-38.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,3,3,0,'ÙÙØ±-Ø±Ø²',1,0.0000,NULL,0,0,'',0,NULL,1),(90,'54493506','Water',2,3.0000,0.5000,0.0000,NULL,4,NULL,'','','','','','',-26.0000,5,1,'d:\\ProductImages\\90.png',NULL,'code128',NULL,'d:\\ProductImages\\90.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'water',1,0.0000,NULL,0,0,'',0,NULL,1),(92,'92802356','Shawarma',1,NULL,10.0000,0.0000,NULL,2,NULL,'','','','','','',-1219.5000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'shawarma',1,0.0000,NULL,0,0,'Ø´Ø§ÙØ§Ø±ÙÙ',0,NULL,1),(93,'16294669','Ø­Ø¨Ù Ø¯Ø¬Ø§Ø¬ ÙØ³ÙÙÙ',1,NULL,20.0000,0.0000,NULL,2,NULL,'','','','','','',-25.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø­Ø¨Ù-Ø¯Ø¬Ø§Ø¬-ÙØ³ÙÙÙ',1,0.0000,NULL,0,0,'',0,NULL,1),(94,'32958491','ÙÙÙÙ Ø³ÙÙ ÙÙÙÙ ',1,NULL,50.0000,0.0000,NULL,20,22,'','','','','','',NULL,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'ÙÙÙÙ-Ø³ÙÙ-ÙÙÙÙ',1,0.0000,NULL,0,0,'',0,NULL,1),(96,'R-101','Road Service',NULL,NULL,30.0000,0.0000,NULL,25,NULL,'Supply Subbase ','Supply Base course','Red Sand','Select Fill','Aggrigate','Marl',NULL,5,0,'/default.png',NULL,'code128',NULL,'/default.png',1,'service',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'road-service',1,0.0000,NULL,0,0,'Ø®Ø¯ÙØ© Ø·Ø±ÙÙ',0,NULL,1),(97,'14123226','Supply Sub Base',NULL,NULL,30.0000,0.0000,NULL,25,NULL,'M3','','','','','',NULL,5,0,'/default.png',NULL,'code128',NULL,'/default.png',1,'service',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,0,0,0,'supply-sub-base',1,0.0000,NULL,0,0,'ØªÙØ±ÙØ¯ Ø³Ø¨ÙØ³',0,NULL,1),(98,'38804637','Ø³ÙÙ Ø³ÙÙÙÙ ÙØ´ÙÙ',1,NULL,100.0000,0.0000,NULL,27,NULL,'','','','','','',-11.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø³ÙÙ-Ø³ÙÙÙÙ-ÙØ´ÙÙ',1,0.0000,NULL,0,0,'',0,NULL,1),(99,'67253672537','Mobile Samsung',1,3500.0000,2000.0000,0.0000,NULL,4,NULL,'','','','','','',-12.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'mobile-samsung',1,0.0000,NULL,0,0,'',0,NULL,1),(100,'00370590','s21 Ultra',1,NULL,4000.0000,0.0000,NULL,47,29,'','','','','','',-4.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'s21-ultra',1,0.0000,NULL,0,0,'',0,NULL,1),(101,'100112233','Iphone 13',2,NULL,5000.0000,0.0000,NULL,35,30,'','','','','','',100.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'iphone-13',1,0.0000,NULL,0,0,'',0,NULL,1),(102,'41353622','A20',1,NULL,1500.0000,0.0000,NULL,28,29,'','','','','','',-3.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'a20',1,0.0000,NULL,0,0,'',0,NULL,1),(105,'13953967','ÙØ¨Ø¯Ù Ø¹Ø§Ø¯Ù Ø®Ø¨Ø² Ø§Ø³ÙØ±',2,NULL,3.0000,0.0000,NULL,32,33,'','','','','','',-29.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙØ¨Ø¯Ù-Ø¹Ø§Ø¯Ù-Ø®Ø¨Ø²-ØµØ§ÙÙÙÙ',1,0.0000,NULL,0,0,'',0,NULL,1),(106,'43328441','ÙØ¨Ø¯Ù Ø¹Ø§Ø¯Ù Ø®Ø¨Ø² ÙØ¯ÙØ±',2,NULL,3.0000,0.0000,NULL,32,34,'','','','','','',-5.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'ÙØ¨Ø¯Ù-Ø¹Ø§Ø¯Ù-Ø®Ø¨Ø²-ÙØ¯ÙØ±',1,0.0000,NULL,0,0,'',0,NULL,1),(107,'07730872','Ø´ÙÙÙØ§ØªÙ',1,NULL,22.0000,0.0000,NULL,35,NULL,'','','','','','',-1.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø´ÙÙÙØ§ØªÙ',1,0.0000,NULL,0,0,'chokleet',0,NULL,1),(108,'P-001','Plumbing Services',9,NULL,22.0000,0.0000,NULL,25,NULL,'','','','','','',-62.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,9,9,0,'plumbing-services',1,0.0000,NULL,0,0,'Ø±Ø³ÙÙ ØªØ£Ø³ÙØ³ ',0,NULL,1),(109,'ww1-1','abcd',1,NULL,7.0000,0.0000,NULL,35,NULL,'','','','','','',NULL,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'abcd',1,0.0000,NULL,0,0,'',0,NULL,1),(110,'PORTAFLEX30016E','Multi Nozzle Portable Dconatamination Shower',1,NULL,78.0000,0.0000,NULL,36,NULL,'','','','','','',-6.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'multi-nozzle-portable-dconatamination-shower',1,0.0000,NULL,0,0,'ÙÙØªÙ ÙÙØ²Ù',0,NULL,1),(111,'4242424123','Rental Chairs',NULL,NULL,12.0000,0.0000,NULL,25,NULL,'','','','','','',NULL,5,0,'/default.png',NULL,'code128',NULL,'/default.png',0,'service',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,0,0,0,'rental-chairs',1,0.0000,NULL,0,0,'ÙØ±Ø³Ù',0,NULL,1),(112,'HM-001','House Maintenance',NULL,NULL,5000.0000,0.0000,NULL,25,NULL,'','','','','','',NULL,5,0,'/default.png',NULL,'code128',NULL,'/default.png',1,'service',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'house-maintenance',1,0.0000,NULL,0,0,'Ø®Ø¯ÙØ©',0,NULL,1),(113,'S-01','Surf',2,NULL,15.0000,0.0000,NULL,25,NULL,'','','','','','',-7.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,2,2,0,'surf',1,0.0000,NULL,0,0,'',0,NULL,1),(114,'94109165','aaaaaaaaaa',1,NULL,11.0000,0.0000,NULL,44,45,'','','','','','',-16.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'aaaaaaaaaa',1,0.0000,NULL,0,0,'',0,NULL,1),(115,'009382','Labour Charges',NULL,NULL,300.0000,0.0000,NULL,25,NULL,'','','','','','',NULL,5,0,'/default.png',NULL,'code128',NULL,'/default.png',0,'service',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'labour-charges',1,0.0000,NULL,0,0,'',0,NULL,1),(116,'00456','Labour Charges',NULL,NULL,200.0000,0.0000,NULL,25,NULL,'','','','','','',NULL,5,0,'/default.png',NULL,'code128',NULL,'/default.png',0,'service',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'labour-charges',1,0.0000,NULL,0,0,'',0,NULL,1),(117,'04299102','Mutton Biryani',1,NULL,40.0000,0.0000,NULL,46,NULL,'','','','','','',-7.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'mutton-biryani',1,0.0000,NULL,0,0,'',0,NULL,1),(118,'SP-001','Spark light',1,NULL,5.0000,0.0000,NULL,36,NULL,'','','','','','',-21.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'spark-light',1,0.0000,NULL,0,0,'',0,NULL,1),(119,'97407453','Light 200 W',1,NULL,4.5000,0.0000,NULL,36,NULL,'','','','','','',-1.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'light-200-w',1,0.0000,NULL,0,0,'',0,NULL,1),(120,'96222441','LED Light Bulb',1,NULL,10.0000,0.0000,NULL,46,NULL,'','','','','','',-6.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'led-light-bulb',1,0.0000,NULL,0,0,'',0,NULL,1),(121,'06173843','Printer',1,NULL,200.0000,0.0000,NULL,47,NULL,'','','','','','',-1.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'printer',1,0.0000,NULL,0,0,'',0,NULL,1),(122,'30259072','computer i3',1,NULL,1600.0000,0.0000,NULL,47,NULL,'','','','','','',-14.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'computer-i3',1,0.0000,NULL,0,0,'',0,NULL,1),(124,'312564','ÙØ­Ø³Ø©',1,NULL,10.0000,0.0000,NULL,32,NULL,'','','','','','',NULL,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'ÙØ­Ø³Ø©',1,0.0000,NULL,0,0,'',0,NULL,1),(125,'2549','Ø²Ø­Ø§ÙÙ',1,NULL,5.0000,0.0000,NULL,27,NULL,'','','','','','',-1.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø²Ø­Ø§ÙÙ',1,0.0000,NULL,0,0,'',0,NULL,1),(126,'09080706','Offline item',1,NULL,10.0000,0.0000,NULL,36,NULL,'','','','','','',NULL,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'offline-item',1,0.0000,NULL,0,0,'',0,NULL,1),(127,'31008797','This item is to check the length of the text on the invoice to be printed good and exact, also the word wrap is working',1,NULL,1.0000,0.0000,NULL,2,NULL,'','','','','','',-8.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'this-item-is-to-check-the-length-of-the-text-on-the-inv',1,0.0000,NULL,0,0,'',0,NULL,1),(130,'89379729','Blue',1,NULL,1.0000,0.0000,NULL,47,NULL,'','','','','','',-1.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'blue',1,0.0000,NULL,0,0,'',0,NULL,1),(131,'29005202','Barcode Expiry',1,NULL,10.0000,0.0000,NULL,44,NULL,'','','','','','',NULL,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'barcode-expiry',1,0.0000,NULL,0,0,'',0,NULL,1),(132,'02623049','sprite',1,NULL,3.0000,0.0000,NULL,4,NULL,'','','','','','',-4.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'sprite',1,0.0000,NULL,0,0,'',0,NULL,1),(133,'6287006941412','Kitco Pop Corn',11,6.0000,10.0000,0.0000,NULL,5,NULL,'','','','','','',74.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,11,11,0,'kitco-pop-corn',1,0.0000,NULL,0,0,'',0,NULL,1),(134,'8998866501859','Seedap Soup Noodle',11,1.0000,2.0000,0.0000,NULL,48,NULL,'','','','','','',20.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,11,11,0,'seedap-soup-noodle',1,0.0000,NULL,0,0,'',0,NULL,1),(135,'89313430','Cash Drawer ',1,NULL,150.0000,0.0000,NULL,47,NULL,'','','','','','',-1.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'cash-drawer',1,0.0000,NULL,0,0,'',0,NULL,1),(136,'06616405','Pos Thermal Printer',1,NULL,200.0000,0.0000,NULL,47,NULL,'','','','','','',NULL,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'pos-thermal-printer',1,0.0000,NULL,0,0,'',0,NULL,1),(137,'79630239','Barcode Scanner zebra',1,NULL,90.0000,0.0000,NULL,47,NULL,'','','','','','',NULL,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'barcode-scanner-zebra',1,0.0000,NULL,0,0,'',0,NULL,1),(138,'77776666','Candy',1,NULL,5.0000,0.0000,NULL,48,NULL,'','','','','','',NULL,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'candy',1,0.0000,NULL,0,0,'',0,NULL,1),(140,'J-1900','POS Device J-1900',11,NULL,77.0000,0.0000,NULL,47,NULL,'','','','','','',-1.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,11,11,0,'pos-device-j-1900',1,0.0000,NULL,0,0,'',0,NULL,1),(141,'25230590','BT Printer for Ipad',1,10.0000,20.0000,0.0000,NULL,47,NULL,'','','','','','',20.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'bt-printer-for-ipad',1,0.0000,NULL,0,0,'',0,NULL,1),(142,'9891','one new item',1,NULL,11.0000,0.0000,NULL,47,NULL,'','','','','','',-1.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'one-new-item',1,0.0000,NULL,0,0,'',0,NULL,1),(143,'33865837','Ø´ÙØ§Ø±ÙØ§ Ø¯Ø¬Ø§Ø¬ 5',1,NULL,5.0000,0.0000,NULL,50,52,'','','','','','',NULL,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø´ÙØ§Ø±ÙØ§-Ø¯Ø¬Ø§Ø¬-5',1,0.0000,NULL,0,0,'',0,NULL,1),(144,'25334502','Ø´ÙØ§Ø±ÙØ§ Ø¨Ø§ÙÙØ­Ù 6 Ø±ÙØ§Ù',1,NULL,6.0000,0.0000,NULL,50,51,'','','','','','',-1.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø´ÙØ§Ø±ÙØ§-Ø¨Ø§ÙÙØ­Ù-6-Ø±ÙØ§Ù',1,0.0000,NULL,0,0,'',0,NULL,1),(145,'61406904','Ø´ÙØ±ÙØ§Ø¡ Ø¨Ø§ÙÙØ­Ù 10',1,NULL,10.0000,0.0000,NULL,50,51,'','','','','','',-1.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'Ø´ÙØ±ÙØ§Ø¡-Ø¨Ø§ÙÙØ­Ù-10',1,0.0000,NULL,0,0,'',0,NULL,1),(146,'90583926','yyyyyyyyyyyy',1,NULL,50.0000,0.0000,NULL,50,51,'','','','','','',-2.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'yyyyyyyyyyyy',1,0.0000,NULL,0,0,'',0,NULL,1),(147,'09572979','user',1,NULL,800.0000,0.0000,NULL,50,NULL,'','','','','','',NULL,5,1,'/default.png',NULL,'code128',NULL,'/default.png',1,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'user',1,0.0000,NULL,0,0,'',0,NULL,1),(148,'12667416','user2',1,NULL,1000.0000,0.0000,NULL,50,51,'','','','','','',-2.0000,5,1,'/default.png',NULL,'code128',NULL,'/default.png',0,'standard',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,1,1,0,'user2',1,0.0000,NULL,0,0,'',0,NULL,1);
        '''
    );*/

      db.execute(
          '''
        CREATE TABLE `sma_promo` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `promo_type_id` int NOT NULL DEFAULT '0',
  `promo_name` varchar(255)  NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `offer_category` varchar(255) DEFAULT NULL,
  `offer_product` varchar(255)  NOT NULL,
  `offer_product_code` varchar(255)  DEFAULT NULL,
  `free_product` varchar(250)  NOT NULL,
  `free_product_code` varchar(255)  DEFAULT NULL,
  `gift_category` varchar(255)  NOT NULL,
  `gift_product` varchar(255)  NOT NULL,
  `percentage_off` varchar(255) NOT NULL,
  `sel_option` varchar(255)  NOT NULL,
  `cashback` varchar(255)  NOT NULL,
  `cart_min_value` float NOT NULL DEFAULT '0',
  `daily_start_time` varchar(255)  NOT NULL,
  `daily_end_time` varchar(255)  NOT NULL,
  `buy_quantity` int NOT NULL DEFAULT '0',
  `get_quantity` int NOT NULL DEFAULT '0',
  `promo_image` varchar(255) NOT NULL,
`offer_product_details` int NOT NULL DEFAULT '0',
  `status` int NOT NULL DEFAULT '1',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `fixed_off` decimal(12,4) NOT NULL DEFAULT '0',
  `created_date` datetime NOT NULL,
  `revised_date` datetime NOT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_promo_type` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `promo_type` varchar(255) NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `promo_type_ar` TEXT NOT NULL,
  `created_date` datetime NOT NULL,
  `revised_date` datetime NOT NULL
)
        '''
      );


      db.execute(
          '''
        CREATE TABLE `sma_promos` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` varchar(100) NOT NULL,
  `product2buy` int NOT NULL,
  `product2get` int NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `description` text
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_purchase_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `purchase_id` int DEFAULT NULL,
  `transfer_id` int DEFAULT NULL,
  `product_id` int NOT NULL,
  `product_code` varchar(50) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `option_id` int DEFAULT NULL,
  `net_unit_cost` decimal(25,4) NOT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int NOT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(20) DEFAULT NULL,
  `discount` varchar(20) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `expiry` date DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `quantity_balance` decimal(15,4) DEFAULT '0.0000',
  `date` date NOT NULL,
  `status` varchar(50) NOT NULL,
  `unit_cost` decimal(25,4) DEFAULT NULL,
  `real_unit_cost` decimal(25,4) DEFAULT NULL,
  `quantity_received` decimal(15,4) DEFAULT NULL,
  `supplier_part_no` varchar(50) DEFAULT NULL,
  `purchase_item_id` int DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_purchase_items_purchase_id` ON `sma_purchase_items` (`purchase_id`);
       
        '''
      );

      db.execute(
          '''
CREATE INDEX `sma_purchase_items_product_id` ON `sma_purchase_items` (`product_id`);        
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_purchases` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `reference_no` varchar(55) NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `supplier_id` int NOT NULL,
  `supplier` varchar(55) NOT NULL,
  `warehouse_id` int NOT NULL,
  `note` varchar(1000) NOT NULL,
  `total` decimal(25,4) DEFAULT NULL,
  `product_discount` decimal(25,4) DEFAULT NULL,
  `order_discount_id` varchar(20) DEFAULT NULL,
  `order_discount` decimal(25,4) DEFAULT NULL,
  `total_discount` decimal(25,4) DEFAULT NULL,
  `product_tax` decimal(25,4) DEFAULT NULL,
  `order_tax_id` int DEFAULT NULL,
  `order_tax` decimal(25,4) DEFAULT NULL,
  `total_tax` decimal(25,4) DEFAULT '0.0000',
  `shipping` decimal(25,4) DEFAULT '0.0000',
  `grand_total` decimal(25,4) NOT NULL,
  `paid` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `status` varchar(55) DEFAULT '',
  `payment_status` varchar(20) DEFAULT 'pending',
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `attachment` varchar(55) DEFAULT NULL,
  `payment_term` tinyint DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `return_id` int DEFAULT NULL,
  `surcharge` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `return_purchase_ref` varchar(55) DEFAULT NULL,
  `purchase_id` int DEFAULT NULL,
  `return_purchase_total` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_purchases_id` ON `sma_purchases` (`id`);       
        '''
      );
      db.execute(
          '''
       CREATE TABLE `sma_quote_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `quote_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(20) DEFAULT NULL,
  `option_id` int DEFAULT NULL,
  `net_unit_price` decimal(25,4) NOT NULL,
  `unit_price` decimal(25,4) DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `discount` varchar(55) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `real_unit_price` decimal(25,4) DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
) 
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_quote_items_quote_id` ON `sma_quote_items` (`quote_id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_quote_items_product_id` ON `sma_quote_items` (`product_id`);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_quotes` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reference_no` varchar(55) NOT NULL,
  `customer_id` int NOT NULL,
  `customer` varchar(55) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `biller_id` int NOT NULL,
  `biller` varchar(55) NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `internal_note` varchar(1000) DEFAULT NULL,
  `total` decimal(25,4) NOT NULL,
  `product_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount` decimal(25,4) DEFAULT NULL,
  `order_discount_id` varchar(20) DEFAULT NULL,
  `total_discount` decimal(25,4) DEFAULT '0.0000',
  `product_tax` decimal(25,4) DEFAULT '0.0000',
  `order_tax_id` int DEFAULT NULL,
  `order_tax` decimal(25,4) DEFAULT NULL,
  `total_tax` decimal(25,4) DEFAULT NULL,
  `shipping` decimal(25,4) DEFAULT '0.0000',
  `grand_total` decimal(25,4) NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `attachment` varchar(55) DEFAULT NULL,
  `supplier_id` int DEFAULT NULL,
  `supplier` varchar(55) DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_quotes_id` ON `sma_quotes` (`id`);       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_resturant_emp` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `code` varchar(55) NOT NULL,
  `name` varchar(100) NOT NULL,
  `dept` int NOT NULL DEFAULT '0',
  `emp_type` int DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `createdby` int DEFAULT NULL,
  `creation_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deactiveby` int DEFAULT NULL,
  `decative_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `decative_reason` varchar(100) DEFAULT NULL
)
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_resturant_emp_types` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` varchar(100) NOT NULL,
  `title` varchar(80) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_resturant_tables` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `code` varchar(55) NOT NULL,
  `name` varchar(100) NOT NULL,
  `dept` int DEFAULT NULL,
  `table_icon` varchar(255) DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT '1'
)
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_return_sales` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `return_id` int unsigned NOT NULL,
  `sale_id` int NOT NULL
  )
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_return_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `return_id` int unsigned NOT NULL,
  `product_id` int unsigned NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(20) DEFAULT NULL,
  `option_id` int DEFAULT NULL,
  `net_unit_price` decimal(25,4) NOT NULL,
  `unit_price` decimal(25,4) DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `discount` varchar(55) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `real_unit_price` decimal(25,4) DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
)
        '''
      );

      db.execute(
          '''
        CREATE INDEX `sma_return_items_return_id` ON `sma_return_items` (`return_id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_return_items_product_id` ON `sma_return_items` (`product_id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_return_items_product_id_2` ON `sma_return_items` (`product_id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_return_items_return_id_2` ON `sma_return_items` (`return_id`);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_returns` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reference_no` varchar(55) NOT NULL,
  `customer_id` int NOT NULL,
  `customer` varchar(55) NOT NULL,
  `biller_id` int NOT NULL,
  `biller` varchar(55) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `staff_note` varchar(1000) DEFAULT NULL,
  `total` decimal(25,4) NOT NULL,
  `product_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount_id` varchar(20) DEFAULT NULL,
  `total_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount` decimal(25,4) DEFAULT '0.0000',
  `product_tax` decimal(25,4) DEFAULT '0.0000',
  `order_tax_id` int DEFAULT NULL,
  `order_tax` decimal(25,4) DEFAULT '0.0000',
  `total_tax` decimal(25,4) DEFAULT '0.0000',
  `grand_total` decimal(25,4) NOT NULL,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total_items` smallint DEFAULT NULL,
  `paid` decimal(25,4) DEFAULT '0.0000',
  `surcharge` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `attachment` varchar(55) DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL,
  `shipping` decimal(25,4) DEFAULT '0.0000'
)
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_returns_id` ON `sma_returns` (`id`);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_sale_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `sale_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(20) DEFAULT NULL,
  `option_id` int DEFAULT NULL,
  `net_unit_price` decimal(25,4) NOT NULL,
  `unit_price` decimal(25,4) DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `discount` varchar(55) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `real_unit_price` decimal(25,4) DEFAULT NULL,
  `sale_item_id` int DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL,
  `warehouse_code` varchar(100) DEFAULT NULL,
  `tempPRoductCode` varchar(50) DEFAULT NULL,
  `promo_free` tinyint(1) NOT NULL DEFAULT '0',
  `isTobacco` TINYINT(1) NOT NULL DEFAULT '0',
  `category_name` varchar(100) DEFAULT NULL
    )
        '''
      );

      db.execute(
          '''
   CREATE INDEX `sma_sale_items_sale_id` ON `sma_sale_items` (`sale_id`);     
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_sale_items_product_id` ON `sma_sale_items` (`product_id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_sale_items_product_id_2` ON `sma_sale_items` (`product_id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_sale_items_sale_id_2` ON `sma_sale_items` (`sale_id`);
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_sale_items_p_categ` ON `sma_sale_items` (`category_name`);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_sales` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `orderid` int DEFAULT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reference_no` varchar(55) NOT NULL,
  `customer_id` int NOT NULL,
  `customer` varchar(55) NOT NULL,
  `biller_id` int NOT NULL,
  `biller` varchar(55) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `staff_note` varchar(1000) DEFAULT NULL,
  `total` decimal(25,4) NOT NULL,
  `product_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount_id` varchar(20) DEFAULT NULL,
  `total_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount` decimal(25,4) DEFAULT '0.0000',
  `product_tax` decimal(25,4) DEFAULT '0.0000',
  `order_tax_id` int DEFAULT NULL,
  `order_tax` decimal(25,4) DEFAULT '0.0000',
  `total_tax` decimal(25,4) DEFAULT '0.0000',
  `shipping` decimal(25,4) DEFAULT '0.0000',
  `grand_total` decimal(25,4) NOT NULL,
  `sale_status` varchar(20) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `payment_term` tinyint DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `salesman_id` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total_items` smallint DEFAULT NULL,
  `pos` tinyint(1) NOT NULL DEFAULT '0',
  `paid` decimal(25,4) DEFAULT '0.0000',
  `return_id` int DEFAULT NULL,
  `surcharge` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `attachment` varchar(55) DEFAULT NULL,
  `return_sale_ref` varchar(55) DEFAULT NULL,
  `sale_id` int DEFAULT NULL,
  `return_sale_total` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `rounding` decimal(10,4) DEFAULT NULL,
  `suspend_note` varchar(255) DEFAULT NULL,
  `api` tinyint(1) DEFAULT '0',
  `shop` tinyint(1) DEFAULT '0',
  `address_id` int DEFAULT NULL,
  `reserve_id` int DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL,
  `manual_payment` varchar(55) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL,
  `payment_method` varchar(55) DEFAULT NULL,
  `table_id` int DEFAULT NULL,
  `emp_id` int DEFAULT NULL,
  `order_type` int DEFAULT NULL,
  `online_id` int DEFAULT NULL,
  `warehouse_code` varchar(100) DEFAULT NULL,
  `dept` int NOT NULL DEFAULT '0',
  `table_no` int NOT NULL DEFAULT '0',
  `emp_type` int DEFAULT NULL,
  `waiter_id` int DEFAULT NULL,
  `plate_no` varchar(50) DEFAULT NULL,
  `exit_date` datetime DEFAULT NULL,
  `actual_paid` decimal(24,4) DEFAULT '0.0000',
  `remain` decimal(24,4) DEFAULT '0.0000',
  `credit` decimal(24,4) DEFAULT '0.0000',
  `pos_register_number` int DEFAULT NULL,
  `coupon_code` varchar(20) DEFAULT NULL,
  `updated` tinyint(1) NOT NULL DEFAULT '1',
  `print_count` int NOT NULL DEFAULT '1'
)
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_sales_id` ON `sma_sales` (`id`);
        '''
      );
      db.execute(
          '''
CREATE INDEX `sma_sales_biller_id` ON `sma_sales` (`biller_id`);        
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_sales_date` ON `sma_sales` (`date`);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_sessions` (
  `id` varchar(40) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `timestamp` int unsigned NOT NULL DEFAULT '0',
  `data` blob NOT NULL,
  PRIMARY KEY (`id`)
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_sessions_ci_sessions_timestamp` ON `sma_sessions` (`timestamp`);       
        '''
      );
      db.execute(
          '''
        INSERT INTO `sma_sessions` VALUES ('031umvhdljjiu5fi0ckairodgv9pdu15','::1',1610810726,_binary '__ci_last_regenerate|i:1610810726;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610741411\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:38:\"<p>You are successfully logged in.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}last_activity|i:1610810707;register_id|s:1:\"5\";cash_in_hand|s:9:\"5888.0000\";register_open_time|s:19:\"2021-01-12 16:49:39\";'),('03o50gdlg33oic4rj2vie6da2ar42vbn','::1',1611244673,_binary '__ci_last_regenerate|i:1611244669;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611159736\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:38:\"<p>You are successfully logged in.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('0f0fb3jkvbgtdo06gefbic18mj1bh9co','::1',1622063806,_binary '__ci_last_regenerate|i:1622063806;requested_page|s:21:\"admin/system_settings\";'),('0t5bqrlrjdqkavjbiscq36cv02nki23c','::1',1616509946,_binary '__ci_last_regenerate|i:1616509945;requested_page|s:13:\"admin/welcome\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616425876\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;last_activity|i:1616509945;'),('19seb3rvj1i4tjj1s12d3or9d8lhlg8u','::1',1622657016,_binary '__ci_last_regenerate|i:1622657015;requested_page|s:18:\"admin/pos/settings\";'),('1am37cmhvqhn7a58sh66eahn6fmlem65','::1',1616454494,_binary '__ci_last_regenerate|i:1616454491;'),('1bsmhu6eanrll14ladfailu1vnok0901','::1',1611591885,_binary '__ci_last_regenerate|i:1611591885;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611501695\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:36:\"Ø¥Ø¹Ø¯Ø§Ø¯Ø§Øª ØªØ­Ø¯ÙØ« Ø¨ÙØ¬Ø§Ø­\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:76:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>\";'),('1fdnk7df8b5831dv4c61dhmttdp5pr08','::1',1616509633,_binary '__ci_last_regenerate|i:1616509633;requested_page|s:13:\"admin/welcome\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616425876\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;'),('1r74d4iuhls8l0h7hfaf14b79plvbsqe','::1',1616692964,_binary '__ci_last_regenerate|i:1616692964;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616595921\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";'),('1tfq9fs2aqms5sn91vrmrvropjdb8kvc','::1',1622831176,_binary '__ci_last_regenerate|i:1622831176;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1622724382\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1622825869;'),('23e7rrfl1i6e88gdle1c21ia7uah595d','::1',1612797793,_binary '__ci_last_regenerate|i:1612797792;requested_page|s:18:\"admin/api_settings\";'),('2ghpvcrf9j8maccaji8ctculth29kbn1','::1',1616530147,_binary '__ci_last_regenerate|i:1616530147;requested_page|s:15:\"admin/customers\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616509113\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;last_activity|i:1616528123;register_id|s:2:\"14\";cash_in_hand|s:6:\"0.0000\";register_open_time|s:19:\"2021-02-15 21:22:34\";'),('2vr9kte22knd4uo067997kc4gq7ih1ou','::1',1622649486,_binary '__ci_last_regenerate|i:1622649485;'),('3gapdm461v0vl01ntl7vf6ju54ebc4fm','::1',1616540717,_binary '__ci_last_regenerate|i:1616540717;'),('3pb8h38em7er6m0el39bfcnpmncufmnk','::1',1611329868,_binary '__ci_last_regenerate|i:1611329868;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611265011\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}last_activity|i:1611329414;'),('5fpapdj7fv70r933992lvd0di4mi1dpb','::1',1614272392,_binary '__ci_last_regenerate|i:1614272392;requested_page|s:13:\"admin/welcome\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1612721426\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:38:\"<p>You are successfully logged in.</p>\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:89:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>admin/welcome\";'),('6h2gbecghe99j4ov2l3k96g0tb9c2k4o','::1',1616509945,_binary '__ci_last_regenerate|i:1616509945;requested_page|s:13:\"admin/welcome\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616425876\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;'),('77c20jr8srl95vs3ohjej2b9p985jtoo','::1',1616429869,_binary '__ci_last_regenerate|i:1616429869;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616192442\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1616427197;'),('7jk46c60fsjre939i90rkttd16uit47e','::1',1610742302,_binary '__ci_last_regenerate|i:1610741409;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610636206\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:38:\"<p>You are successfully logged in.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}last_activity|i:1610742302;register_id|s:1:\"5\";cash_in_hand|s:9:\"5888.0000\";register_open_time|s:19:\"2021-01-12 16:49:39\";'),('7v84bgrsvlvl9bq8nn73hvdmi7o7rsjv','::1',1611165383,_binary '__ci_last_regenerate|i:1611165383;requested_page|s:9:\"admin/pos\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611152153\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:42:\"ÙØ±Ø­Ø¨Ø§ Ø¨ÙÙ ÙÙ ÙÙØ§Ø· Ø§ÙØ¨ÙØ¹\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:125:\"Ø³Ø¬Ù ÙÙØ³Øª ÙÙØªÙØ­Ø©Ø Ø§ÙØ±Ø¬Ø§Ø¡ Ø¥Ø¯Ø®Ø§Ù Ø§ÙÙÙØ¯ ÙÙ ÙÙÙØ© Ø¬ÙØ©Ø ÙØ§ÙÙØ± Ø§ÙØ³Ø¬Ù Ø§ÙÙÙØªÙØ­\";last_activity|i:1611159785;register_id|s:2:\"12\";cash_in_hand|s:10:\"50000.0000\";register_open_time|s:19:\"2021-01-20 16:23:05\";'),('8mj96jttrghr8ll86fdrl45f1a53fst4','::1',1622724426,_binary '__ci_last_regenerate|i:1622724358;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1622649492\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;'),('8q65fuhmc8ojjqm8hgedd9krgba8n581','::1',1616427197,_binary '__ci_last_regenerate|i:1616427197;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616192442\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";'),('951dos6du35311ou945g7mqvrbj5bd0i','::1',1616540720,_binary '__ci_last_regenerate|i:1616540717;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616523126\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:38:\"<p>You are successfully logged in.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('99mtk2emecmj5bn30krga8ldnlgmufis','::1',1610829043,_binary '__ci_last_regenerate|i:1610827876;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610807622\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:38:\"<p>You are successfully logged in.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('9f3qfb0rs5lgcivl4tme9fiffmpstb54','::1',1616715167,_binary '__ci_last_regenerate|i:1616715043;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616700389\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;'),('9l1qqie59f2uar3uo0ldmsg65ibdvhs7','::1',1616790891,_binary '__ci_last_regenerate|i:1616790815;requested_page|s:13:\"admin/welcome\";db_name|s:5:\"olive\";error|s:37:\"<p>Login Failed, Please try again</p>\";__ci_vars|a:1:{s:5:\"error\";s:3:\"old\";}'),('9nhggnd6tm9qq11usvjub9s866froo2r','::1',1612539694,_binary '__ci_last_regenerate|i:1612539694;'),('9vgeum8ut9qhigvc5ttpdo8ogjttv7td','::1',1623332474,_binary '__ci_last_regenerate|i:1623332473;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1622825787\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";'),('a1cejodg5bd6smo0otqjim1arhdf97cd','::1',1612195664,_binary '__ci_last_regenerate|i:1612195608;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611591278\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('a4u6bsnmuru0fgf1p6gjdqmmupd2kqmk','::1',1616015074,_binary '__ci_last_regenerate|i:1616015074;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1614269542\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;'),('afsv5smrevkdgffvijmadbrs3ub5oo78','::1',1616192871,_binary '__ci_last_regenerate|i:1616192824;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616016827\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1616192869;error|N;'),('aj5983jsg2b7mt2lng7606c8sd9e0jg1','::1',1610912271,_binary '__ci_last_regenerate|i:1610912271;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610827878\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:28:\"API Key successfully created\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:76:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>\";'),('at3l4mthndra3uvseivmkqfcea87bkm1','::1',1622834733,_binary '__ci_last_regenerate|i:1622834723;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1622724382\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1622834731;register_id|s:1:\"2\";cash_in_hand|s:7:\"10.0000\";register_open_time|s:19:\"2021-06-04 20:25:31\";'),('b1seift1f9l8iqjoj724vaeja38qea8t','::1',1616016853,_binary '__ci_last_regenerate|i:1616016817;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616014681\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;'),('b5d710gtnae2k5uddpje4u91h81q4hcb','::1',1612721283,_binary '__ci_last_regenerate|i:1612721283;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1612539703\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('bg8uiqk31uedscqg8b6vp5k6c0jogstc','::1',1612721426,_binary '__ci_last_regenerate|i:1612721283;db_name|s:3:\"new\";company_login_name|s:3:\"new\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1612720545\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"new\";}'),('bgaaac9djr2il7bvgu3lr0f15gs398io','::1',1621963353,_binary '__ci_last_regenerate|i:1621963353;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616715049\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1621958935;register_id|s:1:\"2\";cash_in_hand|s:8:\"100.0000\";register_open_time|s:19:\"2021-05-25 17:08:51\";error|N;'),('bgbajudej7rchfskkrde8m9ti4bvnl0t','::1',1616597917,_binary '__ci_last_regenerate|i:1616595916;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616540717\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1616597917;register_id|s:2:\"14\";cash_in_hand|s:6:\"0.0000\";register_open_time|s:19:\"2021-02-15 21:22:34\";'),('buv8afaicb64qroci6ja8fo7cmiqlo44','::1',1623332473,_binary '__ci_last_regenerate|i:1623332473;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1622825787\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('c9116c7399qi5s6el5t1apnjs8n7t1i9','::1',1621963353,_binary '__ci_last_regenerate|i:1621963353;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616715049\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1621958935;register_id|s:1:\"2\";cash_in_hand|s:8:\"100.0000\";register_open_time|s:19:\"2021-05-25 17:08:51\";error|N;'),('ceukk8654fsrgc73ak8snm5hkbb2n1qv','::1',1610656256,_binary '__ci_last_regenerate|i:1610656255;'),('cpgih8s9ohqkoacrg4fkkvl0qedmult9','::1',1610913243,_binary '__ci_last_regenerate|i:1610913243;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610912367\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:76:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>\";'),('curagmntlrgvf4s45s2krg712o6d7k00','::1',1611329869,_binary '__ci_last_regenerate|i:1611329868;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611265011\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}last_activity|i:1611329868;'),('d5trhn9p9p1ia4k6g74ioui26unvu95d','::1',1611592818,_binary '__ci_last_regenerate|i:1611592818;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611501695\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:36:\"Ø¥Ø¹Ø¯Ø§Ø¯Ø§Øª ØªØ­Ø¯ÙØ« Ø¨ÙØ¬Ø§Ø­\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:76:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>\";'),('ddfl9b1rdt8h59onibhrlndg6gluhv5l','::1',1611265025,_binary '__ci_last_regenerate|i:1611265007;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611244672\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:38:\"<p>You are successfully logged in.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('dfs72hvg7khir2k2kjc3ierlo16m4243','::1',1611506973,_binary '__ci_last_regenerate|i:1611506973;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611329329\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:36:\"Ø¥Ø¹Ø¯Ø§Ø¯Ø§Øª ØªØ­Ø¯ÙØ« Ø¨ÙØ¬Ø§Ø­\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}last_activity|i:1611504864;register_id|s:2:\"12\";cash_in_hand|s:10:\"50000.0000\";register_open_time|s:19:\"2021-01-20 16:23:05\";'),('e7cda77uun17ps6ja7c6ntkbnqq8luda','::1',1616692994,_binary '__ci_last_regenerate|i:1616692964;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616595921\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";'),('fa8nld8j6lhubido5b8gu4dhldpfj343','::1',1611592818,_binary '__ci_last_regenerate|i:1611592818;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611501695\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:36:\"Ø¥Ø¹Ø¯Ø§Ø¯Ø§Øª ØªØ­Ø¯ÙØ« Ø¨ÙØ¬Ø§Ø­\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:76:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>\";'),('ftindfqsjs6urt1uelfhtk686llc6uo3','::1',1610913321,_binary '__ci_last_regenerate|i:1610913243;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610912367\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:76:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>\";'),('fugpq5phibgc3439lvg3h18av2enc26h','127.0.0.1',1622825784,_binary '__ci_last_regenerate|i:1622825784;'),('h2lgi6i3m6mpgek94bc1n67gjf91qfdv','::1',1611939329,_binary '__ci_last_regenerate|i:1611939329;'),('h6qctbfbcc4ggdbth1l99fu6k42nkt1j','::1',1610636532,_binary '__ci_last_regenerate|i:1610636529;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610571784\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:28:\"Sale Successfully Suspended.\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}last_activity|i:1610636218;register_id|s:1:\"5\";cash_in_hand|s:9:\"5888.0000\";register_open_time|s:19:\"2021-01-12 16:49:39\";error|s:114:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>http://localhost/new/admin/returns/add\";'),('hrcm8jbiirlp2br3cfmsthj2efjcdm4e','::1',1616782315,_binary '__ci_last_regenerate|i:1616782276;db_name|s:3:\"new\";error|s:68:\"<p>You have 3 failed login attempts. Please try after 10 minutes</p>\";__ci_vars|a:1:{s:5:\"error\";s:3:\"new\";}'),('i2fthdbstoqkch5boavse9sbbqdpee5q','::1',1610636529,_binary '__ci_last_regenerate|i:1610636529;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610571784\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:28:\"Sale Successfully Suspended.\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}last_activity|i:1610636218;register_id|s:1:\"5\";cash_in_hand|s:9:\"5888.0000\";register_open_time|s:19:\"2021-01-12 16:49:39\";error|s:114:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>http://localhost/new/admin/returns/add\";'),('icm0r53iah6e7gfdq2qbfmmp2brk4r19','::1',1610813950,_binary '__ci_last_regenerate|i:1610813032;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610741411\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:27:\"POS Sale successfully added\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}last_activity|i:1610813950;register_id|s:1:\"8\";cash_in_hand|s:9:\"5888.0000\";register_open_time|s:19:\"2021-01-16 16:05:42\";error|s:82:\"Register is not open, Please enter the cash in hand amount and click open register\";'),('j8dkbviili305ub3r751gcddopklnq45','::1',1616528123,_binary '__ci_last_regenerate|i:1616528123;requested_page|s:15:\"admin/customers\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616509113\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;'),('jaqce41ecmgrc3eai3jb6dhu3872dqsk','::1',1616701657,_binary '__ci_last_regenerate|i:1616701657;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616692568\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";'),('jd2j38tj1tsv7sk0vmv4qd3jj6k6rrnh','::1',1616192824,_binary '__ci_last_regenerate|i:1616192824;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616016827\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1616192619;'),('joee3739ofk5jh6e96ri81dp4tmfe6as','::1',1611504758,_binary '__ci_last_regenerate|i:1611504758;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611329329\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('js1ermq6lmqhormc2ltloq37k51h5jjs','::1',1611167557,_binary '__ci_last_regenerate|i:1611167556;requested_page|s:9:\"admin/pos\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611152153\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:42:\"ÙØ±Ø­Ø¨Ø§ Ø¨ÙÙ ÙÙ ÙÙØ§Ø· Ø§ÙØ¨ÙØ¹\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:125:\"Ø³Ø¬Ù ÙÙØ³Øª ÙÙØªÙØ­Ø©Ø Ø§ÙØ±Ø¬Ø§Ø¡ Ø¥Ø¯Ø®Ø§Ù Ø§ÙÙÙØ¯ ÙÙ ÙÙÙØ© Ø¬ÙØ©Ø ÙØ§ÙÙØ± Ø§ÙØ³Ø¬Ù Ø§ÙÙÙØªÙØ­\";last_activity|i:1611167556;register_id|s:2:\"12\";cash_in_hand|s:10:\"50000.0000\";register_open_time|s:19:\"2021-01-20 16:23:05\";'),('k6dvqottuc2h7svvntloctv4ulrjl915','::1',1622649617,_binary '__ci_last_regenerate|i:1622649486;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1622052723\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1622649617;'),('kge9fc1u5kimq6gb7vtfj23sblqb4kjv','::1',1611592491,_binary '__ci_last_regenerate|i:1611592491;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611501695\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:36:\"Ø¥Ø¹Ø¯Ø§Ø¯Ø§Øª ØªØ­Ø¯ÙØ« Ø¨ÙØ¬Ø§Ø­\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:76:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>\";'),('l3hg2ufsaahd16sslfu1lnlmt35hv1ua','::1',1610813032,_binary '__ci_last_regenerate|i:1610813032;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610741411\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:28:\"Register successfully closed\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}last_activity|i:1610810728;register_id|s:1:\"5\";cash_in_hand|s:9:\"5888.0000\";register_open_time|s:19:\"2021-01-12 16:49:39\";error|s:82:\"Register is not open, Please enter the cash in hand amount and click open register\";'),('l4ii4uufvdsiqc08facbir39pkqgf5ga','::1',1610912773,_binary '__ci_last_regenerate|i:1610912773;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610912367\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('l6ilgdimkfj2ss8e4bao48bsqnbv141b','::1',1610906427,_binary '__ci_last_regenerate|i:1610906427;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610827878\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:76:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>\";'),('ljjk508rs0isiaahigpfof8kkug4fptf','::1',1616015557,_binary '__ci_last_regenerate|i:1616015557;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1614269542\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;'),('mrkn0p0055k1es6n54e4b2s4mrn980d8','::1',1610904713,_binary '__ci_last_regenerate|i:1610904713;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610827878\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('n5fcqopqdqutsf35uq1panq2ppom8vgb','::1',1611508760,_binary '__ci_last_regenerate|i:1611508760;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611329329\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:36:\"Ø¥Ø¹Ø¯Ø§Ø¯Ø§Øª ØªØ­Ø¯ÙØ« Ø¨ÙØ¬Ø§Ø­\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}last_activity|i:1611506973;register_id|s:2:\"12\";cash_in_hand|s:10:\"50000.0000\";register_open_time|s:19:\"2021-01-20 16:23:05\";'),('n5vcrmn5ue2um72qf917rr3ju268md3p','::1',1614273758,_binary '__ci_last_regenerate|i:1614273758;requested_page|s:13:\"admin/welcome\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1612721426\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;'),('nl1eo6nrva87tib3c2kqj68183ulq8ib','::1',1623327539,_binary '__ci_last_regenerate|i:1623327538;'),('o8leguq4rdc14qbddtvf2ebl0kcqptrg','::1',1622052731,_binary '__ci_last_regenerate|i:1622052721;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1621958908\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";'),('or6q4cdm584iijergjerc98dt9o63p0k','::1',1612721668,_binary '__ci_last_regenerate|i:1612721668;error|s:76:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>\";__ci_vars|a:1:{s:5:\"error\";s:3:\"old\";}requested_page|s:18:\"admin/api_settings\";'),('ov7hsr9rgltbqkbi4g7cu5mscrdg5ai3','::1',1616782277,_binary '__ci_last_regenerate|i:1616782275;'),('p6i4a34nnnbc5vtukgul9c28hi9gvs7p','::1',1612620167,_binary '__ci_last_regenerate|i:1612620167;'),('p86g5hvq9620rngkrf6o80n3udm6emlk','::1',1616530907,_binary '__ci_last_regenerate|i:1616530147;requested_page|s:15:\"admin/customers\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616509113\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;last_activity|i:1616530907;register_id|s:2:\"14\";cash_in_hand|s:6:\"0.0000\";register_open_time|s:19:\"2021-02-15 21:22:34\";'),('pg2vgdj95as2k71or1s9d6la2ebet671','::1',1611589583,_binary '__ci_last_regenerate|i:1611589583;'),('pjt58n8nu8q0oft29s12f50q37q63aed','::1',1611166488,_binary '__ci_last_regenerate|i:1611166488;requested_page|s:9:\"admin/pos\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611152153\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:42:\"ÙØ±Ø­Ø¨Ø§ Ø¨ÙÙ ÙÙ ÙÙØ§Ø· Ø§ÙØ¨ÙØ¹\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:125:\"Ø³Ø¬Ù ÙÙØ³Øª ÙÙØªÙØ­Ø©Ø Ø§ÙØ±Ø¬Ø§Ø¡ Ø¥Ø¯Ø®Ø§Ù Ø§ÙÙÙØ¯ ÙÙ ÙÙÙØ© Ø¬ÙØ©Ø ÙØ§ÙÙØ± Ø§ÙØ³Ø¬Ù Ø§ÙÙÙØªÙØ­\";last_activity|i:1611165391;register_id|s:2:\"12\";cash_in_hand|s:10:\"50000.0000\";register_open_time|s:19:\"2021-01-20 16:23:05\";'),('pqknle4vla7gia7jib44lu10hhn1iv13','::1',1611166872,_binary '__ci_last_regenerate|i:1611166872;requested_page|s:9:\"admin/pos\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611152153\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:42:\"ÙØ±Ø­Ø¨Ø§ Ø¨ÙÙ ÙÙ ÙÙØ§Ø· Ø§ÙØ¨ÙØ¹\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:125:\"Ø³Ø¬Ù ÙÙØ³Øª ÙÙØªÙØ­Ø©Ø Ø§ÙØ±Ø¬Ø§Ø¡ Ø¥Ø¯Ø®Ø§Ù Ø§ÙÙÙØ¯ ÙÙ ÙÙÙØ© Ø¬ÙØ©Ø ÙØ§ÙÙØ± Ø§ÙØ³Ø¬Ù Ø§ÙÙÙØªÙØ­\";last_activity|i:1611166488;register_id|s:2:\"12\";cash_in_hand|s:10:\"50000.0000\";register_open_time|s:19:\"2021-01-20 16:23:05\";'),('q535b16tuksql70jn3ddktqnoi0ncg72','::1',1622828896,_binary '__ci_last_regenerate|i:1622828896;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1622724382\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1622825869;'),('qm3aqr9grguaq46dcvmldkd374tsrdjr','::1',1616529288,_binary '__ci_last_regenerate|i:1616529288;requested_page|s:15:\"admin/customers\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616509113\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;last_activity|i:1616528123;register_id|s:2:\"14\";cash_in_hand|s:6:\"0.0000\";register_open_time|s:19:\"2021-02-15 21:22:34\";'),('r098rame8sk6771f68aoacnibmbc1vgk','::1',1611152159,_binary '__ci_last_regenerate|i:1611152147;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610912416\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:38:\"<p>You are successfully logged in.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}'),('rb6oc7bh5ircatqo556ju593lsjcckpf','::1',1612195750,_binary '__ci_last_regenerate|i:1612195704;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1612195663\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:47:\"<p>ØªÙ ØªØ³Ø¬ÙÙ Ø§ÙØ¯Ø®ÙÙ Ø¨ÙØ¬Ø§Ø­.</p>\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}last_activity|i:1612195728;register_id|s:2:\"12\";cash_in_hand|s:10:\"50000.0000\";register_open_time|s:19:\"2021-01-20 16:23:05\";'),('rff5il5a6s9ev2tvdhtqr6k6cso17kca','::1',1610906728,_binary '__ci_last_regenerate|i:1610906728;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1610827878\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:28:\"API Key successfully created\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:76:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>\";'),('s5o1p4rs8hnt7eo3v1jf895lpo5122nd','::1',1622834723,_binary '__ci_last_regenerate|i:1622834723;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1622724382\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|s:1:\"4\";company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1622831176;'),('s7a2pc0vkhg8cvgil6sjaajddl7l4gg4','::1',1612721668,_binary '__ci_last_regenerate|i:1612721668;error|s:94:\"<h4>404 Not Found!</h4><p>The page you are looking for can not be found.</p>admin/api_settings\";__ci_vars|a:1:{s:5:\"error\";s:3:\"old\";}requested_page|s:18:\"admin/api_settings\";'),('sb023fcl1fsm422vo118h86ouhj2p6nj','::1',1611508762,_binary '__ci_last_regenerate|i:1611508760;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611329329\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:36:\"Ø¥Ø¹Ø¯Ø§Ø¯Ø§Øª ØªØ­Ø¯ÙØ« Ø¨ÙØ¬Ø§Ø­\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}last_activity|i:1611508760;register_id|s:2:\"12\";cash_in_hand|s:10:\"50000.0000\";register_open_time|s:19:\"2021-01-20 16:23:05\";'),('sn8psns3vbj414lrt7qs4tgqeb83h1qu','::1',1616015579,_binary '__ci_last_regenerate|i:1616015557;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1614269542\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;'),('snvrn466679oun2npi3tjkgsbqp8rduc','::1',1611167556,_binary '__ci_last_regenerate|i:1611167556;requested_page|s:9:\"admin/pos\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1611152153\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";message|s:42:\"ÙØ±Ø­Ø¨Ø§ Ø¨ÙÙ ÙÙ ÙÙØ§Ø· Ø§ÙØ¨ÙØ¹\";__ci_vars|a:2:{s:7:\"message\";s:3:\"old\";s:5:\"error\";s:3:\"old\";}error|s:125:\"Ø³Ø¬Ù ÙÙØ³Øª ÙÙØªÙØ­Ø©Ø Ø§ÙØ±Ø¬Ø§Ø¡ Ø¥Ø¯Ø®Ø§Ù Ø§ÙÙÙØ¯ ÙÙ ÙÙÙØ© Ø¬ÙØ©Ø ÙØ§ÙÙØ± Ø§ÙØ³Ø¬Ù Ø§ÙÙÙØªÙØ­\";last_activity|i:1611166872;register_id|s:2:\"12\";cash_in_hand|s:10:\"50000.0000\";register_open_time|s:19:\"2021-01-20 16:23:05\";'),('souobvsj6h7vcgga8bdkc7n9poe618sf','::1',1614273790,_binary '__ci_last_regenerate|i:1614273758;requested_page|s:13:\"admin/welcome\";db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1612721426\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";error|N;last_activity|i:1614273790;register_id|s:2:\"14\";cash_in_hand|s:6:\"0.0000\";register_open_time|s:19:\"2021-02-15 21:22:34\";'),('stfsmhs2d9llp3j7q2qapqrst6v2va4o','::1',1616701737,_binary '__ci_last_regenerate|i:1616701657;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616692568\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";'),('t6jbvdk0lgs47eg0nus6mc87dkt9idt2','::1',1622724358,_binary '__ci_last_regenerate|i:1622724358;'),('tl9uk5trlbtbg1304tjul2tjuujjr1ko','127.0.0.1',1622818651,_binary '__ci_last_regenerate|i:1622818650;'),('ukmu5i5ojj37r7i0682cp68neus26f71','::1',1611505204,_binary '__ci_last_regenerate|i:1611505204;'),('uqukqtjv5f9lo53mjd239sonjrg4l7te','::1',1612539886,_binary '__ci_last_regenerate|i:1612539886;'),('vo1e9ckoka71rc6eb5iqdt6j3l29c6j9','::1',1616429883,_binary '__ci_last_regenerate|i:1616429869;db_name|s:5:\"olive\";company_login_name|s:5:\"olive\";identity|s:5:\"owner\";username|s:5:\"owner\";email|s:18:\"owner@tecdiary.com\";user_id|s:1:\"1\";old_last_login|s:10:\"1616192442\";last_ip|s:3:\"::1\";avatar|N;gender|s:4:\"male\";group_id|s:1:\"1\";warehouse_id|N;view_right|s:1:\"1\";edit_right|s:1:\"1\";allow_discount|s:1:\"0\";biller_id|N;company_id|N;show_cost|s:1:\"0\";show_price|s:1:\"0\";last_activity|i:1616427197;message|s:29:\"Settings successfully updated\";__ci_vars|a:1:{s:7:\"message\";s:3:\"old\";}');
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_settings` (
  `setting_id` int NOT NULL,
  `logo` longblob,
  `logo2` longblob,
  `site_name` varchar(55) NOT NULL,
  `site_ename` varchar(255) DEFAULT NULL,
  `language` varchar(20) NOT NULL,
  `default_warehouse` int NOT NULL,
  `accounting_method` tinyint NOT NULL DEFAULT '0',
  `default_currency` varchar(3) NOT NULL,
  `default_tax_rate` int NOT NULL,
  `rows_per_page` int NOT NULL,
  `version` varchar(10) NOT NULL DEFAULT '1.0',
  `default_tax_rate2` int NOT NULL DEFAULT '0',
  `dateformat` int NOT NULL,
  `sales_prefix` varchar(20) DEFAULT NULL,
  `quote_prefix` varchar(20) DEFAULT NULL,
  `purchase_prefix` varchar(20) DEFAULT NULL,
  `transfer_prefix` varchar(20) DEFAULT NULL,
  `delivery_prefix` varchar(20) DEFAULT NULL,
  `payment_prefix` varchar(20) DEFAULT NULL,
  `return_prefix` varchar(20) DEFAULT NULL,
  `returnp_prefix` varchar(20) DEFAULT NULL,
  `expense_prefix` varchar(20) DEFAULT NULL,
  `item_addition` tinyint(1) NOT NULL DEFAULT '0',
  `theme` varchar(20) NOT NULL,
  `product_serial` tinyint NOT NULL,
  `default_discount` int NOT NULL,
  `product_discount` tinyint(1) NOT NULL DEFAULT '0',
  `discount_method` tinyint NOT NULL,
  `tax1` tinyint NOT NULL,
  `tax2` tinyint NOT NULL,
  `isStation` tinyint(1) DEFAULT '0',
  `overselling` tinyint(1) NOT NULL DEFAULT '0',
  `restrict_user` tinyint NOT NULL DEFAULT '0',
  `restrict_calendar` tinyint NOT NULL DEFAULT '0',
  `timezone` varchar(100) DEFAULT NULL,
  `iwidth` int NOT NULL DEFAULT '0',
  `iheight` int NOT NULL,
  `twidth` int NOT NULL,
  `theight` int NOT NULL,
  `watermark` tinyint(1) DEFAULT NULL,
  `reg_ver` tinyint(1) DEFAULT NULL,
  `allow_reg` tinyint(1) DEFAULT NULL,
  `reg_notification` tinyint(1) DEFAULT NULL,
  `auto_reg` tinyint(1) DEFAULT NULL,
  `protocol` varchar(20) NOT NULL DEFAULT 'mail',
  `mailpath` varchar(55) DEFAULT '/usr/sbin/sendmail',
  `smtp_host` varchar(100) DEFAULT NULL,
  `smtp_user` varchar(100) DEFAULT NULL,
  `smtp_pass` varchar(255) DEFAULT NULL,
  `smtp_port` varchar(10) DEFAULT '25',
  `smtp_crypto` varchar(10) DEFAULT NULL,
  `corn` datetime DEFAULT NULL,
  `customer_group` int NOT NULL,
  `default_email` varchar(100) NOT NULL,
  `mmode` tinyint(1) NOT NULL,
  `bc_fix` tinyint NOT NULL DEFAULT '0',
  `auto_detect_barcode` tinyint(1) NOT NULL DEFAULT '0',
  `captcha` tinyint(1) NOT NULL DEFAULT '1',
  `reference_format` tinyint(1) NOT NULL DEFAULT '1',
  `racks` tinyint(1) DEFAULT '0',
  `attributes` tinyint(1) NOT NULL DEFAULT '0',
  `product_expiry` tinyint(1) NOT NULL DEFAULT '0',
  `decimals` tinyint NOT NULL DEFAULT '2',
  `qty_decimals` tinyint NOT NULL DEFAULT '2',
  `decimals_sep` varchar(2) NOT NULL DEFAULT '.',
  `thousands_sep` varchar(2) NOT NULL DEFAULT ',',
  `invoice_view` tinyint(1) DEFAULT '0',
  `default_biller` int DEFAULT NULL,
  `envato_username` varchar(50) DEFAULT NULL,
  `purchase_code` varchar(100) DEFAULT NULL,
  `rtl` tinyint(1) DEFAULT '0',
  `each_spent` decimal(15,4) DEFAULT NULL,
  `ca_point` tinyint DEFAULT NULL,
  `each_sale` decimal(15,4) DEFAULT NULL,
  `sa_point` tinyint DEFAULT NULL,
  `update` tinyint(1) DEFAULT '0',
  `sac` tinyint(1) DEFAULT '0',
  `display_all_products` tinyint(1) DEFAULT '0',
  `display_symbol` tinyint(1) DEFAULT NULL,
  `symbol` varchar(50) DEFAULT NULL,
  `remove_expired` tinyint(1) DEFAULT '0',
  `barcode_separator` varchar(2) NOT NULL DEFAULT '-',
  `set_focus` tinyint(1) NOT NULL DEFAULT '0',
  `price_group` int DEFAULT NULL,
  `barcode_img` tinyint(1) NOT NULL DEFAULT '1',
  `ppayment_prefix` varchar(20) DEFAULT 'POP',
  `disable_editing` smallint DEFAULT '90',
  `qa_prefix` varchar(55) DEFAULT NULL,
  `update_cost` tinyint(1) DEFAULT NULL,
  `apis` tinyint(1) NOT NULL DEFAULT '0',
  `state` varchar(100) DEFAULT NULL,
  `pdf_lib` varchar(20) DEFAULT 'dompdf',
  `use_code_for_slug` tinyint(1) DEFAULT NULL,
  `backup_path` varchar(150) DEFAULT NULL,
  `BackupOnClose` tinyint(1) NOT NULL DEFAULT '0',
  `ClientScreenHieght` int NOT NULL DEFAULT '0',
  `ClientScreenWidth` int NOT NULL DEFAULT '0',
  `ClientScreenLogo` varchar(200) DEFAULT NULL,
  `ViewType` int NOT NULL DEFAULT '1',
  `Issync` tinyint(1) NOT NULL DEFAULT '1',
  `syncEveryMinues` int NOT NULL DEFAULT '3',
  `company` varchar(100) DEFAULT NULL,
  `pos_no` int DEFAULT '3',
  `IsServices` tinyint(1) NOT NULL DEFAULT '0',
  `IsResturant` tinyint(1) NOT NULL DEFAULT '0',
  `accounting` tinyint(1) NOT NULL DEFAULT '0',
  `IsLundry` tinyint(1) NOT NULL DEFAULT '0',
  `DefaultPayType` int NOT NULL DEFAULT '1',
  `tobacco_tax` TINYINT(3) NOT NULL DEFAULT '100',
  PRIMARY KEY (`setting_id`)
)
        '''
      );
      db.execute(
          '''
      CREATE TABLE `sma_shop_settings` (
  `shop_id` int NOT NULL,
  `shop_name` varchar(55) NOT NULL,
  `description` varchar(160) NOT NULL,
  `warehouse` int NOT NULL,
  `biller` int NOT NULL,
  `about_link` varchar(55) NOT NULL,
  `terms_link` varchar(55) NOT NULL,
  `privacy_link` varchar(55) NOT NULL,
  `contact_link` varchar(55) NOT NULL,
  `payment_text` varchar(100) NOT NULL,
  `follow_text` varchar(100) NOT NULL,
  `facebook` varchar(55) NOT NULL,
  `twitter` varchar(55) DEFAULT NULL,
  `google_plus` varchar(55) DEFAULT NULL,
  `instagram` varchar(55) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(55) DEFAULT NULL,
  `cookie_message` varchar(180) DEFAULT NULL,
  `cookie_link` varchar(55) DEFAULT NULL,
  `slider` text,
  `shipping` int DEFAULT NULL,
  `purchase_code` varchar(100) DEFAULT 'purchase_code',
  `envato_username` varchar(50) DEFAULT 'envato_username',
  `version` varchar(10) DEFAULT '3.4.35',
  `logo` varchar(55) DEFAULT NULL,
  `bank_details` varchar(255) DEFAULT NULL,
  `products_page` tinyint(1) DEFAULT NULL,
  `hide0` tinyint(1) DEFAULT '0',
  `products_description` varchar(255) DEFAULT NULL,
  `private` tinyint(1) DEFAULT '0',
  `hide_price` tinyint(1) DEFAULT '0',
  `stripe` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`shop_id`)
)  
        '''
      );
      db.execute(
          '''
   INSERT INTO `sma_shop_settings` VALUES (1,'SMA Shop','Stock Manager Advance - SMA Shop - Demo Ecommerce Shop that would help you to sell your products from your site.',1,3,'about','terms-conditions','privacy-policy','contact','We accept PayPal or you can pay with your credit/debit cards.','Please click the link below to follow us on social media.','http://facebook.com/tecdiary','http://twitter.com/tecdiary','','','010 1234 567','info@tecdiary.com','We use cookies to improve your experience on our website. By browsing this website, you agree to our use of cookies.','','[{\"image\":\"s1.jpg\",\"link\":\"http:\\/\\/ci.dev\\/sma\\/shop\\/products\",\"caption\":\"\"},{\"image\":\"s2.jpg\",\"link\":\"\",\"caption\":\"\"},{\"image\":\"s3.jpg\",\"link\":\"\",\"caption\":\"\"},{\"link\":\"\",\"caption\":\"\"},{\"link\":\"\",\"caption\":\"\"}]',0,'','envato_username','3.4.35','sma-shop.png',NULL,NULL,0,NULL,0,0,0);     
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_skrill` (
  `id` int NOT NULL,
  `active` tinyint NOT NULL,
  `account_email` varchar(255) NOT NULL DEFAULT 'testaccount2@moneybookers.com',
  `secret_word` varchar(20) NOT NULL DEFAULT 'mbtest',
  `skrill_currency` varchar(3) NOT NULL DEFAULT 'USD',
  `fixed_charges` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `extra_charges_my` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `extra_charges_other` decimal(25,4) NOT NULL DEFAULT '0.0000',
  PRIMARY KEY (`id`)
)
        '''
      );
      db.execute(
          '''
 INSERT INTO `sma_skrill` VALUES (1,1,'testaccount2@moneybookers.com','mbtest','USD',0.0000,0.0000,0.0000);       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_sms_settings` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `auto_send` tinyint(1) DEFAULT NULL,
  `config` text
)
        '''
      );
      db.execute(
          '''
 INSERT INTO `sma_sms_settings` VALUES (1,NULL,'{\"gateway\":\"Log\",\"Log\":{}');       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_stock_count_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `stock_count_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_code` varchar(50) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `product_variant` varchar(55) DEFAULT NULL,
  `product_variant_id` int DEFAULT NULL,
  `expected` decimal(15,4) NOT NULL,
  `counted` decimal(15,4) NOT NULL,
  `cost` decimal(25,4) NOT NULL
  )
        '''
      );
      db.execute(
          '''
   CREATE INDEX `sma_stock_count_items_stock_count_id` ON `sma_stock_count_items` (`stock_count_id`);     
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_stock_count_items_product_id` ON `sma_stock_count_items` (`product_id`);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_stock_counts` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` TIMESTAMP DATETIME DEFAULT(STRFTIME('%Y-%m-%d %H:%M:%f', 'NOW')),
  `reference_no` varchar(55) NOT NULL,
  `warehouse_id` int NOT NULL,
  `type` varchar(10) NOT NULL,
  `initial_file` varchar(50) NOT NULL,
  `final_file` varchar(50) DEFAULT NULL,
  `brands` varchar(50) DEFAULT NULL,
  `brand_names` varchar(100) DEFAULT NULL,
  `categories` varchar(50) DEFAULT NULL,
  `category_names` varchar(100) DEFAULT NULL,
  `note` text,
  `products` int DEFAULT NULL,
  `rows` int DEFAULT NULL,
  `differences` int DEFAULT NULL,
  `matches` int DEFAULT NULL,
  `missing` int DEFAULT NULL,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `finalized` tinyint(1) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_stock_counts_warehouse_id` ON `sma_stock_counts` (`warehouse_id`);       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_suspended_bills` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `customer_id` int NOT NULL,
  `customer` varchar(55) DEFAULT NULL,
  `count` int NOT NULL,
  `order_discount_id` varchar(20) DEFAULT NULL,
  `order_tax_id` int DEFAULT NULL,
  `total` decimal(25,4) NOT NULL,
  `biller_id` int DEFAULT NULL,
  `warehouse_id` int DEFAULT NULL,
  `created_by` int NOT NULL,
  `suspend_note` varchar(255) DEFAULT NULL,
  `shipping` decimal(15,4) DEFAULT '0.0000',
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL,
  `discount` decimal(12,4) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_suspended_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `suspend_id` int unsigned NOT NULL,
  `product_id` int unsigned NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `net_unit_price` decimal(25,4) NOT NULL,
  `unit_price` decimal(25,4) NOT NULL,
  `quantity` decimal(15,4) DEFAULT '0.0000',
  `warehouse_id` int DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `discount` varchar(55) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `option_id` int DEFAULT NULL,
  `product_type` varchar(20) DEFAULT NULL,
  `real_unit_price` decimal(25,4) DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL,
  `tempPRoductCode` varchar(50) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
 CREATE TABLE `sma_tax_rates` (
  `id` int NOT NULL,
  `category_id` int NOT NULL DEFAULT '0',
  `name` varchar(55) NOT NULL,
  `code` varchar(10) DEFAULT NULL,
  `rate` decimal(12,4) NOT NULL,
  `type` varchar(50) NOT NULL,
  `tax_default` tinyint(1) NOT NULL DEFAULT '0',
  `tax_active` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
)       
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_tax_rates_id` ON `sma_tax_rates` (`id`);       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_transfer_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `transfer_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `option_id` int DEFAULT NULL,
  `expiry` date DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `net_unit_cost` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) DEFAULT NULL,
  `quantity_balance` decimal(15,4) NOT NULL,
  `unit_cost` decimal(25,4) DEFAULT NULL,
  `real_unit_cost` decimal(25,4) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `warehouse_id` int DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_transfer_items_transfer_id` ON `sma_transfer_items` (`transfer_id`);
        '''
      );
      db.execute(
          '''
CREATE INDEX `sma_transfer_items_product_id` ON `sma_transfer_items` (`product_id`);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_transfers` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `transfer_no` varchar(55) NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `from_warehouse_id` int NOT NULL,
  `from_warehouse_code` varchar(55) NOT NULL,
  `from_warehouse_name` varchar(55) NOT NULL,
  `to_warehouse_id` int NOT NULL,
  `to_warehouse_code` varchar(55) NOT NULL,
  `to_warehouse_name` varchar(55) NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `total` decimal(25,4) DEFAULT NULL,
  `total_tax` decimal(25,4) DEFAULT NULL,
  `grand_total` decimal(25,4) DEFAULT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `status` varchar(55) NOT NULL DEFAULT 'pending',
  `shipping` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `attachment` varchar(55) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_transfers_id` ON `sma_transfers` (`id`);       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_units` (
  `id` int NOT NULL,
  `code` varchar(20) NOT NULL,
  `name` varchar(55) NOT NULL,
  `base_unit` int DEFAULT NULL,
  `operator` varchar(1) DEFAULT NULL,
  `unit_value` varchar(55) DEFAULT NULL,
  `operation_value` varchar(55) DEFAULT NULL,
  PRIMARY KEY (`id`)
)
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_units_base_unit` ON `sma_units` (`base_unit`);
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_user_logins` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `user_id` int NOT NULL,
  `company_id` int DEFAULT NULL,
  `ip_address` varchar(16) NOT NULL,
  `login` varchar(100) NOT NULL,
  `time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `host_name` varchar(100) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0'
)
        '''
      );
      db.execute(
          '''
 INSERT INTO `sma_user_logins` VALUES (1,9999,1,'192.168.56.1','Pos','2022-06-06 15:53:41','dbserver',1);       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_users` (
  `id` int NOT NULL,
  `last_ip_address` varchar(50) DEFAULT NULL,
  `ip_address` varchar(45) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `salt` varchar(40) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `activation_code` varchar(40) DEFAULT NULL,
  `forgotten_password_code` varchar(40) DEFAULT NULL,
  `forgotten_password_time` int unsigned DEFAULT NULL,
  `remember_code` varchar(40) DEFAULT NULL,
  `created_on` int unsigned NOT NULL,
  `last_login` int unsigned DEFAULT NULL,
  `active` tinyint unsigned DEFAULT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `company` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `avatar` varchar(55) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `group_id` int unsigned NOT NULL,
  `max_discount` int NOT NULL DEFAULT '0',
  `warehouse_id` int unsigned DEFAULT NULL,
  `biller_id` int unsigned DEFAULT NULL,
  `company_id` int DEFAULT NULL,
  `show_cost` tinyint(1) DEFAULT '0',
  `show_price` tinyint(1) DEFAULT '0',
  `award_points` int DEFAULT '0',
  `view_right` tinyint(1) NOT NULL DEFAULT '0',
  `edit_right` tinyint(1) NOT NULL DEFAULT '0',
  `edit_price` tinyint(1) NOT NULL DEFAULT '0',
  `allow_discount` tinyint(1) DEFAULT '0',
  `salesman_id` int DEFAULT NULL,
  `waiter_id` int DEFAULT NULL,
  `language` varchar(100) NOT NULL DEFAULT 'arabic',
  `return_right` tinyint(1) NOT NULL DEFAULT '1',
  `isPrintInvoices` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_users_group_id` ON `sma_users` (`group_id`);        '''
      );
      db.execute(
          '''
        
CREATE INDEX `sma_users_group_id_2` ON `sma_users` (`group_id`);       
        '''
      );

      db.execute(
          '''
        CREATE TABLE `sma_variants` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` varchar(55) NOT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_warehouses` (
  `id` int NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `map` varchar(255) DEFAULT NULL,
  `phone` varchar(55) DEFAULT NULL,
  `email` varchar(55) DEFAULT NULL,
  `price_group_id` int DEFAULT NULL,
  `pos` tinyint(1) NOT NULL,
  `cr_no` varchar(55) DEFAULT NULL,
  `vat_reg_no` varchar(55) DEFAULT NULL,
  `isTobacco` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_warehouses_id` ON `sma_warehouses` (`id`);       
        '''
      );

      db.execute(
          '''
       CREATE TABLE `sma_warehouses_products` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `product_id` int NOT NULL,
  `warehouse_id` int NOT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `rack` varchar(55) DEFAULT NULL,
  `avg_cost` decimal(25,4) NOT NULL,
  `code` varchar(100) DEFAULT NULL,
  `warehouse_code` varchar(100) DEFAULT NULL
) 
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_warehouses_products_product_id` ON `sma_warehouses_products` (`product_id`);
        '''
      );
      db.execute(
          '''
CREATE INDEX `sma_warehouses_products_warehouse_id` ON `sma_warehouses_products` (`warehouse_id`);       
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_warehouses_products_variants` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `option_id` int NOT NULL,
  `product_id` int NOT NULL,
  `warehouse_id` int NOT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `rack` varchar(55) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
 CREATE INDEX `sma_warehouses_products_variants_option_id` ON `sma_warehouses_products_variants` (`option_id`);       
        '''
      );
      db.execute(
          '''
        CREATE INDEX `sma_warehouses_products_variants_product_id` ON `sma_warehouses_products_variants` (`product_id`);
        '''
      );
      db.execute(
          '''
CREATE INDEX `sma_warehouses_products_variants_warehouse_id` ON `sma_warehouses_products_variants` (`warehouse_id`);        
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_wishlist` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sync_log_info` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `syncDate` datetime DEFAULT NULL,
  `userID` int DEFAULT NULL,
  `sellsUploadedCount` int DEFAULT NULL,
  `returnUploadedCount` int DEFAULT NULL,
  `ProductsUploadedCount` int DEFAULT NULL,
  `CustomerUploadedCount` int DEFAULT NULL,
  `SettingUploadedCount` int DEFAULT NULL,
  `BalncesInCount` int DEFAULT NULL,
  `ProductsInCount` int DEFAULT NULL,
  `SettingsInCount` int DEFAULT NULL,
  `Machine` varchar(200) DEFAULT NULL,
  `IpAddress` varchar(100) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
        CREATE TABLE `user` (
  `id` int NOT NULL,
  `userName` varchar(30) NOT NULL,
  `Password` varchar(20) NOT NULL,
  `FirstName` varchar(20) NOT NULL,
  `LastName` varchar(20) NOT NULL,
  `IsManager` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
)
        '''
      );
      db.execute(
          '''
 CREATE TABLE `pos_printing_stream_products` (
  `streamID` int NOT NULL,
  `productId` int NOT NULL,
  PRIMARY KEY (`streamID`,`productId`)
)
        '''
      );
      db.execute(
          '''
 CREATE TABLE `pos_printing_stream_categories` (
  `streamID` int NOT NULL,
  `categoryID` int NOT NULL,
  PRIMARY KEY (`streamID`,`categoryID`)
)
        '''
      );
      db.execute(
          '''
CREATE TABLE `pos_printing_stream` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `printerID` int DEFAULT NULL,
  `invoice` tinyint(1) NOT NULL DEFAULT '0',
  `allcategories` tinyint(1) NOT NULL DEFAULT '1',
  `productcount` int NOT NULL DEFAULT '0'
  )
        '''
      );
      db.execute(
          '''
CREATE TABLE `pos_printing_bluetooth_device` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `type` int DEFAULT NULL
  )
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_promo_details` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
`promo_id` INTEGER NOT NULL,
`offer_product` TEXT  NOT NULL,
`offer_product_code` TEXT  NOT NULL,
`promo_type_id` INTEGER NOT NULL
);
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_data_app_use` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
`api_key` TEXT,
`warehouse_code` TEXT,
`biller_id` TEXT,
`user_id` TEXT,
`user_name` TEXT,
`warehouse_id` TEXT,
`max_discount` TEXT,
`first_name` TEXT,
`waiter_id` TEXT,
`salesman_id` TEXT,
`is_print_invoices` int NOT NULL DEFAULT '0',
`edit_price` int NOT NULL DEFAULT '0',
`allow_discount` int NOT NULL DEFAULT '0',
`vatRegNo` TEXT,
`crNo` TEXT,
`phone` TEXT,
`warehouses_name` TEXT,
`warehouse_address` TEXT,
`logo_image_url` TEXT,
`default_price_group_id` TEXT,
`item_addition` int NOT NULL DEFAULT '0',
`site_name` TEXT,
`default_currency` TEXT,
`logo2` TEXT,
`logo` TEXT,
`isStation` int NOT NULL DEFAULT '0',
`IsLundry` int NOT NULL DEFAULT '0',
`return_prefix` TEXT,
`payment_prefix` TEXT,
`sales_prefix` TEXT,
`default_biller` TEXT,
`isTobacco` int NOT NULL DEFAULT '0',
`IsResturant` int NOT NULL DEFAULT '0',
`plus_minus_from_cart` int NOT NULL DEFAULT '1',
`delete_from_cart` int NOT NULL DEFAULT '1',
`default_customer_phone` TEXT,
`default_customer_name` TEXT,
`symbol_logo_url` text DEFAULT null,
`overselling` tinyint(1) NOT NULL DEFAULT '1',
`tobacco_tax` TINYINT(3) NOT NULL DEFAULT '100',
`default_customer_id` TEXT
);
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_connect_cashier` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
`ip_address` TEXT,
`port` int NOT NULL DEFAULT '9100',
`user_id` TEXT,
`user_name` TEXT,
`database_name` TEXT DEFAULT 'olivetest',
`password` TEXT DEFAULT '123',
`allow_connect` int NOT NULL DEFAULT '0',
`type` int NOT NULL DEFAULT '1',
`allow_notifications` int NOT NULL DEFAULT '0'
);
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_catch_receipt` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `bond_no` int DEFAULT NULL,
  `reference_no` varchar(50) NOT NULL,
  `amount` decimal(25,4) NOT NULL,
  `customer_id` int DEFAULT NULL,
  `customer` varchar(255) DEFAULT NULL,
  `type` varchar(20) NOT NULL,
  `invoices` text DEFAULT NULL,
  `pay_type_id` int DEFAULT NULL,
  `paid_by` varchar(20) NOT NULL,
  `cheque_no` varchar(20) DEFAULT NULL,
  `cc_no` varchar(20) DEFAULT NULL,
  `cc_holder` varchar(25) DEFAULT NULL,
  `cc_month` varchar(2) DEFAULT NULL,
  `cc_year` varchar(4) DEFAULT NULL,
  `cc_type` varchar(20) DEFAULT NULL,
  `gl_payment_method_id` int NOT NULL DEFAULT '0',
  `currency` varchar(3) DEFAULT NULL,
  `created_by` int NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `pos_paid` decimal(25,4) DEFAULT '0.0000',
  `pos_balance` decimal(25,4) DEFAULT '0.0000',
  `approval_code` varchar(50) DEFAULT NULL,
  `api` tinyint(1) NOT NULL DEFAULT '1',
  `payment_account_name` varchar(150) DEFAULT NULL
)
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_coupons` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
`coupon_gen_no` tinyint(1) NOT NULL DEFAULT '1',
`discount_type` TEXT  NOT NULL DEFAULT 'percent',
`coupon_amount` decimal(12,4) NOT NULL,
`description` TEXT  NOT NULL,
`customer_id` INTEGER NOT NULL,
`customer` TEXT  NOT NULL,
`usage_limit` INTEGER NOT NULL DEFAULT '0',
`minimum_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
`maximum_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
`coupon_start_date` date DEFAULT NULL,
`coupon_expiry_date` date DEFAULT NULL,
`status` tinyint(1) NOT NULL DEFAULT '1',
`usage_count` INTEGER NOT NULL DEFAULT '0',
`created_by` INTEGER NOT NULL,
`created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
`updated_by` INTEGER DEFAULT NULL,
`updated_at` timestamp NULL DEFAULT NULL
);
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_coupons_code` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
`coupon_code` varchar(50) NOT NULL,
`coupon_id` INTEGER NOT NULL
);
        '''
      );

      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_coupons_categories` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
`category_id` INTEGER NOT NULL,
`coupon_id` INTEGER NOT NULL
);
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_coupons_products` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
`product_code` varchar(50) NOT NULL,
`coupon_id` INTEGER NOT NULL
);
        '''
      );
      db.execute(
          '''          
        CREATE TABLE IF NOT EXISTS `pos_printing_pdf` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `url` varchar(55) NOT NULL,
  `name` varchar(55) NOT NULL,
  `model` varchar(55) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `comment` varbinary(45) DEFAULT NULL,
  `isAvailable` tinyint(1) DEFAULT '0',
  `isDefault` tinyint(1) DEFAULT '0'
)
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_modifiers` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` TEXT NOT NULL,
  `image` varchar(55) DEFAULT NULL,
  `price` decimal(25,4) NOT NULL
       
     );
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_category_modifiers` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    `category_id` INTEGER NOT NULL,
    `modifier_id` INTEGER NOT NULL       
     );
     
     CREATE INDEX IF NOT EXISTS idx_category_id ON sma_category_modifiers(category_id);
     CREATE INDEX IF NOT EXISTS idx_modifier_id ON sma_category_modifiers(modifier_id);
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_sale_item_modifiers` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `sale_item_id` int DEFAULT NULL,
  `modifier_id` int DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `price` decimal(25,4) NOT NULL
     );
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_combos_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `item_code` varchar(55) NOT NULL,
  `item_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `quantity_balance` decimal(15,4) NOT NULL,
  `unit_price` decimal(25,4) NOT NULL,
  `type` varchar(55) NOT NULL DEFAULT 'standard',
  `warehouse_id` int NOT NULL, 
  `api` tinyint(1) DEFAULT '0'
)
        '''
      );

    }, version: 4,onUpgrade: _onUpgrade);
    return db;
  }

  void _onUpgrade(Database db, int oldVersion, int newVersion){
    if(  oldVersion <newVersion){
      db.execute("ALTER TABLE sma_data_app_use ADD COLUMN overselling tinyint(1) NOT NULL DEFAULT '1';");
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_modifiers` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` TEXT NOT NULL,
  `image` varchar(55) DEFAULT NULL,
  `price` decimal(25,4) NOT NULL
       
     );
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_category_modifiers` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    `category_id` INTEGER NOT NULL,
    `modifier_id` INTEGER NOT NULL       
     );
     
     CREATE INDEX IF NOT EXISTS idx_category_id ON sma_category_modifiers(category_id);
     CREATE INDEX IF NOT EXISTS idx_modifier_id ON sma_category_modifiers(modifier_id);
        '''
      );
      db.execute(
          '''
CREATE TABLE IF NOT EXISTS `sma_sale_item_modifiers` (
`id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `sale_item_id` int DEFAULT NULL,
  `modifier_id` int DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `price` decimal(25,4) NOT NULL
     );
        '''
      );
      db.execute(
          '''
        CREATE TABLE `sma_combos_items` (
  `id` INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  `item_code` varchar(55) NOT NULL,
  `item_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `quantity_balance` decimal(15,4) NOT NULL,
  `unit_price` decimal(25,4) NOT NULL,
  `type` varchar(55) NOT NULL DEFAULT 'standard',
  `warehouse_id` int NOT NULL, 
  `api` tinyint(1) DEFAULT '0'
)
        '''
      );
    }
      if(  oldVersion <newVersion){
      db.execute("ALTER TABLE sma_currencies ADD COLUMN symbol_logo_url text DEFAULT null;");
      db.execute("ALTER TABLE sma_data_app_use ADD COLUMN symbol_logo_url text DEFAULT null;");
    }
    if(oldVersion <2){
      db.execute("ALTER TABLE sma_settings ADD COLUMN tobacco_tax TINYINT(3) NOT NULL DEFAULT '100';");
      db.execute("ALTER TABLE sma_data_app_use ADD COLUMN tobacco_tax TINYINT(3) NOT NULL DEFAULT '100';");
      db.execute("ALTER TABLE sma_categories ADD COLUMN isTobacco TINYINT(1) NOT NULL DEFAULT '0';");
      db.execute("ALTER TABLE sma_sale_items ADD COLUMN isTobacco TINYINT(1) NOT NULL DEFAULT '0';");
      db.execute("ALTER TABLE sma_order_items ADD COLUMN isTobacco TINYINT(1) NOT NULL DEFAULT '0';");
    }
  }

  Future<FileSystemEntity> createDatabaseBackupAndShare() async {
    final databasesPath = await getDatabasesPath();
    final originalDatabasePath = path.join(databasesPath, 'arkan_waiter.db');
    final timeStamp = DateFormat("yyyy-MM-dd HH:mm:ss", 'en').format(DateTime.now()).toString();
    final backupFileName = 'backup_$timeStamp.db';
    final externalStorageDir = await getExternalStorageDirectory();
    final backupFolderPath = path.join(externalStorageDir!.path, 'backupDatabase');
    await Directory(backupFolderPath).create(recursive: true);
    final backupFilePath = path.join(backupFolderPath, backupFileName);
    FileSystemEntity file=await File(originalDatabasePath).copy(backupFilePath);
    print("backupDatabase سريع عمل ");
    return file;
  }

  Future<void> createDatabaseBackup() async {
    try{
    final databasesPath = await getDatabasesPath();
    final originalDatabasePath = path.join(databasesPath, 'arkan_waiter.db');
    final timeStamp = DateFormat("yyyy-MM-dd HH:mm:ss", 'en').format(DateTime.now()).toString();
    final backupFileName = 'backup_$timeStamp.db';
    final externalStorageDir = await getExternalStorageDirectory();
    final backupFolderPath = path.join(externalStorageDir!.path, 'backupDatabase');
    await Directory(backupFolderPath).create(recursive: true);
    final backupFilePath = path.join(backupFolderPath, backupFileName);
    await File(originalDatabasePath).copy(backupFilePath);
    }catch(e){

    }
    print("backupDatabase سريع عمل ");
  }


  Future<List> retrieveAnySELECTItemFromDb(rawQuery) async{
    Database db = await initializeRestaurantDb();
    return db.rawQuery(rawQuery);
  }
  Future<int> insertToTableDB(tableName,invoice) async {
    int taskId = 0;
    Database _db = await initializeRestaurantDb();
    await _db.insert(tableName, invoice, conflictAlgorithm: ConflictAlgorithm.replace).then((value) {
      taskId = value;
      _db.close();
    });
    return taskId;
  }
  Future<List<int>> insertSalesItemDB3(List<OrdersItems> saleItems) async {
    Database _db = await initializeRestaurantDb();
    List<int> insertedIds = [];

    await _db.transaction((txn) async {
      for (var item in saleItems) {
        final id = await txn.insert(
          "sma_order_items",
          item.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        insertedIds.add(id);
      }
    });

    return insertedIds;
  }

  Future<void> insertTableDB(tableName,newData) async {
    Database _db = await initializeRestaurantDb();
    await _db.transaction((txn) async {
      final batch = txn.batch();
      for (var item in newData) {
        batch.insert(
          tableName,
          item.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      await batch.commit();
    });
  }
  Future<void> insertSalesItemDB(List<SaleItems> saleItems) async {
    Database _db = await initializeRestaurantDb();
    await _db.transaction((txn) async {
      final batch = txn.batch();
      for (var item in saleItems) {
        if(!item.isPromo){
        batch.insert(
          "sma_sale_items",
          item.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        }
      }
      await batch.commit();
    });
  }
  Future<void> deleteTableDataDb(tablename) async{
    Database db = await initializeRestaurantDb();
    await db.rawQuery("delete from '$tablename' ");
  }
  Future<void> deleteTableDataSequenceDb(tablename) async{
    Database db = await initializeRestaurantDb();
    await db.rawQuery("delete from sqlite_sequence where name='$tablename' ");
  }



  Future<void> insertItemsToRestaurantDb(table, values) async{
    Database db = await initializeRestaurantDb();
    await db.transaction((txn) {
      return txn.rawInsert("INSERT INTO $table  VALUES $values");
    });
  }
  Future<int> updateTableData(tableName,invoice,where,whereArgs) async {
    int taskId = 0;
    Database _db = await initializeRestaurantDb();
    await _db.update(tableName, invoice,where:where, whereArgs: whereArgs,
        conflictAlgorithm: ConflictAlgorithm.replace).then((value) {
      taskId = value;
    });
    return taskId;
  }
  Future<List<int>> insertSalesItemDB2(List<SaleItems> saleItems) async {
    Database _db = await initializeRestaurantDb();
    List<int> insertedIds = [];

    await _db.transaction((txn) async {
      for (var item in saleItems) {
        if (!item.isPromo) {
          final id = await txn.insert(
            "sma_sale_items",
            item.toMap(),
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
          insertedIds.add(id);
        }
      }
    });

    return insertedIds;
  }

  Future<void> deleteTableData(tableName,where,whereArgs) async {
    Database _db = await initializeRestaurantDb();
    await _db.transaction((txn) async {
      final batch = txn.batch();
        batch.delete(
          tableName,
          where: where,
          whereArgs: whereArgs,
        );
      await batch.commit();
    }).whenComplete(() {
      print("$where $whereArgs $tableName deleted");
    });
  }
  Future<void> deleteTableDataAll(tableName,invoice) async {
    Database _db = await initializeRestaurantDb();
    await _db.transaction((txn) async {
      final batch = txn.batch();
      for (var item in invoice) {
        batch.delete(
          tableName,
          where: "id = ? ",
          whereArgs: [item.id],
        );
      }

      await batch.commit();
    });
  }
  Future<void> deleteDatabaseCategories(dataToDelete,streamID) async {
    Database _db = await initializeRestaurantDb();
    await _db.transaction((txn) async {
      final batch = txn.batch();
      for (var item in dataToDelete) {
        batch.delete(
          "pos_printing_stream_categories",
          where: 'categoryID = ? and streamID = ? ',
          whereArgs: [item.id,streamID],
        );
      }
      await batch.commit();
    });
  }
  Future<List<Users>> retrieveUsersFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return Users(
          id: tableMap[index]["id"],
          forgotten_password_time: tableMap[index]["forgotten_password_time"],
          created_on: tableMap[index]["created_on"],
          last_login: tableMap[index]["last_login"],
          active: tableMap[index]["active"],
          salesman_id: tableMap[index]['salesman_id'],
          waiter_id: tableMap[index]['waiter_id'],
          warehouse_id: tableMap[index]["warehouse_id"],
          max_discount: tableMap[index]["max_discount"]??1,
          edit_price:tableMap[index]["edit_price"].toString(),
          group_id:tableMap[index]["group_id"],
          company_id: tableMap[index]["company_id"],
          biller_id: tableMap[index]["biller_id"],
          show_cost: tableMap[index]["show_cost"],
          show_price: tableMap[index]["show_price"],
          award_points: tableMap[index]["award_points"],
          //isPrintInvoices: tableMap[index]["isPrintInvoices"],
          view_right: tableMap[index]["view_right"],
          edit_right: tableMap[index]["edit_right"],
          allow_discount: (tableMap[index]["allow_discount"]),
          return_right: tableMap[index]["return_right"],
          last_ip_address: tableMap[index]["last_ip_address"],
          ip_address: tableMap[index]["ip_address"],
          username: tableMap[index]["username"],
          password: tableMap[index]["password"],
          salt: tableMap[index]["salt"],
          email: tableMap[index]["email"],
          activation_code: tableMap[index]["activation_code"],
          forgotten_password_code: tableMap[index]["forgotten_password_code"],
          first_name: tableMap[index]["first_name"],
          remember_code: tableMap[index]["remember_code"],
          company: tableMap[index]["company"],
          last_name: tableMap[index]["last_name"],
          phone: tableMap[index]["phone"],
          avatar: tableMap[index]["avatar"],
          gender: tableMap[index]["gender"],
          language: tableMap[index]["language"]
      );
    });
  }

  Future<List<Warehouses>> retrieveWarehousesFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return Warehouses(
          id: tableMap[index]["id"],
          code: tableMap[index]["code"],
          isTobacco: tableMap[index]["isTobacco"],
          name: tableMap[index]["name"],
          address: tableMap[index]["address"].toString(),
          logo_image_url: tableMap[index]["logo_image_url"],
          map: tableMap[index]["map"],
          phone: tableMap[index]["phone"],
          email: tableMap[index]["email"],
          price_group_id: tableMap[index]["price_group_id"],
          pos: tableMap[index]["pos"]==null?1:tableMap[index]["pos"],
          cr_no:tableMap[index]["cr_no"],
          vat_reg_no:tableMap[index]["vat_reg_no"]
      );
    });
  }

  Future<List<Settings>> retrieveSettingsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return Settings(
          setting_id: tableMap[index]["setting_id"],
          accounting:tableMap[index]["accounting"],
          accounting_method: tableMap[index]["accounting_method"],
          allow_reg: tableMap[index]["allow_reg"],
          apis:tableMap[index]["apis"],
          attributes:tableMap[index]["attributes"],
          auto_detect_barcode: tableMap[index]["auto_detect_barcode"],
          auto_reg: tableMap[index]["auto_reg"],
          item_addition: tableMap[index]["item_addition"],
          tobacco_tax: tableMap[index]["tobacco_tax"],
          purchase_code: tableMap[index]["purchase_code"],
          envato_username: tableMap[index]["envato_username"],
          company: tableMap[index]["company"],
          state: tableMap[index]["state"],
          site_name: tableMap[index]["site_name"],
          update: tableMap[index]["update"],
          backup_path: tableMap[index]["backup_path"],
          barcode_img: tableMap[index]["barcode_img"],
          barcode_separator: tableMap[index]["barcode_separator"],
          ca_point:tableMap[index]["ca_point"],
          captcha: tableMap[index]["captcha"],
          dateformat: tableMap[index]["dateformat"],
          decimals: tableMap[index]["decimals"],
          decimals_sep: tableMap[index]["decimals_sep"],
          default_currency: tableMap[index]["default_currency"],
          default_biller: tableMap[index]["default_biller"],
          default_email: tableMap[index]["default_email"],
          tobaccoTax: tableMap[index]["tobacco_tax"],
          default_discount: tableMap[index]["default_discount"],
          default_tax_rate: tableMap[index]["default_tax_rate"],
          IsResturant: tableMap[index]["IsResturant"],
          default_warehouse: tableMap[index]["default_warehouse"],
          default_tax_rate2: tableMap[index]["default_tax_rate2"],
          disable_editing: tableMap[index]["disable_editing"],
          display_all_products: tableMap[index]["display_all_products"],
          display_symbol: tableMap[index]["display_symbol"],
          each_spent: tableMap[index]["each_spent"],
          each_sale: tableMap[index]["each_sale"],
          language: tableMap[index]["language"],
          mailpath: tableMap[index]["mailpath"],
          ppayment_prefix: tableMap[index]["ppayment_prefix"],
          payment_prefix: tableMap[index]["payment_prefix"],
          product_serial: tableMap[index]["product_serial"],
          purchase_prefix: tableMap[index]["purchase_prefix"],
          qa_prefix: tableMap[index]["qa_prefix"],
          qty_decimals:tableMap[index]["qty_decimals"],
          racks: tableMap[index]["racks"],
          isStation: tableMap[index]["isStation"],
          reference_format: tableMap[index]["reference_format"],
          reg_notification: tableMap[index]["reg_notification"],
          restrict_calendar: tableMap[index]["restrict_calendar"],
          rows_per_page: tableMap[index]["rows_per_page"],
          sac:tableMap[index]["sac"],
          sa_point: tableMap[index]["sa_point"],
          sales_prefix: tableMap[index]["sales_prefix"],
          site_ename: tableMap[index]["site_ename"],
          smtp_pass: tableMap[index]["smtp_pass"],
          tax1: tableMap[index]["tax1"],
          tax2: tableMap[index]["tax2"],
          thousands_sep: tableMap[index]["thousands_sep"],
          transfer_prefix: tableMap[index]["transfer_prefix"],
          update_cost: tableMap[index]["update_cost"],
          watermark: tableMap[index]["watermark"],
          set_focus: tableMap[index]["set_focus"],
          smtp_host: tableMap[index]["smtp_host"],
          smtp_crypto: tableMap[index]["smtp_crypto"],
          smtp_port: tableMap[index]["smtp_port"],
          smtp_user: tableMap[index]["smtp_user"],
          symbol: tableMap[index]["symbol"],
          syncEveryMinues: tableMap[index]["syncEveryMinues"],
          version: tableMap[index]["version"],
          product_discount: tableMap[index]["product_discount"],
          customer_group: tableMap[index]["customer_group"],
          discount_method: tableMap[index]["discount_method"],
          expense_prefix: tableMap[index]["expense_prefix"],
          overselling: tableMap[index]["overselling"],
          restrict_user: tableMap[index]["restrict_user"],
          use_code_for_slug: tableMap[index]["use_code_for_slug"],
          timezone: tableMap[index]["timezone"],
          return_prefix: tableMap[index]["return_prefix"],
          bc_fix: tableMap[index]["bc_fix"],
          delivery_prefix: tableMap[index]["delivery_prefix"],
          quote_prefix: tableMap[index]["quote_prefix"],
          remove_expired: tableMap[index]["remove_expired"],
          returnp_prefix: tableMap[index]["returnp_prefix"],
          product_expiry: tableMap[index]["product_expiry"],
          theme: tableMap[index]["theme"],
          mmode:tableMap[index]["mmode"],
          corn: tableMap[index]["corn"],
          reg_ver: tableMap[index]["reg_ver"],
          invoice_view: tableMap[index]["invoice_view"],
          price_group: tableMap[index]["price_group"],
          iwidth: tableMap[index]["iwidth"],
          twidth: tableMap[index]["twidth"],
          iheight: tableMap[index]["iheight"],
          theight: tableMap[index]["theight"],
          rtl: tableMap[index]["rtl"],
          protocol: tableMap[index]["protocol"],
          pdf_lib: tableMap[index]["pdf_lib"],
          logo: tableMap[index]["logo_image_url"]??tableMap[index]["logo"],
          logo2: tableMap[index]["logo2"],
          DefaultPayType:tableMap[index]["DefaultPayType"],
          ClientScreenHieght: tableMap[index]["ClientScreenHieght"],
          ClientScreenLogo: tableMap[index]["ClientScreenLogo"],
          ClientScreenWidth: tableMap[index]["ClientScreenWidth"],
          BackupOnClose: tableMap[index]["BackupOnClose"],
          IsLundry: tableMap[index]["IsLundry"],
          IsServices: tableMap[index]["IsServices"],
          Issync: tableMap[index]["Issync"],
          ViewType: tableMap[index]["ViewType"]
      );
    });
  }
  Future<List<PosSettings>> retrievePosSettingsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return PosSettings(
          pos_id: tableMap[index]["pos_id"],
          cat_limit: tableMap[index]["cat_limit"],
          pro_limit: tableMap[index]["pro_limit"],
          default_category: tableMap[index]["default_category"],
          default_customer: tableMap[index]["default_customer"],
          default_biller: tableMap[index]["default_biller"],
          display_time: tableMap[index]["display_time"],
          cf_title1: tableMap[index]["cf_title1"],
          cf_title2: tableMap[index]["cf_title2"],
          cf_value1: tableMap[index]["cf_value1"],
          slip_pin_code: tableMap[index]["slip_pin_code"],
          cf_value2: tableMap[index]["cf_value2"],
          receipt_printer: tableMap[index]["receipt_printer"],
          cash_drawer_codes: tableMap[index]["cash_drawer_codes"],
          focus_add_item: tableMap[index]["focus_add_item"],
          add_manual_product: tableMap[index]["add_manual_product"],
          customer_selection: tableMap[index]["customer_selection"],
          add_customer: tableMap[index]["add_customer"],
          toggle_category_slider: tableMap[index]["toggle_category_slider"],
          toggle_subcategory_slider: tableMap[index]["toggle_subcategory_slider"],
          cancel_sale: tableMap[index]["cancel_sale"],
          suspend_sale: tableMap[index]["suspend_sale"],
          print_items_list: tableMap[index]["print_items_list"],
          finalize_sale: tableMap[index]["finalize_sale"],
          today_sale: tableMap[index]["today_sale"],
          open_hold_bills: tableMap[index]["open_hold_bills"],
          close_register: tableMap[index]["close_register"],
          keyboard: tableMap[index]["keyboard"],
          pos_printers: tableMap[index]["pos_printers"],
          java_applet: tableMap[index]["java_applet"],
          product_button_color: tableMap[index]["product_button_color"],
          a4_invoice_sample:tableMap[index]["a4_invoice_sample"],
          a4Printer: tableMap[index]["a4Printer"],
          after_sale_page: tableMap[index]["after_sale_page"],
          authorize: tableMap[index]["authorize"],
          auto_print: tableMap[index]["auto_print"],
          pos_reciept_a4_page_size: tableMap[index]["pos_reciept_a4_page_size"],
          char_per_line: tableMap[index]["char_per_line"],
          customer_details: tableMap[index]["customer_details"],
          defaultImageProduct: tableMap[index]["defaultImageProduct"],
          envato_username: tableMap[index]["envato_username"],
          local_printers: tableMap[index]["local_printers"],
          openDrawerByKF9ey:tableMap[index]["openDrawerByKF9ey"],
          paypal_pro:tableMap[index]["paypal_pro"],
          purchase_code: tableMap[index]["purchase_code"],
          scale_corrent_no: tableMap[index]["scale_corrent_no"],
          scale_decimal_number:tableMap[index]["scale_decimal_number"],
          scale_type: tableMap[index]["scale_type"],
          show_product_code_on_slaes: tableMap[index]["show_product_code_on_slaes"],
          show_tables: tableMap[index]["show_tables"],
          toggle_brands_slider: tableMap[index]["toggle_brands_slider"],
          show_dept: tableMap[index]["show_dept"],
          show_emp: tableMap[index]["show_emp"],
          show_order_type: tableMap[index]["show_order_type"],
          stripe: tableMap[index]["stripe"],
          order_printers: tableMap[index]["order_printers"],
          tooltips: tableMap[index]["tooltips"],
          pos_invoice_800: tableMap[index]["pos_invoice_800"],
          pos_screen_style:tableMap[index]["pos_screen_style"],
          cf_footer1: tableMap[index]["cf_footer1"],
          pos_skin: tableMap[index]["pos_skin"],
          cf_footer2: tableMap[index]["cf_footer2"],
          cf_footer3: tableMap[index]["cf_footer3"],
          cf_title3: tableMap[index]["cf_title3"],
          cf_title4: tableMap[index]["cf_title4"],
          pin_code: tableMap[index]["pin_code"],
          report_pin_code: tableMap[index]["report_pin_code"],
          version: tableMap[index]["version"],
          item_order: tableMap[index]["item_order"],
          rounding: tableMap[index]["rounding"],
          printer:tableMap[index]["printer"],
          remote_printing: tableMap[index]["remote_printing"],
          Scale: tableMap[index]["Scale"],
          ShowClientScreen: tableMap[index]["ShowClientScreen"],
          ShowCompanyNameOnReciept:tableMap[index]["ShowCompanyNameOnReciept"],
          ShowLogoOnReciept: tableMap[index]["ShowLogoOnReciept"],
          ShowProductImage: tableMap[index]["ShowProductImage"],
          LenScaleCode1: tableMap[index]["LenScaleCode1"],
          LenScaleCode2: tableMap[index]["LenScaleCode2"],
          DeleteFromBaskerPinCode: tableMap[index]["DeleteFromBaskerPinCode"],
          AnyUserCanPlusMinusFromBasket: tableMap[index]["AnyUserCanPlusMinusFromBasket"],
          AnyUserCanDeleteFromBasket: tableMap[index]["AnyUserCanDeleteFromBasket"],
          NumberOfProductes: tableMap[index]["NumberOfProductes"],
          IsResturant: tableMap[index]["IsResturant"]
      );
    });
  }


  Future<List<TaxRates>> retrieveTaxRatesFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return TaxRates(
          id: tableMap[index]["id"],
          category_id: tableMap[index]["category_id"],
          tax_default:tableMap[index]["tax_default"],
          tax_active: tableMap[index]["tax_active"],
          name: tableMap[index]["name"],
          code: tableMap[index]["code"],
          type: tableMap[index]["type"],
          rate: tableMap[index]["rate"]

      );
    });
  }
  Future<List<Coupons>> retrieveCouponsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return Coupons(
        id: tableMap[index]['id'],
        couponGenNo: tableMap[index]['coupon_gen_no'],
        discountType: tableMap[index]['discount_type'],
        couponAmount: tableMap[index]['coupon_amount'],
        description: tableMap[index]['description'],
        customerId: tableMap[index]['customer_id'],
        customer: tableMap[index]['customer'],
        usageLimit: tableMap[index]['usage_limit'],
        minimumAmount: tableMap[index]['minimum_amount'],
        maximumAmount: tableMap[index]['maximum_amount'],
        couponStartDate: tableMap[index]['coupon_start_date'],
        couponExpiryDate: tableMap[index]['coupon_expiry_date'],
        status: tableMap[index]['status'],
        usageCount: tableMap[index]['usage_count'],
        createdBy: tableMap[index]['created_by'],
        createdAt: tableMap[index]['created_at'],
        updatedBy: tableMap[index]['updated_by'],
        updatedAt: tableMap[index]['updated_at'],
      );
    });
  }
  Future<List<CouponsProducts>> retrieveCouponsProductsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return CouponsProducts(
        id: tableMap[index]['id'],
        couponId: tableMap[index]['coupon_id'],
        productCode: tableMap[index]['product_code'],
      );
    });
  }
  Future<List<CouponsCategories>> retrieveCouponsCategoriesFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return CouponsCategories(
        id: tableMap[index]['id'],
        couponId: tableMap[index]['coupon_id'],
        categoryId: tableMap[index]['category_id'],
      );
    });
  }

  Future<List<Companies>> retrieveCompaniesFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return Companies(
          id: tableMap[index]["id"],
          group_id: tableMap[index]["group_id"],
          customer_group_id: tableMap[index]["customer_group_id"],
          payment_term: tableMap[index]["payment_term"],
          code: tableMap[index]["code"],
          award_points: tableMap[index]["award_points"],
          price_group_id: tableMap[index]["price_group_id"],
          hide_in_pos: tableMap[index]["hide_in_pos"],
          api: tableMap[index]["api"],
          deposit_amount:tableMap[index]["deposit_amount"],
          group_name: tableMap[index]["group_name"],
          customer_group_name: tableMap[index]["customer_group_name"],
          name: tableMap[index]["name"],
          vat_no: tableMap[index]["vat_no"],
          company: tableMap[index]["company"],
          address: tableMap[index]["address"],
          cr_no: tableMap[index]["cr_no"],
          state: tableMap[index]["state"],
          city: tableMap[index]["city"],
          postal_code: tableMap[index]["postal_code"],
          country: tableMap[index]["country"],
          phone: tableMap[index]["phone"],
          email: tableMap[index]["email"],
          updated: tableMap[index]["updated"],
          cf1: tableMap[index]["cf1"],
          cf2: tableMap[index]["cf2"],
          cf3: tableMap[index]["cf3"],
          cf4: tableMap[index]["cf4"],
          cf5: tableMap[index]["cf5"],
          cf6: tableMap[index]["cf6"],
          invoice_footer: tableMap[index]["invoice_footer"],
          logo: tableMap[index]["logo"],
          price_group_name: tableMap[index]["price_group_name"],
          gst_no: tableMap[index]["gst_no"]
      );
    });
  }
  Future<List<Categories>> retrieveCategoriesFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return Categories(
          id: tableMap[index]["id"],
          code: tableMap[index]["code"],
          name: tableMap[index]["name"],
          isTobacco: tableMap[index]["isTobacco"],
          image: tableMap[index]["image"],
          parent_id: tableMap[index]["parent_id"],
          slug: tableMap[index]["slug"],
          description: tableMap[index]["description"],
          hide_pos: tableMap[index]["hide_pos"],
          scale: tableMap[index]["scale"],
          api: tableMap[index]["api"]
      );
    });
  }
  Future<List<SaleItems>> retrieveSaleItemsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return SaleItems(
          id: tableMap[index]["id"],
          sale_id: tableMap[index]["sale_id"],
          product_code: tableMap[index]["product_code"],
          product_id: tableMap[index]["product_id"],
          product_type: tableMap[index]["product_type"],
          product_name:tableMap[index]["product_name"],
          option_id: tableMap[index]["option_id"],
          net_unit_price: tableMap[index]["net_unit_price"],
          unit_price: tableMap[index]["unit_price"],
          quantity: tableMap[index]["quantity"],
          item_tax: tableMap[index]["item_tax"],
          warehouse_id: tableMap[index]["warehouse_id"],
          tax_rate_id: tableMap[index]["tax_rate_id"],
          tax: tableMap[index]["tax"],
          discount: tableMap[index]["discount"],
          item_discount: tableMap[index]["item_discount"],
          subtotal: tableMap[index]["subtotal"],
          serial_no: tableMap[index]["serial_no"],
          real_unit_price: tableMap[index]["real_unit_price"],
          sale_item_id: tableMap[index]["sale_item_id"],
          product_unit_id: tableMap[index]["product_unit_id"],
          unit_quantity: tableMap[index]["unit_quantity"],
          product_unit_code: tableMap[index]["product_unit_code"],
          comment: tableMap[index]["comment"],
          gst: tableMap[index]["gst"],
          cgst: tableMap[index]["cgst"],
          sgst: tableMap[index]["sgst"],
          igst: tableMap[index]["igst"],
          warehouse_code: tableMap[index]["warehouse_code"],
          tempPRoductCode: tableMap[index]["tempPRoductCode"],
          promo_free: tableMap[index]["promo_free"],
          category_name: tableMap[index]["category_name"]
      );
    });
  }

  Future<List<Sales>> retrieveSalesFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return Sales(
          id: tableMap[index]["id"],
          orderid: tableMap[index]["orderid"],
          date: tableMap[index]["date"],
          reference_no: tableMap[index]["reference_no"],
          serverOrderId: tableMap[index]["server_order_id"],
          couponCode: tableMap[index]["coupon_code"],
          customer_id: tableMap[index]["customer_id"],
          customer:tableMap[index]["customer"],
          salesDiscount: true,
          waiter_id: tableMap[index]['waiter_id'],
          salesman_id: tableMap[index]['salesman_id'],
          biller_id: tableMap[index]["biller_id"],
          //salesDiscount: tableMap[index]["salesDiscount"]??true,
          biller: tableMap[index]["biller"],
          warehouse_id: tableMap[index]["warehouse_id"],
          note: tableMap[index]["note"],
          staff_note: tableMap[index]["staff_note"],
          total: tableMap[index]["total"],
          product_discount: tableMap[index]["product_discount"],
          order_discount_id: tableMap[index]["order_discount_id"],
          total_discount: tableMap[index]["total_discount"],
          sent: tableMap[index]["sent"],
          accepted: tableMap[index]["accepted"],
          order_discount: tableMap[index]["order_discount"],
          product_tax: tableMap[index]["product_tax"],
          order_tax_id: tableMap[index]["order_tax_id"],
          order_tax: tableMap[index]["order_tax"],
          total_tax: tableMap[index]["total_tax"],
          shipping: tableMap[index]["shipping"],
          grand_total: tableMap[index]["grand_total"],
          sale_status: tableMap[index]["sale_status"],
          payment_status: tableMap[index]["payment_status"],
          payment_term: tableMap[index]["payment_term"],
          due_date: tableMap[index]["due_date"],
          created_by: tableMap[index]["created_by"],
          updated_by: tableMap[index]["updated_by"],
          updated_at: tableMap[index]["updated_at"],
          total_items: tableMap[index]["total_items"],
          pos: tableMap[index]["pos"],
          paid: tableMap[index]["paid"],
          return_id: tableMap[index]["return_id"],
          surcharge: tableMap[index]["surcharge"],
          attachment: tableMap[index]["attachment"],
          return_sale_ref: tableMap[index]["return_sale_ref"],
          sale_id: tableMap[index]["sale_id"],
          return_sale_total: tableMap[index]["return_sale_total"],
          rounding: tableMap[index]["rounding"],
          suspend_note: tableMap[index]["suspend_note"],
          api: tableMap[index]["api"],
          shop: tableMap[index]["shop"],
          address_id: tableMap[index]["address_id"],
          reserve_id: tableMap[index]["reserve_id"],
          hash: tableMap[index]["hash"],
          manual_payment: tableMap[index]["manual_payment"],
          cgst: tableMap[index]["cgst"],
          sgst: tableMap[index]["sgst"],
          igst: tableMap[index]["igst"],
          payment_method: tableMap[index]["payment_method"],
          table_id: tableMap[index]["table_id"],
          emp_id: tableMap[index]["emp_id"],
          order_type: tableMap[index]["order_type"],
          online_id: tableMap[index]["online_id"],
          warehouse_code: tableMap[index]["warehouse_code"],
          dept: tableMap[index]["dept"],
          table_no: tableMap[index]["table_no"],
          emp_type: tableMap[index]["emp_type"],
          plate_no: tableMap[index]["plate_no"],
          updated: tableMap[index]["updated"],
          exit_date: tableMap[index]["exit_date"],
          actual_paid: tableMap[index]["actual_paid"],
          remain: tableMap[index]["remain"],
          credit: tableMap[index]["credit"],
          pos_register_number: tableMap[index]["pos_register_number"],
          print_count: tableMap[index]["print_count"]
      );
    });
  }
  Future<List<Products>> retrieveAllProductsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      var product_details;
      if(tableMap[index]["product_details"]!=null&&tableMap[index]["product_details"]!=''){
        final invoiceFooter = parse(tableMap[index]["product_details"]);
        product_details = parse(invoiceFooter.body?.text).documentElement?.text;
        print("$product_details  product_details");
      }
      return Products(
          id: tableMap[index]["id"]??tableMap[index]["product_id"],
          unit:tableMap[index]["unit"],
          category_id: tableMap[index]["category_id"],
          subcategory_id: tableMap[index]["subcategory_id"],
          tax_rate: tableMap[index]["tax_rate"],
          track_quantity: tableMap[index]["track_quantity"],
          slug: tableMap[index]["slug"],
          start_date: tableMap[index]["start_date"],
          sale_unit: tableMap[index]["sale_unit"],
          second_name: tableMap[index]["second_name"],
          supplier1: tableMap[index]["supplier1"],
          supplier1_part_no: tableMap[index]["supplier1_part_no"],
          supplier1price: tableMap[index]["supplier1price"],
          supplier2:tableMap[index]["supplier2"],
          supplier2_part_no: tableMap[index]["supplier2_part_no"],
          supplier2price:tableMap[index]["supplier2price"],
          supplier3:tableMap[index]["supplier3"],
          supplier3_part_no: tableMap[index]["supplier3_part_no"],
          supplier3price: tableMap[index]["supplier3price"],
          supplier4:tableMap[index]["supplier4"],
          supplier4_part_no: tableMap[index]["supplier4_part_no"],
          supplier4price:tableMap[index]["supplier4price"],
          supplier5: tableMap[index]["supplier5"],
          supplier5_part_no: tableMap[index]["supplier5_part_no"],
          supplier5price: tableMap[index]["supplier5price"],
          barcode_symbology: tableMap[index]["barcode_symbology"],
          hide_pos: tableMap[index]["hide_pos"],
          product_details: product_details??tableMap[index]["product_details"],
          details: tableMap[index]["details"],
          views:tableMap[index]["views"],
          cost: tableMap[index]["cost"],
          hsn_code: tableMap[index]["hsn_code"],
          purchase_unit: tableMap[index]["purchase_unit"],
          warehouse: tableMap[index]["warehouse"],
          Scale: tableMap[index]["Scale"],
          api: tableMap[index]["api"],
          alert_quantity: tableMap[index]["alert_quantity"],
          updated: tableMap[index]["updated"],
          name: tableMap[index]["name"],
          image: tableMap[index]["image"],
          end_date: tableMap[index]["end_date"],
          quantity: tableMap[index]["quantity"],
          brand: tableMap[index]["brand"],
          featured: tableMap[index]["featured"],
          weight: tableMap[index]["weight"],
          tax_method: tableMap[index]["tax_method"],
          code: tableMap[index]["code"],
          price: tableMap[index]["price"],
          promo_price: tableMap[index]["promo_price"],
          promotion: tableMap[index]["promotion"],
          type: tableMap[index]["type"],
          file: tableMap[index]["file"],
          hide: tableMap[index]["hide"],
          cf1: tableMap[index]["cf1"],
          cf2: tableMap[index]["cf2"],
          cf3: tableMap[index]["cf3"],
          cf4: tableMap[index]["cf4"],
          cf5: tableMap[index]["cf5"],
          cf6: tableMap[index]["cf6"],
          isFavorite:tableMap[index]["isFavorite"]
      );

    });
  }
  Future<List<Units>> retrieveAllUnitsFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(rawQuery);
    return List.generate(tableMap.length, (index) {
      return Units(
          id: tableMap[index]["id"],
          code: tableMap[index]["code"],
          name:tableMap[index]["name"],
          base_unit:tableMap[index]["base_unit"],
          operator: tableMap[index]["operator"],
          unit_value: tableMap[index]["unit_value"],
          operation_value: tableMap[index]["operation_value"]
      );});
  }

  Future<List<PaymentType>> retrievePaymentTypeFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return PaymentType(
          id: tableMap[index]["id"],
          code: tableMap[index]["code"],
          name: tableMap[index]["name"],
          second_name: tableMap[index]["second_name"],
          isActive: tableMap[index]["isActive"],
          icon: tableMap[index]["icon"],
          isCredit: tableMap[index]["isCredit"],
          ischeque: tableMap[index]["ischeque"],
          isCC: tableMap[index]["isCC"]
      );
    });
  }
  Future<List<PaymentType>> retrievePaymentType2FromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return PaymentType(
          id: tableMap[index]["id"],
          code: tableMap[index]["code"],
          name: tableMap[index]["name"],
          second_name: tableMap[index]["second_name"],
          isActive: tableMap[index]["isActive"],
        //  Gid: tableMap[index]["b.id"],
         // payment_account_name: tableMap[index]["b.payment_account_name"],
          icon: tableMap[index]["icon"],
          isCredit: tableMap[index]["isCredit"],
          ischeque: tableMap[index]["ischeque"],
          isCC: tableMap[index]["isCC"]

      );
    });
  }
  Future<List<Payments>> retrievePaymentFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return Payments(
          id: tableMap[index]["id"],
          date: tableMap[index]["date"],
          sale_id: tableMap[index]["sale_id"],
          return_id: tableMap[index]["return_id"],
          purchase_id:tableMap[index]["purchase_id"],
          reference_no: tableMap[index]["reference_no"],
          transaction_id: tableMap[index]["transaction_id"],
          cheque_no: tableMap[index]["cheque_no"],
          paid_by: tableMap[index]["paid_by"],
          cc_no: tableMap[index]["cc_no"],
          cc_holder: tableMap[index]["cc_holder"],
          cc_month: tableMap[index]["cc_month"],
          cc_year: tableMap[index]["cc_year"],
          cc_type: tableMap[index]["cc_type"],
          gl_payment_method_id: tableMap[index]["gl_payment_method_id"],
          amount: tableMap[index]["amount"],
          currency: tableMap[index]["currency"],
          created_by: tableMap[index]["created_by"],
          attachment: tableMap[index]["attachment"],
          type: tableMap[index]["type"],
          note: tableMap[index]["note"],
          pos_paid: tableMap[index]["pos_paid"],
          pos_balance: tableMap[index]["pos_balance"],
          approval_code: tableMap[index]["approval_code"],
          pay_type_id: tableMap[index]["pay_type_id"],
          api: tableMap[index]["api"],
          payment_account_name: tableMap[index]["payment_account_name"]

      );
    });
  }

  Future<List<Payments>> retrievePaymentWithGlVisaFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      if(tableMap[index]["isCredit"]==1||tableMap[index]["ischeque"]==1||tableMap[index]["isCC"]==1){
      return Payments(
          paid_by: tableMap[index]["isCredit"]==1?"Credit":tableMap[index]["ischeque"]==1?"cheque":
          tableMap[index]["isCC"]==1?"CC":"cash",
          cc_type: tableMap[index]["code"],
          gl_payment_method_id: tableMap[index]["id"],
          amount: 0.00,
          addPayment:false,
          paymentENameType: tableMap[index]["second_name"],
          paymentNameType: tableMap[index]["name"],
          pos_paid: 0.00,
          pos_balance: 0,
          type: 'received',
          approval_code: tableMap[index]["approval_code"],
          pay_type_id: tableMap[index]["payment_cc_id"],
          api: 0,
          payment_account_name: tableMap[index]["payment_account_name"]
      );
       }else{
        return Payments();
      }
    });
  }
  Future<List<Payments>> retrievePaymentWithGlFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return Payments(
          paid_by: tableMap[index]["isCredit"]==1?"Credit":tableMap[index]["ischeque"]==1?"cheque":
          tableMap[index]["isCC"]==1?"CC":"cash",
          cc_type: tableMap[index]["code"],
          gl_payment_method_id: tableMap[index]["id"],
          amount: 0.00,
          addPayment:false,
          paymentENameType: tableMap[index]["second_name"],
          paymentNameType: tableMap[index]["name"],
          pos_paid: 0.00,
          pos_balance: 0,
          type: 'received',
          approval_code: tableMap[index]["approval_code"],
          pay_type_id: tableMap[index]["payment_cc_id"],
          api: 0,
          payment_account_name: tableMap[index]["payment_account_name"]
      );
    });
  }
  Future<List<Payments>> retrievePaymentPrintFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return Payments(
          amount: tableMap[index]["amount"],
          paymentENameType: tableMap[index]["second_name"],
          paymentNameType: tableMap[index]["name"],
          payment_account_name: tableMap[index]["payment_account_name"]
      );
    });
  }
  Future<List<SmaPosRegister>> retrievePosRegisterFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return SmaPosRegister(
          id: tableMap[index]["id"],
          date: tableMap[index]["date"],
          user_id: tableMap[index]["user_id"],
          cash_in_hand: tableMap[index]["cash_in_hand"],
          total_cash: tableMap[index]["total_cash"],
          status: tableMap[index]["status"],
          total_cheques: tableMap[index]["total_cheques"],
          total_cc_slips: tableMap[index]["total_cc_slips"],
          total_cash_submitted: tableMap[index]["total_cash_submitted"],
          total_cheques_submitted: tableMap[index]["total_cheques_submitted"],
          total_cc_slips_submitted: tableMap[index]["total_cc_slips_submitted"],
          note: tableMap[index]["note"],
          closed_at: tableMap[index]["closed_at"],
          transfer_opened_bills: tableMap[index]["transfer_opened_bills"],
          closed_by: tableMap[index]["closed_by"],
          api: tableMap[index]["api"],
          total_cc: tableMap[index]["total_cc"],
          invoice_count: tableMap[index]["invoice_count"],
          cash_in_hand_clearance: tableMap[index]["cash_in_hand_clearance"]

      );
    });
  }
  Future<List<CashierStatistics>> retrieveCashierStatisticsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return CashierStatistics(
        totalAmount: tableMap[index]["SUM(a.amount)"],
        totalDiscount: tableMap[index]["SUM(DISTINCT b.total_discount)"],
        totalTax: tableMap[index]["SUM(DISTINCT b.total_tax)"],
        totalPaid: tableMap[index]["SUM(DISTINCT b.paid)"],
        totalGrandTotal: tableMap[index]["SUM(DISTINCT b.grand_total)"],
        invoiceCount: tableMap[index]["COUNT(DISTINCT b.id)"],
        cashPaid: tableMap[index]["cash_paid"],
        networkPaid: tableMap[index]["non_cash_paid"],
      );
    });
  }
  Future<List<AppDataModel>> retrieveAppDataModelFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return AppDataModel(
        id: taskMap[index]['id'],
        apiKey: taskMap[index]['api_key'],
        tobaccoTax: taskMap[index]['tobacco_tax'],
        warehouseCode: taskMap[index]['warehouse_code'],
        symbolLogoUrl: taskMap[index]['symbol_logo_url'],
        billerId: taskMap[index]['biller_id'],
        userId: taskMap[index]['user_id'],
        userName: taskMap[index]['user_name'],
        warehouseId: taskMap[index]['warehouse_id'],
        maxDiscount: taskMap[index]['max_discount'],
        firstName: taskMap[index]['first_name'],
        salesmanId: taskMap[index]['salesman_id'],
        waiterId: taskMap[index]['waiter_id'],
        isPrintInvoices: taskMap[index]['is_print_invoices']==1?true:false,
        editPrice: taskMap[index]['edit_price']==1?true:false,
        allowDiscount: taskMap[index]['allow_discount']==1?true:false,
        isTobacco: taskMap[index]['isTobacco']==1?true:false,
        vatRegNo: taskMap[index]['vatRegNo'],
        crNo: taskMap[index]['crNo'],
        phone: taskMap[index]['phone'],
        warehousesName: taskMap[index]['warehouses_name'],
        warehouseAddress: taskMap[index]['warehouse_address'],
        logoImageUrl: taskMap[index]['logo_image_url'],
        defaultPriceGroupId: taskMap[index]['default_price_group_id'],
        itemAddition: taskMap[index]['item_addition']==1?true:false,
        siteName: taskMap[index]['site_name'],
        defaultCurrency: taskMap[index]['default_currency'],
        logoImage2: taskMap[index]['logo2'],
        logoImage: taskMap[index]['logo'],
        isStation: taskMap[index]['isStation']==1?true:false,
        isLaundry: taskMap[index]['IsLundry']==1?true:false,
        returnPrefix: taskMap[index]['return_prefix'],
        paymentPrefix: taskMap[index]['payment_prefix'],
        salesPrefix: taskMap[index]['sales_prefix'],
        defaultBiller: taskMap[index]['default_biller'],
        isRestaurant: taskMap[index]['IsResturant']==1?true:false,
        deleteFromCart: taskMap[index]['delete_from_cart']==1?true:false,
        plusMinusFromCart: taskMap[index]['plus_minus_from_cart']==1?true:false,
        defaultCustomerPhone: taskMap[index]['default_customer_phone'],
        defaultCustomerName: taskMap[index]['default_customer_name'],
        defaultCustomerId: taskMap[index]['default_customer_id'],
      );});
  }
  Future<List<Dept>> retrieveDeptFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return Dept(id: taskMap[index]['id'], name: taskMap[index]['name'],
          code: taskMap[index]['code'],parent: taskMap[index]['parent'],desc: taskMap[index]['desc']
          , decative_date: taskMap[index]['decative_date'] , creation_date: taskMap[index]['creation_date']
          , deactiveby: taskMap[index]['deactiveby']
          , createdby: taskMap[index]['createdby']
          , isActive: taskMap[index]['isActive']
          , location: taskMap[index]['location']);
    });
  }
  Future<List<ResturantTables>> retrieveResturantTablesFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return ResturantTables(id: taskMap[index]['id'], name: taskMap[index]['name'],
          code: taskMap[index]['code'],isActive: taskMap[index]['isActive'],
          table_icon: taskMap[index]['table_icon'],dept: taskMap[index]['dept']);
    });
  }
  Future<List<ResturantEmp>> retrieveRestEmpFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return ResturantEmp(
        id: taskMap[index]["id"],
        code: taskMap[index]["code"],
        name: taskMap[index]["name"],
        dept: taskMap[index]["dept"],
        emp_type: taskMap[index]["emp_type"],
        isActive: taskMap[index]["isActive"],
        createdby: taskMap[index]["createdby"],
        creation_date: taskMap[index]["creation_date"],
        deactiveby: taskMap[index]["deactiveby"],
        decative_date:taskMap[index]["decative_date"],
        decative_reason:taskMap[index]["decative_reason"],
      );
    });
  }
  Future<List<ResturantEmpTypes>> retrieveResturantEmpTypesFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return ResturantEmpTypes(id: taskMap[index]['id'], name: taskMap[index]['name'],
          title: taskMap[index]['title']);
    });
  }
  Future<List<ProductPrices>> retrieveAllProductPricesFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return ProductPrices(
          id: tableMap[index]["id"],
          product_id: tableMap[index]["product_id"],
          product_unit_id: tableMap[index]["product_unit_id"],
          price_group_id:  tableMap[index]["price_group_id"],
          price:  tableMap[index]["price"],
          product_code: tableMap[index]["product_code"]
      );
    });
  }
  Future<List<WarehousesProducts>> retrieveWarehousesProductsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(query);
    return List.generate(taskMap.length, (index) {
      return WarehousesProducts(
          id: taskMap[index]["id"],
          product_id: taskMap[index]["product_id"],
          warehouse_id: taskMap[index]["warehouse_id"],
          rack: taskMap[index]["rack"],
          warehouse_code: taskMap[index]["warehouse_code"],
          code: taskMap[index]["code"],
          quantity: taskMap[index]["quantity"],
          avg_cost: taskMap[index]["avg_cost"]      );
    });
  }
  Future<List<ExpenseCategories>> retrieveExpenseCategoriesFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(rawQuery);
    return List.generate(tableMap.length, (index) {
      return ExpenseCategories(id:tableMap[index]["id"],
        code: tableMap[index]["code"],
        name: tableMap[index]["name"],);
    });
  }
  Future<List<Expenses>> retrieveExpensesFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(rawQuery);
    return List.generate(tableMap.length, (index) {
      return Expenses(
        id: tableMap[index]['id'],
        date: tableMap[index]['date'],
        reference: tableMap[index]['reference'],
        amount: tableMap[index]['amount'],
        total: tableMap[index]['total'],
        orderTaxId: tableMap[index]['order_tax_id'],
        totalTax: tableMap[index]['total_tax'],
        grandTotal: tableMap[index]['grand_total'],
        paid: tableMap[index]['paid'],
        paymentStatus: tableMap[index]['payment_status'],
        note: tableMap[index]['note'],
        createdBy: tableMap[index]['created_by'],
        attachment: tableMap[index]['attachment'],
        categoryId: tableMap[index]['category_id'],
        warehouseId: tableMap[index]['warehouse_id'],
        other: tableMap[index]['other'],
        api: tableMap[index]['api'],
        warehouseCode: tableMap[index]['warehouse_code'],
      );
    });
  }
  Future<List<CashierStatisticsCustomer>> retrieveCashierStatisticsCustomerFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return CashierStatisticsCustomer(
        SUMGrandTotal: tableMap[index]["SUM(grand_total)"],
        customer: tableMap[index]["customer"],
      );
    });
  }
  Future<List<CashierStatisticsProducts>> retrieveCashierStatisticsProductsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return CashierStatisticsProducts(
        product_name: tableMap[index]["product_name"],
        unit_quantity: tableMap[index]["sum(a.unit_quantity)"],
        subtotal: tableMap[index]["sum(a.subtotal)"],
      );
    });
  }
  Future<List<CashierStatisticsCategories>> retrieveCashierStatisticsCategoriesFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return CashierStatisticsCategories(
        categoryId: tableMap[index]["category_name"],
        categoryName: tableMap[index]["name"],
        sumUnitQuantity: tableMap[index]["sum(unit_quantity)"],
        sumTotal: tableMap[index]["sum(subtotal)"],
      );
    });
  }
  Future<List<Printers>> retrievePrintersFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return Printers(id: taskMap[index]['id'], type: taskMap[index]['type'],
          SecondPrinter: taskMap[index]['SecondPrinter'],title: taskMap[index]['title'],profile: taskMap[index]['profile']
          , IsDefualt: taskMap[index]['IsDefualt'],char_per_line:taskMap[index]['char_per_line']??0,path:taskMap[index]['path']
          ,ip_address:taskMap[index]['ip_address'],ReportsPrinter:taskMap[index]['ReportsPrinter'],port:taskMap[index]['port'],
          paper_size:taskMap[index]['paper_size'], );
    });
  }
  Future<List<SecondPrinters>> retrieveSecondPrintersFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return SecondPrinters(
          id: taskMap[index]['id'],
          type: taskMap[index]['type'],
          name: taskMap[index]['name'],
          ip_address:taskMap[index]['ip_address'],
          paper_size:taskMap[index]['paper_size'],
          format:taskMap[index]['format']
      );
    });
  }
  Future<List<PrintingStreamCategories>> retrievePrintingStreamCategoriesFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(query);
    return List.generate(taskMap.length, (index) {
      return PrintingStreamCategories(
          streamID: taskMap[index]["streamID"],
          categoryID: taskMap[index]["categoryID"]);

    });
  }
  Future<List<PrintingStreamProducts>> retrievePrintingStreamProductsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(query);
    return List.generate(taskMap.length, (index) {
      return PrintingStreamProducts(
          streamID: taskMap[index]["streamID"],
          productId: taskMap[index]["productId"]);

    });
  }

  Future<List<PrintingStream>> retrievePrintingStreamFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return PrintingStream(id: taskMap[index]['id'], name: taskMap[index]['name'],
          printerID: taskMap[index]['printerID'],invoice: taskMap[index]['invoice'],allcategories: taskMap[index]['allcategories']
          , productcount: taskMap[index]['productcount'] );
    });
  }
  Future<List<BluetoothDevicePrint>> retrieveBluetoothDeviceFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    //'SELECT * FROM printers_windows_type WHERE id=$id'
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return BluetoothDevicePrint(
          id: taskMap[index]['id'],
          name: taskMap[index]['name'],
          address: taskMap[index]["address"],
          type: taskMap[index]["type"]
      );
    });
  }
  Future<List<ProductVariants>> retrieveProductVariantsFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return ProductVariants(
          id: taskMap[index]["id"],
          name: taskMap[index]["name"],
          quantity: taskMap[index]["quantity"],
          cost: taskMap[index]["cost"],
          product_id: taskMap[index]["product_id"],
          price: taskMap[index]["price"],
          code: taskMap[index]["code"]
      );
    });
  }
  Future<List<Promo>> retrievePromoFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      print("${tableMap[index]["fixed_off"]} tableMap[index][fixed_off],");
      return Promo(
          id: tableMap[index]["id"],
          promo_type_id: tableMap[index]["promo_type_id"],
          promo_name: tableMap[index]["promo_name"],
          warehouse_id: tableMap[index]["warehouse_id"],
          offer_category: tableMap[index]["offer_category"],
          offer_product: tableMap[index]["offer_product"],
          offer_product_code: tableMap[index]["offer_product_code"],
          free_product: tableMap[index]["free_product"],
          free_product_code: tableMap[index]["free_product_code"],
          gift_category:tableMap[index]["gift_category"],
          gift_product:tableMap[index]["gift_product"],
          percentage_off: tableMap[index]["percentage_off"],
          sel_option: tableMap[index]["sel_option"],
          cashback: tableMap[index]["cashback"],
          cart_min_value: tableMap[index]["cart_min_value"],
          fixed_off: tableMap[index]["fixed_off"],
          daily_start_time: tableMap[index]["daily_start_time"],
          daily_end_time: tableMap[index]["daily_end_time"],
          buy_quantity: tableMap[index]["buy_quantity"],
          get_quantity: tableMap[index]["get_quantity"],
          promo_image:tableMap[index]["promo_image"],
          status:tableMap[index]["status"],
          start_date: tableMap[index]["start_date"],
          end_date: tableMap[index]["end_date"],
          created_date: tableMap[index]["created_date"],
          revised_date: tableMap[index]["revised_date"]
      );   });
  }
  Future<List<CatchReceipt>> retrieveCatchReceiptFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return CatchReceipt(
        id: tableMap[index]['id'],
        date: tableMap[index]['date'],
        bondNo: tableMap[index]['bond_no'],
        referenceNo: tableMap[index]['reference_no'],
        amount: tableMap[index]['amount'],
        customerId: tableMap[index]['customer_id'],
        customer: tableMap[index]['customer'],
        type: tableMap[index]['type'],
        invoices: tableMap[index]['invoices'],
        payTypeId: tableMap[index]['pay_type_id'],
        paidBy: tableMap[index]['paid_by'],
        chequeNo: tableMap[index]['cheque_no'],
        ccNo: tableMap[index]['cc_no'],
        ccHolder: tableMap[index]['cc_holder'],
        ccMonth: tableMap[index]['cc_month'],
        ccYear: tableMap[index]['cc_year'],
        ccType: tableMap[index]['cc_type'],
        glPaymentMethodId: tableMap[index]['gl_payment_method_id'],
        currency: tableMap[index]['currency'],
        createdBy: tableMap[index]['created_by'],
        note: tableMap[index]['note'],
        posPaid: tableMap[index]['pos_paid'],
        posBalance: tableMap[index]['pos_balance'],
        paymentENameType: tableMap[index]["second_name"],
        paymentNameType: tableMap[index]["name"],
        approvalCode: tableMap[index]['approval_code'],
        api: tableMap[index]['api'],
        paymentAccountName: tableMap[index]['payment_account_name'],
      );
    });
  }
  Future<List<PromoDetails>> retrievePromoDetailsFromDb(query) async {
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> tableMap = await db.rawQuery(query);
    return List.generate(tableMap.length, (index) {
      return PromoDetails(
          id: tableMap[index]["id"],
          offer_product: tableMap[index]["offer_product"],
          offer_product_code: tableMap[index]["offer_product_code"],
          promo_id: tableMap[index]["promo_id"],
          promo_type_id: tableMap[index]["promo_type_id"]
      );   });
  }
  Future<List<Currencies>> retrieveCurrencyFromDb(rawQuery) async{
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return Currencies(id: taskMap[index]['id'], name: taskMap[index]['name'],code: taskMap[index]['code'],
          rate: taskMap[index]['rate'],symbol_logo_url: taskMap[index]['symbol_logo_url'],
          auto_update: taskMap[index]['auto_update'],symbol: taskMap[index]['symbol']);
    });
  }
  Future<List<ApiKeys>> retrieveApiKeysFromDb(rawQuery) async{
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return ApiKeys(
          id: taskMap[index]["id"],
          date_created: taskMap[index]["date_created"],
          ip_addresses: taskMap[index]["ip_addresses"],
          is_private_key: taskMap[index]["is_private_key"],
          ignore_limits: taskMap[index]["ignore_limits"],
          level: taskMap[index]["level"],
          reference: taskMap[index]["reference"],
          key: taskMap[index]["key"],
          user_id: taskMap[index]["user_id"]
      );
    });
  }
  Future<List<ConnectCashier>> retrieveConnectCashierFromDb(rawQuery) async{
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return ConnectCashier(
        id: taskMap[index]['id'],
        ipAddress: taskMap[index]['ip_address'],
        port: taskMap[index]['port'],
        userId: taskMap[index]['userId'],
        userName: taskMap[index]['user_name'],
        databaseName: taskMap[index]['database_name'],
        password: taskMap[index]['password'],
        type: taskMap[index]['type'],
        allowNotifications: taskMap[index]['allow_notifications']==1?true:false,
        allowConnect: taskMap[index]['allow_connect']==1?true:false,
        addIp: taskMap[index]['addIp']==1?true:false,
      );
    });
  }
  Future<List<PdfDevicePrint>> retrievePrintingPdfFromDb(rawQuery) async {
    Database db = await initializeRestaurantDb();
    //'SELECT * FROM printers_windows_type WHERE id=$id'
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return PdfDevicePrint(
        id: taskMap[index]['id'],
        url: taskMap[index]['url'],
        name: taskMap[index]['name'],
        model: taskMap[index]['model'],
        location: taskMap[index]['location'],
        comment: taskMap[index]['comment'],
        isDefault: taskMap[index]['isDefault']==1?true:false,
        isAvailable: taskMap[index]['isAvailable']==1?true:false,
      );
    });
  }
  Future<List<ComboItem>> retrieveComboItemFromDb(rawQuery) async{
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return ComboItem.fromMap(taskMap[index]);
    });
  }

  Future<List<Modifier>> retrieveModifierFromDb(rawQuery) async{
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return Modifier.fromMap(taskMap[index]);
    });
  }
  Future<List<SaleItemModifier>> retrieveSaleItemModifierFromDb(rawQuery) async{
    Database db = await initializeRestaurantDb();
    List<Map<String, dynamic>> taskMap = await db.rawQuery(rawQuery);
    return List.generate(taskMap.length, (index) {
      return SaleItemModifier.fromMap(taskMap[index]);
    });
  }

}
