import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// 🔥 APP PRINCIPAL
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GridScreen(),
    );
  }
}

// 🔥 GRID VIEW
class GridScreen extends StatelessWidget {
  const GridScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> titulos = [
      "Salsa","Bachata","Hip Hop","Reggaetón","Ballet","Jazz",
      "Danza Contemporánea","Breakdance","K-Pop Dance","Flamenco",
      "Danza Árabe","Zumba","Tango","Danza Folclórica",
    ];

    final List<String> imagenes = [
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/salsita.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/bachatita.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/hiphops.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/reguetonn.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/ballets.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/jazz.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/contemporanea.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/Breakdance.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/K-Pop%20Dance.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/Flamenco.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/Danza%20%C3%81rabe.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/Zumba.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/Tango.jpg",
      "https://raw.githubusercontent.com/abi0738/imagenesdance/refs/heads/main/Danza%20Folcl%C3%B3rica.jpg",
    ];

    final items = List.generate(14, (i) {
      return {
        "img": imagenes[i],
        "titulo": titulos[i],
        "sub": "Disponible"
      };
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFCE4EC),

      // 🔥 APPBAR NEGRO + ROSA
      appBar: AppBar(
        title: const Text(
          "Clases",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.black,          // negro
                Color(0xFFF8BBD0),     // rosa bajito
              ],
            ),
          ),
        ),
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final item = items[index];

          return ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [

                // 🔥 IMAGEN
                Positioned.fill(
                  child: Image.network(
                    item["img"]!,
                    fit: BoxFit.cover,
                  ),
                ),

                // 🔥 DEGRADADO OSCURO
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black54,
                        ],
                      ),
                    ),
                  ),
                ),

                // 🔥 TEXTO
                Positioned(
                  bottom: 10,
                  left: 10,
                  right: 10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["titulo"]!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item["sub"]!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 4),

                      Row(
                        children: List.generate(
                          5,
                          (index) => const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 14,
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
    );
  }
}