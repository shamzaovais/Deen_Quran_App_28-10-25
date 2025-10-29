import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/Provider/home/HadithViewModel.dart';

class HadithScreen extends StatelessWidget {
  const HadithScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HadithViewModel()..fetchHadiths(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Hadith Collection'),
        ),
        body: Consumer<HadithViewModel>(
          builder: (context, viewModel, child) {
            if (viewModel.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return ListView.builder(
              itemCount: viewModel.hadiths.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(viewModel.hadiths[index]['text']),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
