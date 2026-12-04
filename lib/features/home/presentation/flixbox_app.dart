import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../catalog/domain/catalog_item.dart';
import '../flixbox_provider.dart';

class FlixBoxHome extends StatelessWidget {
  const FlixBoxHome({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => FlixBoxProvider(repository: context.read<ApiCatalogRepository>()),
      child: const _FlixBoxScaffold(),
    );
  }
}

class ApiCatalogRepository {}
