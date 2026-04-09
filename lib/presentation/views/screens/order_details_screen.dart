import 'package:daawat_kart/core/constants/assets/app_images.dart';
import 'package:daawat_kart/core/constants/assets/app_string.dart';
import 'package:daawat_kart/core/theme/color/app_colors.dart';
import 'package:daawat_kart/core/theme/font/m_font_style.dart';
import 'package:daawat_kart/core/utils/util.dart';
import 'package:daawat_kart/presentation/views/widgets/custom_appbar.dart';
import 'package:daawat_kart/presentation/views/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({super.key});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  int quantity = 1;
  String selectedWeight = "500gm";
  bool isVeg = true;
  List<String> foodType = ['Veg', 'Non-Veg'];
  String selectedValue = 'Veg';

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.lightYellowBgColor,
      appBar: CustomAppbar(),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// 🔍 SEARCH BAR + FILTER
              Row(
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

              SizedBox(height: 12),
              // Total Members
              Row(
                children: [
                  const Text("Total Member"),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: DropdownButton(
                      value: 20,
                      underline: const SizedBox(),
                      items: [10, 20, 30]
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e.toString()),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {},
                    ),
                  ),
                ],
              ),

              // IMAGE + DETAILS
              const SizedBox(height: 10),

              // IMAGE + TEXT
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      AppImages.dish,
                      width: width * 0.4,
                      height: 140,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                          style: TextStyle(fontSize: 12, height: 1.4),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Text("QTY", style: TextStyle(fontSize: 13)),
                            const SizedBox(width: 8),
                            Container(
                              height: 30,
                              decoration: BoxDecoration(
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      if (quantity > 1) {
                                        setState(() => quantity--);
                                        Util.showCustomSnackBar(
                                          context,
                                          message: "Minimal quantity should be one",
                                          icon: Icons.shopping_cart,
                                          backgroundColor: AppColors.orangeColor,
                                        );
                                      }
                                    },
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 6,
                                      ),
                                      child: Icon(Icons.remove, size: 16),
                                    ),
                                  ),
                                  Text(
                                    "$quantity",
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      setState(() => quantity++);
                                    },
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 6,
                                      ),
                                      child: Icon(Icons.add, size: 16),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Flexible(
                              child: Container(
                                height: 30,
                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                decoration: BoxDecoration(
                                  border: Border.all(),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: selectedWeight,
                                    isExpanded: true,
                                    style: const TextStyle(color: Colors.black, fontSize: 12),
                                    items: ["250gm", "500gm", "1kg"]
                                        .map(
                                          (e) => DropdownMenuItem(
                                        value: e,
                                        child: Text(e),
                                      ),
                                    )
                                        .toList(),
                                    onChanged: (value) {
                                      setState(() => selectedWeight = value!);
                                    },
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            Expanded(
                              child: CustomButton(
                                onTap: () {},
                                title: "Price = 500",
                                type: ButtonType.outline,
                              ),
                            ),

                            const SizedBox(width: 8),
                            // BUTTON
                            Expanded(
                              child: CustomButton(
                                title: 'Add to Cart',
                                onTap: () {},
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // THUMBNAILS
              SizedBox(
                height: 55,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 6,
                  separatorBuilder: (_, _) => const SizedBox(width: 6),
                  itemBuilder: (_, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        AppImages.dish,
                        width: 55,
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 25),

              // DESCRIPTION
              ReadMoreText(
                AppString.dummyText,
                trimLines: 3,
                trimMode: TrimMode.Line,
                trimCollapsedText: ' Read more',
                trimExpandedText: ' Read less',
                moreStyle: const TextStyle(color: Colors.green, fontSize: 12),
                lessStyle: const TextStyle(color: Colors.red, fontSize: 12),
                style: mTextStyle12(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
