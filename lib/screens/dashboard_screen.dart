  import 'package:flutter/material.dart';
  import 'bottom_navigation.dart';
  import '../styles/dashboard_styles.dart';

  class DashboardScreen extends StatelessWidget {
    final bool isDarkMode;
    const DashboardScreen({super.key, required this.isDarkMode});

    @override
    Widget build(BuildContext context) {
      final dark = isDarkMode;
      return Scaffold(
        backgroundColor: dark ? Colors.grey[850] : Colors.grey[50],
        body: SafeArea(
          child: ListView(
            padding: dashboardListPadding,
            children: [
              // Header
              Container(
                padding: dashboardSectionPadding,
                decoration: BoxDecoration(
                  color: dark ? Colors.grey[800] : Colors.white,
                  border: Border(
                    bottom: BorderSide(
                      color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dashboard',
                      style: dashboardTitleStyle(dark),
                    ),
                    Text(
                      'Resumen de tu negocio',
                      style: dashboardSubtitleStyle(dark),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: dashboardSectionPadding,
                child: Column(
                  children: [
                    // Balance Overview
                    Card(
                      color: null,
                      shape: null,
                      child: Container(
                        decoration: dashboardCardDecoration(dark),
                        padding: dashboardCardPadding,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(Icons.attach_money, color: Colors.orange, size: 22),
                                SizedBox(width: 8),
                                Text(
                                  'Balance General',
                                  style: dashboardCardTitleStyle(dark),
                                ),
                              ],
                            ),
                            SizedBox(height: 16),
                            Text(
                              '45,280',
                              style: dashboardBalanceStyle(dark),
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              'Balance total',
                              style: dashboardBalanceLabelStyle(dark),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.all(12),
                                    decoration: dashboardIncomeExpenseDecoration(
                                      dark,
                                      dark ? Colors.green[900]!.withOpacity(0.2) : (Colors.green[50] ?? Colors.green),
                                      dark ? Colors.green[800]! : Colors.green[200]!,
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.arrow_upward, color: Colors.green, size: 18),
                                            SizedBox(width: 4),
                                            Text(
                                              'Ingresos',
                                              style: dashboardIncomeExpenseLabelStyle(dark, dark ? Colors.green[400]! : Colors.green[700]!),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          '12,450',
                                          style: dashboardIncomeExpenseValueStyle(dark, dark ? Colors.green[400]! : Colors.green[800]!),
                                        ),
                                        Text(
                                          'Este mes',
                                          style: dashboardIncomeExpenseMonthStyle(dark, dark ? Colors.green[500]! : Colors.green[600]!),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.all(12),
                                    decoration: dashboardIncomeExpenseDecoration(
                                      dark,
                                      dark ? (Colors.red[900]?.withOpacity(0.2) ?? Colors.red) : (Colors.red[50] ?? Colors.red),
                                      dark ? Colors.red[800]! : Colors.red[200]!,
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.arrow_downward, color: Colors.red, size: 18),
                                            SizedBox(width: 4),
                                            Text(
                                              'Gastos',
                                              style: dashboardIncomeExpenseLabelStyle(dark, dark ? Colors.red[400]! : Colors.red[700]!),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          '8,320',
                                          style: dashboardIncomeExpenseValueStyle(dark, dark ? Colors.red[400]! : Colors.red[800]!),
                                        ),
                                        Text(
                                          'Este mes',
                                          style: dashboardIncomeExpenseMonthStyle(dark, dark ? Colors.red[500]! : Colors.red[600]!),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    // Quick Actions
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Acciones Rápidas',
                        style: dashboardQuickActionTitleStyle(dark),
                      ),
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: dark ? Colors.grey[200] : Colors.grey[700],
                              side: BorderSide(
                                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                              ),
                              backgroundColor: dark ? Colors.grey[800] : Colors.white,
                              padding: dashboardQuickActionPadding,
                            ),
                            onPressed: () {},
                            child: Column(
                              children: [
                                Icon(Icons.inventory_2, color: Colors.orange, size: 22),
                                SizedBox(height: 8),
                                Text('Agregar Producto', style: dashboardQuickActionButtonTextStyle),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: dark ? Colors.grey[200] : Colors.grey[700],
                              side: BorderSide(
                                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                              ),
                              backgroundColor: dark ? Colors.grey[800] : Colors.white,
                              padding: dashboardQuickActionPadding,
                            ),
                            onPressed: () {},
                            child: Column(
                              children: [
                                Icon(Icons.smart_toy, color: Colors.orange, size: 22),
                                SizedBox(height: 8),
                                Text('Ver IA', style: dashboardQuickActionButtonTextStyle),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: dark ? Colors.grey[200] : Colors.grey[700],
                              side: BorderSide(
                                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                              ),
                              backgroundColor: dark ? Colors.grey[800] : Colors.white,
                              padding: dashboardQuickActionPadding,
                            ),
                            onPressed: () {},
                            child: Column(
                              children: [
                                Icon(Icons.business, color: Colors.orange, size: 22),
                                SizedBox(height: 8),
                                Text('Ver Negocio', style: dashboardQuickActionButtonTextStyle),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    // KPIs
                    Row(
                      children: [
                        Expanded(
                          child: Card(
                            color: null,
                            shape: null,
                            child: Container(
                              decoration: dashboardCardDecoration(dark),
                              padding: dashboardCardPadding,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Productos',
                                        style: dashboardKpiLabelStyle(dark),
                                      ),
                                      Text(
                                        '24',
                                        style: dashboardKpiValueStyle(dark),
                                      ),
                                    ],
                                  ),
                                  Icon(Icons.inventory_2, color: Colors.orange, size: 32),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Card(
                            color: null,
                            shape: null,
                            child: Container(
                              decoration: dashboardCardDecoration(dark),
                              padding: dashboardCardPadding,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Ganancia',
                                        style: dashboardKpiLabelStyle(dark),
                                      ),
                                      Text(
                                        '4,130',
                                        style: dashboardKpiValueStyle(dark),
                                      ),
                                    ],
                                  ),
                                  Icon(Icons.trending_up, color: Colors.green, size: 32),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    // Recent Activity
                    Card(
                      color: dark ? Colors.grey[800] : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Actividad Reciente',
                              style: dashboardRecentActivityTitleStyle(dark),
                            ),
                            SizedBox(height: 16),
                            _buildActivityItem(
                              dark,
                              icon: Icons.trending_up,
                              iconColor: Colors.green,
                              bgColor: Colors.green[100]!,
                              title: 'Venta de producto',
                              time: 'Hace 2 horas',
                              amount: '+\$1,250',
                              amountColor: Colors.green,
                              badgeText: 'Ingreso',
                              badgeColor: Colors.green[100]!,
                              badgeTextColor: Colors.green[800]!,
                            ),
                            SizedBox(height: 8),
                            _buildActivityItem(
                              dark,
                              icon: Icons.trending_down,
                              iconColor: Colors.red,
                              bgColor: Colors.red[100]!,
                              title: 'Gastos de oficina',
                              time: 'Ayer',
                              amount: '-\$320',
                              amountColor: Colors.red,
                              badgeText: 'Gasto',
                              badgeColor: Colors.red[50]!,
                              badgeTextColor: Colors.red[800]!,
                              outline: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigation(
          currentIndex: 0,
          onTap: (index) {
            switch (index) {
              case 0:
                Navigator.pushReplacementNamed(context, '/dashboard');
                break;
              case 1:
                Navigator.pushReplacementNamed(context, '/business');
                break;
              case 2:
                Navigator.pushReplacementNamed(context, '/products');
                break;
              case 3:
                Navigator.pushReplacementNamed(context, '/ia');
                break;
              case 4:
                Navigator.pushReplacementNamed(context, '/chat');
                break;
              case 5:
                Navigator.pushReplacementNamed(context, '/profile');
                break;
            }
          },
          isDarkMode: dark,
        ),
      );
    }

    Widget _buildActivityItem(
      bool dark, {
      required IconData icon,
      required Color iconColor,
      required Color bgColor,
      required String title,
      required String time,
      required String amount,
      required Color amountColor,
      required String badgeText,
      required Color badgeColor,
      required Color badgeTextColor,
      bool outline = false,
    }) {
      return Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: dark ? Colors.grey[700] : Colors.grey[50],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 18),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: dashboardActivityItemTitleStyle(dark),
                  ),
                  Text(
                    time,
                    style: dashboardActivityItemTimeStyle(dark),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  amount,
                  style: dashboardActivityItemAmountStyle(amountColor),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: outline ? Colors.transparent : badgeColor,
                    border: outline ? Border.all(color: badgeTextColor) : null,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    badgeText,
                    style: dashboardActivityItemBadgeStyle(badgeTextColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }
  }

                    @override
                    Widget build(BuildContext context) {
                      final dark = Theme.of(context).brightness == Brightness.dark;
                      return Scaffold(
                        backgroundColor: dark ? Colors.grey[850] : Colors.grey[50],
                        body: SafeArea(
                          child: ListView(
                            padding: EdgeInsets.only(bottom: 20),
                            children: [
                              // Header
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                                decoration: BoxDecoration(
                                  color: dark ? Colors.grey[800] : Colors.white,
                                  border: Border(
                                    bottom: BorderSide(
                                      color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                                    ),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Dashboard',
                                      style: dashboardTitleStyle(dark),
                                    ),
                                    Text(
                                      'Resumen de tu negocio',
                                      style: dashboardSubtitleStyle(dark),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                                child: Column(
                                  children: [
                                    // Balance Overview
                                    Card(
                                      color: dark ? Colors.grey[800] : Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        side: BorderSide(
                                          color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16),
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                Icon(Icons.attach_money, color: Colors.orange, size: 22),
                                                SizedBox(width: 8),
                                                Text(
                                                  'Balance General',
                                                  style: dashboardCardTitleStyle(dark),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 16),
                                            Text(
                                              '45,280',
                                              style: dashboardBalanceStyle(dark),
                                              textAlign: TextAlign.center,
                                            ),
                                            Text(
                                              'Balance total',
                                              style: dashboardBalanceLabelStyle(dark),
                                              textAlign: TextAlign.center,
                                            ),
                                            SizedBox(height: 16),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    padding: EdgeInsets.all(12),
                                                    decoration: BoxDecoration(
                                                      color: dark ? Colors.green[900]!.withOpacity(0.2) : Colors.green[50],
                                                      border: Border.all(
                                                        color: dark ? Colors.green[800]! : Colors.green[200]!,
                                                      ),
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Icon(Icons.arrow_upward, color: Colors.green, size: 18),
                                                            SizedBox(width: 4),
                                                            Text(
                                                              'Ingresos',
                                                              style: dashboardIncomeExpenseLabelStyle(dark, dark ? Colors.green[400]! : Colors.green[700]!),
                                                            ),
                                                          ],
                                                        ),
                                                        Text(
                                                          '12,450',
                                                          style: dashboardIncomeExpenseValueStyle(dark, dark ? Colors.green[400]! : Colors.green[800]!),
                                                        ),
                                                        Text(
                                                          'Este mes',
                                                          style: dashboardIncomeExpenseMonthStyle(dark, dark ? Colors.green[500]! : Colors.green[600]!),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 12),
                                                Expanded(
                                                  child: Container(
                                                    padding: EdgeInsets.all(12),
                                                    decoration: BoxDecoration(
                                                      color: dark ? Colors.red[900]!.withOpacity(0.2) : Colors.red[50],
                                                      border: Border.all(
                                                        color: dark ? Colors.red[800]! : Colors.red[200]!,
                                                      ),
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Icon(Icons.arrow_downward, color: Colors.red, size: 18),
                                                            SizedBox(width: 4),
                                                            Text(
                                                              'Gastos',
                                                              style: dashboardIncomeExpenseLabelStyle(dark, dark ? Colors.red[400]! : Colors.red[700]!),
                                                            ),
                                                          ],
                                                        ),
                                                        Text(
                                                          '8,320',
                                                          style: dashboardIncomeExpenseValueStyle(dark, dark ? Colors.red[400]! : Colors.red[800]!),
                                                        ),
                                                        Text(
                                                          'Este mes',
                                                          style: dashboardIncomeExpenseMonthStyle(dark, dark ? Colors.red[500]! : Colors.red[600]!),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 24),
                                    // Quick Actions
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'Acciones Rápidas',
                                        style: dashboardQuickActionTitleStyle(dark),
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              foregroundColor: dark ? Colors.grey[200] : Colors.grey[700],
                                              side: BorderSide(
                                                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                                              ),
                                              backgroundColor: dark ? Colors.grey[800] : Colors.white,
                                              padding: EdgeInsets.symmetric(vertical: 20),
                                            ),
                                            onPressed: () {},
                                            child: Column(
                                              children: [
                                                Icon(Icons.inventory_2, color: Colors.orange, size: 22),
                                                SizedBox(height: 8),
                                                Text('Agregar Producto', style: dashboardQuickActionButtonTextStyle),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        Expanded(
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              foregroundColor: dark ? Colors.grey[200] : Colors.grey[700],
                                              side: BorderSide(
                                                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                                              ),
                                              backgroundColor: dark ? Colors.grey[800] : Colors.white,
                                              padding: EdgeInsets.symmetric(vertical: 20),
                                            ),
                                            onPressed: () {},
                                            child: Column(
                                              children: [
                                                Icon(Icons.smart_toy, color: Colors.orange, size: 22),
                                                SizedBox(height: 8),
                                                Text('Ver IA', style: dashboardQuickActionButtonTextStyle),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        Expanded(
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              foregroundColor: dark ? Colors.grey[200] : Colors.grey[700],
                                              side: BorderSide(
                                                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                                              ),
                                              backgroundColor: dark ? Colors.grey[800] : Colors.white,
                                              padding: EdgeInsets.symmetric(vertical: 20),
                                            ),
                                            onPressed: () {},
                                            child: Column(
                                              children: [
                                                Icon(Icons.business, color: Colors.orange, size: 22),
                                                SizedBox(height: 8),
                                                Text('Ver Negocio', style: dashboardQuickActionButtonTextStyle),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 24),
                                    // KPIs
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Card(
                                            color: dark ? Colors.grey[800] : Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(16),
                                              side: BorderSide(
                                                color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(16),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        'Productos',
                                                        style: dashboardKpiLabelStyle(dark),
                                                      ),
                                                      Text(
                                                        '24',
                                                        style: dashboardKpiValueStyle(dark),
                                                      ),
                                                    ],
                                                  ),
                                                  Icon(Icons.inventory_2, color: Colors.orange, size: 32),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        Expanded(
                                          child: Card(
                                            color: dark ? Colors.grey[800] : Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(16),
                                              side: BorderSide(
                                                color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(16),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        'Ganancia',
                                                        style: dashboardKpiLabelStyle(dark),
                                                      ),
                                                      Text(
                                                        '4,130',
                                                        style: dashboardKpiValueStyle(dark),
                                                      ),
                                                    ],
                                                  ),
                                                  Icon(Icons.trending_up, color: Colors.green, size: 32),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 24),
                                    // Recent Activity
                                    Card(
                                      color: dark ? Colors.grey[800] : Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        side: BorderSide(
                                          color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Actividad Reciente',
                                              style: dashboardRecentActivityTitleStyle(dark),
                                            ),
                                            SizedBox(height: 16),
                                            _buildActivityItem(
                                              dark,
                                              icon: Icons.trending_up,
                                              iconColor: Colors.green,
                                              bgColor: Colors.green[100]!,
                                              title: 'Venta de producto',
                                              time: 'Hace 2 horas',
                                              amount: '+\$1,250',
                                              amountColor: Colors.green,
                                              badgeText: 'Ingreso',
                                              badgeColor: Colors.green[100]!,
                                              badgeTextColor: Colors.green[800]!,
                                            ),
                                            SizedBox(height: 8),
                                            _buildActivityItem(
                                              dark,
                                              icon: Icons.trending_down,
                                              iconColor: Colors.red,
                                              bgColor: Colors.red[100]!,
                                              title: 'Gastos de oficina',
                                              time: 'Ayer',
                                              amount: '-\$320',
                                              amountColor: Colors.red,
                                              badgeText: 'Gasto',
                                              badgeColor: Colors.red[50]!,
                                              badgeTextColor: Colors.red[800]!,
                                              outline: true,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        bottomNavigationBar: BottomNavigation(
                          currentIndex: 0,
                          onTap: (index) {
                            switch (index) {
                              case 0:
                                Navigator.pushReplacementNamed(context, '/dashboard');
                                break;
                              case 1:
                                Navigator.pushReplacementNamed(context, '/business');
                                break;
                              case 2:
                                Navigator.pushReplacementNamed(context, '/products');
                                break;
                              case 3:
                                Navigator.pushReplacementNamed(context, '/ia');
                                break;
                              case 4:
                                Navigator.pushReplacementNamed(context, '/chat');
                                break;
                              case 5:
                                Navigator.pushReplacementNamed(context, '/profile');
                                break;
                            }
                          },
                          isDarkMode: dark,
                        ),
                      );
                    }

                    Widget _buildActivityItem(
                      bool dark, {
                      required IconData icon,
                      required Color iconColor,
                      required Color bgColor,
                      required String title,
                      required String time,
                      required String amount,
                      required Color amountColor,
                      required String badgeText,
                      required Color badgeColor,
                      required Color badgeTextColor,
                      bool outline = false,
                    }) {
                      return Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: dark ? Colors.grey[700] : Colors.grey[50],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: bgColor,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(icon, color: iconColor, size: 18),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: dashboardActivityItemTitleStyle(dark),
                                  ),
                                  Text(
                                    time,
                                    style: dashboardActivityItemTimeStyle(dark),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  amount,
                                  style: dashboardActivityItemAmountStyle(amountColor),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: outline ? Colors.transparent : badgeColor,
                                    border: outline ? Border.all(color: badgeTextColor) : null,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    badgeText,
                                    style: dashboardActivityItemBadgeStyle(badgeTextColor),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }