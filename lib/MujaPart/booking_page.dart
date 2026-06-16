import 'package:flutter/material.dart';
import '../MishaPart/tutor_model.dart';
import 'notification_page.dart';
import '../ZamirPart/payment.dart';

class BookingPage extends StatefulWidget {
  final Tutor tutor;
  final User user;

  const BookingPage({super.key, required this.tutor, required this.user});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  int _selectedDateIndex = 1; 
  String _selectedTime = '11:00 AM';
  String _selectedSessionType = 'Online';
  int _durationMonths = 1; 

  final List<Map<String, String>> _dates = [
    {'day': 'Mon', 'date': '21'},
    {'day': 'Tue', 'date': '22'},
    {'day': 'Wed', 'date': '23'},
    {'day': 'Thu', 'date': '24'},
    {'day': 'Fri', 'date': '25'},
    {'day': 'Sat', 'date': '26'},
  ];

  final List<String> _timeSlots = ['9:00 AM', '11:00 AM', '2:00 PM', '4:00 PM'];

  void _goToPayment() {
    final String dateStr = "${_dates[_selectedDateIndex]['day']} ${_dates[_selectedDateIndex]['date']} Oct";
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentPage(
          user: widget.user,
          tutor: widget.tutor,
          monthCount: _durationMonths,
          selectedDate: dateStr,
          selectedTime: _selectedTime,
          sessionType: _selectedSessionType,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    double currentTotalPrice = widget.tutor.price * _durationMonths;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0.5,
        title: const Text('Booking Session', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationPage(user: widget.user))),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTutorHeader(theme),
            const SizedBox(height: 24),
            _buildSectionTitle('Select Start Date', theme),
            _buildDateList(theme),
            const SizedBox(height: 32),
            _buildSectionTitle('Time Slot', theme),
            _buildTimeSlotList(theme),
            const SizedBox(height: 32),
            _buildSectionTitle('Enrollment Duration', theme),
            _buildMonthCounter(theme),
            const SizedBox(height: 32),
            _buildSectionTitle('Session Type', theme),
            _buildSessionTypeSelector(theme),
            const SizedBox(height: 32),
            _buildPaymentSummary(currentTotalPrice, theme),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: _goToPayment,
                  child: const Text('Confirm Booking', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildTutorHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface, 
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20))
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30, 
            backgroundColor: theme.colorScheme.primary.withOpacity(0.1), 
            child: Icon(Icons.person, color: theme.colorScheme.primary, size: 40)
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.tutor.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
                Text(widget.tutor.subject, style: TextStyle(color: theme.hintColor, fontSize: 14)),
                Text('Monthly Subscription Plan', style: TextStyle(color: theme.colorScheme.primary, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Text('RM${widget.tutor.price.toStringAsFixed(0)}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
        ],
      ),
    );
  }

  Widget _buildMonthCounter(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _counterBtn(Icons.remove, () { if (_durationMonths > 1) setState(() => _durationMonths--); }, theme),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('$_durationMonths', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
          ),
          _counterBtn(Icons.add, () => setState(() => _durationMonths++), theme),
          const Spacer(),
          Text('Months', style: TextStyle(color: theme.hintColor, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _counterBtn(IconData icon, VoidCallback onTap, ThemeData theme) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withOpacity(0.1), 
          borderRadius: BorderRadius.circular(10)
        ),
        child: Icon(icon, color: theme.colorScheme.primary),
      ),
    );
  }

  Widget _buildPaymentSummary(double total, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer, 
        borderRadius: BorderRadius.circular(20)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Estimated Total', style: TextStyle(color: theme.colorScheme.onPrimaryContainer.withOpacity(0.8), fontSize: 16)),
          Text('RM ${total.toStringAsFixed(2)}', style: TextStyle(color: theme.colorScheme.onPrimaryContainer, fontSize: 22, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, ThemeData theme) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20), 
    child: Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface))
  );
  
  Widget _buildDateList(ThemeData theme) => SizedBox(height: 100, child: ListView.builder(
    scrollDirection: Axis.horizontal, 
    padding: const EdgeInsets.symmetric(horizontal: 12), 
    itemCount: _dates.length, 
    itemBuilder: (context, index) {
      final isSelected = _selectedDateIndex == index;
      return GestureDetector(
        onTap: () => setState(() => _selectedDateIndex = index), 
        child: Container(
          width: 75, 
          margin: const EdgeInsets.symmetric(horizontal: 8), 
          decoration: BoxDecoration(
            color: isSelected ? theme.colorScheme.primary : theme.colorScheme.surface, 
            borderRadius: BorderRadius.circular(16),
            border: isSelected ? null : Border.all(color: theme.dividerColor.withOpacity(0.1)),
          ), 
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, 
            children: [
              Text(_dates[index]['day']!, style: TextStyle(color: isSelected ? theme.colorScheme.onPrimary.withOpacity(0.8) : theme.hintColor, fontSize: 12)), 
              Text(_dates[index]['date']!, style: TextStyle(color: isSelected ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface, fontSize: 20, fontWeight: FontWeight.bold))
            ]
          )
        )
      );
  }));

  Widget _buildTimeSlotList(ThemeData theme) => SingleChildScrollView(
    scrollDirection: Axis.horizontal, 
    padding: const EdgeInsets.symmetric(horizontal: 16), 
    child: Row(children: _timeSlots.map((time) {
      final isSelected = _selectedTime == time;
      return GestureDetector(
        onTap: () => setState(() => _selectedTime = time), 
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 6), 
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12), 
          decoration: BoxDecoration(
            color: isSelected ? theme.colorScheme.primary : theme.colorScheme.surface, 
            borderRadius: BorderRadius.circular(12),
            border: isSelected ? null : Border.all(color: theme.dividerColor.withOpacity(0.1)),
          ), 
          child: Text(time, style: TextStyle(color: isSelected ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface.withOpacity(0.7), fontWeight: isSelected ? FontWeight.bold : FontWeight.normal))
        )
      );
  }).toList()));

  Widget _buildSessionTypeSelector(ThemeData theme) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20), 
    child: Row(children: [
      Expanded(child: _buildSessionTypeCard('Online', Icons.videocam_outlined, _selectedSessionType == 'Online', () => setState(() => _selectedSessionType = 'Online'), theme)), 
      const SizedBox(width: 16), 
      Expanded(child: _buildSessionTypeCard('Live', Icons.groups_outlined, _selectedSessionType == 'Live', () => setState(() => _selectedSessionType = 'Live'), theme))
    ])
  );

  Widget _buildSessionTypeCard(String title, IconData icon, bool isSelected, VoidCallback onTap, ThemeData theme) => GestureDetector(
    onTap: onTap, 
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 20), 
      decoration: BoxDecoration(
        color: isSelected ? theme.colorScheme.primary : theme.colorScheme.surface, 
        borderRadius: BorderRadius.circular(16),
        border: isSelected ? null : Border.all(color: theme.dividerColor.withOpacity(0.1)),
      ), 
      child: Column(children: [
        Icon(icon, color: isSelected ? theme.colorScheme.onPrimary : theme.colorScheme.primary, size: 28), 
        const SizedBox(height: 8), 
        Text(title, style: TextStyle(color: isSelected ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 14))
      ])
    )
  );
}
