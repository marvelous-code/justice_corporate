import 'package:flutter/material.dart';
import 'package:justicecorporate/ui/reused_widgets.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Landingpage extends StatefulWidget {
  const Landingpage({super.key});

  @override
  State<Landingpage> createState() => _LandingpageState();
}

class _LandingpageState extends State<Landingpage> {
  bool _isHovered = false;
  final List<Map<String, String>> carouselItems = [
    {
      'image': 'assets/images/handheld1.jpg',
      'title': 'Hand Helds',
      'description': 'Effortless Radiance',
    },
    {
      'image': 'assets/images/lamp1.jpg',
      'title': 'Reading Lamps',
      'description': 'Brillant Exhuberance',
    },
    {
      'image': 'assets/images/handheld2.jpg',
      'title': 'Security Torches',
      'description': 'Brillant Exhuberance',
    },
    {
      'image': 'assets/images/readinglamp1.jpg',
      'title': 'Bedside Lamps',
      'description': 'Brillant Exhuberance',
    },
  ];
  final List<Map<String, String>> carouselItems2 = [
    {
      'image': 'assets/images/solarpanel1.jpg',
      'title': 'Home Panels',
      'description': 'Executed  to Perfection',
    },
    {
      'image': 'assets/images/solarpanel2.jpg',
      'title': 'Industrial Panels',
      'description': 'Brillant Exhuberance',
    },
  ];
  final List<Map<String, String>> carouselItems3 = [
    {
      'image': 'assets/images/fan1.jpg',
      'title': 'Standing Fans',
      'description': 'Executed  to Perfection',
    },
    {
      'image': 'assets/images/fan4.jpg',
      'title': 'Mist Fans',
      'description': 'Brillant Exhuberance',
    },
    {
      'image': 'assets/images/fan5.jpg',
      'title': 'Hand helds',
      'description': 'Brillant Exhuberance',
    },
  ];
  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    final PageController controller = PageController(
      viewportFraction: screenSize.width > 800 ? 0.5 : 1,
    );
    final PageController controller1 = PageController();
    final PageController controller2 = PageController(
      viewportFraction: screenSize.width > 800 ? 0.5 : 1,
    );
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Container(
          padding: EdgeInsets.all(5),
          child: Column(
            children: [
              // Static row  for logo    vehicles, energy discover, charging, shop      support
              Header(screenSize: screenSize),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Text(
                        'Torch Light',
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                        ),
                      ),

                      Column(
                        children: [
                          SizedBox(
                            //  color: Colors.black.withOpacity(0.9),
                            height: 500,
                            child: PageView.builder(
                              padEnds: false,
                              pageSnapping: true,
                              controller: controller,
                              itemCount: carouselItems.length,
                              itemBuilder: (context, index) {
                                final item = carouselItems[index];
                                return Container(
                                  margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
                                  width: screenSize.width * 0.5,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: AssetImage(item['image']!),
                                    ),
                                  ),

                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: Alignment.center,
                                        child: SizedBox(
                                          height: 500,
                                          width: screenSize.width * 0.5,
                                          child: FittedBox(
                                            fit: BoxFit.cover,
                                            clipBehavior: Clip.hardEdge,
                                            // child: Image.asset(item['image']!),
                                          ),
                                        ),
                                      ),
                                      Center(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SizedBox(height: 20),
                                            Text(
                                              item['title'] ?? '',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 32,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            Text(
                                              item['description'] ?? '',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.white,
                                                fontFamily: 'Euclid',
                                              ),
                                            ),
                                            SizedBox(height: 20),
                                            Container(
                                              height: 45,
                                              width: 200,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: TextButton(
                                                onPressed: () {
                                                  Navigator.pushNamed(
                                                    context,
                                                    '/torchlight',
                                                  );
                                                },
                                                child: Text(
                                                  'View Inventory',
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontFamily: 'CenturyGothic',
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 10),

                          //page indicator
                          SmoothPageIndicator(
                            controller: controller,
                            count: carouselItems.length,
                            effect: WormEffect(
                              dotHeight: 10,
                              dotWidth: 10,
                              activeDotColor: Colors.black,
                              dotColor: Colors.grey.shade300,
                            ),
                          ),
                        ],
                      ),
                      //Solar Panels Text
                      Text(
                        'Solar Panels',
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      //Solar Panels Column
                      Column(
                        children: [
                          SizedBox(
                            //color: Colors.black.withOpacity(0.9),
                            height: 500,
                            child: PageView.builder(
                              controller: controller1,
                              itemCount: carouselItems2.length,
                              itemBuilder: (context, index) {
                                final item = carouselItems2[index];
                                return Stack(
                                  children: [
                                    Align(
                                      alignment: Alignment.center,
                                      child: SizedBox(
                                        height: 500,
                                        width: double.infinity,
                                        child: FittedBox(
                                          fit: BoxFit.cover,
                                          clipBehavior: Clip.hardEdge,
                                          child: Image.asset(item['image']!),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      height: double.infinity,
                                      width: double.infinity,
                                      color: Colors.white.withValues(alpha: 0.5),
                                    ),
                                    Align(
                                      alignment: Alignment.bottomLeft,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SizedBox(height: 20),
                                          Text(
                                            item['title'] ?? '',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 33,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            ),
                                          ),
                                          SizedBox(height: 10),
                                          Text(
                                            item['description'] ?? '',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.black,
                                              fontFamily: 'Euclid',
                                            ),
                                          ),
                                          SizedBox(height: 20),
                                          Container(
                                            height: 45,
                                            width: 200,
                                            decoration: BoxDecoration(
                                              color: Colors.black,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: TextButton(
                                              onPressed: () {
                                                Navigator.pushNamed(
                                                  context,
                                                  '/solarpanels',
                                                );
                                              },
                                              child: Text(
                                                'View Inventory',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 50),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 10),

                          //page indicator
                          SmoothPageIndicator(
                            controller: controller1,
                            count: carouselItems2.length,
                            effect: WormEffect(
                              dotHeight: 8,
                              dotWidth: 8,
                              activeDotColor: Colors.black,
                              dotColor: Colors.grey.shade300,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'Rechargeable Fans',
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      Column(
                        children: [
                          SizedBox(
                            //  color: Colors.black.withOpacity(0.9),
                            height: 500,
                            child: PageView.builder(
                              padEnds: false,
                              controller: controller2,
                              itemCount: carouselItems3.length,
                              itemBuilder: (context, index) {
                                final item = carouselItems3[index];
                                return Container(
                                  margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
                                  width: screenSize.width * 0.5,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: AssetImage(item['image']!),
                                    ),
                                  ),
                                  child: Stack(
                                    children: [
                                      Center(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SizedBox(height: 20),
                                            Text(
                                              item['title'] ?? '',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 32,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            Text(
                                              item['description'] ?? '',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.white,
                                                fontFamily: 'Euclid',
                                              ),
                                            ),
                                            SizedBox(height: 20),
                                            Container(
                                              height: 45,
                                              width: 200,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: TextButton(
                                                onPressed: () {
                                                  Navigator.pushNamed(
                                                    context,
                                                    '/recharge',
                                                  );
                                                },
                                                child: Text(
                                                  'View Inventory',
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 10),

                          //page indicator
                          SmoothPageIndicator(
                            controller: controller2,
                            count: carouselItems3.length,
                            effect: WormEffect(
                              dotHeight: 8,
                              dotWidth: 8,
                              activeDotColor: Colors.black,
                              dotColor: Colors.grey.shade300,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      screenSize.width > 600
                          ? Container(
                            padding: EdgeInsets.all(21),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.grey.shade100,
                            ),
                            width: 0.8 * screenSize.width,

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      'Current offers',
                                      style: TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      'Limited Inventory. Take delivery today',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    MouseRegion(
                                      onEnter:
                                          (_) =>
                                              setState(() => _isHovered = true),
                                      onExit:
                                          (_) => setState(
                                            () => _isHovered = false,
                                          ),
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            '/promoPage',
                                          );
                                        },
                                        child: AnimatedContainer(
                                          duration: Duration(milliseconds: 200),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 10,
                                            horizontal: 15,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            color:
                                                _isHovered
                                                    ? Colors.grey.shade400
                                                    : Colors.grey.shade200,
                                          ),
                                          child: Text(
                                            'Learn More',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Image.asset('assets/images/special_promo_.png'),
                              ],
                            ),
                          )
                          : Container(
                            padding: EdgeInsets.all(21),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.grey.shade100,
                            ),
                            height: 400,

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      'Current offers',
                                      style: TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      'Limited Inventory. Take delivery today',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),

                                    MouseRegion(
                                      onEnter:
                                          (_) =>
                                              setState(() => _isHovered = true),
                                      onExit:
                                          (_) => setState(
                                            () => _isHovered = false,
                                          ),
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            '/promoPage',
                                          );
                                        },
                                        child: AnimatedContainer(
                                          duration: Duration(milliseconds: 200),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 10,
                                            horizontal: 15,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            color:
                                                _isHovered
                                                    ? Colors.grey.shade400
                                                    : Colors.grey.shade200,
                                          ),
                                          child: Text(
                                            'Learn More',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Image.asset('assets/images/special_promo_.png'),
                              ],
                            ),
                          ),

                      SizedBox(height: 50),
                      screenSize.width < 800
                          ? Container(
                            width: screenSize.width,
                            padding: EdgeInsets.all(12),

                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Service Hours',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  'Monday-Friday 9AM to 6PM',
                                  style: TextStyle(color: Colors.white),
                                ),
                                SizedBox(height: 50),
                                Text(
                                  'Phone Numbers',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  '08037001629, 07034503300',
                                  style: TextStyle(color: Colors.white),
                                ),
                                SizedBox(height: 50),
                                Text(
                                  'Email',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  'activecourage@yahoo.com',
                                  style: TextStyle(color: Colors.white),
                                ),
                                SizedBox(height: 50),
                                Text(
                                  'WhatsApp',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  '08037001629, 07034503300',
                                  style: TextStyle(color: Colors.white),
                                ),
                                SizedBox(height: 50),
                              ],
                            ),
                          )
                          : Container(
                            padding: EdgeInsets.all(12),
                            height: 200,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(10),
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      'Service Hours',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      'Monday-Friday 9AM to 6PM',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),

                                Column(
                                  children: [
                                    Text(
                                      'Phone Numbers',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      '08037001629, 07034503300',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text(
                                      'Email',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      'activecourage@yahoo.com',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text(
                                      'WhatsApp',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      '08037001629, 07034503300',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
