import 'package:flutter/material.dart';

// Colores principales
const Color kRegisterPrimaryColor = Colors.orange;
const Color kRegisterTextColorLight = Colors.grey;
const Color kRegisterTextColorDark = Colors.white;
const Color kRegisterCardColorLight = Colors.white;
const Color kRegisterCardColorDark = Colors.grey;

// Estilos de texto
TextStyle registerTitleStyle(bool dark) => TextStyle(
	fontSize: 28,
	fontWeight: FontWeight.bold,
	color: dark ? Colors.white : Colors.grey[900],
);

TextStyle registerSubtitleStyle(bool dark) => TextStyle(
	fontSize: 14,
	color: dark ? Colors.grey[300] : Colors.grey[600],
);

TextStyle registerLabelStyle(bool dark) => TextStyle(
	color: dark ? Colors.grey[200] : Colors.grey[700],
	fontWeight: FontWeight.w500,
);

TextStyle registerInputTextStyle(bool dark) => TextStyle(
	color: dark ? Colors.white : Colors.black,
);

TextStyle registerValidationStyle(bool valid) => TextStyle(
	fontSize: 12,
	color: valid ? Colors.green : Colors.red,
);

TextStyle registerButtonTextStyle = const TextStyle(fontWeight: FontWeight.w500);

// Estilos de botones
ButtonStyle registerButtonStyle = ElevatedButton.styleFrom(
	backgroundColor: Colors.orange,
	foregroundColor: Colors.white,
	padding: const EdgeInsets.symmetric(vertical: 14),
	shape: RoundedRectangleBorder(
		borderRadius: BorderRadius.circular(10),
	),
	disabledBackgroundColor: Colors.grey[400],
);
