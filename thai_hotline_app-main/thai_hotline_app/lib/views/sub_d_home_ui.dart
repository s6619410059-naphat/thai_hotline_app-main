import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:thai_hotline_app/models/hotline_model.dart';

class SubDHomeUi extends StatefulWidget {
  const SubDHomeUi({super.key});

  @override
  State<SubDHomeUi> createState() => _SubDHomeUiState();
}

class _SubDHomeUiState extends State<SubDHomeUi> {
  final List<HotlineModel> hotlineData = [
    HotlineModel(
      name: "การไฟฟ้าส่วนภูมิภาค",
      phone: "1129",
      image: "assets/icon/logod1.png",
    ),
    HotlineModel(
      name: "การไฟฟ้านครหลวง",
      phone: "1130",
      image: "assets/icon/logod2.png",
    ),
    HotlineModel(
      name: "การไฟฟ้าฝ่ายผลิตฯ",
      phone: "1416",
      image: "assets/icon/logod3.png",
    ),
    HotlineModel(
      name: "การประปาส่วนภูมิภาค",
      phone: "1662",
      image: "assets/icon/logod4.png",
    ),
    HotlineModel(name: "true", phone: "1242", image: "assets/icon/logod5.jpg"),
    HotlineModel(name: "dtac", phone: "1678", image: "assets/icon/logod6.png"),
    HotlineModel(name: "AIS", phone: "1175", image: "assets/icon/logod7.png"),
    HotlineModel(name: "TOT", phone: "1100", image: "assets/icon/logod8.jpg"),
  ];

  Future<void> _makePhoneCall(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll('-', '');
    final Uri launchUri = Uri(scheme: 'tel', path: cleanPhone);
    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "สายด่วนสาธารณูปโภค",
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
                'assets/images/utilities.jpeg',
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
