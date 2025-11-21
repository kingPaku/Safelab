import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/auth/firebase_auth/auth_util.dart';

/// custom function
String? compareEncryptedValues(
  String? encryptedValueA,
  String? encryptedValueB,
  String? operation,
) {
  // encryptedValueA : String  encryptedValueB : String  operation : String (>, <, =, etc.)  Retour : String
  if (encryptedValueA == null || encryptedValueB == null || operation == null) {
    return null;
  }

  // Decrypt the values (dummy decryption for illustration)
  String decryptedValueA = utf8.decode(base64.decode(encryptedValueA));
  String decryptedValueB = utf8.decode(base64.decode(encryptedValueB));

  // Compare based on the operation
  switch (operation) {
    case '>':
      return decryptedValueA.compareTo(decryptedValueB) > 0 ? 'true' : 'false';
    case '<':
      return decryptedValueA.compareTo(decryptedValueB) < 0 ? 'true' : 'false';
    case '=':
      return decryptedValueA.compareTo(decryptedValueB) == 0 ? 'true' : 'false';
    default:
      return null;
  }
}
