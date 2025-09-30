import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../home_module.dart';
import '../atomic/templates/loading_template.dart';
import '../atomic/templates/products_template.dart';
import '../cubits/furniture_cubit.dart';
import '../cubits/furniture_state.dart';

class FurniturePage extends StatefulWidget {
  const FurniturePage({super.key});
  static const routeName = '/furniture_page';
  static const routePath = HomeModule.routePath + routeName;

  @override
  State<FurniturePage> createState() => _FurniturePageState();
}

class _FurniturePageState extends State<FurniturePage> {
  final cubit = Modular.get<FurnitureCubit>();

  @override
  void initState() {
    super.initState();
    cubit.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FurnitureCubit, FurnitureState>(
      bloc: cubit,
      builder: (context, state) {
        return state.isLoading
            ? const LoadingTemplate()
            : ProductsTemplate(
              appBarTitle: 'title app bar',
              headerTitle: 'header novo',
              products: state.products,
            );
      },
    );
  }
}
