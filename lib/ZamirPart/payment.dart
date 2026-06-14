import 'package:flutter/material.dart';
import '../MishaPart/tutor_model.dart';

class PaymentPage extends StatefulWidget {
  final User user;
  final Tutor tutor;
  final int monthCount;
  final String selectedDate;
  final String selectedTime;
  final String sessionType;

  const PaymentPage({
    super.key,
    required this.user,
    required this.tutor,
    required this.monthCount,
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

  double get _originalPrice => widget.tutor.price * widget.monthCount;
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
      if (!mounted) return;
      Navigator.pop(context); // Close loading

      // 1. Create the detailed record
      final record = BookingRecord(
        tutorName: widget.tutor.name,
        subject: widget.tutor.subject,
        date: widget.selectedDate,
        time: widget.selectedTime,
        sessionType: widget.sessionType,
        amount: _finalTotal,
        monthCount: widget.monthCount,
        timestamp: DateTime.now(),
      );

      // 2. Add to user session data (triggers notifyListeners)
      widget.user.addBooking(record);

      showDialog(
        context: context,
        builder: (context) {
          final theme = Theme.of(context);
          final colorScheme = theme.colorScheme;
          return AlertDialog(
            backgroundColor: colorScheme.surface,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Payment Successful!',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: colorScheme.onSurface,
                  )
                ),
                const SizedBox(height: 8),
                Text('Subscription for ${widget.tutor.name} is active.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: theme.hintColor),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pop(context); // Back to booking
                  Navigator.pop(context); // Back to previous
                },
                child: Text('Return to Home', style: TextStyle(color: colorScheme.primary)),
              )
            ],
          );
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final primaryColor = colorScheme.primary;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Checkout', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -0.5)),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Card
            Text('Booking Summary',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              )
            ),
            const SizedBox(height: 12),
            Card(
              color: colorScheme.surface,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: theme.dividerColor.withOpacity(0.05)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: primaryColor.withOpacity(0.2), width: 2),
                          ),
                          child: CircleAvatar(radius: 30, backgroundImage: NetworkImage(widget.tutor.imageUrl)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(widget.tutor.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: colorScheme.onSurface,
                                )
                              ),
                              Text(widget.tutor.subject,
                                style: TextStyle(color: theme.hintColor, fontWeight: FontWeight.w600)
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 32, color: theme.dividerColor.withOpacity(0.1)),
                    _itemRow(context, 'Start Date', widget.selectedDate),
                    _itemRow(context, 'Time Slot', widget.selectedTime),
                    _itemRow(context, 'Duration', '${widget.monthCount} Month(s)'),
                    _itemRow(context, 'Session Type', widget.sessionType),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
            // Payment Method
            Text('Payment Method',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              )
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 2.5,
              ),
              itemCount: _paymentMethods.length,
              itemBuilder: (context, index) {
                final method = _paymentMethods[index];
                bool isSelected = _selectedMethod == method['name'];
                return GestureDetector(
                  onTap: () => setState(() => _selectedMethod = method['name']),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? primaryColor.withOpacity(0.1) : colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? primaryColor : theme.dividerColor.withOpacity(0.1),
                        width: isSelected ? 2 : 1,
                      ),
                      boxShadow: isSelected ? [] : [
                        BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(method['icon'],
                          size: 20,
                          color: isSelected ? primaryColor : theme.hintColor
                        ),
                        const SizedBox(width: 10),
                        Text(method['name'],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                            color: isSelected ? primaryColor : colorScheme.onSurface.withOpacity(0.8)
                          )
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),
            // Promo Code
            Text('Promo Code',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              )
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))
                      ],
                    ),
                    child: TextField(
                      controller: _promoController,
                      style: TextStyle(color: colorScheme.onSurface, fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        hintText: 'Enter Code',
                        hintStyle: TextStyle(color: theme.hintColor),
                        filled: true,
                        fillColor: Colors.transparent,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.1)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.1)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: primaryColor, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _applyPromo,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                    shadowColor: primaryColor.withOpacity(0.3),
                  ),
                  child: const Text('Apply', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),

            const SizedBox(height: 32),
            // Final Total Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
                border: Border.all(color: primaryColor.withOpacity(0.05)),
              ),
              child: Column(
                children: [
                  _summaryRow(context, 'Monthly Fee', 'RM ${widget.tutor.price.toStringAsFixed(2)}'),
                  _summaryRow(context, 'Months', 'x ${widget.monthCount}'),
                  if (_discountAmount > 0)
                    _summaryRow(context, 'Discount', '- RM ${_discountAmount.toStringAsFixed(2)}', isDiscount: true),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Divider(height: 1, color: theme.dividerColor.withOpacity(0.1)),
                  ),
                  _summaryRow(context, 'Total Payment', 'RM ${_finalTotal.toStringAsFixed(2)}', isTotal: true),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _processPayment,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: colorScheme.onPrimary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        elevation: 8,
                        shadowColor: primaryColor.withOpacity(0.4),
                      ),
                      child: const Text('Confirm & Pay',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 0.5)
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _itemRow(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: theme.hintColor, fontWeight: FontWeight.w500)),
          Text(value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            )
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(BuildContext context, String label, String value, {bool isTotal = false, bool isDiscount = false}) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(
            fontSize: isTotal ? 18 : 15,
            fontWeight: isTotal ? FontWeight.w900 : FontWeight.w500,
            color: colorScheme.onSurface,
          )),
          Text(value, style: TextStyle(
            fontSize: isTotal ? 22 : 15,
            fontWeight: isTotal ? FontWeight.w900 : FontWeight.bold,
            color: isDiscount
                ? Colors.green
                : (isTotal ? colorScheme.primary : colorScheme.onSurface),
          )),
        ],
      ),
    );
  }
}
