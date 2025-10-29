import 'package:flutter/material.dart';
import 'data_source.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Foodee"),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text("Today's Menu 🍽️", style: Theme.of(context).textTheme.headlineMedium),
          SizedBox(height: 16),
          for (var kategori in daftarMenuList)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(kategori['kategori'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(
                  height: 150,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (var menu in kategori['menuList'])
                        Container(
                          width: 120,
                          margin: EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            color: kategori['warna'],
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Image.network(menu['gambar'], height: 80),
                              SizedBox(height: 4),
                              Text(menu['namamenu'], style: TextStyle(fontWeight: FontWeight.bold)),
                              Text('Rp ${menu['harga'].toStringAsFixed(0)}'),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
              ],
            ),
        ],
      ),
    );
  }
}
