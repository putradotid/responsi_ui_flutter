import 'package:flutter/material.dart';
import 'package:responsi/data_source.dart';
import 'package:responsi/profile.dart';
import 'package:responsi/cart_screen.dart';
import 'package:responsi/MenuListPage.dart';

void main(List<String> args) {
  runApp(FoodeeApp());
}

class FoodeeApp extends StatelessWidget {
  const FoodeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage(), debugShowCheckedModeBanner: false);
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                margin: EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25), // sudut membulat
                  color: const Color.fromARGB(
                    255,
                    247,
                    255,
                    220,
                  ), // latar belakang (opsional)
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 3,
                      offset: Offset(-4, 4),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Gambar profil di kiri
                    Container(
                      width: 50,
                      height: 50,
                      margin: EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        image: DecorationImage(
                          image: NetworkImage("https://picsum.photos/200"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    // Text di kanan gambar
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome back, Pin!",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "How hungry are you?",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Search bar + tombol filter
              Row(
                children: [
                  // Search bar (Expanded agar fleksibel)
                  Expanded(
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search...",
                          hintStyle: TextStyle(color: Colors.grey),
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 12),

                  // Tombol filter bulat dengan ikon
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.pink.shade200, // Warna pink soft
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 3,
                          offset: Offset(-4, 4),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: Icon(Icons.tune, color: Colors.white, size: 20),
                      onPressed: () {
                        // Aksi saat tombol ditekan
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Text(
                "Today's Menu",
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              SizedBox(height: 20),

              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12), // Sudut membulat
                  color: const Color.fromARGB(
                    255,
                    117,
                    230,
                    107,
                  ), // Optional: warna latar belakang
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Free Donut!\nFor orders over \$20",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Image.network("https://picsum.photos/60", width: 60),
                  ],
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 160,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children:
                      daftarMenuList.map((kategori) {
                        return GestureDetector(
                          onTap: () {
                            final menu = kategori['menuList'];
                            if (menu != null && menu is List) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) => MenuListPage(
                                        kategori: kategori['kategori'],
                                        menuList:
                                            List<Map<String, dynamic>>.from(
                                              menu,
                                            ),
                                      ),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "Menu untuk kategori '${kategori['kategori']}' belum tersedia",
                                  ),
                                ),
                              );
                            }
                          },
                          child: Container(
                            margin: EdgeInsets.only(right: 12),
                            width: 150,
                            decoration: BoxDecoration(
                              color: kategori['warna'],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.network(
                                  kategori['gambar'],
                                  width: 100,
                                  height: 40,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  kategori['kategori'],
                                  style: TextStyle(fontSize: 12),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                ),
              ),

              SizedBox(height: 20),

              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.pink.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Image(
                      image: NetworkImage("https://picsum.photos/80"),
                      width: 150,
                      height: 150,
                    ),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Frenchdog",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("Tasty & Spicy 🌶️🌶️🌶️"),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // default index (0=Profile, 1=Home, 2=Cart)
        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfilPage()),
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomePage()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CartScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),label: "Cart",),
        ],
      ),
    );
  }
}
