import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Mylistview.dart';

class GridProductview extends StatefulWidget {
  const GridProductview({super.key});

  @override
  State<GridProductview> createState() => _GridProductviewState();
}

class _GridProductviewState extends State<GridProductview> {
  List<Category> catlist = [
    Category(
      catanme: "Running",
      catimage:
      "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500",
    ),
    Category(
      catanme: "Casual",
      catimage:
      "https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?w=500",
    ),
    Category(
      catanme: "Sports",
      catimage:
      "https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=500",
    ),
    Category(
      catanme: "Kids",
      catimage:
      "https://images.unsplash.com/photo-1514989940723-e8e51635b782?w=500",
    ),
    Category(
      catanme: "Formal",
      catimage:
      "https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=500",
    ),
  ];
  List<Product> plist = [
    Product(
      id: 1,
      name: "Nike Air Max",
      url:
      "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500",
      description: "Premium running shoe with Air cushioning",
      rating: 4.8,
      price: 8999,
      offerprice: 7499,
      isfavorite: true,
    ),

    Product(
      id: 2,
      name: "Adidas Ultraboost",
      url:
      "https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=500",
      description: "Comfortable sports shoe for daily workouts",
      rating: 4.7,
      price: 9999,
      offerprice: 8499,
      isfavorite: false,
    ),

    Product(
      id: 3,
      name: "Puma RS-X",
      url:
      "https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?w=500",
      description: "Trendy casual sneaker with stylish design",
      rating: 4.5,
      price: 6999,
      offerprice: 5499,
      isfavorite: true,
    ),

    Product(
      id: 4,
      name: "Woodland Trekker",
      url:
      "https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?w=500",
      description: "Durable outdoor and trekking shoe",
      rating: 4.6,
      price: 7999,
      offerprice: 6799,
      isfavorite: false,
    ),

    Product(
      id: 5,
      name: "Reebok Runner",
      url:
      "https://images.unsplash.com/photo-1514989940723-e8e51635b782?w=500",
      description: "Lightweight running shoe for athletes",
      rating: 4.4,
      price: 5999,
      offerprice: 4999,
      isfavorite: true,
    ),

    Product(
      id: 6,
      name: "Skechers Go Walk",
      url:
      "https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=500",
      description: "Perfect for long walks and everyday comfort",
      rating: 4.9,
      price: 7499,
      offerprice: 6299,
      isfavorite: false,
    ),

    Product(
      id: 7,
      name: "Nike Revolution",
      url:
      "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500",
      description: "Affordable performance running shoe",
      rating: 4.3,
      price: 5499,
      offerprice: 4499,
      isfavorite: true,
    ),

    Product(
      id: 8,
      name: "Adidas Grand Court",
      url:
      "https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=500",
      description: "Classic lifestyle sneaker",
      rating: 4.7,
      price: 6499,
      offerprice: 5299,
      isfavorite: false,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        backgroundColor: Colors.blue.shade100,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 16),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Search Here...",
                    prefixIcon: Icon(Icons.search),

                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        "Cateories",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "ViewAll",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  height: 120,
                  child: ListView.separated(
                    scrollDirection: .horizontal,
                    shrinkWrap: true,
                    itemCount: catlist.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                        height: 150,
                        width: 80,

                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(10),
                              child: Image.network(
                                "${catlist[index].catimage}",
                                width: 80,
                                height: 80,
                                fit: .cover,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "${catlist[index].catanme}",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: 10);
                    },
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        "Products",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "ViewAll",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),

                GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: plist.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 8,
                    mainAxisExtent: 250,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade200,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadiusGeometry.circular(10),
                                child: Image.network(
                                  width: double.maxFinite,
                                  "${plist[index].url}",

                                  height: 140,
                                  fit: .cover,
                                ),
                              ),
                              Positioned(
                                right: 8,
                                top: 8,
                                child: Icon(
                                  Icons.favorite,
                                  color: plist[index].isfavorite
                                      ? Colors.red
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Text(
                            "${plist[index].name}",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            "${plist[index].description}",
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "\$ ${plist[index].offerprice}",
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black
                                ),
                              ),
                              SizedBox(width: 16),
                              Text(
                                " \$ ${plist[index].price} ",
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.black
                                ),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.shopping_cart_rounded,
                                  color: Colors.indigo,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Product {
  int id;
  String name, url, description;
  num rating, price, offerprice;
  bool isfavorite;

  Product({
    required this.id,
    required this.name,
    required this.url,
    required this.description,
    required this.rating,
    required this.price,
    required this.offerprice,
    required this.isfavorite,
  });
}
