import 'package:flutter/material.dart';

class AppConstants {



  static const String appName = "SemGroup";

  // Fixed values
  static const String countryIndia = "India";

  // Validation
  static const int minPasswordLength = 8;
  static const int mobileLength = 10;

  // Roles


 // static const List<String> roles = ["labour", "employee", "transporter", "supervisor", "admin"];
   static const List<String> roles = ["labour", "employee", "transporter", "supervisor", ];


  // Gender
  static const List<String> genders = [
    "MALE",
    "FEMALE",
    "OTHERS",
  ];

  // Location
  static const List<String> states = ["Punjab", "Maharashtra"];

  static const Map<String, List<String>> cities = {
    "Punjab": ["Ludhiana"],
    "Maharashtra": ["Pune"],
  };

}

