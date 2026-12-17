import 'package:flutter/material.dart';

enum BCPStatus {
  isSafe,
  needHelp,
}

class SafeConfirmModel extends ChangeNotifier {
  String? _userName;
  DateTime? _confirmationTime;
  String? _userLocation; // Optional: If you want to track where they confirmed from
  bool _isSafe; // Explicitly state safety status

  // New properties to potentially handle 'needsHelp' status if this model is dual-purpose
  // Ensure BCPStatus enum is defined elsewhere or define it here if it's specific to this file.
  // For example: enum BCPStatus { isSafe, needsHelp }
  BCPStatus _status; // Use BCPStatus enum
  String? _email;
  String? _message; // The message from NeedHelpPage or "I am safe" message

  SafeConfirmModel({
    String? userName,
    DateTime? confirmationTime,
    String? userLocation,
    required BCPStatus status, // Status is now required
    String? email,
    String? message, // Message for both safe and needs help
  })  : _userName = userName,
        _confirmationTime = confirmationTime,
        _userLocation = userLocation,
        _isSafe =
            (status == BCPStatus.isSafe), // Set _isSafe based on the status enum
        _status = status,
        _email = email,
        _message = message;

  // Getters
  String? get userName => _userName;
  DateTime? get confirmationTime => _confirmationTime;
  String? get userLocation => _userLocation;
  bool get isSafe => _isSafe; // Reflects the status
  BCPStatus get status => _status;
  String? get email => _email;
  String? get message => _message;

  // Setters with notifyListeners()
  set userName(String? value) {
    if (_userName != value) {
      _userName = value;
      notifyListeners();
    }
  }

  set confirmationTime(DateTime? value) {
    if (_confirmationTime != value) {
      _confirmationTime = value;
      notifyListeners();
    }
  }

  set userLocation(String? value) {
    if (_userLocation != value) {
      _userLocation = value;
      notifyListeners();
    }
  }

  // Setter for isSafe (will also update status)
  set isSafe(bool value) {
    if (_isSafe != value) {
      _isSafe = value;
      _status = value
          ? BCPStatus.isSafe
          : BCPStatus.needHelp; // Update status too
      notifyListeners();
    }
  }

  // Setters for new properties
  set status(BCPStatus value) {
    if (_status != value) {
      _status = value;
      _isSafe = (value == BCPStatus.isSafe); // Update isSafe too
      notifyListeners();
    }
  }

  set email(String? value) {
    if (_email != value) {
      _email = value;
      notifyListeners();
    }
  }

  set message(String? value) {
    if (_message != value) {
      _message = value;
      notifyListeners();
    }
  }

  // You might add a method to simulate saving the data
  void confirmSafety({String? name, String? location}) {
    _userName = name ?? _userName;
    _userLocation = location ?? _userLocation;
    _email = email ?? _email;
    _confirmationTime = DateTime.now(); // Set current time upon confirmation
    _isSafe = true; // Ensure they are marked safe
    _status = BCPStatus.isSafe; // Set status to safe
    _message = 'I am safe'; // Default message for direct safety confirmation
    notifyListeners();

    print(
      'Safety Confirmed: $_userName at $_userLocation on $_confirmationTime',
    );
    // In a real app, you would send this data to a backend or local storage.
  }

  // Method to set 'needs help' status
  void requestHelp({String? email, String? helpMessage}) {
    _confirmationTime = DateTime.now();
    _isSafe = false;
    _status = BCPStatus.needHelp;
    _email = email;
    _message = helpMessage;
    notifyListeners();
    print('Help Requested: Email: $_email, Message: $_message');
  }

  @override
  String toString() {
    return 'SafeConfirmationModel(User: $_userName, Time: $_confirmationTime, Location: $_userLocation, Safe: $_isSafe, Status: $_status, Email: $_email, Message: $_message)';
  }
}