import 'package:flutter/material.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> with TickerProviderStateMixin {
  final _items = [];
  final GlobalKey<AnimatedListState> _key = GlobalKey();

  void _addItem() {
    _items.insert(0, "Item ${_items.length + 1}");
    _key.currentState!.insertItem(0, duration: Duration(milliseconds: 200));
  }

  void _removeItem(int index) {
    _key.currentState!.removeItem(index, (_, animation) {

      final curve = CurvedAnimation(parent: animation, curve: Curves.easeInOutBack);

      return FadeTransition(
        opacity: animation,
        child: SizeTransition(
          sizeFactor: curve,
          child: const Card(
            margin: EdgeInsets.all(10),
            color: Colors.red,
            child: ListTile(
              title: Text('Deleted', style: TextStyle(fontSize: 24)),
            ),
          ),
        ),
      );
    }, duration: const Duration(milliseconds: 500));
    _items.removeAt(index);
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(onPressed: _addItem, icon: const Icon(Icons.add)),
            Expanded(
              child: AnimatedList(
                key: _key,
                initialItemCount: 0,
                itemBuilder: (context, index, animation) {

                  final curvedAnimation = CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeInOut,
                  );

                  return SizeTransition(
                    sizeFactor: curvedAnimation,
                    key: UniqueKey(),
                    child: Card(
                      margin: EdgeInsets.all(10),
                      color: Colors.orangeAccent,
                      child: ListTile(
                        title: Text(
                          _items[index],
                          style: const TextStyle(fontSize: 24),
                        ),
                        trailing: IconButton(
                          onPressed: () {
                            _removeItem(index);
                          },
                          icon: Icon(Icons.delete),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
