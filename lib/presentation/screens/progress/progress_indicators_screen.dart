import 'package:flutter/material.dart';

class ProgressIndicatorsScreen extends StatelessWidget {
  const ProgressIndicatorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Progress Indicators Screen',
        ),
      ),
      body: _ProgressView(),
    );
  }
}

class _ProgressView extends StatelessWidget {
  const _ProgressView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: const [
          SizedBox(height: 30),
          Text('Circular progress indicator'),
          SizedBox(height: 30),
          CircularProgressIndicator(
            strokeWidth: 4,
            backgroundColor: Colors.black45,
          ),
          SizedBox(height: 30),
          Text('Linear progress indicator'),
          SizedBox(height: 30),
          LinearProgressIndicator(
            backgroundColor: Colors.black45,
          ),
          SizedBox(height: 30),
          Text('Circular controlled progress indicator'),
          SizedBox(height: 30),
          _ControlledProgressIndicator(),
        ],
      ),
    );
  }
}

class _ControlledProgressIndicator extends StatelessWidget {
  const _ControlledProgressIndicator();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Stream.periodic(const Duration(milliseconds: 300), (value) {
        return (value * 2) / 100;
      }).takeWhile((value) => value <= 100),
      builder: (context, snapshot) {
        final progress = snapshot.data ?? 0;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                value: progress,
                strokeWidth: 4,
                backgroundColor: Colors.black45,
              ),
              const SizedBox(width: 20),
              Expanded(
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.black45,
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
