import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

// Cubit
class ZikrCubit extends Cubit<int> {
  ZikrCubit() : super(100);

  void loadCount() async {
    final prefs = await SharedPreferences.getInstance();
    emit(prefs.getInt('zikrCount') ?? 100);
  }

  void decrement() async {
    if (state > 0) {
      final newCount = state - 1;
      emit(newCount);
      final prefs = await SharedPreferences.getInstance();
      prefs.setInt('zikrCount', newCount);
    }
  }

  void reset() async {
    emit(100);
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('zikrCount', 100);
  }
}

// واجهة التطبيق
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => ZikrCubit()..loadCount(),
        child: const ZikrScreen(),
      ),
    );
  }
}

class ZikrScreen extends StatelessWidget {
  const ZikrScreen({super.key});

  final String verse = '﴾ إِنَّ اللَّهَ وَمَلَائِكَتَهُ يُصَلُّونَ عَلَى النَّبِيِّ '
      'يَا أَيُّهَا الَّذِينَ آمَنُوا صَلُّوا عَلَيْهِ وَسَلِّمُوا تَسْلِيمًا ﴿';

  final String zikr = 'اللَّهُمَّ صَلِّ وَسَلِّمْ وَبَارِكْ عَلَى نَبِيِّنَا مُحَمدٍ';

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ZikrCubit>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 107, 28, 139),
        title: const Text('الصلاة على النبي ﷺ'),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<ZikrCubit, int>(
            builder: (context, count) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    verse,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    zikr,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: count > 0 ? cubit.decrement : null,
                    child: Text(
                      count > 0 ? 'تبقّى: $count' : 'تمّت ',

                      
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: cubit.reset,
                    child: const Text('إعادة'),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}