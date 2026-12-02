import 'package:get/get.dart';
import 'package:pas_mobile/models/makanan_model.dart';

class ListMakananController extends GetxController {
  // Your controller logic here
  List<MakananModel> listMakanan = [
    MakananModel(
      nama: "Nasi Goreng Spesial",
      harga: 25000,
      deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
      gambar: "https://dcostseafood.id/wp-content/uploads/2023/04/Nasi-Goreng-Spesial.jpg",
    ),
    MakananModel(
      nama: "Ayam Bakar Madu",
      harga: 30000,
      deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
      gambar: "https://buckets.sasa.co.id/v1/AUTH_Assets/Assets/p/website/medias/page_medias/Screen_Shot_2023-01-09_at_17_40_36_(1)_(1)_(1)_(1)_(1)_(1)_(1)_(1).png",
    ),
    MakananModel(
      nama: "Sate Ayam Madura",
      harga: 28000,
      deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
      gambar: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSXQAO6IH20mZdJEcgMUM7l8FquqOjfGU8ralI3eHj7RUJM62IUuznn6sM&s=10",
    ),
    MakananModel(
      nama: "Mie Ayam Bakso",
      harga: 20000,
      deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
      gambar: "https://www.rumahmesin.com/wp-content/uploads/2019/10/mie-ayam-bakso.png",
    ),
    MakananModel(
      nama: "Es Teh Manis Jumbo",
      harga: 8000,
      deskripsi: "Minuman teh melati segar dengan gula asli dan es batu kristal.",
      gambar: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSB9rj4ubxib55LO2yclNvux_Jhv3muQce8ODtH9R_ylw&s=10",
    ),
  ];
}