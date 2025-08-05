// Agrega este nuevo widget en tu archivo
import 'package:flutter/material.dart';
import 'package:gou/constants/color.dart';
import 'package:get/get.dart';

class PinInputModal extends StatefulWidget {
  final Function(String) onPinSubmitted;

  const PinInputModal({super.key, required this.onPinSubmitted});

  @override
  State<PinInputModal> createState() => _PinInputModalState();
}

class _PinInputModalState extends State<PinInputModal> {
  List<String> pinDigits = ['', '', '', ''];
  int currentIndex = 0;
  final List<FocusNode> focusNodes = List.generate(4, (i) => FocusNode());

  @override
  void initState() {
    super.initState();
    // Enfocar el primer campo automáticamente
    Future.delayed(Duration.zero, () {
      FocusScope.of(context).requestFocus(focusNodes[0]);
    });
  }

  void _onDigitEntered(String value, int index) {
    setState(() {
      pinDigits[index] = value;
      if (value.isNotEmpty && index < 3) {
        currentIndex = index + 1;
        FocusScope.of(context).requestFocus(focusNodes[index + 1]);
      } else if (value.isEmpty && index > 0) {
        currentIndex = index - 1;
        FocusScope.of(context).requestFocus(focusNodes[index - 1]);
      }
      
      // Verificar si todos los dígitos están llenos
      if (pinDigits.every((digit) => digit.isNotEmpty)) {
        widget.onPinSubmitted(pinDigits.join());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Get.back(),
            ),
          ),
          const Text(
            'Introduzca el PIN de 4 dígitos',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(4, (index) {
              return SizedBox(
                width: 50,
                child: TextField(
                  focusNode: focusNodes[index],
                  keyboardType: TextInputType.number,
                  maxLength: 1,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 24),
                  decoration: InputDecoration(
                    counterText: '',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onChanged: (value) => _onDigitEntered(value, index),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              widget.onPinSubmitted(pinDigits.join());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: kSecondaryColor,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
            ),
            child: const Text('Verificar PIN'),
          ),
        ],
      ),
    );
  }
}