import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTypo {
  // displaySmall · Big Shoulders 800 · 40/40 · majuscules
  static TextStyle displaySmall = GoogleFonts.bigShoulders(
    fontSize: 40,
    fontWeight: FontWeight.w800,
    height: 40 / 40, // = 1.0
  );

  // headlineSmall · Big Shoulders 800 · 24/26 · majuscules (titres de section)
  static TextStyle headlineSmall = GoogleFonts.bigShoulders(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    height: 26 / 24, // ≈ 1.08
  );

  // titleMedium · DM Sans 700 · 17/22
  static TextStyle titleMedium = GoogleFonts.dmSans(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    height: 22 / 17, // ≈ 1.29
  );

  // bodyMedium · DM Sans 400 · 15/22
  static TextStyle bodyMedium = GoogleFonts.dmSans(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 22 / 15, // ≈ 1.47
  );

  // labelLarge · DM Sans · 13/18 (métadonnées)
  static TextStyle labelLarge = GoogleFonts.dmSans(
    fontSize: 13,
    fontWeight: FontWeight.w500, // Medium par défaut pour un label
    height: 18 / 13, // ≈ 1.38
  );

  // labelSmall · DM Sans · 11/16 (attribution TMDB)
  static TextStyle labelSmall = GoogleFonts.dmSans(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    height: 16 / 11, // ≈ 1.45
  );
}
