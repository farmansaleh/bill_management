/// LuxView app dimensions and spacing constants
/// Optimized for compact, professional UI with consistent spacing
class AppDimensions {
  // Private constructor to prevent instantiation
  AppDimensions._();

  // === COMPACT SPACING SYSTEM ===
  // Reduced spacing for more content density while maintaining readability
  
  // Micro spacing (2-4px) - for tight elements
  static const double spacing2 = 2.0;
  static const double spacing4 = 4.0;
  
  // Small spacing (6-8px) - for related elements
  static const double spacing6 = 6.0;
  static const double spacing8 = 8.0;
  
  // Medium spacing (10-12px) - for grouped elements
  static const double spacing10 = 10.0;
  static const double spacing12 = 12.0;
  
  // Large spacing (14-16px) - for section separation
  static const double spacing14 = 14.0;
  static const double spacing16 = 16.0;
  
  // Extra large spacing (20-24px) - for major sections
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  
  // Section spacing (28-32px) - for screen sections
  static const double spacing28 = 28.0;
  static const double spacing32 = 32.0;

  // === COMPACT PADDING SYSTEM ===
  static const double padding2 = 2.0;
  static const double padding4 = 4.0;
  static const double padding6 = 6.0;
  static const double padding8 = 8.0;
  static const double padding10 = 10.0;
  static const double padding12 = 12.0;
  static const double padding14 = 14.0;
  static const double padding16 = 16.0;
  static const double padding20 = 20.0;
  static const double padding24 = 24.0;

  // === COMPACT MARGIN SYSTEM ===
  static const double margin2 = 2.0;
  static const double margin4 = 4.0;
  static const double margin6 = 6.0;
  static const double margin8 = 8.0;
  static const double margin10 = 10.0;
  static const double margin12 = 12.0;
  static const double margin14 = 14.0;
  static const double margin16 = 16.0;
  static const double margin20 = 20.0;
  static const double margin24 = 24.0;

  // Border Radius
  static const double radius4 = 4.0;
  static const double radius8 = 8.0;
  static const double radius12 = 12.0;
  static const double radius16 = 16.0;
  static const double radius20 = 20.0;
  static const double radius24 = 24.0;
  static const double radius32 = 32.0;
  static const double radiusCircular = 50.0;

  // === ICON SYSTEM ===
  // Consistent icon sizing for different contexts
  static const double iconSize12 = 12.0;  // Micro icons (status indicators)
  static const double iconSize16 = 16.0;  // Small icons (buttons, labels)
  static const double iconSize18 = 18.0;  // Compact icons (list items)
  static const double iconSize20 = 20.0;  // Standard icons (navigation)
  static const double iconSize24 = 24.0;  // Medium icons (cards, headers)
  static const double iconSize28 = 28.0;  // Large icons (feature highlights)
  static const double iconSize32 = 32.0;  // Extra large icons (empty states)
  static const double iconSize40 = 40.0;  // Hero icons (splash, onboarding)
  static const double iconSize48 = 48.0;  // Display icons (avatars)

  // Button Dimensions
  static const double buttonHeight = 48.0;
  static const double buttonHeightSmall = 36.0;
  static const double buttonHeightLarge = 56.0;
  static const double buttonMinWidth = 88.0;
  static const double buttonBorderRadius = 8.0;

  // Input Field Dimensions
  static const double inputHeight = 56.0;
  static const double inputHeightSmall = 48.0;
  static const double inputBorderRadius = 8.0;
  static const double inputBorderWidth = 1.0;

  // === CARD SYSTEM ===
  // Consistent card styling with proper elevation hierarchy
  static const double cardElevation = 2.0;
  static const double cardElevationHover = 4.0;
  static const double cardElevationPressed = 1.0;
  static const double cardBorderRadius = 8.0;
  static const double cardPadding = 12.0;
  static const double cardPaddingSmall = 8.0;
  static const double cardPaddingLarge = 16.0;
  
  // Card spacing between cards
  static const double cardSpacing = 8.0;
  static const double cardSpacingSmall = 6.0;
  static const double cardSpacingLarge = 12.0;

  // App Bar Dimensions
  static const double appBarHeight = 56.0;
  static const double appBarElevation = 0.0;

  // Bottom Navigation Dimensions
  static const double bottomNavHeight = 60.0;
  static const double bottomNavIconSize = 24.0;

  // List Item Dimensions
  static const double listItemHeight = 56.0;
  static const double listItemHeightLarge = 72.0;
  static const double listItemPadding = 16.0;

  // Dialog Dimensions
  static const double dialogMaxWidth = 400.0;
  static const double dialogBorderRadius = 16.0;
  static const double dialogPadding = 24.0;

  // Divider Dimensions
  static const double dividerThickness = 1.0;
  static const double dividerIndent = 16.0;

  // Logo Dimensions
  static const double logoSizeSmall = 32.0;
  static const double logoSizeMedium = 48.0;
  static const double logoSizeLarge = 64.0;
  static const double logoSizeXLarge = 96.0;

  // Splash Screen Dimensions
  static const double splashLogoSize = 120.0;
  static const double splashTitleSpacing = 24.0;

  // Invoice Specific Dimensions
  static const double invoiceHeaderHeight = 80.0;
  static const double invoiceTableRowHeight = 40.0;
  static const double invoiceFooterHeight = 60.0;

  // Dashboard Card Dimensions
  static const double dashboardCardHeight = 120.0;
  static const double dashboardCardWidth = 160.0;

  // Search Bar Dimensions
  static const double searchBarHeight = 48.0;
  static const double searchBarBorderRadius = 24.0;

  // Floating Action Button Dimensions
  static const double fabSize = 56.0;
  static const double fabSizeSmall = 40.0;
  static const double fabSizeLarge = 64.0;

  // Progress Indicator Dimensions
  static const double progressIndicatorSize = 24.0;
  static const double progressIndicatorStrokeWidth = 2.0;

  // Chip Dimensions
  static const double chipHeight = 32.0;
  static const double chipBorderRadius = 16.0;

  // Badge Dimensions
  static const double badgeSize = 16.0;
  static const double badgeBorderRadius = 8.0;

  // Avatar Dimensions
  static const double avatarSizeSmall = 32.0;
  static const double avatarSizeMedium = 40.0;
  static const double avatarSizeLarge = 48.0;

  // Tab Dimensions
  static const double tabHeight = 48.0;
  static const double tabIndicatorHeight = 2.0;

  // Stepper Dimensions
  static const double stepperIconSize = 24.0;
  static const double stepperLineHeight = 2.0;

  // Bottom Sheet Dimensions
  static const double bottomSheetBorderRadius = 16.0;
  static const double bottomSheetMaxHeight = 0.9;

  // Snackbar Dimensions
  static const double snackbarHeight = 48.0;
  static const double snackbarBorderRadius = 4.0;

  // Tooltip Dimensions
  static const double tooltipPadding = 8.0;
  static const double tooltipBorderRadius = 4.0;

  // Screen Breakpoints
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 900.0;
  static const double desktopBreakpoint = 1200.0;

  // Animation Durations (in milliseconds)
  static const int animationDurationFast = 150;
  static const int animationDurationNormal = 300;
  static const int animationDurationSlow = 500;

  // Elevation Levels
  static const double elevation0 = 0.0;
  static const double elevation1 = 1.0;
  static const double elevation2 = 2.0;
  static const double elevation4 = 4.0;
  static const double elevation8 = 8.0;
  static const double elevation16 = 16.0;
}
