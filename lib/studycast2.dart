import 'package:flutter/material.dart';

class StudyCast2 extends StatelessWidget {
  const StudyCast2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 22,
                      backgroundImage: AssetImage("assets/profile.jpg"),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Hello 👋", style: TextStyle(fontSize: 14)),
                        Text(
                          "Alex Carter",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    )
                  ],
                ),

                // Notification Button with Badge
                Stack(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none, size: 28),
                    ),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Text(
                          "2",
                          style: TextStyle(fontSize: 10, color: Colors.white),
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),

            const SizedBox(height: 20),

            // SEARCH BAR
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.search, color: Colors.grey),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Search for any service...",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.tune, color: Colors.white),
                )
              ],
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[200],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Save 25% Today!",
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Exclusive discounts on home service",
                          style: TextStyle(fontSize: 17),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text("Book Now", style: TextStyle(color: Colors.white)),
                        )
                      ],
                    ),
                  ),

                  SizedBox(
                    height: 230,
                    child: Image(
                      image: AssetImage("assets/images/img1.png"),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Most Booked Services Title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Most Booked Services",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "View all",
                  style: TextStyle(color: Colors.blue),
                ),
              ],
            ),

            const SizedBox(height: 20),

            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                ServiceItem(icon: Icons.plumbing, title: "Plumber"),
                ServiceItem(icon: Icons.electrical_services, title: "Electrician"),
                ServiceItem(icon: Icons.construction, title: "Carpenter"),
                ServiceItem(icon: Icons.format_paint, title: "Painter"),
                ServiceItem(icon: Icons.architecture, title: "Mason"),
                ServiceItem(icon: Icons.wifi_tethering, title: "Welder"),
                ServiceItem(icon: Icons.home_repair_service, title: "Roofer"),
                ServiceItem(icon: Icons.more_horiz, title: "More"),
              ],
            ),

            const SizedBox(height: 30),

           Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Popular Near You",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "View all",
                  style: TextStyle(color: Colors.blue),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const ServiceCard(
              image: "assets/p1.jpg",
              title: "Expert Plumbing",
              price: "\$45",
              rate: "4.5",
              reviews: "120 reviews",
              tag: "Plumber",
              tagColor: Colors.orange,
            ),

            const SizedBox(height: 15),

            const ServiceCard(
              image: "assets/p2.jpg",
              title: "Electrical Services",
              price: "\$40/day",
              rate: "4.9",
              reviews: "210 reviews",
              tag: "Electrocution",
              tagColor: Colors.red,
            ),

            const SizedBox(height: 15),

            const ServiceCard(
              image: "assets/p3.jpg",
              title: "Deep Home Cleaning",
              price: "\$55/session",
              rate: "4.5",
              reviews: "320 reviews",
              tag: "Cleaner",
              tagColor: Colors.orange,
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class ServiceItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const ServiceItem({required this.icon, required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, size: 28, color: Colors.blue),
        ),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final String rate;
  final String reviews;
  final String tag;
  final Color tagColor;

  const ServiceCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.rate,
    required this.reviews,
    required this.tag,
    required this.tagColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: AssetImage(image),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 3),
                    Text(price,
                        style: const TextStyle(
                            fontSize: 15, color: Colors.blue)),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 16, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text("$rate  (${reviews})",
                            style: const TextStyle(fontSize: 12)),
                      ],
                    )
                  ],
                ),
              ),

              // Tag Badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: tagColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              )
            ],
          ),

          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OutlinedButton(
                onPressed: () {},
                child: const Text("View Profile"),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
                child: const Text("Book Now"),
              ),
            ],
          )
        ],
      ),
    );
  }
}
