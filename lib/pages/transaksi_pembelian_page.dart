import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile/component/my_button.dart';
import 'package:pas_mobile/component/my_text_field.dart';
import 'package:pas_mobile/controller/transaksi_pembelian_controller.dart';

class TransaksiPembelianPage extends StatelessWidget {
  TransaksiPembelianPage({super.key});

  final controller = Get.put(TransaksiPembelianController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Transaksi Pembelian",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                controller.gambar,
                width: double.infinity,
                height: 250,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    width: double.infinity,
                    height: 250,
                    child: Center(
                      child: Icon(
                        Icons.fastfood,
                        color: Colors.grey,
                        size: 80,
                      ),
                    ),
                  );
                },
              ),
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rp ${double.parse(controller.harga).toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      controller.namaMakanan,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(height: 32),
                    Text(
                      "Deskripsi",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Card(
                      elevation: 2,
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: SizedBox(
                          width: double.infinity,
                          child: Text(controller.deskripsi),
                        ),
                      ),
                    ),
                    MyTextField(
                      controller: controller.txtJumlah,
                      myHint: "Jumlah",
                      radius: 5,
                    ),
                    SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: MyButton(
                        text: "Hitung Total",
                        buttonColor: Colors.white,
                        width: double.infinity,
                        onPressed: () {
                          controller.hitungPembelian(
                            controller.txtJumlah.text,
                          );
                        },
                      ),
                    ),
                    Obx(
                      () => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Subtotal: Rp ${controller.hargaMakanan.value.toStringAsFixed(0)}",
                          ),
                          Text(
                            "PPN 5%: Rp ${controller.jumlahPPN.value.toStringAsFixed(0)}",
                          ),
                          Text(
                            "Total: Rp ${controller.totalBayar.value.toStringAsFixed(0)}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
