import 'package:flutter/material.dart';
// Decoraciones reutilizables
BoxDecoration dashboardCardDecoration(bool dark) => BoxDecoration(
	color: dark ? Colors.grey[800] : Colors.white,
	borderRadius: BorderRadius.circular(16),
	border: Border.all(
		color: dark ? Colors.grey[700]! : Colors.grey[300]!,
	),
);

BoxDecoration dashboardIncomeExpenseDecoration(bool dark, Color color, Color borderColor) => BoxDecoration(
	color: color,
	border: Border.all(color: borderColor),
	borderRadius: BorderRadius.circular(10),
);

EdgeInsets dashboardCardPadding = const EdgeInsets.all(16);
EdgeInsets dashboardSectionPadding = const EdgeInsets.symmetric(horizontal: 24, vertical: 24);
EdgeInsets dashboardListPadding = const EdgeInsets.only(bottom: 20);
EdgeInsets dashboardQuickActionPadding = const EdgeInsets.symmetric(vertical: 20);

// Colores principales
const Color kDashboardPrimaryColor = Colors.orange;

// Estilos de texto
TextStyle dashboardTitleStyle(bool dark) => TextStyle(
	fontSize: 22,
	fontWeight: FontWeight.bold,
	color: dark ? Colors.white : Colors.grey[900],
);

TextStyle dashboardSubtitleStyle(bool dark) => TextStyle(
	fontSize: 14,
	color: dark ? Colors.grey[300] : Colors.grey[600],
);

TextStyle dashboardCardTitleStyle(bool dark) => TextStyle(
	fontWeight: FontWeight.bold,
	color: dark ? Colors.white : Colors.grey[900],
	fontSize: 16,
);

TextStyle dashboardBalanceStyle(bool dark) => TextStyle(
	fontSize: 28,
	fontWeight: FontWeight.bold,
	color: dark ? Colors.white : Colors.grey[900],
);

TextStyle dashboardBalanceLabelStyle(bool dark) => TextStyle(
	fontSize: 14,
	color: dark ? Colors.grey[400] : Colors.grey[500],
);

TextStyle dashboardIncomeExpenseLabelStyle(bool dark, Color color) => TextStyle(
	fontWeight: FontWeight.w500,
	color: color,
);

TextStyle dashboardIncomeExpenseValueStyle(bool dark, Color color) => TextStyle(
	fontWeight: FontWeight.bold,
	fontSize: 18,
	color: color,
);

TextStyle dashboardIncomeExpenseMonthStyle(bool dark, Color color) => TextStyle(
	fontSize: 12,
	color: color,
);

TextStyle dashboardQuickActionTitleStyle(bool dark) => TextStyle(
	fontWeight: FontWeight.bold,
	fontSize: 16,
	color: dark ? Colors.white : Colors.grey[900],
);

TextStyle dashboardQuickActionButtonTextStyle = const TextStyle(fontSize: 12);

TextStyle dashboardKpiLabelStyle(bool dark) => TextStyle(
	fontSize: 14,
	color: dark ? Colors.grey[400] : Colors.grey[500],
);

TextStyle dashboardKpiValueStyle(bool dark) => TextStyle(
	fontSize: 22,
	fontWeight: FontWeight.bold,
	color: dark ? Colors.white : Colors.grey[900],
);

TextStyle dashboardRecentActivityTitleStyle(bool dark) => TextStyle(
	fontWeight: FontWeight.bold,
	fontSize: 16,
	color: dark ? Colors.white : Colors.grey[900],
);

TextStyle dashboardActivityItemTitleStyle(bool dark) => TextStyle(
	fontWeight: FontWeight.w500,
	color: dark ? Colors.white : Colors.grey[900],
);

TextStyle dashboardActivityItemTimeStyle(bool dark) => TextStyle(
	fontSize: 12,
	color: dark ? Colors.grey[400] : Colors.grey[500],
);

TextStyle dashboardActivityItemAmountStyle(Color color) => TextStyle(
	fontWeight: FontWeight.bold,
	color: color,
);

TextStyle dashboardActivityItemBadgeStyle(Color color) => TextStyle(
	fontSize: 12,
	color: color,
);
