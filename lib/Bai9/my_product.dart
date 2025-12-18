import 'package:flutter/material.dart';
import 'package:flutter_application_1/Bai9/api.dart';
import 'package:flutter_application_1/Bai9/product.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProduct();
}

class _MyProduct extends State<MyProduct> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sản phẩm"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder(
        future: testapi.getAllProduct(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Text("Lỗi dữ liệu");
          }
          if (!snap.hasData) {
            return Text("Không có dữ liệu");
          }
          return ProductGrid(snap.data!);
        },
      ),
    );
  }
}


class ProductGrid extends StatelessWidget {
  final List<Product> products;

  const ProductGrid(this.products, {super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(10),
      itemCount: products.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,    
        crossAxisSpacing: 10, 
        mainAxisSpacing: 10,   
        childAspectRatio: 0.65,  
      ),
      itemBuilder: (context, index) {
        return ProductItem(products[index]);
      },
    );
  }
}

class ProductItem extends StatelessWidget {
  final Product p;

  const ProductItem(this.p, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  p.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),


            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                p.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(left: 8, bottom: 8),
              child: Text(
                "\$${p.price}",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
