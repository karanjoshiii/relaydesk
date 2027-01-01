// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

class RelaydeskColors {
  // Light palette (warm stone + deep teal)
  static const Color bgLight = Color(0xFFFAF9F6);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE5E2DC);
  static const Color inkPrimary = Color(0xFF18181B);
  static const Color inkSecondary = Color(0xFF3F3F46);
  static const Color accent = Color(0xFF0F766E);

  // Dark palette
  static const Color bgDark = Color(0xFF090D11);
  static const Color surfaceDark = Color(0xFF12171D);
  static const Color borderDark = Color(0xFF242C35);
  static const Color inkDarkPrimary = Color(0xFFF4F4F5);
  static const Color inkDarkSecondary = Color(0xFFD4D4D8);

  // Semantic status colors
  static const Color openColor = Color(0xFF0369A1);
  static const Color openBg = Color(0xFFE0F2FE);
  static const Color progressColor = Color(0xFF0F766E);
  static const Color progressBg = Color(0xFFCCFBF1);
  static const Color waitingColor = Color(0xFFB45309);
  static const Color waitingBg = Color(0xFFFEF3C7);
  static const Color resolvedColor = Color(0xFF15803D);
  static const Color resolvedBg = Color(0xFFDCFCE7);
  static const Color urgentColor = Color(0xFFB91C1C);
  static const Color urgentBg = Color(0xFFFEE2E2);
}

class RelaydeskTheme {
  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: RelaydeskColors.bgLight,
      colorScheme: ColorScheme.fromSeed(
        seedColor: RelaydeskColors.accent,
        brightness: Brightness.light,
        surface: RelaydeskColors.surfaceLight,
      ),
    );
    return base.copyWith(
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
        bodyColor: RelaydeskColors.inkPrimary,
        displayColor: RelaydeskColors.inkPrimary,
      ),
      cardTheme: CardThemeData(
        color: RelaydeskColors.surfaceLight,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: RelaydeskColors.borderLight),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: RelaydeskColors.surfaceLight,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: RelaydeskColors.borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: RelaydeskColors.borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: RelaydeskColors.accent,
            width: 1.5,
          ),
        ),
      ),
    );
  }

  static ThemeData dark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: RelaydeskColors.bgDark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF2DD4BF),
        brightness: Brightness.dark,
        surface: RelaydeskColors.surfaceDark,
      ),
    );
    return base.copyWith(
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
        bodyColor: RelaydeskColors.inkDarkPrimary,
        displayColor: RelaydeskColors.inkDarkPrimary,
      ),
      cardTheme: CardThemeData(
        color: RelaydeskColors.surfaceDark,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: RelaydeskColors.borderDark),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: RelaydeskColors.surfaceDark,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: RelaydeskColors.borderDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: RelaydeskColors.borderDark),
        ),
      ),
    );
  }

  static TextStyle mono(BuildContext context, {double fontSize = 12}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      color: isDark
          ? RelaydeskColors.inkDarkSecondary
          : RelaydeskColors.inkSecondary,
    );
  }

  static Color secondaryText(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? RelaydeskColors.inkDarkSecondary
        : RelaydeskColors.inkSecondary;
  }

  static Color borderColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? RelaydeskColors.borderDark
        : RelaydeskColors.borderLight;
  }

  static String formatRelative(DateTime dt) {
    final diff = DateTime.now().toUtc().difference(dt.toUtc());
    if (diff.inSeconds < 60) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  static String formatSlaRemaining(SupportTicket t) {
    if (t.status == TicketStatus.resolved || t.status == TicketStatus.closed) {
      return 'SLA met';
    }
    final diff = t.slaDueAt.toUtc().difference(DateTime.now().toUtc());
    if (diff.isNegative) {
      final mins = diff.inMinutes.abs();
      return mins >= 60 ? 'Breached ${(mins / 60).floor()}h' : 'Breached ${mins}m';
    }
    if (diff.inMinutes < 60) return '${diff.inMinutes}m left';
    return '${diff.inHours}h left';
  }

  static String statusLabel(TicketStatus status) {
    switch (status) {
      case TicketStatus.open:
        return 'Open';
      case TicketStatus.inProgress:
        return 'In Progress';
      case TicketStatus.waitingOnCustomer:
        return 'Waiting on Customer';
      case TicketStatus.resolved:
        return 'Resolved';
      case TicketStatus.closed:
        return 'Closed';
    }
  }

  static String priorityLabel(TicketPriority priority) {
    switch (priority) {
      case TicketPriority.low:
        return 'Low';
      case TicketPriority.medium:
        return 'Medium';
      case TicketPriority.high:
        return 'High';
      case TicketPriority.urgent:
        return 'Urgent';
    }
  }
}
