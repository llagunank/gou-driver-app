import 'package:flutter/material.dart';
import 'package:gou/constants/color.dart';

class AddressFromField extends StatefulWidget {
  @override
  _AddressFromFieldState createState() => _AddressFromFieldState();
}

class _AddressFromFieldState extends State<AddressFromField> {
  final TextEditingController _controller = TextEditingController();
  final LayerLink _layerLink = LayerLink();
  final FocusNode _focusNode = FocusNode();

  OverlayEntry? _overlayEntry;
  List<String> _suggestions = [];
  List<String> _allLocations = [
    'Avenida Bolívar',
    'Calle 10',
    'Parque Central',
    'Plaza Mayor',
    'Estación Central',
    'Aeropuerto Internacional',
  ];

  Size? _fieldSize;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  void _updateFieldSizeAndOverlay() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final renderObject = context.findRenderObject();
      if (renderObject is RenderBox && renderObject.hasSize) {
        final newSize = renderObject.size;
        if (_fieldSize != newSize) {
          setState(() {
            _fieldSize = newSize;
          });
        }
        _updateOverlay();
      }
    });
  }

  void _onChanged(String input) {
    if (input.isEmpty) {
      _suggestions.clear();
      _removeOverlay();
      return;
    }

    _suggestions =
        _allLocations
            .where(
              (location) =>
                  location.toLowerCase().contains(input.toLowerCase()),
            )
            .toList();

    _updateFieldSizeAndOverlay();
  }

  void _onSuggestionTap(String suggestion) {
    _controller.text = suggestion;
    _removeOverlay();
    FocusScope.of(context).unfocus();
  }

  void _updateOverlay() {
    _removeOverlay();

    if (_suggestions.isEmpty || !_focusNode.hasFocus) return;

    final overlay = Overlay.of(context);
    _overlayEntry = OverlayEntry(
      builder:
          (context) => Positioned(
            width: _fieldSize?.width ?? 300,
            child: CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: Offset(0, (_fieldSize?.height ?? 50) + 4),
              child: Material(
                color: Colors.transparent,
                elevation: 4,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    // border: Border.all(
                    //   color: kSecondaryColor2, // o el color que prefieras
                    //   width: 1.0,
                    // ),
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: _suggestions.length,
                    itemBuilder: (context, index) {
                      final suggestion = _suggestions[index];
                      return ListTile(
                        title: Text(suggestion),
                        onTap: () => _onSuggestionTap(suggestion),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
    );

    overlay.insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _removeOverlay();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Focus(
            onFocusChange: (hasFocus) {
              if (hasFocus) {
                _updateOverlay();
              } else {
                _removeOverlay();
              }
            },
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: kBlackColor2,
              ),
              onChanged: (value) {
                _onChanged(value);
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  final box = context.findRenderObject() as RenderBox?;
                  setState(() {
                    _fieldSize = box?.size;
                  });
                });
              },
              decoration: InputDecoration(
                hintText: 'Dirección de recogida',
                hintStyle: TextStyle(
                  fontWeight: FontWeight.w400,
                  color: kBlackColor2.withAlpha(128),
                ),
                prefixIcon: Padding(
                  padding: EdgeInsets.only(left: 16, right: 10),
                  child: Icon(Icons.circle, size: 10),
                ),
                prefixIconConstraints: BoxConstraints(
                  minWidth: 0,
                  minHeight: 0,
                ),
                suffixIcon:
                    _controller.text.isNotEmpty
                        ? IconButton(
                          icon: Icon(Icons.cancel, size: 20),
                          onPressed: () {
                            setState(() {
                              _controller.clear();
                              _suggestions.clear();
                            });
                            _removeOverlay();
                            FocusScope.of(context).requestFocus(_focusNode);
                          },
                        )
                        : null,
                contentPadding: EdgeInsets.symmetric(horizontal: 10),
                filled: true,
                fillColor: kSecondaryColor2,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
