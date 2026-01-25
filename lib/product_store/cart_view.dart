import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/services/badge_service.dart';
import 'package:store_app/services/store.dart';
import 'package:store_app/widgets/app_state.dart';
import 'package:store_app/widgets/cart_items.dart';
import 'package:velocity_x/velocity_x.dart';
class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  final formkey = GlobalKey<FormState>();

  Widget buildName(){
    return TextFormField(
      decoration: const InputDecoration(
        label: Text('Name'),
        hintText: 'Enter your full Name',
        prefixIcon: Icon(Icons.person),
        border: OutlineInputBorder(),
      ),
      keyboardType: TextInputType.text,
      controller: TextEditingController(),
      validator: ( String? value){
        if(value!.isEmpty){
          return 'Please Enter your Name';
        }
        return null;
      },
    );
  }

  Widget buildEmail(){
    return TextFormField(
      decoration: const InputDecoration(
        label: Text('Email'),
        hintText: 'Enter your Email',
        prefixIcon: Icon(Icons.mail),
        border: OutlineInputBorder(),
      ),
      controller: TextEditingController(),
      validator: (String? value) {
        if(value!.isEmpty){
        return ' Must be fill first';
        }
        if(!RegExp(r'\S+@\S+\.+\S+').hasMatch(value)){
          return 'Please Enter valid Email';
        }
        return null;
      },
    );
  }

  Widget buildMob(){
    return TextFormField(
      decoration: const InputDecoration(
        label: Text('Mobile No.'),
        hintText: 'Enter your Mobile number',
        prefixIcon: Icon(Icons.call),
        border: OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      controller: TextEditingController(),
      validator: (String? value) {
        if(value!.isEmpty ){
          return 'Please Enter your Mobile no.';
        }
        if(value.length<10 || value.length>10){
          return 'Please Enter Currect No.';
        }
        return null;
      },
    );
  }

  Widget buildAddress (){
    return TextFormField(
      decoration: const InputDecoration(
        label: Text('Address'),
        hintText: 'Enter your Address',
        prefixIcon: Icon(Icons.location_on),
        border: OutlineInputBorder(),
      ),
      controller: TextEditingController(),
      validator: (String? value) {
        if(value!.isEmpty){
        return 'Please Enter your Address';
        }
        return null;
      },

    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: 'Cart'.text.make(),
        centerTitle: true,
      ),
      body: Consumer<AppState>(
        builder: (context, value, child){
          return ListView(
            children: [
                ExpansionTile(
                  title: const Text('Address Details'),
                  children:[ Form(
                    key: formkey,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: buildName(),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: buildEmail(),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: buildMob(),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: buildAddress(),
                        ),
                      ],
                    ),
                  ),
                  ],
                ),
                if((VxState.store as Mystore).cartModel.uniqueItems.isNotEmpty)               
                VxBuilder(
                  mutations: const{Addmutation ,Removemutation},
                  builder: (context,_,__) {
                    final cart = (VxState.store as Mystore).cartModel;
                    const Divider();
                    return ListView.builder(
                      itemBuilder: (context,index){
                       final icecream = cart.uniqueItems[index];
                       final quantity = cart.quantityOf(icecream);

                        return CartItems(
                          icecream: icecream,
                          quantity: quantity,);
                      },
                      itemCount: cart.uniqueItems.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      );
                  },
                ),   
                  if((VxState.store as Mystore).cartModel.uniqueItems.isNotEmpty)
                   const Divider(),
                   VxBuilder(
                    mutations: const{Addmutation, Removemutation},
                     builder: (context,_,__) {
                       final cart = (VxState.store as Mystore).cartModel;
                       return ListView.builder(
                        itemBuilder: (context,index){
                           final icecream = cart.uniqueItems[index];
                       final quantity = cart.quantityOf(icecream);
                        return RemoveCart(
                          icecream: icecream,
                          quantity: quantity,);
                        },
                          itemCount: cart.uniqueItems.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                       );
                     },
                   ),
                  const Divider(),
                  VxBuilder(
                    mutations: const{Addmutation,Removemutation},
                    builder: (context,_,__) {
                      final cart = (VxState.store as Mystore).cartModel;
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                               'Shipping cost + Tax'.text.make(),
                               'Rs ${cart.shippingCost.toStringAsFixed(2)} + ${cart.tax.toStringAsFixed(2)}'.text.make(),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                               'Total'.text.xl.make(),
                               'Rs ${cart.totalCost}'.text.xl.make(),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: ElevatedButton(onPressed: (){
                      if(formkey.currentState ==null){
                        VxToast.show(context, 
                      msg: 'Fill your Address details first',
                      position: VxToastPosition.center,
                      );
                      }
                      if( formkey.currentState!.validate()){
                        formkey.currentState!.save();
                        value.clearCart;
                        ScaffoldMessenger.of(context).showSnackBar(
                          // ignore: duplicate_ignore
                          // ignore: lines_longer_than_80_chars
                          const SnackBar(content: Text('Order Place Successfully'),
                          ),
                        );
                      }
                    }, 
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[800], // background color
                    ),
                    child: 'Place Order'.text.bold.white.make(),
                    ),
                  )
            ],
          );
        },),
    );
  }
}
