import 'package:flutter/foundation.dart'; // For ChangeNotifier

class NeedHelpModel extends ChangeNotifier {
  String? _userName;
  // Removed: String? _userEmail; // Remove this property
  String? _helpType;
  String? _message;
  String? _userLocation;
  DateTime? _requestTime;

  String? get userName => _userName;
  // Removed: String? get userEmail => _userEmail; // Remove this getter
  String? get helpType => _helpType;
  String? get message => _message;
  String? get userLocation => _userLocation;
  DateTime? get requestTime => _requestTime;

  void requestHelp({
    required String name,
    // Removed: required String? email, // Remove email parameter
    required String type,
    String? details,
    required String location,
  }) {
    _userName = name;
    // Removed: _userEmail = email; // Remove assignment
    _helpType = type;
    _message = details;
    _userLocation = location;
    _requestTime = DateTime.now();
    notifyListeners();

    // Updated print statement (no email)
    print('Help request submitted: Name: $_userName, Type: $_helpType, Location: $_userLocation, Message: $_message, Time: $_requestTime');
  }

  void reset() {
    _userName = null;
    // Removed: _userEmail = null; // Remove reset for email
    _helpType = null;
    _message = null;
    _userLocation = null;
    _requestTime = null;
    notifyListeners();
  }
}