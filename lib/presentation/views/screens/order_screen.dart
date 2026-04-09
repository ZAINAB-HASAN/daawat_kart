import 'package:daawat_kart/core/constants/assets/app_images.dart';
import 'package:daawat_kart/core/theme/color/app_colors.dart';
import 'package:daawat_kart/core/theme/font/m_font_style.dart';
import 'package:daawat_kart/presentation/views/widgets/custom_appbar.dart';
import 'package:daawat_kart/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final List<String> foodList = [
    'Biryani',
    'Paneer',
    'Dal',
    'Soya Chap',
    'Chhole',
    'Rajma',
    'Roti',
    'Raita',
    'Roti',
    'Raita',
    'Raita',
  ];
  List<String> foodType = ['Veg', 'Non-Veg'];
  String selectedValue = 'Veg';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightYellowBgColor,
      appBar: CustomAppbar(),
      body: Column(
        children: [
          /// 🔍 SEARCH BAR + FILTER
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                /// SEARCH
                Expanded(
                  flex: 3,
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 4),
                      ],
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 10),
                        Icon(Icons.search, color: Colors.red),
                        SizedBox(width: 6),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Search for 'food'",
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                        Container(
                          width: 1,
                          height: double.infinity,
                          color: Colors.grey,
                        ),
                        Icon(Icons.mic, color: Colors.red),
                        SizedBox(width: 10),
                      ],
                    ),
                  ),
                ),

                /// FILTER
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Text(
                        "Party Food",
                        style: mTextStyle12(mFontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: foodType.map((option) {
                          return Column(
                            children: [
                              Radio<String>(
                                value: option,
                                groupValue: selectedValue,
                                onChanged: (value) {
                                  setState(() => selectedValue = value!);
                                },
                              ),
                              Text(option),
                            ],
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 12),

          /// 🍛 GRID
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 12),
              itemCount: foodList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 3,
                crossAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () => Get.toNamed(RouteName.orderDetailsScreen),
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: index == 7 ? Colors.blue : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(AppImages.dish, fit: BoxFit.cover),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(foodList[index], style: mTextStyle14()),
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
}
