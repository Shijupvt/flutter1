import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Pet Adoption Info",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.teal.shade50,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          bodyMedium: TextStyle(fontSize: 15),
        ),
      ),
      home: const PetCatalogScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PetCatalogScreen extends StatelessWidget {
  const PetCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> pets = [
      {
        'name': 'Bella 🐶',
        'image': 'https://images.pexels.com/photos/1490908/pexels-photo-1490908.jpeg?cs=srgb&dl=pexels-svetozar-milashevich-99573-1490908.jpg&fm=jpg',
        'description':
            'A friendly Labrador retriever, 2 years old, loves kids and outdoor walks. Vaccinated and healthy.'
      },
      {
        'name': 'Milo ',
        'image': 'https://images.pexels.com/photos/34389842/pexels-photo-34389842/free-photo-of-curious-orange-cat-watching-sunset-indoors.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500',
        'description':
            'Playful orange tabby cat, 1.5 years old, litter-trained and very affectionate. Perfect for families.'
      },
      {
        'name': 'Luna ',
        'image': 'https://images.pexels.com/photos/2253275/pexels-photo-2253275.jpeg?cs=srgb&dl=pexels-helenalopes-2253275.jpg&fm=jpg',
        'description':
            'Calm and loyal German Shepherd mix, 3 years old. Loves to guard and cuddle. Spayed and microchipped.'
      },
      {
        'name': 'Coco ',
        'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/05/Parrot.jpg/2560px-Parrot.jpg',
        'description':
            'Colorful parrot, 4 years old, talks and whistles tunes. Friendly and sociable with gentle handling.'
      },

    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("🐾 Pet Adoption Info"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: pets.length,
        itemBuilder: (context, index) {
          final pet = pets[index];
          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 4,
            margin: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(15)),
                  child: Image.network(
                    pet['image']!,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Text(
                    pet['name']!,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Text(
                    pet['description']!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          );
        },
      ),
    );
  }
}
