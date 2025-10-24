import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: PrimeVideoMockup()));
}

class PrimeVideoMockup extends StatelessWidget {
  const PrimeVideoMockup({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Row(
          children: [
            Image.network(
              'https://m.media-amazon.com/images/G/01/digital/video/web/Logo-min.png',
              height: 25,
            ),
            const SizedBox(width: 30),
            const Text('Inicio', style: TextStyle(color: Colors.white, fontSize: 14)),
            const SizedBox(width: 20),
            const Text('Películas', style: TextStyle(color: Colors.white54, fontSize: 14)),
            const SizedBox(width: 20),
            const Text('Series', style: TextStyle(color: Colors.white54, fontSize: 14)),
            const Spacer(),
            const Icon(Icons.search, color: Colors.white54),
            const SizedBox(width: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white54),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text('ES', style: TextStyle(color: Colors.white54, fontSize: 12)),
            ),
            const SizedBox(width: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00A8E1),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text('Suscríbete a Prime', style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HERO SECTION
            SizedBox(
              height: size.height * 0.60,
              child: Stack(
                children: [
                  Container(
                    width: size.width,
                    height: size.height * 0.60,
                    child: Image.asset(
                      'assets/banner.webp',
                      fit: BoxFit.cover,
                      alignment: Alignment.centerRight,
                    ),
                  ),

                  // ONLY LEFT HALF OVERLAY
                  Container(
                    width: size.width * 0.50,
                    height: size.height * 0.60,
                    color: Colors.black.withOpacity(0.90),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isPhone = size.width < 600;
                        final isTablet = size.width >= 600 && size.width < 900;
                        
                        final titleSize = isPhone ? 24.0 : (isTablet ? 28.0 : 32.0);
                        final descSize = isPhone ? 13.0 : (isTablet ? 14.0 : 16.0);
                        
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isPhone ? 20 : (isTablet ? 30 : 40),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Te damos la bienvenida a Prime Video",
                                style: TextStyle(
                                  fontSize: titleSize,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  height: 1.2,
                                ),
                              ),
                              SizedBox(height: isPhone ? 15 : 20),
                              Text(
                                "Disfruta de títulos Amazon Original exclusivos, además de películas y series populares, por 25,90 PEN/mes. Disfruta ahora, cancela en cualquier momento.",
                                style: TextStyle(
                                  fontSize: descSize,
                                  height: 1.5,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: isPhone ? 20 : 30),
                          Container(
                            width: size.width * (isPhone ? 0.35 : 0.42),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SizedBox(
                                  height: 48,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF00A8E1),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                    onPressed: () {},
                                    child: const Text(
                                      "Comenzar periodo de prueba",
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    const Divider(
                                      color: Colors.white30,
                                      thickness: 1,
                                    ),
                                    Container(
                                      color: Colors.black,
                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                      child: const Text(
                                        "o",
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                SizedBox(
                                  height: 48,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                    onPressed: () {},
                                    child: const Text(
                                      "Iniciar sesión",
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // FEATURES SECTION
            LayoutBuilder(
              builder: (context, constraints) {
                // Definimos los breakpoints
                final isPhone = constraints.maxWidth < 600;
                final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 900;
                
                final features = [
                  _FeatureItem(
                    img: 'assets/devices.png',
                    text: "Ver en cualquier parte\nDisfruta desde la web o con la aplicación de Prime Video en tu teléfono, tablet o ciertos Smart TV en hasta 3 dispositivos al mismo tiempo.",
                  ),
                  _FeatureItem(
                    img: 'assets/wifi.png',
                    text: "Descarga y disfruta sin conexión\nGuarda contenido en tu dispositivo móvil y disfrútalo sin conexión desde cualquier lugar.",
                  ),
                  _FeatureItem(
                    img: 'assets/phone.png',
                    text: "Calidad excepcional\nDisfruta de títulos en HD y UHD/4K de alta calidad y audio Dolby Atmos en dispositivos compatibles.",
                  ),
                ];

                if (isPhone) {
                  // Vista de teléfono: elementos en columna
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                    child: Column(
                      children: features.map((feature) => Padding(
                        padding: const EdgeInsets.only(bottom: 40),
                        child: SizedBox(
                          width: constraints.maxWidth * 0.8,
                          child: feature,
                        ),
                      )).toList(),
                    ),
                  );
                } else if (isTablet) {
                  // Vista de tablet: 2 elementos por fila
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
                    child: Wrap(
                      spacing: 30,
                      runSpacing: 40,
                      alignment: WrapAlignment.center,
                      children: features.map((feature) => SizedBox(
                        width: (constraints.maxWidth - 90) / 2,
                        child: feature,
                      )).toList(),
                    ),
                  );
                } else {
                  // Vista de escritorio: 3 elementos en fila
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 40),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: features.map((feature) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: feature,
                        ),
                      )).toList(),
                    ),
                  );
                }
              },
            ),
            const SizedBox(height: 50),

            Container(
              color: Colors.black87,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  const Text(
                    "Prime Video",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Términos y Aviso de privacidad",
                          style: TextStyle(
                            color: Color(0xFF00A8E1),
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Envíanos tus comentarios",
                          style: TextStyle(
                            color: Color(0xFF00A8E1),
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Ayuda",
                          style: TextStyle(
                            color: Color(0xFF00A8E1),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "© 1996-2024, Amazon.com, Inc. o sus filiales",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final String img;
  final String text;

  const _FeatureItem({required this.img, required this.text});

  @override
  Widget build(BuildContext context) {
    final List<String> textParts = text.split('\n');
    final String title = textParts[0];
    final String description = textParts.sublist(1).join('\n');
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 800;

    final iconSize = isSmallScreen ? 120.0 : 150.0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 15 : 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: iconSize,
            height: iconSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF00A8E1).withOpacity(0.1),
            ),
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Image.asset(
                img,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: isSmallScreen ? 20 : 24,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              color: Colors.white70,
              fontSize: isSmallScreen ? 13 : 14,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
