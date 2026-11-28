// The product's name, version and colours, in one place. The release workflow stamps the version
// with --dart-define=APP_VERSION=x.y.z; a local build shows the version in pubspec.yaml.
import 'package:flutter/material.dart';

const appName = 'Slope Calculator';
const appTagline = 'Slope, gradient and chainage levels';
const appPublisher = 'SurveyX Digital';
const appVersion = String.fromEnvironment('APP_VERSION', defaultValue: '1.1.0');
const websiteUrl = 'https://www.surveyxdigital.com';

/// The SurveyX Digital colours, the same as Excel to KML and Traverse & Level: dark teal with
/// high-visibility yellow.
abstract final class BrandColors {
  static const navy = Color(0xFF0B2A35);
  static const navyLight = Color(0xFF1D4E5E);
  static const gold = Color(0xFFFFD100);
  static const goldLight = Color(0xFFFCD34D);
}
