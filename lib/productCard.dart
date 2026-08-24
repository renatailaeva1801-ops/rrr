import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'constants.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final String category;
  final int rating;
  final bool sale;

  ProductCard({
    required this.image,
    required this.title,
    required this.price,
    required this.category,
    required this.rating,
    this.sale = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom:paddingSize),
      padding: EdgeInsets.all(paddingSize),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 241, 200, 217),
        borderRadius: BorderRadius.circular(cardRadius),
        boxShadow: [
          BoxShadow(color: Colors.black, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(cardRadius),
                child: Image.asset(
                  image,
                  height: imageHeight,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, eror, StackTrace) => Container(
                    height: 120,
                    color: Colors.red,
                    child: Center(child: Text("нет изображения")),
                  ),
                ),
              ),
              if (sale)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "SALE",
                      style: TextStyle(
                        color: Colors.limeAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 145, 173, 223),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              category,
              style: TextStyle(
                color: Colors.black,
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (rating >= 1)
                Icon(Icons.star, size: 16, color: Colors.pink)
              else
                Icon(Icons.star_border, size: 16, color: Colors.pink),
              if (rating >= 2)
                Icon(Icons.star, size: 16, color: Colors.pink)
              else
                Icon(Icons.star_border, size: 16, color: Colors.pink),
              if (rating >= 3)
                Icon(Icons.star, size: 16, color: Colors.pink)
              else
                Icon(Icons.star_border, size: 16, color: Colors.pink),
              if (rating >= 4)
                Icon(Icons.star, size: 16, color: Colors.pink)
              else
                Icon(Icons.star_border, size: 16, color: Colors.pink),
              if (rating >= 5)
                Icon(Icons.star, size: 16, color: Colors.pink)
              else
                Icon(Icons.star_border, size: 16, color: Colors.pink),
            ],
          ),

          Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.visible,
                  softWrap: true,
                ),
              ),
              Spacer(),
              Text(
                price,
                style: TextStyle(
                  fontSize: 14,
                  color: priceColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),

          Align(
          
              alignment: Alignment.center,
              child: ElevatedButton(onPressed: () {},
               child: Text("купить", style:
                TextStyle(color: Colors.pink, fontSize: 15, fontWeight: FontWeight.bold),)),
            ),

            SizedBox(height: 10,),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
            
           onPressed: () {},
           child: Text("В избранное", style: TextStyle(color: Colors.pink, fontSize: 12),),
           ) ,
            )
          

          

        ],
      ),
    );
  }
}
