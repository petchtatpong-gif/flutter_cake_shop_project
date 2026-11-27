class CakeShop {
  final String name;
  final String address;
  final String phone;
  final String image1;
  final String image2;
  final String image3;
  final String description;
  final String openCloseTime;
  final String website;
  final String facebook;
  final double latitude;
  final double longitude;
  final String category;

  CakeShop({
    required this.name,
    required this.address,
    required this.phone,
    required this.image1,
    required this.image2,
    required this.image3,
    required this.description,
    required this.openCloseTime,
    required this.website,
    required this.facebook,
    required this.latitude,
    required this.longitude,
    required this.category,
  });
}

final List<CakeShop> cakeShops = [
  CakeShop(
    name: "Yellow Spoon Pastry",
    address: "สุขุมวิท 20 (ซอยทองหล่อ)",
    phone: "0854822842",
    image1: "assets/images/s11.jpg",
    image2: "assets/images/s12.jpg",
    image3: "assets/images/s13.jpg",
    description: "ร้านขนมหวานที่เน้นการใช้วัตถุดิบคุณภาพสูงในการทำขนมและเครื่องดื่ม มีเมนูหลากหลายที่ตอบโจทย์ทั้งสายหวานและสายสุขภาพ",
    openCloseTime: "เปิด 10.00-20.00 น.",
    website: "https://www.yellowspoonpastry.com/",
    facebook: "https://www.facebook.com/yspastry",
    latitude: 13.736634,
    longitude: 100.587512,
    category: "Bakery",
  ),
  CakeShop(
    name: "Vista Cafe by Verasu",
    address: "ซอยสวนวัลลภา",
    phone: "022548100",
    image1: "assets/images/s21.jpg",
    image2: "assets/images/s22.jpg",
    image3: "assets/images/s23.jpg",
    description: "Vista Cafe by Verasu คาเฟ่ที่โดดเด่นด้วยการจัดแต่งสถานที่ที่สวยงามและขนมที่รสชาติเป็นเอกลักษณ์ ให้บรรยากาศที่ผ่อนคลาย",
    openCloseTime: "เปิด 09.00-19.00 น.",
    website: "http://www.vistacafe.co.th/",
    facebook: "https://www.facebook.com/vistacafe",
    latitude: 13.7403,
    longitude: 100.547417,
    category: "Cafe",
  ),
  CakeShop(
    name: "Sweet Spell",
    address: "ซอยทองหล่อ 19",
    phone: "0846666828",
    image1: "assets/images/s31.jpg",
    image2: "assets/images/s32.jpg",
    image3: "assets/images/s33.jpg",
    description: "คาเฟ่สไตล์วินเทจที่โด่งดังเรื่องขนมหวานและเครื่องดื่มหลากหลายประเภท ตั้งแต่เบเกอรี่อบสดใหม่ไปจนถึงเครื่องดื่มสูตรพิเศษ",
    openCloseTime: "เปิด 10.00-20.00 น. (ปิดทุกวันจันทร์ 15.00 น.)",
    website: "http://www.sweetspell.com/dessert-menu/",
    facebook: "https://www.facebook.com/sweetspellcafe",
    latitude: 13.771741,
    longitude: 100.586662,
    category: "Bakery",
  ),
  CakeShop(
    name: "Larna House",
    address: "สุขุมวิท 61",
    phone: "023215995",
    image1: "assets/images/s41.jpg",
    image2: "assets/images/s42.jpg",
    image3: "assets/images/s43.jpg",
    description: "คาเฟ่ที่ตกแต่งสไตล์บ้านเรือนที่อบอุ่นและเป็นกันเอง มีขนมและเครื่องดื่มที่ทำเองด้วยความใส่ใจในทุกรายละเอียด",
    openCloseTime: "เปิด 09.00-21.00 น.",
    website: "https://larnahouse.com/",
    facebook: "https://www.facebook.com/%20larnahouse",
    latitude: 13.730245,
    longitude: 100.658385,
    category: "Bakery",
  ),
  CakeShop(
    name: "I bake & You take",
    address: "ซอยทองหล่อ 60",
    phone: "0934499447",
    image1: "assets/images/s51.jpg",
    image2: "assets/images/s52.jpg",
    image3: "assets/images/s53.jpg",
    description: "ร้านเบเกอรี่ที่เน้นขนมที่ทำสดใหม่ทุกวันและมีความหลากหลาย ให้ความรู้สึกเหมือนทำขนมกินเองในบ้าน",
    openCloseTime: "เปิด 07.30-19.30 น.",
    website: "https://lbakeyoutake.com/",
    facebook: "https://www.facebook.com/lbakeyoutakebysine",
    latitude: 13.864575,
    longitude: 100.5823,
    category: "Bakery",
  ),
  CakeShop(
    name: "Coffee bean by dao",
    address: "ซอยสุขุมวิท 63",
    phone: "026109702",
    image1: "assets/images/s61.jpg",
    image2: "assets/images/s62.jpg",
    image3: "assets/images/s63.jpg",
    description: "คาเฟ่กาแฟและขนมหวานที่ให้ความรู้สึกผ่อนคลายและมีเมนูพิเศษมากมาย ทั้งกาแฟคั่วบดและขนมหวานที่อร่อยไม่แพ้กัน",
    openCloseTime: "เปิด 10.00-22.00 น.",
    website: "http://www.coffeebeans.co.th/",
    facebook: "https://www.facebook.com/CoffeeBeansbyDao",
    latitude: 13.7469267,
    longitude: 100.5349883,
    category: "Cafe",
  ),
  CakeShop(
    name: "Bake Ministry",
    address: "ซอยทองหล่อ 20",
    phone: "0863443864",
    image1: "assets/images/s71.jpg",
    image2: "assets/images/s72.jpg",
    image3: "assets/images/s73.jpg",
    description: "ร้านขนมหวานที่มีเมนูยอดนิยมมากมาย และการตกแต่งร้านที่สวยงาม เหมาะสำหรับสายคาเฟ่ที่ชอบถ่ายรูป",
    openCloseTime: "เปิด 10.00-18.00 น.",
    website: "https://www.bakeministry.com/",
    facebook: "https://www.facebook.com/bakeministry",
    latitude: 13.7420,
    longitude: 100.5890,
    category: "Bakery",
  ),
];
