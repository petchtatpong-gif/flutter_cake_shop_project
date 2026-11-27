import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:flutter_cake_shop_project/models/cake_shop.dart";
import "package:url_launcher/url_launcher.dart";
import "package:flutter_map/flutter_map.dart";
import "package:latlong2/latlong.dart";

class CakeShopDetailUI extends StatelessWidget {
  final CakeShop shop;

  const CakeShopDetailUI({super.key, required this.shop});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      debugPrint("Could not launch ");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(shop.name),
        backgroundColor: Colors.pink[100],
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gallery Section
            Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    shop.image1,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          shop.image2,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          shop.image3,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Shop Info
            _buildInfoRow("ชื่อร้าน", shop.name),
            _buildInfoRow("เวลาเปิด-ปิด", shop.openCloseTime),
            const SizedBox(height: 16),
            Text(
              "รายละเอียดร้านค้า",
              style: GoogleFonts.kanit(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              shop.description,
              style: GoogleFonts.kanit(fontSize: 14),
            ),
            const SizedBox(height: 16),
            _buildInfoRow("ที่อยู่ร้านค้า", shop.address),
            _buildInfoRow("เบอร์โทรศัพท์", shop.phone),
            const SizedBox(height: 24),
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _launchURL(shop.website),
                    icon: const Icon(Icons.language),
                    label: Text(shop.website.contains("facebook") ? "Facebook" : "Website"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink[100],
                      foregroundColor: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _launchURL(shop.facebook),
                    icon: const Icon(Icons.facebook),
                    label: Text(shop.facebook.contains("facebook") ? "Facebook" : "Website"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink[100],
                      foregroundColor: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              "แผนที่",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: LatLng(shop.latitude, shop.longitude),
                    initialZoom: 15.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.kanit(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Text(
            value,
            style: GoogleFonts.kanit(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
