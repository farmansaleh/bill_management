/// Application-wide constants for the LuxView Billing app
class AppConstants {
  // App Information
  static const String appName = 'LuxView Billing';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Aluminum Fabrication Billing System';
  // Company Information
  static const String companyName = 'LuxView Window System';
  static const String companyLegalName = 'Your Legal Business Name';
  static const String companyTagline = 'Your Business Tagline';
  static const String companyDescription = 'Your Business Description';
  
  // Company Contact Information
  static const String companyEmail = 'your@email.com';
  static const String companyPhone = 'Your Phone Number';
  static const String companyWebsite = 'www.yourcompany.com';
  
  // Company Address
  static const String companyAddress = 'Your Business Address';
  static const String companyCity = 'Your City';
  static const String companyState = 'Your State';
  static const String companyZipCode = '12345';
  static const String companyCountry = 'Your Country';
  
  // Business Details
  static const String companyTaxId = 'Your Tax ID';
  static const String companyRegistrationNumber = 'Your Registration Number';
  static const String companyBankName = 'Your Bank Name';
  static const String companyBankAccount = 'Your Bank Account';
  static const String companyBankRouting = 'Your Bank Routing';
  
  // Business Terms
  static const String companyTermsAndConditions = 'Your Terms and Conditions';
  static const String companyPrivacyPolicy = 'Your Privacy Policy';
  static const String companyInvoiceFooter = 'Thank you for your business!';
  
  // Default Values
  static const int defaultPaymentTerms = 30; // days
  static const double defaultTaxRate = 0.0; // percent
  static const String defaultCurrency = 'USD';
  static const String defaultCurrencySymbol = '\$';
  
  // Invoice Settings
  static const String invoicePrefix = 'INV';
  static const int invoiceNumberLength = 6;
  static const String invoiceNumberFormat = 'INV-XXXXXX';
  
  // Date Formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String dateFormatLong = 'MMM dd, yyyy';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  static const String timeFormat = 'HH:mm';
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Validation Limits
  static const int nameMinLength = 2;
  static const int nameMaxLength = 100;
  static const int descriptionMaxLength = 500;
  static const int notesMaxLength = 1000;
  static const int addressMaxLength = 200;
  
  // Number Formats
  static const int currencyDecimals = 2;
  static const int quantityDecimals = 2;
  static const int percentageDecimals = 1;
  
  // File Settings
  static const int maxFileSize = 10 * 1024 * 1024; // 10 MB
  static const List<String> allowedImageExtensions = ['jpg', 'jpeg', 'png', 'gif'];
  static const List<String> allowedDocumentExtensions = ['pdf', 'doc', 'docx'];
  
  // Backup Settings
  static const String backupFileExtension = '.json';
  static const String backupFolderName = 'LuxViewBackups';
  
  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration normalAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  
  // Snackbar Durations
  static const Duration snackbarShortDuration = Duration(seconds: 2);
  static const Duration snackbarNormalDuration = Duration(seconds: 3);
  static const Duration snackbarLongDuration = Duration(seconds: 5);
  
  // Cache Durations
  static const Duration shortCacheDuration = Duration(minutes: 5);
  static const Duration normalCacheDuration = Duration(hours: 1);
  static const Duration longCacheDuration = Duration(days: 1);
  
  // Business Rules
  static const double minInvoiceAmount = 0.01;
  static const double maxInvoiceAmount = 999999999.99;
  static const double minTaxRate = 0.0;
  static const double maxTaxRate = 100.0;
  static const double minDiscountRate = 0.0;
  static const double maxDiscountRate = 100.0;
  
  // Payment Terms Options (in days)
  static const List<int> paymentTermsOptions = [
    7,   // 1 week
    14,  // 2 weeks
    30,  // 1 month
    60,  // 2 months
    90,  // 3 months
  ];
  
  // Payment Terms Labels
  static const Map<int, String> paymentTermsLabels = {
    7: 'Net 7 days',
    14: 'Net 14 days',
    30: 'Net 30 days',
    60: 'Net 60 days',
    90: 'Net 90 days',
  };
  
  // Tax Rate Options
  static const List<double> taxRateOptions = [
    0.0,
    5.0,
    7.5,
    10.0,
    13.0,
    15.0,
  ];
  
  // Contact Import Settings
  static const int maxContactsToImport = 100;
  
  // Search Settings
  static const int minSearchLength = 2;
  static const Duration searchDebounce = Duration(milliseconds: 500);
  
  // PDF Settings
  static const String pdfAuthor = 'LuxView Billing';
  static const String pdfCreator = 'LuxView Billing App';
  static const String pdfSubject = 'Invoice';
  
  // Email Settings
  static const String supportEmail = 'support@luxview.com';
  static const String invoiceEmailSubject = 'Invoice from LuxView';
  
  // URLs
  static const String privacyPolicyUrl = 'https://luxview.com/privacy';
  static const String termsOfServiceUrl = 'https://luxview.com/terms';
  static const String supportUrl = 'https://luxview.com/support';
  static const String websiteUrl = 'https://luxview.com';
  
  // Share Text
  static const String shareInvoiceText = 'Please find your invoice attached.';
  static const String shareAppText = 'Check out LuxView Billing app!';
  
  // Error Messages
  static const String networkErrorMessage = 'Network error. Please check your connection.';
  static const String unknownErrorMessage = 'An unexpected error occurred.';
  static const String dataNotFoundMessage = 'Data not found.';
  static const String permissionDeniedMessage = 'Permission denied.';
  
  // Success Messages
  static const String savedSuccessMessage = 'Saved successfully';
  static const String deletedSuccessMessage = 'Deleted successfully';
  static const String updatedSuccessMessage = 'Updated successfully';
  static const String createdSuccessMessage = 'Created successfully';
  
  // Confirmation Messages
  static const String deleteConfirmMessage = 'Are you sure you want to delete this item?';
  static const String cancelConfirmMessage = 'Are you sure you want to cancel? Unsaved changes will be lost.';
  
  // Empty State Messages
  static const String noInvoicesMessage = 'No invoices found';
  static const String noCustomersMessage = 'No customers found';
  static const String noProductsMessage = 'No products found';
  static const String noDataMessage = 'No data available';
  
  // Regex Patterns
  static const String emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const String phonePattern = r'^\d{7,15}$';
  static const String zipCodePattern = r'^\d{5}(-\d{4})?$';
  static const String taxIdPattern = r'^\d{9}$';
  
  // Locale Settings
  static const String defaultLocale = 'en_US';
  static const List<String> supportedLocales = ['en_US'];
  
  // Theme Settings
  static const String lightThemeKey = 'light';
  static const String darkThemeKey = 'dark';
  static const String systemThemeKey = 'system';
  
  // Storage Keys
  static const String themePreferenceKey = 'theme_preference';
  static const String languagePreferenceKey = 'language_preference';
  static const String onboardingCompleteKey = 'onboarding_complete';
  static const String lastBackupDateKey = 'last_backup_date';
  
  // Feature Flags
  static const bool enableAnalytics = false;
  static const bool enableCrashReporting = false;
  static const bool enableCloudSync = false;
  static const bool enableMultiCurrency = false;
  static const bool enableRecurringInvoices = false;
  
  // Debug Settings
  static const bool debugMode = false;
  static const bool showDebugBanner = false;
}


