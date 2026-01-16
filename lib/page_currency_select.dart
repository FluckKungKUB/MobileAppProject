import 'package:flutter/material.dart';
import 'rate_list_page.dart';
import 'feedback_page.dart';

class CurrencySelectPage extends StatefulWidget {
  @override
  State<CurrencySelectPage> createState() => CurrencySelectPageState();
}

class CurrencySelectPageState extends State<CurrencySelectPage> {
  String baseCurrency = "USD";
  Map<String, String> flags = {
    "USD": "assets/flags/usd.png",
    "EUR": "assets/flags/eur.png",
    "THB": "assets/flags/thb.png",
    "JPY": "assets/flags/jpy.png",
    "GBP": "assets/flags/gbp.png",
    "CNY": "assets/flags/cny.png",
  };
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Currency Converter"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Color.fromRGBO(219, 135, 135, 1),
        actions: [
          IconButton(
            icon: const Icon(Icons.feedback),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FeedbackPage()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.monetization_on,
                  size: 100,
                  color: Color.fromARGB(255, 231, 184, 27),
                ),
                const SizedBox(height: 20),
                const Text(
                  "ตรวจสอบอัตราแลกเปลี่ยน",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  "เลือกสกุลเงินหลัก",
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 40),
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  color: const Color.fromARGB(255, 252, 219, 219),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          "สกุลเงินต้นทาง (Base Currency)",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: const Color.fromARGB(255, 133, 133, 133),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),

                          child: Theme(
                            data: Theme.of(context).copyWith(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: baseCurrency,
                                isExpanded: true,
                                icon: const Icon(
                                  Icons.arrow_drop_down_circle,
                                  color: Colors.indigo,
                                ),
                                items: flags.keys.map((code) {
                                  return DropdownMenuItem(
                                    value: code,
                                    child: Row(
                                      children: [
                                        ClipOval(
                                          child: Image.asset(
                                            flags[code]!,
                                            width: 32,
                                            height: 32,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Text(
                                          code,
                                          style: const TextStyle(fontSize: 18),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),

                                onChanged: (v) =>
                                    setState(() => baseCurrency = v!),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color.fromRGBO(219, 135, 135, 1),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 5,
                          ),
                          child: const Text(
                            "ดูอัตราแลกเปลี่ยน",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    RatesListPage(base: baseCurrency),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
