import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class FilterBtn extends StatelessWidget {
  final String icon;
  final Function ontap;

  const FilterBtn({Key key, this.icon, this.ontap}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.circular(10)),
        child: Center(
          child: SvgPicture.asset(icon),
        ),
      ),
    );
  }
}
