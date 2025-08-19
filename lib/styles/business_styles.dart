import 'package:flutter/material.dart';

// Colores principales
const Color kBusinessPrimaryColor = Colors.orange;
const Color kBusinessTextColorLight = Colors.grey;
const Color kBusinessTextColorDark = Colors.white;

// Estilos de texto
TextStyle businessTitleStyle(bool dark) => TextStyle(
	fontSize: 22,
	fontWeight: FontWeight.bold,
	color: dark ? Colors.white : Colors.grey[900],
);

TextStyle businessSubtitleStyle(bool dark) => TextStyle(
	fontSize: 14,
	color: dark ? Colors.grey[300] : Colors.grey[600],
);

TextStyle businessLabelStyle(bool dark) => TextStyle(
	color: dark ? Colors.grey[200] : Colors.grey[700],
	fontWeight: FontWeight.w500,
);

TextStyle businessCardTitleStyle(bool dark) => TextStyle(
	fontWeight: FontWeight.bold,
	color: dark ? Colors.white : Colors.grey[900],
	fontSize: 16,
);

TextStyle businessStatValueStyle(bool dark) => TextStyle(
	fontSize: 22,
	fontWeight: FontWeight.bold,
	color: dark ? Colors.white : Colors.grey[900],
);

TextStyle businessStatLabelStyle(bool dark) => TextStyle(
	fontSize: 14,
	color: dark ? Colors.grey[400] : Colors.grey[500],
);
