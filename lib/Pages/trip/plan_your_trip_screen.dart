import 'package:gou/Pages/map/map_location_screen.dart';
import 'package:gou/Widgets/address_from_search_widget.dart';
import 'package:gou/Widgets/address_list_widget.dart';
import 'package:gou/Widgets/address_to_search_widget.dart';
import 'package:gou/Widgets/my_button.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/Widgets/simple_app_bar.dart';
import 'package:gou/Widgets/simple_toggle_buttons.dart';
import 'package:gou/constants/color.dart';
import 'package:gou/models/address.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class PlanYourTripScreen extends StatefulWidget {
  @override
  State<PlanYourTripScreen> createState() => _PlanYourTripScreenState();
}

class _PlanYourTripScreenState extends State<PlanYourTripScreen> {
  String selectedTraveler = 'Para mi';
  String selectedTime = 'Viajar ahora';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: simpleAppBar(
        title: 'Planifique su viaje',
        titleWeight: FontWeight.w700,
        isDark: false,
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Material(
                color: Colors.transparent,
                child: Row(
                  children: [
                    InkWell(
                      // borderRadius: BorderRadius.circular(16),
                      onTap: () => _showTripNowOptions(context),
                      splashColor: kPrimaryColor.withValues(
                        alpha: 0.1,
                      ), // Personaliza el efecto
                      child: Ink(
                        decoration: BoxDecoration(
                          color: kSecondaryColor2,
                          borderRadius: BorderRadius.circular(26),
                          border: Border.all(color: kSecondaryColor2),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.watch_later_rounded,
                              size: 20,
                              color: kBlackColor2,
                            ),
                            SizedBox(width: 10),
                            MyText(
                              size: 14,
                              text: selectedTime,
                              letterSpacing: 0.4,
                              weight: FontWeight.w600,
                              color: kBlackColor2,
                            ),
                            SizedBox(width: 10),
                            Icon(
                              Icons.keyboard_arrow_down,
                              size: 20,
                              color: kBlackColor2,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => _showForMeOptions(context),
                      splashColor: kPrimaryColor.withValues(
                        alpha: 0.1,
                      ), // Personaliza el efecto
                      child: Ink(
                        decoration: BoxDecoration(
                          color: kSecondaryColor2,
                          borderRadius: BorderRadius.circular(26),
                          border: Border.all(color: kSecondaryColor2),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.person, size: 20, color: kBlackColor2),
                            SizedBox(width: 10),
                            MyText(
                              size: 14,
                              text: selectedTraveler,
                              letterSpacing: 0.4,
                              weight: FontWeight.w600,
                              color: kBlackColor2,
                            ),
                            SizedBox(width: 10),
                            Icon(
                              Icons.keyboard_arrow_down,
                              size: 20,
                              color: kBlackColor2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Location input fields
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: AddressFromField()),
                      IconButton(
                        icon: Icon(
                          Icons.location_on,
                          size: 26,
                          color: kBlackColor2,
                        ),
                        onPressed: () {
                          Get.to(() => MapLocationScreen());
                        },
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: AddressToField()),
                      IconButton(
                        icon: Icon(
                          Icons.location_on,
                          size: 26,
                          color: kBlackColor2,
                        ),
                        onPressed: () {
                          Get.to(() => MapLocationScreen());
                        },
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Divider(),
            Container(height: 10, color: kGreyColor.withValues(alpha: 0.05)),
            // Saved places
            AddressList(
              initialAddresses: [
                Address(title: 'Zequeira e/ Cruz del Padre y Consejero Arango, Cerro, La Habana'),
                Address(title: 'Avenida 1ra e/ 24 y 26, Playa, La Habana'),
                Address(title: 'Avenida 83 e/ 156 y 158, La Lisa, La Habana'),
              ],
            ),
            Container(height: 10, color: kGreyColor.withValues(alpha: 0.05)),
          ],
        ),
      ),
    );
  }

  void _showForMeOptions(BuildContext context) async {
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8.0)),
      ),
      builder: (context) => _buildForMeContent(),
    );
    if (result != null) {
      setState(() {
        selectedTraveler = result;
      });
    }
  }

  void _showTripNowOptions(BuildContext context) async {
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8.0)),
      ),
      builder: (context) => _buildTripNowContent(),
    );

    if (result != null) {
      setState(() {
        selectedTime = result;
      });
    }
  }

  Widget _buildForMeContent() {
    String? selectedOption;

    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyText(
                    text: 'Seleccionar viajero',
                    size: 20,
                    weight: FontWeight.bold,
                    color: kBlackColor2,
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              SizedBox(height: 16),
              _buildOptionTile(
                context,
                Icons.account_circle_outlined,
                'Para mi',
                'El viaje es para mi',
                // selectedOption == '1',
                selectedOption,
                () => setState(() => selectedOption = 'Para mi'),
              ),
              _buildOptionTile(
                context,
                Icons.person,
                'Danilo',
                '54876521',
                // selectedOption == '2',
                selectedOption,
                () => setState(() => selectedOption = 'Danilo'),
              ),
              _buildOptionTile(
                context,
                Icons.person,
                'Lisandra',
                '53981578',
                // selectedOption == '3',
                selectedOption,
                () => setState(() => selectedOption = 'Lisandra'),
              ),
              _buildAddContact(
                context,
                Icons.person_add,
                'Nuevo contacto',
                'Adicionar un nuevo contacto',
                selectedOption == '4',
                () => setState(() => selectedOption = 'Nuevo contacto'),
              ),
              SizedBox(height: 20),
              MyButton(
                buttonText: 'Siguiente',
                onTap: () {
                  if (selectedOption != null) {
                    Navigator.pop(context, selectedOption);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Seleccione un viajero')),
                    );
                  }
                },
              ),

              SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTripNowContent() {
    String? selectedOption;

    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyText(
                    text: '¿Cuándo desea viajar?',
                    size: 20,
                    weight: FontWeight.bold,
                    color: kBlackColor2,
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              SizedBox(height: 16),
              _buildOptionTile(
                context,
                Icons.watch_later_outlined,
                'Viajar ahora',
                'Iniciar viaje inmediatamente',
                // selectedOption == 'Viajar ahora',
                selectedOption,
                () => setState(() => selectedOption = 'Viajar ahora'),
              ),
              _buildOptionTile(
                context,
                Icons.schedule,
                'Programar',
                'Reservar para después',
                // selectedOption == 'Programar',
                selectedOption,
                () => setState(() => selectedOption = 'Programar'),
              ),
              SizedBox(height: 20),
              MyButton(
                buttonText: 'Siguiente',
                onTap: () {
                  if (selectedOption != null) {
                    Navigator.pop(context, selectedOption);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Seleccione una opción')),
                    );
                  }
                },
              ),

              SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOptionTile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    // bool isSelected,
    String? selectedOption,
    VoidCallback onSelect,
  ) {
    final names = title.split(' ');
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: kSecondaryColor2.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(8),
        ),
        child:
            title == 'Para mi'
                ? Icon(icon, color: kBlackColor2)
                : CircleAvatar(
                  backgroundColor: kCompleteStatusColor.withValues(alpha: 0.2),
                  foregroundColor: kBlackColor2,
                  radius: 20,
                  child: Text(names[0][0].toUpperCase()),
                ),
      ),
      title: MyText(text: title, weight: FontWeight.w600, color: kBlackColor2),
      subtitle: MyText(text: subtitle, size: 14, color: Colors.grey[600]),
      trailing: Radio<String>(
        value: title,
        groupValue: selectedOption,
        onChanged: (_) => onSelect(),
        activeColor: kBlackColor2,
      ),
      onTap: onSelect,
    );
  }

  Widget _buildAddContact(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    bool isSelected,
    VoidCallback onSelect,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: kSecondaryColor2.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: kBlackColor2),
      ),
      title: MyText(text: title, weight: FontWeight.w600, color: kBlackColor2),
      subtitle: MyText(text: subtitle, size: 14, color: Colors.grey[600]),
      onTap: onSelect,
    );
  }

  Widget _buildLocationField(String placeholder, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.black54),
          SizedBox(width: 10),
          Text(
            placeholder,
            style: TextStyle(color: Colors.black87, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
