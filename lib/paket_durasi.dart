import "package:flutter/material.dart";
import 'package:google_fonts/google_fonts.dart';
import 'order_court.dart';

class PaketDurasi extends StatefulWidget {
  const PaketDurasi({super.key, this.court});

  final Map<String, dynamic>? court;

  @override
  State<PaketDurasi> createState() => _PaketDurasiState();
}

class _PaketDurasiState extends State<PaketDurasi> {
  final Map<int, String> description = {
    1: 'Perfect for training',
    2: 'Best value for groups',
    3: 'Great for tournaments',
  }; 

  //pilihan durasi (Jam)
  final List<int> durations = [1, 2, 3];

  int selected = 1;

  // Ambil harga per jam dari court (pastikan ada priceValue)
  int get pricePerHour {
    final c = widget.court;
    if (c != null){
    final p = c ['priceValue'];
    if (p is int) return p;
    final s = (c['price'] ?? '').toString();
    final digits = s.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isNotEmpty) return int.parse(digits);
  }
  // default if nothing provided
  return 50000;
}

  String formatRupiah(int value) {
    //farmat sederhana : 50000 -> Rp 50.000'
    final s = value.toString();
    return 'Rp ' + s.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.');
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.court?['title'] ?? 'Package Duration';
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: GoogleFonts.poppins(
          fontWeight: FontWeight.bold,
          color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(
          color: Colors.black
        )
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04), 
                    blurRadius: 6,
                    offset: Offset(0, 3)
                  )
                ],
              ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title, style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black
                            )),
                            SizedBox(height: 6),
                            Text(widget.court?['subtitle'] ?? '', style: GoogleFonts.poppins(
                              color: Colors.grey[600],
                            )),
                          ]
                        )
                      ),
                      Text(widget.court?['price'] ?? formatRupiah(pricePerHour), style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    ]
                  )
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: durations.length,
                separatorBuilder: (_, __) => 
                SizedBox(height: 12),
                itemBuilder: (context, index) {
                final d = durations[index];
                final subtotal = d * pricePerHour;
                final isSelected = d == selected;

                return InkWell(
                  onTap: () {
                    setState(() { selected = d;});
                  } ,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), 
                      blurRadius: 8, 
                      offset: Offset(0, 3))],
                      border: isSelected ? Border.all(color:Colors.purple.shade200,
                      width: 1.6) : Border.all(color: Colors.transparent,),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(d == 1 ? '1 Hour' : '$d Hours', style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              )),
                              SizedBox(height: 6),
                              Text( description[d] ?? '', style: GoogleFonts.poppins(
                                color: Colors.grey[600],
                                fontSize: 12
                              ))
                            ],
                          )
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(formatRupiah(subtotal), style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,)),
                              SizedBox(height: 6),
                              Text('Per Session', style: GoogleFonts.poppins(
                                color: Colors.grey[600],
                                fontSize: 12
                              ))
                          ]
                        )
                      ],
                    )
                  )
                );

                }
                  
              )
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, 
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total', style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                    )),
                    SizedBox(height: 4),
                    Text(formatRupiah(selected * pricePerHour), 
                    style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Konfirmasi'),
                        content: Text('Kamu memilih $selected jam\nTotal: ${formatRupiah(selected * pricePerHour)}'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
                          TextButton(onPressed: () {                           
                              Navigator.pop(context);
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> OrderCourt(
                                court: widget.court ?? {},
                                total: selected * pricePerHour,
                                duration: '$selected Hours',
                              
                                )));
                          }, child: const Text('OK')),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                   child: Text('Lanjut', style: GoogleFonts.poppins(color: Colors.white)),
                )
              ]
            )

          ]
        )
        )
        
      );
  } 
}