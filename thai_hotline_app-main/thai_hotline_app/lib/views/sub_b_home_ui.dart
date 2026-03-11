import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:thai_hotline_app/models/hotline_model.dart';

class SubBHomeUi extends StatefulWidget {
  const SubBHomeUi({super.key});

  @override
  State<SubBHomeUi> createState() => _SubBHomeUiState();
}

class _SubBHomeUiState extends State<SubBHomeUi> {
  // ข้อมูลสายด่วนอุบัติเหตุ
  final List<HotlineModel> hotlineData = [
    HotlineModel(
      name: "เหตุด่วนเหตุร้าย",
      phone: "191",
      image: "assets/icon/logob1.png",
    ),
    HotlineModel(
      name: "แจ้งไฟไหม้สัตว์เข้าบ้าน",
      phone: "199",
      image: "assets/icon/logob2.png",
    ),
    HotlineModel(
      name: "สายด่วนรถหาย",
      phone: "1192",
      image: "assets/icon/logob3.png",
    ),
    HotlineModel(
      name: "อุบัติเหตุทางน้ำ",
      phone: "1196",
      image: "assets/icon/logob4.jpg",
    ),
    HotlineModel(
      name: "แจ้งคนหาย",
      phone: "1300",
      image: "assets/icon/logob5.png",
    ),
    HotlineModel(
      name: "ศูนย์ปลอดภัยคมนาคม",
      phone: "1356",
      image: "assets/icon/logob6.png",
    ),
    HotlineModel(
      name: "หน่วยแพทย์กู้ชีพ",
      phone: "1554",
      image: "assets/icon/logob7.jpg",
    ),
    HotlineModel(
      name: "ศูนย์เอราวัณ",
      phone: "1646",
      image: "assets/icon/logob8.png",
    ),
    HotlineModel(
      name: "เจ็บป่วยฉุกเฉิน",
      phone: "1669",
      image: "assets/icon/logob9.png",
    ),
  ];

  // ฟังก์ชันสั่งโทร
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "สายด่วนอุบัติเหตุ-เหตุฉุกเฉิน",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                'assets/images/accident.jpg',
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 150,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image_not_supported, size: 50),
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: hotlineData.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        hotlineData[index].image,
                        width: 45,
                        height: 45,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.phone_in_talk),
                      ),
                    ),
                    title: Text(
                      hotlineData[index].name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("${hotlineData[index].phone}"),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.phone,
                        color: Color.fromARGB(255, 255, 0, 0),
                        size: 30,
                      ),
                      onPressed: () => _makePhoneCall(hotlineData[index].phone),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
