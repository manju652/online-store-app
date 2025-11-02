import 'package:flutter/material.dart';
import '../../models/product.dart';
import 'shipping_address_screen.dart';

class PaymentSelectionScreen extends StatefulWidget {
  final Product product;
  final int quantity;
  final String? size;
  final String? color;

  const PaymentSelectionScreen({
    super.key,
    required this.product,
    required this.quantity,
    this.size,
    this.color,
  });

  @override
  _PaymentSelectionScreenState createState() => _PaymentSelectionScreenState();
}

class _PaymentSelectionScreenState extends State<PaymentSelectionScreen> {
  String? _selectedPaymentMethod;

  void _proceedToAddress() {
    if (_selectedPaymentMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a payment method'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ShippingAddressScreen(
          product: widget.product,
          quantity: widget.quantity,
          size: widget.size,
          color: widget.color,
          paymentMethod: _selectedPaymentMethod!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Payment Method'),
        backgroundColor: Colors.blue[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Summary
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: NetworkImage(widget.product.imageUrl),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.product.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Quantity: ${widget.quantity}',
                                style: const TextStyle(color: Colors.grey),
                              ),
                              if (widget.size != null) Text(
                                'Size: ${widget.size}',
                                style: const TextStyle(color: Colors.grey),
                              ),
                              if (widget.color != null) Text(
                                'Color: ${widget.color}',
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '\$${(widget.product.price * widget.quantity).toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            const Text(
              'Select Payment Method',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Payment Options
            Card(
              child: Column(
                children: [
                  // Online Payment
                  ListTile(
                    leading: const Icon(Icons.credit_card, color: Colors.blue),
                    title: const Text('Online Payment'),
                    subtitle: const Text('Pay with credit/debit card or UPI'),
                    trailing: Radio<String>(
                      value: 'Online Payment',
                      groupValue: _selectedPaymentMethod,
                      onChanged: (value) {
                        setState(() {
                          _selectedPaymentMethod = value;
                        });
                      },
                    ),
                    onTap: () {
                      setState(() {
                        _selectedPaymentMethod = 'Online Payment';
                      });
                    },
                  ),
                  
                  const Divider(height: 1),
                  
                  // Cash on Delivery
                  ListTile(
                    leading: const Icon(Icons.money, color: Colors.green),
                    title: const Text('Cash on Delivery'),
                    subtitle: const Text('Pay when you receive the order'),
                    trailing: Radio<String>(
                      value: 'Cash on Delivery',
                      groupValue: _selectedPaymentMethod,
                      onChanged: (value) {
                        setState(() {
                          _selectedPaymentMethod = value;
                        });
                      },
                    ),
                    onTap: () {
                      setState(() {
                        _selectedPaymentMethod = 'Cash on Delivery';
                      });
                    },
                  ),
                ],
              ),
            ),
            
            const Spacer(),
            
            // Proceed Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _proceedToAddress,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[700],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Proceed to Shipping Address',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}