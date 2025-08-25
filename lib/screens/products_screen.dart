import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final double price;
  final double cost;
  final int stock;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.cost,
    required this.stock,
    required this.category,
  });
}

class ProductsScreen extends StatefulWidget {
  final bool isDarkMode;

  const ProductsScreen({super.key, required this.isDarkMode});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  bool showAddForm = false;
  String searchTerm = '';
  List<Product> products = [
    Product(id: 1, name: 'Camiseta Básica', price: 25.99, cost: 12.50, stock: 45, category: 'Ropa'),
    Product(id: 2, name: 'Jeans Premium', price: 89.99, cost: 45.00, stock: 23, category: 'Ropa'),
    Product(id: 3, name: 'Zapatillas Deportivas', price: 129.99, cost: 65.00, stock: 12, category: 'Calzado'),
    Product(id: 4, name: 'Mochila Urbana', price: 45.99, cost: 22.00, stock: 8, category: 'Accesorios'),
  ];

  // Form controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController costController = TextEditingController();
  final TextEditingController stockController = TextEditingController();

  List<Product> get filteredProducts => products
      .where((p) => p.name.toLowerCase().contains(searchTerm.toLowerCase()))
      .toList();

  Map<String, dynamic> getStockStatus(int stock) {
    if (stock <= 10) return {'label': 'Bajo', 'color': Colors.red};
    if (stock <= 25) return {'label': 'Medio', 'color': Colors.yellow};
    return {'label': 'Alto', 'color': Colors.green};
  }

  void addProduct() {
    setState(() {
      products.add(Product(
        id: products.length + 1,
        name: nameController.text,
        category: categoryController.text,
        price: double.tryParse(priceController.text) ?? 0,
        cost: double.tryParse(costController.text) ?? 0,
        stock: int.tryParse(stockController.text) ?? 0,
      ));
      showAddForm = false;
      nameController.clear();
      categoryController.clear();
      priceController.clear();
      costController.clear();
      stockController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.isDarkMode;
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 8),
                      IconButton(
                        icon: Icon(Icons.arrow_back, color: dark ? Colors.white : Colors.grey[900]),
                        tooltip: 'Regresar al Dashboard',
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, '/dashboard');
                        },
                      ),
                      Text(
                        'Productos',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: dark ? Colors.white : Colors.grey[900],
                        ),
                      ),
                      
                    ],
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                    icon: Icon(Icons.add, size: 18),
                    label: Text('Agregar'),
                    onPressed: () => setState(() => showAddForm = true),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                children: [
                  // Search
                  Stack(
                    children: [
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Buscar productos...',
                          filled: true,
                          fillColor: dark ? Colors.grey[700] : Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                            ),
                          ),
                          prefixIcon: Icon(Icons.search, color: dark ? Colors.grey[400] : Colors.grey[500]),
                        ),
                        style: TextStyle(
                          color: dark ? Colors.white : Colors.black,
                        ),
                        onChanged: (value) => setState(() => searchTerm = value),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  // Add Product Form
                  if (showAddForm)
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
                                Text(
                                  'Agregar Nuevo Producto',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: dark ? Colors.white : Colors.grey[900],
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildTextField(dark, 'Nombre', nameController),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: _buildTextField(dark, 'Categoría', categoryController),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildTextField(dark, 'Precio', priceController, keyboardType: TextInputType.number),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: _buildTextField(dark, 'Costo', costController, keyboardType: TextInputType.number),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: _buildTextField(dark, 'Stock', stockController, keyboardType: TextInputType.number),
                                ),
                              ],
                            ),
                            SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.orange,
                                      foregroundColor: Colors.white,
                                    ),
                                    onPressed: addProduct,
                                    child: Text('Guardar Producto'),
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
                                    ),
                                    onPressed: () => setState(() => showAddForm = false),
                                    child: Text('Cancelar'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  SizedBox(height: 20),
                  // Products List
                  Column(
                    children: filteredProducts.map((product) {
                      final stockStatus = getStockStatus(product.stock);
                      final profit = product.price - product.cost;
                      final profitMargin = product.price > 0
                          ? ((profit / product.price) * 100).toStringAsFixed(1)
                          : '0.0';
                      return Card(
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
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: Colors.orange[100],
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Icon(Icons.inventory_2, color: Colors.orange, size: 22),
                                      ),
                                      SizedBox(width: 8),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product.name,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: dark ? Colors.white : Colors.grey[900],
                                            ),
                                          ),
                                          Text(
                                            product.category,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: dark ? Colors.grey[400] : Colors.grey[500],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: Icon(Icons.edit, size: 18),
                                        onPressed: () {},
                                      ),
                                      IconButton(
                                        icon: Icon(Icons.delete, color: Colors.red, size: 18),
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  _buildInfoColumn(dark, '\$${product.price}', 'Precio'),
                                  _buildInfoColumn(dark, '\$${product.cost}', 'Costo'),
                                  Column(
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            '${product.stock}',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: dark ? Colors.white : Colors.grey[900],
                                            ),
                                          ),
                                          SizedBox(width: 4),
                                          Container(
                                            width: 10,
                                            height: 10,
                                            decoration: BoxDecoration(
                                              color: stockStatus['color'],
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        'Stock',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: dark ? Colors.grey[400] : Colors.grey[500],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        '$profitMargin%',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green,
                                        ),
                                      ),
                                      Text(
                                        'Margen',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: dark ? Colors.grey[400] : Colors.grey[500],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    bool dark,
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: dark ? Colors.grey[200] : Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: TextStyle(
            color: dark ? Colors.white : Colors.black,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: dark ? Colors.grey[700] : Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: dark ? Colors.grey[600]! : Colors.grey[300]!,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoColumn(bool dark, String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: dark ? Colors.white : Colors.grey[900],
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: dark ? Colors.grey[400] : Colors.grey[500],
          ),
        ),
      ],
    );
  }
}