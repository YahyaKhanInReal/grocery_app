import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final Widget leading;
  final String title;
  final Widget trailing;
  const CustomListTile({super.key, required this.leading, required this.title, required this.trailing, });

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      // contentPadding: .all(2),
      contentPadding: EdgeInsets.all(8),
      // horizontalTitleGap: 5,
      leading:leading ,
      title: Text(title,style: TextStyle(
        color: isDark ? Colors.white : Color(0xff272727),
        fontSize: 16,
        fontWeight: FontWeight.w600
      ),),
      trailing: trailing,
    );
  }
}
