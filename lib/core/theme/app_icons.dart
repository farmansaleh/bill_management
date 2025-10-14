import 'package:flutter/material.dart';
import 'app_dimensions.dart';

/// LuxView app icon constants for consistent iconography
/// Provides semantic icon definitions with proper sizing
class AppIcons {
  // Private constructor to prevent instantiation
  AppIcons._();

  // === NAVIGATION ICONS ===
  static const IconData dashboard = Icons.dashboard_outlined;
  static const IconData dashboardFilled = Icons.dashboard;
  static const IconData customers = Icons.people_outline;
  static const IconData customersFilled = Icons.people;
  static const IconData products = Icons.inventory_2_outlined;
  static const IconData productsFilled = Icons.inventory_2;
  static const IconData invoices = Icons.receipt_outlined;
  static const IconData invoicesFilled = Icons.receipt;
  static const IconData reports = Icons.bar_chart_outlined;
  static const IconData reportsFilled = Icons.bar_chart;

  // === ACTION ICONS ===
  static const IconData add = Icons.add;
  static const IconData edit = Icons.edit_outlined;
  static const IconData editFilled = Icons.edit;
  static const IconData delete = Icons.delete_outline;
  static const IconData deleteFilled = Icons.delete;
  static const IconData save = Icons.save_outlined;
  static const IconData saveFilled = Icons.save;
  static const IconData cancel = Icons.close;
  static const IconData confirm = Icons.check;
  static const IconData search = Icons.search;
  static const IconData filter = Icons.filter_list;
  static const IconData sort = Icons.sort;
  static const IconData refresh = Icons.refresh;

  // === CUSTOMER ICONS ===
  static const IconData customer = Icons.person_outline;
  static const IconData customerFilled = Icons.person;
  static const IconData customerAdd = Icons.person_add;
  static const IconData customerEdit = Icons.edit;
  static const IconData customerDelete = Icons.person_remove;
  static const IconData contact = Icons.contact_phone;
  static const IconData email = Icons.email_outlined;
  static const IconData phone = Icons.phone;
  static const IconData address = Icons.location_on;

  // === PRODUCT ICONS ===
  static const IconData product = Icons.inventory_outlined;
  static const IconData productFilled = Icons.inventory;
  static const IconData productAdd = Icons.add_box;
  static const IconData productEdit = Icons.edit_note;
  static const IconData productDelete = Icons.delete_forever;
  static const IconData category = Icons.category;
  static const IconData stock = Icons.warehouse;

  // === INVOICE ICONS ===
  static const IconData invoice = Icons.receipt_long_outlined;
  static const IconData invoiceFilled = Icons.receipt_long;
  static const IconData invoiceAdd = Icons.add_circle_outline;
  static const IconData invoiceEdit = Icons.edit_note;
  static const IconData invoiceDelete = Icons.delete_sweep;
  static const IconData invoiceView = Icons.visibility;
  static const IconData invoicePrint = Icons.print;
  static const IconData invoiceDownload = Icons.download;
  static const IconData invoiceShare = Icons.share;
  static const IconData invoiceSend = Icons.send;
  static const IconData invoiceCopy = Icons.copy;
  static const IconData invoiceDuplicate = Icons.content_copy;

  // === PAYMENT ICONS ===
  static const IconData payment = Icons.payment;
  static const IconData paymentPending = Icons.schedule;
  static const IconData paymentPaid = Icons.check_circle;
  static const IconData paymentOverdue = Icons.warning;
  static const IconData paymentMethod = Icons.credit_card;
  static const IconData paymentCash = Icons.money;
  static const IconData paymentBank = Icons.account_balance;

  // === STATUS ICONS ===
  static const IconData statusActive = Icons.check_circle_outline;
  static const IconData statusActiveFilled = Icons.check_circle;
  static const IconData statusInactive = Icons.cancel_outlined;
  static const IconData statusInactiveFilled = Icons.cancel;
  static const IconData statusPending = Icons.schedule;
  static const IconData statusCompleted = Icons.done;
  static const IconData statusError = Icons.error_outline;
  static const IconData statusWarning = Icons.warning_outlined;
  static const IconData statusInfo = Icons.info_outline;

  // === NAVIGATION ICONS ===
  static const IconData back = Icons.arrow_back;
  static const IconData forward = Icons.arrow_forward;
  static const IconData up = Icons.keyboard_arrow_up;
  static const IconData down = Icons.keyboard_arrow_down;
  static const IconData left = Icons.keyboard_arrow_left;
  static const IconData right = Icons.keyboard_arrow_right;
  static const IconData menu = Icons.menu;
  static const IconData more = Icons.more_vert;
  static const IconData moreHorizontal = Icons.more_horiz;

  // === CONTENT ICONS ===
  static const IconData notes = Icons.note_outlined;
  static const IconData notesFilled = Icons.note;
  static const IconData description = Icons.description_outlined;
  static const IconData descriptionFilled = Icons.description;
  static const IconData attachment = Icons.attach_file;
  static const IconData image = Icons.image_outlined;
  static const IconData imageFilled = Icons.image;
  static const IconData file = Icons.insert_drive_file;
  static const IconData folder = Icons.folder_outlined;
  static const IconData folderFilled = Icons.folder;

  // === BUSINESS ICONS ===
  static const IconData business = Icons.business;
  static const IconData company = Icons.business_center;
  static const IconData settings = Icons.settings_outlined;
  static const IconData settingsFilled = Icons.settings;
  static const IconData profile = Icons.account_circle_outlined;
  static const IconData profileFilled = Icons.account_circle;
  static const IconData analytics = Icons.analytics;
  static const IconData chart = Icons.show_chart;
  static const IconData graph = Icons.trending_up;

  // === UTILITY ICONS ===
  static const IconData help = Icons.help_outline;
  static const IconData helpFilled = Icons.help;
  static const IconData info = Icons.info_outline;
  static const IconData infoFilled = Icons.info;
  static const IconData question = Icons.help_outline;
  static const IconData support = Icons.support_agent;
  static const IconData feedback = Icons.feedback_outlined;
  static const IconData feedbackFilled = Icons.feedback;

  // === DATE & TIME ICONS ===
  static const IconData calendar = Icons.calendar_today;
  static const IconData date = Icons.event;
  static const IconData time = Icons.access_time;
  static const IconData clock = Icons.schedule;
  static const IconData timer = Icons.timer;

  // === COMMUNICATION ICONS ===
  static const IconData message = Icons.message_outlined;
  static const IconData messageFilled = Icons.message;
  static const IconData notification = Icons.notifications_outlined;
  static const IconData notificationFilled = Icons.notifications;
  static const IconData emailSend = Icons.send;
  static const IconData emailReceive = Icons.inbox;

  // === SECURITY ICONS ===
  static const IconData lock = Icons.lock_outline;
  static const IconData lockFilled = Icons.lock;
  static const IconData unlock = Icons.lock_open;
  static const IconData key = Icons.vpn_key;
  static const IconData security = Icons.security;
  static const IconData privacy = Icons.privacy_tip;

  // === DATA ICONS ===
  static const IconData database = Icons.storage;
  static const IconData backup = Icons.backup;
  static const IconData restore = Icons.restore;
  static const IconData export = Icons.file_download;
  static const IconData import = Icons.file_upload;
  static const IconData sync = Icons.sync;
  static const IconData cloud = Icons.cloud;
  static const IconData cloudUpload = Icons.cloud_upload;
  static const IconData cloudDownload = Icons.cloud_download;

  // === ALUMINUM FABRICATION SPECIFIC ICONS ===
  static const IconData window = Icons.window;
  static const IconData door = Icons.door_front_door;
  static const IconData frame = Icons.crop_square;
  static const IconData glass = Icons.visibility;
  static const IconData metal = Icons.construction;
  static const IconData measurement = Icons.straighten;
  static const IconData cut = Icons.content_cut;
  static const IconData weld = Icons.build;
  static const IconData install = Icons.handyman;
  static const IconData specification = Icons.list_alt;
  static const IconData total = Icons.calculate;

  // === ICON SIZING HELPERS ===
  static Icon getIcon(IconData icon, {double? size, Color? color}) {
    return Icon(
      icon,
      size: size ?? AppDimensions.iconSize20,
      color: color,
    );
  }

  static Widget getSmallIcon(IconData icon, {Color? color}) {
    return Icon(
      icon,
      size: AppDimensions.iconSize16,
      color: color,
    );
  }

  static Widget getMediumIcon(IconData icon, {Color? color}) {
    return Icon(
      icon,
      size: AppDimensions.iconSize24,
      color: color,
    );
  }

  static Widget getLargeIcon(IconData icon, {Color? color}) {
    return Icon(
      icon,
      size: AppDimensions.iconSize32,
      color: color,
    );
  }

  // === ICON BUTTON HELPERS ===
  static Widget getIconButton({
    required IconData icon,
    required VoidCallback onPressed,
    String? tooltip,
    double? size,
    Color? color,
  }) {
    return IconButton(
      icon: Icon(icon, size: size ?? AppDimensions.iconSize20, color: color),
      onPressed: onPressed,
      tooltip: tooltip,
    );
  }

  static Widget getSmallIconButton({
    required IconData icon,
    required VoidCallback onPressed,
    String? tooltip,
    Color? color,
  }) {
    return IconButton(
      icon: Icon(icon, size: AppDimensions.iconSize16, color: color),
      onPressed: onPressed,
      tooltip: tooltip,
    );
  }

  static Widget getLargeIconButton({
    required IconData icon,
    required VoidCallback onPressed,
    String? tooltip,
    Color? color,
  }) {
    return IconButton(
      icon: Icon(icon, size: AppDimensions.iconSize28, color: color),
      onPressed: onPressed,
      tooltip: tooltip,
    );
  }
}
