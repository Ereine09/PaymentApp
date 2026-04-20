import 'package:flutter/material.dart';
import 'checkout_page.dart';

class ProductPage extends StatefulWidget{
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();

}

class _ProductPageState extends State<ProductPage> {
  int _quantity = 1;
  final double _price = 8500;


  @override
  Widget build(BuildContext context){

    final total = _quantity * _price;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  'https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/b8d2e6f0cdd940f6bb2988cb68ee5bf0_9366/Adizero_EVO_SL_Shoes_Black_JP7149_HM1.jpg',
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (_,__ ,___ ) => Container(
                   height: 220,
                   color: Colors.grey[800],
                   child: const Icon(
                     Icons.shopping_cart_rounded,
                     size: 80,
                     color: Colors.white54,
                   ),
                  ),
                ),
              ),
              
              const SizedBox(height:20),
              const Text(
                'Adizero Evo SL',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
                const SizedBox(height: 8),
                Text(
                    '₱${_price.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 18, color: Colors.greenAccent)
                ),
                const SizedBox(height: 12),
                Text(
                  'A responsive layer of LIGHTSTRIKE PRO foam in the midsole provides comfort and cushioning for optimal energy return.',
                  style: TextStyle(fontSize: 14, color: Colors.grey[400]),
              ),
              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton.filled(
                    onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                    icon: const Icon(Icons.remove),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.grey[800],
                      disabledBackgroundColor: Colors.grey[900],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      '$_quantity',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() => _quantity++),
                    icon: const Icon(Icons.add),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                    ),
                  )
                ],
              ),

              const SizedBox(height: 24),

              Center(
                child: Text(
                  'Total: ₱${total.toStringAsFixed(2)} ',
                  style: const TextStyle(fontSize: 16, color: Colors.white70),
                ),
              ),

              const Spacer(),
              ElevatedButton.icon(
                onPressed: () => Navigator.push(
                    context, MaterialPageRoute(
                    builder: (_) => CheckoutPage(
                      productName: 'Adizero Evo SL',
                      price: _price,
                      quantity: _quantity,
                    ),
                ),
                ),
                  icon: const Icon(Icons.shopping_cart),
                  label: Text('Buy Now - ₱${total.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ),
      );
  }
}