import 'package:flutter/material.dart';
import 'package:task_10_two/category_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // For more than 3 items
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        currentIndex: 0, // Default selected index
        onTap: (index) {

          print("Tapped index: $index");
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Find Your Product",
                            prefixIcon: const Icon(
                              Icons.search,
                              color: Colors.pink,
                            ),
                            filled: true,
                            fillColor: Colors.grey[300],
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 0,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.notifications, color: Colors.red),
                    ),
                  ],
                ),
                SizedBox(height: 25),
                Container(
                  width: double.infinity,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.orange[50],
                  ),
                  child: Image.asset('assets/images/freed.png'),
                ),
                SizedBox(height: 10,),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: Text('All'),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.grey[300],
                        foregroundColor: Colors.black54
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text('Category'),
                      style: TextButton.styleFrom(
                          backgroundColor: Colors.grey[300],
                          foregroundColor: Colors.black54
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text('top'),
                      style: TextButton.styleFrom(
                          backgroundColor: Colors.grey[300],
                          foregroundColor: Colors.black54
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text('Recommended'),
                      style: TextButton.styleFrom(
                          backgroundColor: Colors.grey[300],
                          foregroundColor: Colors.black54
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10,),
                GridView.builder(
                  shrinkWrap: true,
                  // ✅ Makes GridView take only needed space
                  physics: NeverScrollableScrollPhysics(),
                  // ✅ Avoid scroll conflict
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                          height: 120,
                          child: Card(
                            color: Colors.grey[350],
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.topRight,
                                  child: CircleAvatar(
                                    child: Icon(
                                      Icons.favorite,
                                      color: Colors.red,
                                    ),
                                    backgroundColor: Colors.white,
                                  ),
                                ),
                                Icon(Icons.photo, size: 50),
                              ],
                            ),
                          ),
                        ),
                        Text('Product ${++index}'),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.yellow, size: 16),
                            Text('($index)'),
                            Text(
                              '  \$$index',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'Newest Product',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
                  ),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  // ✅ Makes GridView take only needed space
                  physics: NeverScrollableScrollPhysics(),
                  // ✅ Avoid scroll conflict
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    //childAspectRatio: 0.7,
                  ),
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                          height: 120,
                          child: Card(
                            color: Colors.grey[350],
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.topRight,
                                  child: CircleAvatar(
                                    child: Icon(
                                      Icons.favorite,
                                      color: Colors.red,
                                    ),
                                    backgroundColor: Colors.white,
                                  ),
                                ),
                                Icon(Icons.photo, size: 50),
                              ],
                            ),
                          ),
                        ),
                        Text('Product ${++index}'),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.yellow, size: 16),
                            Text('($index)'),
                            Text(
                              '  \$$index',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
