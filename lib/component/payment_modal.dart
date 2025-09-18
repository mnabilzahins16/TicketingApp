import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:ticketing_app/public/receipt.dart';

class PaymentModal extends StatelessWidget {
  final String paymentMethodType;
  final String tiket;
  final int harga;
  final String kelas;

  const PaymentModal({
    Key? key,
    required this.paymentMethodType,
    required this.tiket,
    required this.harga,
    required this.kelas,
  });

  static void show(
    BuildContext context,
    String paymentMethodType, {
    required String tiket,
    required int harga,
    required String kelas,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PaymentModal(
          paymentMethodType: paymentMethodType,
          tiket: tiket,
          harga: harga,
          kelas: kelas,
        );
      },
    );
  }

  final List<Map<String, dynamic>> paymentMethods = const [
    {
      'title': 'Tunai',
      'subtitle': 'Pembayaran Tunai',
      'image': 'assets/images/money-cash.png',
      'message':
          'Jika pembayaran telah diterima, klik button konfirmasi pembayaran untuk menyelesaikan transaksi.',
      'type': 'cash',
    },
    {
      'title': 'Kartu Kredit',
      'subtitle': 'Transfer Pembayaran',
      'image': 'assets/images/credit-card.png',
      'message': 'Pastikan nominal dan tujuan pembayaran sudah benar sebelum melanjutkan',
      'type': 'credit_card',
    },
    {
      'title': 'QRIS',
      'subtitle': 'Scan QR untuk Membayar',
      'image': 'assets/images/qr-code.png',
      'message':
          'Gunakan aplikasi e-wallet atau mobile banking untuk scan QR di atas dan selesaikan pembayaran',
      'type': 'qris',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final selectedMethod = paymentMethods.firstWhere(
      (method) => method['type'] == paymentMethodType,
      orElse: () => paymentMethods[0], // Fallback to first method if no match
    );

    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Container(
        width: double.infinity,
        height: 490,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  'Pembayaran ${selectedMethod['title']}',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue[900],
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(
                    Icons.close,
                    size: 25,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              width: 185,
              height: selectedMethod['type'] == 'credit_card' ? 150 : 175,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(selectedMethod['image']),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 26),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  if (selectedMethod['type'] == 'credit_card')
                    Container(
                      width: 270,
                      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('8810 7766 1234 9876', style: TextStyle(fontSize: 15)),
                          InkWell(
                            onTap: () {
                              final String textToCopy = '8810 7766 1234 9876';
                              Clipboard.setData(ClipboardData(text: textToCopy));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Nomor berhasil disalin!'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.copy, size: 16, color: Colors.blue[700]),
                                  SizedBox(width: 5),
                                  Text(
                                    'Salin',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blue[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 14),
                  Text(
                    selectedMethod['subtitle'],
                    style: GoogleFonts.poppins(
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    selectedMethod['message'],
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ReceiptPage(
                            tiket: tiket,
                            harga: harga,
                            kelas: kelas,
                          ),
                        ),
                        (route) => false, // Remove all previous routes
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[900],
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 50,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "Konfirmasi Pembayaran",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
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
}