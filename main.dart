import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    int nowMinutes = now.hour * 60 + now.minute;

    String nextPrayer = 'الفجر';
    int nextMinutes = 5 * 60 + 6;

    if (nowMinutes < 5 * 60 + 6) {
      nextPrayer = 'الفجر';
      nextMinutes = 5 * 60 + 6;
    } else if (nowMinutes < 6 * 60 + 8) {
      nextPrayer = 'الشروق';
      nextMinutes = 6 * 60 + 8;
    } else if (nowMinutes < 11 * 60 + 50) {
      nextPrayer = 'الظهر';
      nextMinutes = 11 * 60 + 50;
    } else if (nowMinutes < 15 * 60) {
      nextPrayer = 'العصر';
      nextMinutes = 15 * 60;
    } else if (nowMinutes < 18 * 60 + 7) {
      nextPrayer = 'المغرب';
      nextMinutes = 18 * 60 + 7;
    } else if (nowMinutes < 19 * 60 + 9) {
      nextPrayer = 'العشاء';
      nextMinutes = 19 * 60 + 9;
    } else {
      nextPrayer = 'الفجر';
      nextMinutes = 5 * 60 + 6;
    }

    int remaining = nextMinutes - nowMinutes;
    if (remaining < 0) {
      remaining = remaining + 24 * 60;
    }
    int hoursLeft = remaining ~/ 60;
    int minutesLeft = remaining % 60;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            title: Text('مواقيت الصلاة - سيئون'),
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
          ),
          body: Padding(
            padding: EdgeInsets.all(16),
            child: ListView(
              children: [
                Text(
                  'الصلاة القادمة: $nextPrayer',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                Text(
                  'عمل المهندس جمال الراشدي',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                Text(
                  'باقي $hoursLeft ساعة و $minutesLeft دقيقة',
                  style: TextStyle(fontSize: 20, color: Colors.teal),
                ),
                SizedBox(height: 16),
                prayerCard('الفجر', '05:06', nextPrayer == 'الفجر'),
                prayerCard('الشروق', '06:08', nextPrayer == 'الشروق'),
                prayerCard('الظهر', '11:50', nextPrayer == 'الظهر'),
                prayerCard('العصر', '15:00', nextPrayer == 'العصر'),
                prayerCard('المغرب', '18:07', nextPrayer == 'المغرب'),
                prayerCard('العشاء', '19:09', nextPrayer == 'العشاء'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget prayerCard(String name, String time, bool isNext) {
    return Card(
      color: isNext ? Colors.teal : Colors.white,
      child: ListTile(
        title: Text(
          name,
          style: TextStyle(
            fontSize: 22,
            color: isNext ? Colors.white : Colors.black,
            fontWeight: isNext ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        trailing: Text(
          time,
          style: TextStyle(
            fontSize: 22,
            color: isNext ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
