import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:deen_quran/viewmodels/Provider/home/PrayerViewModel.dart';

class PrayerScreen extends StatelessWidget {
  const PrayerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PrayerViewModel()..fetchPrayerTimes(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Prayer Times'),
        ),
        body: Consumer<PrayerViewModel>(
          builder: (context, viewModel, child) {
            if (viewModel.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return ListView.builder(
              itemCount: viewModel.prayerTimes.length,
              itemBuilder: (context, index) {
                final prayerName = viewModel.prayerTimes.keys.elementAt(index);
                final prayerTime = viewModel.prayerTimes.values.elementAt(index);
                return ListTile(
                  title: Text(prayerName),
                  subtitle: Text(prayerTime),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
