import 'package:flutter/material.dart';
import 'package:responsi/data_source.dart'; // pastikan ini path yg benar
import 'package:responsi/cart_screen.dart';

class MenuListPage extends StatefulWidget {
  final String kategori;
  final List<Map<String, dynamic>> menuList;

  MenuListPage({super.key, required this.kategori, required this.menuList});

  @override
  State<MenuListPage> createState() => _MenuListPageState();
}

class _MenuListPageState extends State<MenuListPage> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final menu = widget.menuList[0]; // Hanya tampilkan item pertama

    return Scaffold(
      backgroundColor: Color(0xFFFDF7F9),
      appBar: AppBar(
        title: Text(widget.kategori),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nama Menu
            Text(
              menu['namamenu'],
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8),

            // Label-label
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: menu['warnalabel1'],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(menu['label1'], style: TextStyle(fontSize: 12)),
                ),
                SizedBox(width: 8),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: menu['warnalabel2'],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(menu['label2'], style: TextStyle(fontSize: 12)),
                ),
              ],
            ),

            SizedBox(height: 20),

            // Gambar Makanan
            Center(
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  image: DecorationImage(
                    image: NetworkImage(menu['gambar']),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),

            // Deskripsi
            Text(
              menu['deskripsi'],
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),

            SizedBox(height: 30),

            // Harga
            Row(
              children: [
                Text(
                  "Harga:",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                SizedBox(width: 8),
                Text(
                  "Rp ${menu['harga'].toStringAsFixed(0)}",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
              ],
            ),

            Spacer(),

            // Tambah & Kurang Jumlah + Add to Cart
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (quantity > 1) quantity--;
                    });
                  },
                  icon: Icon(Icons.remove_circle_outline, color: Colors.pink),
                ),
                Text(
                  '$quantity',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  icon: Icon(Icons.add_circle_outline, color: Colors.pink),
                ),
                Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    // Cek apakah menu sudah ada
                    final index = daftarBelanjaList.indexWhere(
                      (item) => item['namamenu'] == menu['namamenu'],
                    );

                    if (index != -1) {
                      // Update quantity kalau sudah ada
                      daftarBelanjaList[index]['jmlitem'] += quantity;
                    } else {
                      // Tambahkan item baru
                      daftarBelanjaList.add({
                        'namamenu': menu['namamenu'],
                        'harga': menu['harga'],
                        'gambar': menu['gambar'],
                        'jmlitem': quantity,
                      });
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${menu['namamenu']} ditambahkan ke keranjang',
                        ),
                      ),
                    );

                    // (Opsional) Navigasi ke CartPage
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) =>
                                CartScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Add to Cart\nRp ${(menu['harga'] * quantity).toStringAsFixed(0)}",
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


