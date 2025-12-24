class SingleUser {
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final Address address;

  SingleUser({
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.address,
  });
}

class Address {
  final String street;
  final String suite;
  final String city;
  final String zipcode;

  Address({
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
  });
}
