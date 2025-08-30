class PigeonUserDetails {
  final String firstName;
  final String lastName;
  final String email;
  final String userId;
  final String displayName; // This field is required in the constructor.

  PigeonUserDetails({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.userId,
    required this.displayName,
  });

  @override
  String toString() {
    return 'PigeonUserDetails(firstName: $firstName, lastName: $lastName, email: $email, userId: $userId, displayName: $displayName)';
  }
}
