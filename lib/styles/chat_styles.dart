import 'package:flutter/material.dart';

// Colores principales
const Color kChatPrimaryColor = Colors.orange;
const Color kChatUserBubbleColor = Colors.orange;
const Color kChatAiBubbleColorLight = Colors.white;
const Color kChatAiBubbleColorDark = Colors.grey;

// Estilos de texto
TextStyle chatHeaderTitleStyle(bool dark) => TextStyle(
	fontWeight: FontWeight.bold,
	fontSize: 18,
	color: dark ? Colors.white : Colors.grey[900],
);

TextStyle chatHeaderSubtitleStyle(bool dark) => TextStyle(
	fontSize: 14,
	color: dark ? Colors.grey[300] : Colors.grey[600],
);

TextStyle chatBubbleTextStyle(bool isUser, bool dark) => TextStyle(
	color: isUser ? Colors.white : (dark ? Colors.grey[200] : Colors.grey[900]),
	fontSize: 14,
);

TextStyle chatTimestampStyle(bool dark) => TextStyle(
	fontSize: 12,
	color: dark ? Colors.grey[400] : Colors.grey[500],
);

TextStyle chatInputTextStyle(bool dark) => TextStyle(
	color: dark ? Colors.white : Colors.black,
);
