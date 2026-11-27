import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:flutter_cake_shop_project/models/cake_shop.dart";
import "package:flutter_cake_shop_project/screens/cake_shop_detail_ui.dart";

class CakeShopListUI extends StatefulWidget {
  const CakeShopListUI({super.key});

  @override
  State<CakeShopListUI> createState() => _CakeShopListUIState();
}

class _CakeShopListUIState extends State<CakeShopListUI> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = "ทั้งหมด";
  List<CakeShop> _filteredShops = cakeShops;

  @override
  void initState() {
    super.initState();
    _filteredShops = cakeShops;
  }

  void _filterShops() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredShops = cakeShops.where((shop) {
        final matchesSearch = shop.name.toLowerCase().contains(query);
        final matchesCategory = _selectedCategory == "All" || shop.category == _selectedCategory;
        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "ร้านเค้ก",
          style: GoogleFonts.kanit(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pink[100],
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Carousel Header
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/bg_welcome.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Text(
                "SamSuan",
                style: GoogleFonts.kanit(
                  fontSize: 30,
                  color: Colors.white,
                  shadows: [Shadow(blurRadius: 10, color: Colors.black)],
                ),
              ),
            ),
          ),
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "ค้นหาร้านค้า...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              onChanged: (value) {
                _filterShops();
              },
            ),
          ),
          // Category Filter
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                _buildCategoryChip("ทั้งหมด"),
                const SizedBox(width: 8),
                _buildCategoryChip("เบเกอรี่"),
                const SizedBox(width: 8),
                _buildCategoryChip("คาเฟ่"),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // List of shops
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredShops.length,
              itemBuilder: (context, index) {
                final shop = _filteredShops[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          shop.image1,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.cake, size: 80),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              shop.name,
                              style: GoogleFonts.kanit(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              shop.phone,
                              style: GoogleFonts.kanit(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.info_outline, color: Colors.grey),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    bool isSelected = _selectedCategory == category;
    return ChoiceChip(
      label: Text(category),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedCategory = category;
        });
        _filterShops();
      },
      selectedColor: Colors.pink[100],
      labelStyle: GoogleFonts.kanit(
        color: isSelected ? Colors.black : Colors.grey,
      ),
    );
  }
}

