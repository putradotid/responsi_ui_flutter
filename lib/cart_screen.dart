import 'package:flutter/material.dart';
import 'data_source.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double total = daftarBelanjaList.fold(0, (sum, item) => sum + (item['harga'] * item['jmlitem']));

    return Scaffold(
      appBar: AppBar(
        title: Text("My Cart 🛒"),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: daftarBelanjaList.length,
                itemBuilder: (context, index) {
                  var item = daftarBelanjaList[index];
                  return ListTile(
                    leading: Image.network(item['gambar'], width: 50),
                    title: Text(item['namamenu']),
                    subtitle: Text("${item['jmlitem']} x Rp ${item['harga'].toStringAsFixed(0)}"),
                    trailing: Text("Rp ${(item['jmlitem'] * item['harga']).toStringAsFixed(0)}"),
                  );
                },
              ),
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total:", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Rp ${total.toStringAsFixed(0)}", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: Text("Checkout"),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 16),
                backgroundColor: Colors.pinkAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
