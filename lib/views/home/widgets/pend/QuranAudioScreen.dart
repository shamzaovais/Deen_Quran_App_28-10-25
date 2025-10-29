import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:deen_quran/viewmodels/Provider/home/QuranAudioViewModel.dart';

class QuranAudioScreen extends StatelessWidget {
  const QuranAudioScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => QuranAudioViewModel()..fetchAudioEditions(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Quran Audio Recitations'),
        ),
        body: Consumer<QuranAudioViewModel>(
          builder: (context, viewModel, child) {
            if (viewModel.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return ListView.builder(
              itemCount: viewModel.audioEditions.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(viewModel.audioEditions[index]['englishName']),
                  subtitle: Text(viewModel.audioEditions[index]['name']),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
