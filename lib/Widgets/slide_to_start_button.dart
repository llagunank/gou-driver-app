import 'package:flutter/material.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/constants/color.dart';
import 'package:get/get.dart';
import 'package:gou/controllers/home_controller.dart';

class SlideToStartButton extends StatefulWidget {
  final VoidCallback onSlideComplete;
  
  const SlideToStartButton({
    super.key,
    required this.onSlideComplete,
  });

  @override
  State<SlideToStartButton> createState() => _SlideToStartButtonState();
}

class _SlideToStartButtonState extends State<SlideToStartButton> {
  double _dragPosition = 0.0;
  double _maxDragWidth = 0.0;
  bool _completed = false;
  GlobalKey _containerKey = GlobalKey();
  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Padding( // <-- Widget Padding agregado aquí
      padding: const EdgeInsets.symmetric(horizontal: 20.0), // Margen izquierdo y derecho
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Ajustamos el cálculo para considerar el padding
          _maxDragWidth = constraints.maxWidth - 60; // Ancho del thumb
          
          return Container(
            key: _containerKey,
            height: 50,
            decoration: BoxDecoration(
              color: kSecondaryColor.withOpacity(0.4),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Stack(
              children: [
                // Texto de fondo
                AnimatedOpacity(
                  opacity: _completed ? 0.0 : 1.0,
                  duration: const Duration(milliseconds: 300),
                  child: Center(
                    child: MyText(
                      text: 'Desliza para notificar arrivo',
                      size: 16,
                      weight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                
                // Thumb deslizable
                Positioned(
                  left: _dragPosition.clamp(0.0, _maxDragWidth),
                  child: GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      setState(() {
                        _dragPosition += details.delta.dx;
                        if (_dragPosition >= _maxDragWidth) {
                          _dragPosition = _maxDragWidth;
                          if (!_completed) {
                            _completed = true;
                            widget.onSlideComplete();
                            
                            // Reset después de completar
                            Future.delayed(const Duration(seconds: 2), () {
                              setState(() {
                                _dragPosition = 0.0;
                                _completed = false;
                              });
                            });
                          }
                        }
                      });
                    },
                    onHorizontalDragEnd: (details) {
                      if (!_completed) {
                        setState(() => _dragPosition = 0.0);
                      }
                    },
                    child: Container(
                      width: 60,
                      height: 50,
                      decoration: BoxDecoration(
                        color: _completed ? kCompleteStatusColor : kSecondaryColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 4,
                            spreadRadius: 1,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        _completed ? Icons.check : Icons.arrow_forward,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),
                
                // Texto de confirmación
                if (_completed)
                  Center(
                    child: MyText(
                      text: 'Se ha notificado al cliente',
                      size: 16,
                      weight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}