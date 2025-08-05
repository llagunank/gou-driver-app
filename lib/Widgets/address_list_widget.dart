import 'package:gou/Widgets/my_text.dart';
import 'package:gou/constants/color.dart';
import 'package:gou/models/address.dart';
import 'package:flutter/material.dart';

class AddressList extends StatefulWidget {
  final List<Address> initialAddresses;

  const AddressList({super.key, required this.initialAddresses});

  @override
  State<AddressList> createState() => _AddressListState();
}

class _AddressListState extends State<AddressList> {
  late List<Address> addresses;

  @override
  void initState() {
    super.initState();
    addresses = List.from(widget.initialAddresses);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: addresses.length,
          separatorBuilder: (_, __) => Container(height: 5, color: kGreyColor.withValues(alpha: 0.05)),
          itemBuilder: (context, index) {
            final address = addresses[index];
            return ListTile(
              leading: Icon(Icons.location_on),
              title: MyText(text: address.title),
              onTap: () {
                // ScaffoldMessenger.of(context).showSnackBar(
                //   SnackBar(content: Text('Seleccionaste: ${address.title}')),
                // );
              },
            );
          },
        ),
      ],
    );
  }
}
