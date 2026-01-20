import 'package:flutter/material.dart';
import '/screens/chat_screen.dart';

import 'package:flutter/material.dart';

class AppColors {
  // Primary and accent colors
  static const Color primaryColor = Color(0xFF0D1B2A);    // Very dark, almost-black blue
  static const Color accentColor = Color(0xFF3C99F5);     // A bright, vibrant blue for accents

  // Background and surface colors
  static const Color backgroundColor = Color(0xFF0D1B2A); // The main background
  static const Color appBarColor = Color(0xFF1B263B);     // A slightly lighter shade for the app bar

  // Chat bubble colors
  static const Color senderBubbleColor = Color(0xFF3C99F5);   // Use the accent color for the sender
  static const Color receiverBubbleColor = Color(0xFF415A77); // A muted, grayish-blue for the receiver

  // Text and icon colors
  static const Color primaryTextColor = Colors.white;     // White text is necessary on dark backgrounds
  static const Color secondaryTextColor = Colors.grey;    // Lighter grey for timestamps
  static const Color iconColor = Colors.white;            // Icons on buttons and app bar
}


