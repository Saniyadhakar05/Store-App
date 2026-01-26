import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/card_shows/cards_icecream.dart';
import 'package:store_app/product_store/cart_view.dart';
import 'package:store_app/product_store/search_view.dart';
import 'package:store_app/services/badge_service.dart';
import 'package:store_app/services/store.dart';
import 'package:store_app/widgets/app_state.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<AppState>(context);
    return Scaffold(
      // appBar: AppBar(
      // ),
      // drawer: const MyDrawer(),
      body: SafeArea(
        child: IndexedStack(
          index: model.currentindex,
          children: [
            // const LoginPage(),
            CardsIcecream(),
            const SearchView(),
            const CartView(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: model.currentindex,
        onDestinationSelected: model.changeindex,
        destinations: [
          const NavigationDestination(
            icon: Icon(
              Icons.icecream_outlined,
              size: 25,
            ),
            label: 'Icecream',
          ),
          const NavigationDestination(
            icon: Icon(
              Icons.search,
              size: 25,
            ),
            label: 'Search',
          ),
          NavigationDestination(
            icon: VxBuilder(
              mutations: const {
                Addmutation,
                Removemutation,
              },
              builder: (context, _, __) {
                final cart = (VxState.store as Mystore).cartModel;
                return VxBadge(
                  count: cart.itemsId.length,
                  color: Colors.pink,
                  size: 16,
                  textStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                  ),
                  child: const Icon(
                    Icons.shopping_cart_outlined,
                    size: 28,
                  ),
                );
              },
            ),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
