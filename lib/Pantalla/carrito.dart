import 'package:flutter/material.dart';

class CarritoScreen extends StatefulWidget {
  const CarritoScreen({super.key});

  @override
  State<CarritoScreen> createState() => _CarritoScreenState();
}

class _CarritoScreenState extends State<CarritoScreen> {
  int selectedBottomIndex = 2;
  int selectedMenuIndex = 0;

  TextEditingController buscadorController = TextEditingController();

  final List<String> menuItems = [
    "Carrito",
    "Listas",
    "Comprar de nuevo"
  ];

  final Color colorPrimario = const Color(0xFF131921);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),

      //////////////////////////////////////////////////////
      /// APPBAR
      //////////////////////////////////////////////////////
      appBar: AppBar(
        backgroundColor: colorPrimario,
        elevation: 0,
        title: Container(
          height: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              )
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 10),
              const Icon(Icons.search, color: Colors.black),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: buscadorController,
                  decoration: const InputDecoration(
                    hintText: "Buscar en Amazon",
                    border: InputBorder.none,
                    isCollapsed: true,
                  ),
                ),
              ),
              const Icon(Icons.camera_alt, color: Colors.black),
              const SizedBox(width: 10),
            ],
          ),
        ),
      ),

      //////////////////////////////////////////////////////
      /// BODY
      //////////////////////////////////////////////////////
      body: Column(
        children: [

          //////////////////////////////////////////////////
          /// MENU SUPERIOR
          //////////////////////////////////////////////////
          Container(
            height: 55,
            color: colorPrimario,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(menuItems.length, (index) {
                bool seleccionado = selectedMenuIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedMenuIndex = index;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          menuItems[index],
                          style: TextStyle(
                            color: seleccionado
                                ? Colors.white
                                : Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 6),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          height: 3,
                          width: 60,
                          decoration: BoxDecoration(
                            color: seleccionado
                                ? Colors.orange
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),

          //////////////////////////////////////////////////
          /// CONTENIDO
          //////////////////////////////////////////////////
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  const SizedBox(height: 30),

                  //////////////////////////////////////////////////
                  /// TARJETA CARRITO VACÍO
                  //////////////////////////////////////////////////
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        Image.network(
                          "https://cdn-icons-png.flaticon.com/512/263/263142.png",
                          height: 100,
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Tu carrito está vacío",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Agrega productos para comenzar tu compra.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),
                  const Divider(thickness: 1, indent: 20, endIndent: 20),
                  const SizedBox(height: 20),

                  //////////////////////////////////////////////////
                  /// SUBTOTAL
                  //////////////////////////////////////////////////
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Subtotal",
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          "\$0.00",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  //////////////////////////////////////////////////
                  /// BOTÓN CONTINUAR COMPRANDO
                  //////////////////////////////////////////////////
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Material(
                      borderRadius: BorderRadius.circular(30),
                      elevation: 4,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(30),
                        onTap: () {
                          Navigator.pushReplacementNamed(context, '/');
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Center(
                            child: Text(
                              "Continuar comprando",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),

      //////////////////////////////////////////////////////
      /// BOTTOM NAVIGATION
      //////////////////////////////////////////////////////
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        currentIndex: selectedBottomIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == selectedBottomIndex) return;

          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/');
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/cuenta');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/carrito');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Cuenta"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Carrito"),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Menu"),
        ],
      ),
    );
  }
}