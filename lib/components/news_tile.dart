import 'package:flutter/material.dart';

class NewsTile extends StatelessWidget {
  const NewsTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset('assets/technology.jpeg',
            height: 240,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(
          height:12 ,
        ),
        Text('dhdsfjhadfkjahdfklldjfladflsdjldjdflgjdslajksdfdfasdjhfksjdfhaskdfhaslkdfhlkasdjflkashdfkasdhflaksdfhaksdfhjaskldfjh',
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(
          height:6 ,
        ),
        Text('dhdsfjhadfkjahdfklasdlkjfhaslkdhfkashdfkashdfkkasdhffdggdfgsdfgsdf',
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
