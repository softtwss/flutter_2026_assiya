import 'package:flutter/material.dart';

import '../user.dart';

class UserAddressDetails extends StatelessWidget {
  const UserAddressDetails({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.location_city),
          title: Text(user.address.city),
          subtitle: Text(
            '${user.address.street}, '
            '${user.address.suite}, '
            '${user.address.zipcode}',
          ),
        ),
        ListTile(
          leading: const Icon(Icons.map),
          title: Text(
            '${user.address.geo.lat}, '
            '${user.address.geo.lng}',
          ),
          subtitle: const Text('Coordinates'),
        ),
        ListTile(
          leading: const Icon(Icons.business),
          title: Text(user.company.name),
          subtitle: Text(user.company.catchPhrase),
        ),
      ],
    );
  }
}
