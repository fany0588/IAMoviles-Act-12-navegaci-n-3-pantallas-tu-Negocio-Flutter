import 'package:flutter/material.dart';

class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.9);

  int paginaActual = 0;
  Color colorPrimario = const Color(0xFFD7B899);

  // Lista de imágenes (6 imágenes de ejemplo)
  List<String> listaImagenes = [
    "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/cel.jpg",
    "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/compu.jpg",
    "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/control.jpg",
    "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/cafe.jpg",
    "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/colchon.jpg",
    "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/51Gf7BlSKGL._AC_SX522_.jpg",
  ];

  // Grupos de imágenes para cada contenedor deslizable
  List<List<String>> contenedoresImagenes = [
    [
      "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/cortinas.jpg",
      "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/audifonos.jpg",
      "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/regadera.jpg",
      "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/bolsa.jpg",
    ],
    [
      "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/sombra.jpg",
      "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/flor.jpg",
      "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/collar.jpg",
      "https://raw.githubusercontent.com/fany0588/imagenes-para-flutter-6toI-fecha-11-feb-2026/refs/heads/main/labial.jpg",
    ],
  ];

  void _cambiarFondo(int index) {
    setState(() {
      paginaActual = index;
      colorPrimario =
          index == 0 ? const Color(0xFFD7B899) : const Color(0xFF131921);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //////////////////////////////////////////////////////
      /// APPBAR
      //////////////////////////////////////////////////////
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(160),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          color: colorPrimario,
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            flexibleSpace: SafeArea(
              child: Column(
                children: [
                  // BUSCADOR
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Row(
                        children: [
                          SizedBox(width: 10),
                          Icon(Icons.search, color: Colors.black),
                          SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: "Buscar en Amazon.com.mx",
                                border: InputBorder.none,
                                isCollapsed: true,
                              ),
                            ),
                          ),
                          Icon(Icons.camera_alt, color: Colors.black),
                          SizedBox(width: 10),
                        ],
                      ),
                    ),
                  ),
                  // BOTONES CATEGORÍA
                  SizedBox(
  height: 45,
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Expanded(
        child: _botonCategoria("11000", icono: Icons.location_on),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: _botonCategoria("En 15 min"),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: _botonCategoria("Access"),
      ),
    ],
  ),
),
                ],
              ),
            ),
          ),
        ),
      ),
      //////////////////////////////////////////////////////
      /// BODY
      //////////////////////////////////////////////////////
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 700),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [colorPrimario, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),

                // CARRUSEL CON 4 IMÁGENES POR CONTENEDOR
                SizedBox(
                  height: 380,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: contenedoresImagenes.length,
                    onPageChanged: _cambiarFondo,
                    itemBuilder: (context, index) {
                      return _contenedorOfertas(
                        titulo: index == 0 ? "Ofertas que se acaban" : "Desde \$299",
                        imagenes: contenedoresImagenes[index],
                        color1: index == 0 ? const Color(0xFFD7B899) : const Color(0xFF131921),
                        colorTexto: index == 0 ? Colors.black : Colors.white,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 12),

                // INDICADORES
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(contenedoresImagenes.length, (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: paginaActual == index ? 18 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: paginaActual == index ? Colors.black : Colors.black26,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 30),

                // GRID PRODUCTOS
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: listaImagenes.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.85,
                    ),
                    itemBuilder: (context, index) {
                      return _cardProducto(listaImagenes[index]);
                    },
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        onTap: (index) {
          if (index == 1) {
            Navigator.pushReplacementNamed(context, '/cuenta');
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
      ),
    );
  }

  //////////////////////////////////////////////////////
  /// BOTÓN CATEGORÍA
  //////////////////////////////////////////////////////
  Widget _botonCategoria(String texto, {IconData? icono}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: () {},
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icono != null) ...[
              Icon(icono, size: 14, color: Colors.black54),
              const SizedBox(width: 6),
            ],
            Text(texto),
          ],
        ),
      ),
    );
  }

  //////////////////////////////////////////////////////
  /// CARD PRODUCTO
  //////////////////////////////////////////////////////
  Widget _cardProducto(String imagen) {
    return Material(
      borderRadius: BorderRadius.circular(18),
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Producto agregado al carrito"),
              duration: Duration(seconds: 1),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                child: Image.network(
                  imagen,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Producto destacado",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "\$299.00",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //////////////////////////////////////////////////////
  /// CONTENEDOR OFERTAS CON 4 IMÁGENES
  //////////////////////////////////////////////////////
  Widget _contenedorOfertas({
    required String titulo,
    required List<String> imagenes,
    required Color color1,
    required Color colorTexto,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: colorTexto,
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1,
              children: imagenes
                  .map((url) => ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.network(url, fit: BoxFit.cover),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}