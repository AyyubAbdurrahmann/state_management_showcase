import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';
import 'app_state.dart';
import 'actions.dart';
import 'reducers.dart';

class ReduxPage extends StatelessWidget {
  ReduxPage({super.key});

  final Store<AppState> store = Store<AppState>(
    appReducer,
    initialState: AppState.initial(),
  );
  
  @override
  Widget build(BuildContext context) {
    return StoreProvider<AppState>(
      store: store,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Redux Demo'),
          backgroundColor: Colors.red,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Redux Counter',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              StoreConnector<AppState, int>(
                converter: (store) => store.state.counter,
                builder: (context, count) => Text(
                  '$count',
                  style: const TextStyle(fontSize: 48, color: Colors.red),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StoreConnector<AppState, VoidCallback>(
                    converter: (store) => () => store.dispatch(DecrementAction()),
                    builder: (context, callback) => IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: callback,
                      iconSize: 32,
                    ),
                  ),
                  const SizedBox(width: 20),
                  StoreConnector<AppState, VoidCallback>(
                    converter: (store) => () => store.dispatch(IncrementAction()),
                    builder: (context, callback) => IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: callback,
                      iconSize: 32,
                    ),
                  ),
                  const SizedBox(width: 20),
                  StoreConnector<AppState, VoidCallback>(
                    converter: (store) => () => store.dispatch(ResetAction()),
                    builder: (context, callback) => ElevatedButton(
                      onPressed: callback,
                      child: const Text('Reset'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
