import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// every screen already imports this file, so exporting the hover card here
// means no screen needs a new import for it
export 'hover_card.dart';

const Color primaryColor = Color(0xFF1E5B45); // forest green
const Color secondaryColor = Color(
  0xFF9A7424,
); // deep gold for Cancel / Check Out
const Color accentColor = Color(0xFFC8A24A); // soft gold highlights
const Color creamColor = Color(0xFFF7F5EF); // page background
const Color lineColor = Color(0xFFE3DFD3); // thin card borders
const Color inkColor = Color(0xFF1C2B24); // main text

// serif style used for headings
TextStyle headingStyle({double size = 20}) => GoogleFonts.fraunces(
  fontSize: size,
  fontWeight: FontWeight.w600,
  color: primaryColor,
);
