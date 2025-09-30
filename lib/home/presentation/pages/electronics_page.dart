import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../home_module.dart';
import '../atomic/templates/loading_template.dart';
import '../atomic/templates/products_template.dart';
import '../cubits/electronics_cubit.dart';
import '../cubits/electronics_state.dart';

class ElectronicsPage extends StatefulWidget {
  const ElectronicsPage({super.key});

  static const routeName = '/electronics';
  static const routePath = HomeModule.routePath + routeName;

  @override
  State<ElectronicsPage> createState() => _ElectronicsPageState();
}

class _ElectronicsPageState extends State<ElectronicsPage> {
  final cubit = Modular.get<ElectronicsCubit>();

  @override
  void initState() {
    super.initState();
    cubit.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ElectronicsCubit, ElectronicsState>(
      bloc: cubit,
      builder: (context, state) {
        return state.isLoading
            ? const LoadingTemplate()
            : ProductsTemplate(
              appBarTitle: 'My Home',
              headerTitle: 'new header',
              products: state.products,
            );
      },
    );
  }
}
