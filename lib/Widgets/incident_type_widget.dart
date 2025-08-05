// import 'package:flutter/material.dart';

// class IncidentType {
//   final int id;
//   final String name;

//   IncidentType({required this.id, required this.name});
// }

// class IncidentTypeWidget extends StatefulWidget {
//   const IncidentTypeWidget({super.key});

//   @override
//   State<IncidentTypeWidget> createState() => _IncidentTypeWidgetState();
// }

// class _IncidentTypeWidgetState extends State<IncidentTypeWidget> {
//   final List<IncidentType> incidentTypes = [
//     IncidentType(id: 1, name: 'Producto dañado'),
//     IncidentType(id: 2, name: 'Dirección incorrecta'),
//     IncidentType(id: 3, name: 'Cliente ausente'),
//   ];

//   IncidentType? selectedIncident;

//   @override
//   Widget build(BuildContext context) {
//     return DropdownButtonFormField<IncidentType>(
//       decoration: InputDecoration(
//         labelText: 'Tipo de incidencia',
//         border: OutlineInputBorder(),
//       ),
//       value: selectedIncident,
//       items: incidentTypes
//           .map(
//             (incident) => DropdownMenuItem(
//               value: incident,
//               child: Text(incident.name),
//             ),
//           )
//           .toList(),
//       onChanged: (value) {
//         setState(() {
//           selectedIncident = value;
//         });
//       },
//     );
//   }
// }
