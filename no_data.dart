import 'package:flutter/material.dart';

class NoData extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      height: 300,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox, size: 80, color: Color(0xffffca54)),
          SizedBox(height: 20),
          Text(
            "Data Kosong",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: Color(0xffffca54),
            ),
          ),
          SizedBox(height: 20),
          Container(
            margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
            child: Text(
              "Data dari server masih belum ada nih ...",
              style: TextStyle(color: Color(0xff777777)),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
