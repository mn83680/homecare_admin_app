// lib/user_management/domain/entities/user_entity.dart


class UserEntity {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String role;
  final String payment;
  final bool active;

  const UserEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.role,
    required this.payment,
    required this.active,
  });

  @override
  String toString() => 'UserEntity{id: $id, firstName: $firstName, lastName: $lastName, email: $email, phone: $phone, role: $role, payment: $payment, active: $active}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is UserEntity &&
              runtimeType == other.runtimeType &&
              id == other.id &&
              firstName == other.firstName &&
              lastName == other.lastName &&
              email == other.email &&
              phone == other.phone &&
              role == other.role &&
              payment == other.payment &&
              active == other.active;

  @override
  int get hashCode =>
      id.hashCode ^
      firstName.hashCode ^
      lastName.hashCode ^
      email.hashCode ^
      phone.hashCode ^
      role.hashCode ^
      payment.hashCode ^
      active.hashCode;
}