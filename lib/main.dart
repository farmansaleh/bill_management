import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if(kIsWeb) {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: 'AIzaSyCaP2B9foF9Po7bS8neTsUhd6_h6ls3G8A',
        appId: '1:1057486632231:web:1c1e62d755b9d38d2f2502',
        messagingSenderId: '1057486632231',
        projectId: 'luxview-87825',
      ),
    );
  }else {

  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Bill Management'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Add Items'),
              onPressed: () => _navigateTo(context, const ItemScreen()),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.receipt_long),
              label: const Text('Generate Bill'),
              onPressed: () => _navigateTo(context, const BillScreen()),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.history),
              label: const Text('Invoice History'),
              onPressed: () => _navigateTo(context, const InvoiceHistoryScreen()),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ItemScreen extends StatefulWidget {
  const ItemScreen({super.key});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {

  final TextEditingController _itemNameController = TextEditingController();

  void _addItem() {
    String itemName = _itemNameController.text;
    print("item name: $itemName");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Items')),
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
              children: [
                // Customer Details Card
                Card(
                  elevation: 3,
                  child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                          children: [
                            Row(
                                children: [
                                  Expanded(
                                      flex: 3,
                                      child: TextFormField(
                                          controller: _itemNameController,
                                          keyboardType: TextInputType.text,
                                          decoration: const InputDecoration(
                                            labelText: 'Item Name',
                                            border: OutlineInputBorder(),
                                          )
                                      )
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                      flex: 1,
                                      child: ElevatedButton.icon(
                                        onPressed: _addItem,
                                        icon: const Icon(Icons.add),
                                        label: const Text('Add'),
                                        style: ElevatedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(vertical: 21),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.zero,
                                          ),
                                        ),
                                      )
                                  )
                                ]
                            ),
                          ]
                      )
                  ),
                ),
                const SizedBox(height: 20),
              ]
          )
      ),
    );
  }
}

class BillScreen extends StatefulWidget {
  const BillScreen({super.key});

  @override
  State<BillScreen> createState() => _BillScreenState();
}

class _BillScreenState extends State<BillScreen> {
  final String customerName = 'John Doe';
  final String customerMobile = '123-456-7890';

  // Dropdown
  final List<String> _itemTypes = ['Electronics', 'Groceries', 'Clothing'];
  String _selectedItemType = 'Electronics';

  // Controllers
  final TextEditingController _customerNameController = TextEditingController();
  final TextEditingController _mobileNoController = TextEditingController();
  final TextEditingController _ItemController = TextEditingController();
  final TextEditingController _widthController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _sqftController = TextEditingController();
  final TextEditingController _qtyController = TextEditingController();
  final TextEditingController _rateController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  double _total = 0;
  double _netAmount = 0;

  Map<String, dynamic>? _storedBill;

  void _calculateAndStoreBill() {
    // final int quantity = int.tryParse(_quantityController.text) ?? 0;
    // final double price = double.tryParse(_priceController.text) ?? 0;
    // final double discount = double.tryParse(_discountController.text) ?? 0;
    // final double tax = double.tryParse(_taxController.text) ?? 0;
    //
    // double total = quantity * price;
    // double discounted = total - (total * discount / 100);
    // double net = discounted + (discounted * tax / 100);
    //
    // setState(() {
    //   _total = total;
    //   _netAmount = net;
    //   _storedBill = {
    //     'customerName': customerName,
    //     'customerMobile': customerMobile,
    //     'itemType': _selectedItemType,
    //     'quantity': quantity,
    //     'price': price,
    //     'discount': discount,
    //     'tax': tax,
    //     'total': total,
    //     'netAmount': net,
    //   };
    // });

    print("Stored Bill: $_storedBill");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Generate Bill')),
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Customer Details Card
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                      children: [
                        Row(
                            children: [
                              Expanded(
                                  child: TextFormField(
                                      controller: _customerNameController,
                                      keyboardType: TextInputType.text,
                                      decoration: const InputDecoration(
                                        labelText: 'Name',
                                        border: OutlineInputBorder(),
                                      )                                )
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                  child: TextFormField(
                                      controller: _mobileNoController,
                                      keyboardType: TextInputType.text,
                                      decoration: const InputDecoration(
                                        labelText: 'Mobile No',
                                        border: OutlineInputBorder(),
                                      )
                                  )
                              )
                            ]
                        ),
                      ]
                  )
                ),
              ),
              const SizedBox(height: 20),

              // Bill Details Form
              Card(
                elevation: 3,
                child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                        children: [
                          // Dropdown
                          DropdownButtonFormField<String>(
                            value: _selectedItemType,
                            items: _itemTypes
                                .map((item) => DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedItemType = value!;
                              });
                            },
                            decoration: const InputDecoration(
                              labelText: 'Item',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 16),

                          Row(
                              children: [
                                Expanded(
                                    child: TextFormField(
                                        controller: _widthController,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(
                                          labelText: 'Width',
                                          border: OutlineInputBorder(),
                                        )
                                    )
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                    child: TextFormField(
                                        controller: _heightController,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(
                                          labelText: 'Height',
                                          border: OutlineInputBorder(),
                                        )
                                    )
                                )
                              ]
                          ),
                          const SizedBox(height: 16),

                          Row(
                              children: [
                                Expanded(
                                    child: TextFormField(
                                        controller: _sqftController,
                                        keyboardType: TextInputType.number,
                                        enabled: false,
                                        decoration: const InputDecoration(
                                          labelText: 'SQ.FT.',
                                          border: OutlineInputBorder(),
                                        )                                )
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                    child: TextFormField(
                                        controller: _qtyController,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(
                                          labelText: 'Quantity',
                                          border: OutlineInputBorder(),
                                        )
                                    )
                                )
                              ]
                          ),
                          const SizedBox(height: 16),

                          Row(
                              children: [
                                Expanded(
                                    child: TextFormField(
                                        controller: _rateController,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(
                                          labelText: 'Rate',
                                          border: OutlineInputBorder(),
                                        )
                                    )
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                    child: TextFormField(
                                        controller: _amountController,
                                        keyboardType: TextInputType.number,
                                        enabled: false,
                                        decoration: const InputDecoration(
                                          labelText: 'Amount',
                                          border: OutlineInputBorder(),
                                        )
                                    )
                                )
                              ]
                          ),
                          const SizedBox(height: 16),

                          // Submit Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _calculateAndStoreBill,
                              child: const Text('Add Item Details'),
                            ),
                          )
                        ],
                    )
                )
              )
            ]
          )
      ),
    );
  }
}

class InvoiceHistoryScreen extends StatelessWidget {
  const InvoiceHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Invoice History')),
      body: const Center(child: Text('This is the About screen')),
    );
  }
}