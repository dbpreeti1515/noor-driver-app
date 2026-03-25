import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';

class Validator {
  // VALIDATE EMAIL
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.tr.validationenteremail;
    }
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return !regex.hasMatch(value) ? L10n.tr.validationvalidemail : null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.tr.validationenterpassword;
    }
    return _passwordRequirements(value);
  }

  static String? validateNewPassword(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.tr.validationcreateNewPassword;
    }
    return _passwordRequirements(value);
  }

  static String? _passwordRequirements(String value) {
    if (value.length < 8) {
      return L10n.tr.validationpasswordlength;
    } else if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
      return L10n.tr.validationpassworduppercase;
    } else if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) {
      return L10n.tr.validationpasswordlowercase;
    } else if (!RegExp(r'(?=.*[0-9])').hasMatch(value)) {
      return L10n.tr.validationpasswordnumber;
    } else if (!RegExp(
      r'(?=.*[~`!@#$%^&*()\-_+={}\[\]|\\:;"\<>,./?])',
    ).hasMatch(value)) {
      return L10n.tr.validationpasswordspecialchar;
    }
    return null;
  }

  static String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.validationenterfullname;
    }
    if (!RegExp(r'^[a-zA-Z\s]{2,50}$').hasMatch(value.trim())) {
      return L10n.tr.validationfullnameinvalid;
    }
    return null;
  }

  static String? validateContactNo(String? value) {
    if (value!.isEmpty || value.length < 10 || value.length > 20) {
      return L10n.tr.validationentercontactno;
    }
    return null;
  }

  static String? validateConfirmPassword({
    required String? value,
    required String valController,
  }) {
    if (value == null || value.isEmpty) {
      return L10n.tr.validationconfirmpassword;
    }
    if (value != valController) {
      return L10n.tr.validationpasswordsnotmatch;
    }
    return null;
  }

  static String? validateOtp(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.validationenterotp;
    } else if (value.length != 4) {
      return L10n.tr.validationotplength;
    } else if (!RegExp(r'^\d{4}$').hasMatch(value)) {
      return L10n.tr.validationotponlynumbers;
    }
    return null;
  }

  static String? nullValidator(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.tr.validationfieldempty;
    }
    return null;
  }

  static String? helpSupport(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.validationfieldempty;
    }
    return null;
  }
}
