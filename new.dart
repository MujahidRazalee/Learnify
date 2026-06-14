import 'package:flutter/material.dart';
import '../MishaPart/tutor_model.dart';

class PaymentPage extends StatefulWidget {
  final User user;
  final Tutor tutor;
  final int sessionCount;
  final String selectedDate;
  final String selectedTime;
  final String sessionType;

  const PaymentPage({
    super.key,
    required this.user,
    required this.tutor,
    required this.sessionCount,
    required this.selectedDate,
    required this.selectedTime,
    required this.sessionType,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String? _selectedMethod;
  final TextEditingController _promoController = TextEditingController();
  double _discountPercentage = 0.0;
  bool _isApplied = false;

  final List<Map<String, dynamic>> _paymentMethods = [
    {'name': 'Online Banking', 'icon': Icons.account_balance},
    {'name': 'Debit Card', 'icon': Icons.credit_card},
    {'name': 'Credit Card', 'icon': Icons.payment},
    {'name': 'E-Wallet', 'icon': Icons.account_balance_wallet},
  ];

  double get _originalPrice => widget.tutor.price * widget.sessionCount;

  double get _discountAmount => _originalPrice * _discountPercentage;

  double get _finalTotal => _originalPrice - _discountAmount;

  void _applyPromo() {
    String code = _promoController.text.trim().toUpperCase();
    setState(() {
      if (code == 'SAVE10') {
        _discountPercentage = 0.10;
        _isApplied = true;
      } else if (code == 'WELCOME20') {
        _discountPercentage = 0.20;
        _isApplied = true;
      } else {
        _discountPercentage = 0.0;
        _isApplied = false;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid Promo Code')),
        );
      }
    });
  }

  void _processPayment() {
    if (_selectedMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a payment method')),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    // Simulate Payment Processing
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context); // Close loading

      // 1. Create the booking record
      final record = BookingRecord(
        tutorName: widget.tutor.name,
        subject: widget.tutor.subject,
        date: widget.selectedDate,
        time: widget.selectedTime,
        sessionType: widget.sessionType,
        amount: _finalTotal,
        timestamp: DateTime.now(),
      );

      // 2. Add to user session data (triggers notifyListeners)
      widget.user.addBooking(record);

      showDialog(
        context: context,
        builder: (context) =>
            AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              title: const Icon(
                  Icons.check_circle, color: Colors.green, size: 60),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Payment Successful!', style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 8),
                  Text('Your session with ${widget.tutor.name} is confirmed.',
                      textAlign: TextAlign.center),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Close dialog
                    Navigator.pop(context); // Back to booking
                    Navigator.pop(context); // Back to dashboard/tutor list
                  },
                  child: const Text('Return to Home'),
                )
              ],
            ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.blue.shade700;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text('Checkout',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: primaryColor,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Card
            const Text('Booking Summary',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _itemRow('Tutor', widget.tutor.name),
                    _itemRow('Subject', widget.tutor.subject),
                    _itemRow('Date', widget.selectedDate),
                    _itemRow('Time', widget.selectedTime),
                    _itemRow('Sessions', '${widget.sessionCount} Sessions'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
            // Payment Method
            const Text('Payment Method',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.8,
              ),
              itemCount: _paymentMethods.length,
              itemBuilder: (context, index) {
                final method = _paymentMethods[index];
                bool isSelected = _selectedMethod == method['name'];
                return GestureDetector(
                  onTap: () => setState(() => _selectedMethod = method['name']),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? primaryColor.withOpacity(0.1) : Colors
                          .white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: isSelected ? primaryColor : Colors.grey
                              .shade300),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(method['icon'], size: 18,
                            color: isSelected ? primaryColor : Colors.grey),
                        const SizedBox(width: 8),
                        Text(method['name'], style: TextStyle(fontSize: 12,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal)),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),
            // Promo
            const Text('Promo Code',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _promoController,
                    decoration: InputDecoration(
                      hintText: 'Enter Code',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _applyPromo,
                  style: ElevatedButton.styleFrom(backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: const Text(
                      'Apply', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),

            const SizedBox(height: 32),
            // Final Total Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.05), blurRadius: 10)
                  ]),
              child: Column(
                children: [
                  _summaryRow('Original Price',
                      'RM ${_originalPrice.toStringAsFixed(2)}'),
                  if (_discountAmount > 0)
                    _summaryRow('Discount',
                        '- RM ${_discountAmount.toStringAsFixed(2)}',
                        isDiscount: true),
                  const Divider(height: 24),
                  _summaryRow(
                      'Total Payment', 'RM ${_finalTotal.toStringAsFixed(2)}',
                      isTotal: true),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _processPayment,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text('Confirm & Pay', style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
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

  Widget _itemRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value,
      {bool isTotal = false, bool isDiscount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: isTotal ? 18 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
        Text(value, style: TextStyle(fontSize: isTotal ? 20 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isDiscount ? Colors.green : (isTotal
                ? Colors.blue.shade700
                : Colors.black))),
      ],
    );
  }
}