import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/widgets/app_state.dart';
import 'package:store_app/widgets/products_item.dart';

// import 'package:velocity_x/velocity_x.dart';
class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  late final TextEditingController controller;
  late final FocusNode focusNode;
  String query = '';

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: query)
      ..addListener(onQueryChanged);
    focusNode = FocusNode();
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
    focusNode.dispose();
  }

  void onQueryChanged() {
    setState(() {
      query = controller.text;
    });
  }

  Widget buildSearchBox() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: SearchBar(
        controller: controller,
        focusNode: focusNode,
        leading: const Icon(Icons.search),
        hintText: 'Search here...',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<AppState>(context);
    final filteredproducts = model.search(query);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Icecreams'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          buildSearchBox(),
          Expanded(
            child: ListView.builder(
              itemCount: filteredproducts.length,
              itemBuilder: (context, index) {
                return ProductsItem(icecream: filteredproducts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
