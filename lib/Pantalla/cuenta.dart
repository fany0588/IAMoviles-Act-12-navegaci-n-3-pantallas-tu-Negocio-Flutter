import 'package:flutter/material.dart';

class CuentaScreen extends StatefulWidget {
  const CuentaScreen({super.key});

  @override
  State<CuentaScreen> createState() => _CuentaScreenState();
}

class _CuentaScreenState extends State<CuentaScreen> {

  int botonSeleccionado = -1;
  final Color colorPrimario = const Color(0xFF131921);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(170),
        child: _buildAppBar(),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            _seccionTitulo("Mis pedidos"),
            _botonGrande(
              texto: "Regresar a la página de inicio",
              icono: Icons.home_outlined,
              index: 0,
              onTap: () {
                Navigator.pushReplacementNamed(context, '/');
              },
            ),

            const SizedBox(height: 25),

            _seccionTitulo("Comprar de nuevo"),
            _botonGrande(
              texto: "Ver productos comprados",
              icono: Icons.shopping_bag_outlined,
              index: 1,
            ),

            const SizedBox(height: 25),

            _seccionTitulo("Lista de regalos"),
            _botonGrande(
              texto: "Crear nueva lista",
              icono: Icons.card_giftcard,
              index: 2,
            ),

            const SizedBox(height: 30),

            _seccionTitulo("Mi cuenta"),

            const SizedBox(height: 15),

            //////////////////////////////////////////////////////
/// CUADRITOS (Pedidos, Pagos, Saldo, Dirección)
//////////////////////////////////////////////////////
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    _botonCuadradoFlexible("Pedidos", Icons.local_shipping),
    _botonCuadradoFlexible("Pagos", Icons.credit_card),
    _botonCuadradoFlexible("Saldo", Icons.account_balance_wallet),
    _botonCuadradoFlexible("Dirección", Icons.location_on),
  ],
),
          ],
        ),
      ),

      bottomNavigationBar: _bottomBar(),
    );
  }

  //////////////////////////////////////////////////////
  /// APPBAR
  //////////////////////////////////////////////////////

  Widget _buildAppBar() {
    return AppBar(
      backgroundColor: colorPrimario,
      elevation: 0,
      flexibleSpace: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              /// BUSCADOR
              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    )
                  ],
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: Icon(Icons.camera_alt),
                    hintText: "Buscar en Amazon.com.mx",
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: const [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Colors.black),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Hola, Estefanía 👋",
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                  ),
                  Icon(Icons.settings, color: Colors.white),
                  SizedBox(width: 15),
                  Icon(Icons.notifications, color: Colors.white),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  //////////////////////////////////////////////////////
  /// TITULO SECCIÓN
  //////////////////////////////////////////////////////

  Widget _seccionTitulo(String texto) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  //////////////////////////////////////////////////////
  /// BOTÓN GRANDE MEJORADO
  //////////////////////////////////////////////////////

  Widget _botonGrande({
    required String texto,
    required IconData icono,
    required int index,
    VoidCallback? onTap,
  }) {
    bool seleccionado = botonSeleccionado == index;

    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: () {
        setState(() {
          botonSeleccionado = index;
        });
        if (onTap != null) onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(top: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: seleccionado ? Colors.amber[200] : Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icono, size: 26),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                texto,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }

  //////////////////////////////////////////////////////
  /// BOTÓN CUADRADO MEJORADO
  //////////////////////////////////////////////////////

Widget _botonCuadradoFlexible(String texto, IconData icono) {
  return Expanded(
    child: InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4), // pequeño espacio entre ellos
        padding: const EdgeInsets.all(10),
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 28),
            const SizedBox(height: 8),
            Text(
              texto,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    ),
  );
}

  //////////////////////////////////////////////////////
  /// BOTTOM BAR
  //////////////////////////////////////////////////////

  Widget _bottomBar() {
    return BottomNavigationBar(
      currentIndex: 1,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.black,       // ✅ color negro para el item activo
      unselectedItemColor: Colors.black54,
      onTap: (index) {
        if (index == 0) {
          Navigator.pushReplacementNamed(context, '/');
        } else if (index == 2) {
          Navigator.pushReplacementNamed(context, '/carrito');
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Cuenta"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Carrito"),
        BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Menú"),
      ],
    );
  }
}