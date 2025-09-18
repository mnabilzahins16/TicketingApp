import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:from_css_color/from_css_color.dart';

import 'package:ticketing_app/component/payment_modal.dart';


class PaymentPage extends StatefulWidget {
  final String tiket;
  final int harga;
  final String kelas;

  const PaymentPage({super.key, required this.tiket, required this.harga, required this.kelas});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String formatRupiah(int number) {
    String numberStr = number.toString();
    String result = '';
    int count = 0;

    for (int i = numberStr.length - 1; i >= 0; i--) {
      result = numberStr[i] + result;
      count++;
      if (count == 3 && i > 0) {
        result = '.' + result;
        count = 0;
      }
    }

    return 'Rp $result';
  }

  String formatIndonesianDate(DateTime date) {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
    }

  List<Map<String, dynamic>> get payment => [
    {
      'icon': Icons.attach_money,
      'icon_color': fromCssColor('#22C55E'),
      'name': 'Tunai (Cash)',
      'type': 'cash',
    },
    {
      'icon': Icons.credit_card,
      'icon_color': fromCssColor('#9333EA'),
      'name': 'Kartu Kredit',
      'type': 'credit_card',
    },
    {
      'icon': Icons.qr_code_rounded,
      'icon_color': fromCssColor('#3B82F6'),
      'name': 'QRIS / QR Pay',
      'type': 'qris',
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "Pembayaran",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              height: 180,
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10, 
                    spreadRadius: 2,
                    offset: Offset(0, 5)
                  ),
                ],
              ),

              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.grey[200],
                        child : Icon(
                          Icons.request_quote,
                          color: Color.fromRGBO(37, 99, 235, 1),
                          size: 30,
                        ),
                      ),
                      SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Total Tagihan",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey
                            ),
                          ),
                          Text(
                            formatRupiah(widget.harga),
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ],
                      )
                    ],
                  ),

                  SizedBox(height: 20),

                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Nama Pesanan",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "${widget.tiket} - ${widget.kelas}",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                            )
                          )
                        ]
                      ),

                      SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Tanggal",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            formatIndonesianDate(DateTime.now()),
                            // "22 Mei 2025",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                            )
                          )
                        ]
                      ),
                    ],
                  )
                ],
              ),
            ),

            SizedBox(height: 20),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Pilih Metode Pembayaran",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.bold
                  ),
                ),

                SizedBox(height: 20),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: payment.length,
                  itemBuilder: (context, index) {
                    final paymentMethod = payment[index];
                    return GestureDetector(
                      onTap: () {
                        PaymentModal.show(
                          context, 
                          paymentMethod['type'],
                          tiket: widget.tiket,
                          harga: widget.harga,
                          kelas: widget.kelas
                        );
                      },

                      child: Column(
                        children: [
                          Container(
                            height: 70,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),

                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        paymentMethod['icon'],
                                        color: paymentMethod['icon_color'],
                                        size: 30,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        paymentMethod['name'],
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Icon (
                                    Icons.arrow_forward_ios_rounded,
                                    color: Colors.grey[400],
                                    size: 30,
                                  )
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),
                        ],
                      ),
                    );
                  },
                )
              ],
            ),

            SizedBox(height: 20),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Punya pertanyaan?",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.bold
                  ),
                ),

                SizedBox(height: 20),

                Container(
                  height: 85,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.help_outline_rounded,
                          color: Color.fromRGBO(59, 130, 246, 1),
                          size: 30,
                        ),

                        SizedBox(width: 10),
                    
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Hubungi Admin untuk bantuan",
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.grey,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                            
                            Text(
                              "pembayaran.",
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.grey,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ]
                    ),
                  )
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}