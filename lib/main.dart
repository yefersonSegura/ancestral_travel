import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tavel_agency_landing/core/IoC/injectable.dart';
import 'package:tavel_agency_landing/core/helper/providers.dart';
import 'package:tavel_agency_landing/feature/app.dart';

void main() async {
  await configureDependencies();
  runApp(
    MultiBlocProvider(
      providers: BlocProvides().providers,
      child: const AppStart(),
    ),
  );
}
