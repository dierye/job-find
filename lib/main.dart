import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:job_ui/common/common.dart';
import 'package:job_ui/screens/select_role.dart';

import 'bloc/cubit/authcubit_cubit.dart';
import 'theme/theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(statusBarColor: Common().appColor));
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    final AuthcubitCubit _authcubitCubit = AuthcubitCubit();
    ThemeData theme = AppTheme.lightTheme;
    theme =  AppTheme.lightTheme ;

    return BlocProvider.value(
      value: _authcubitCubit,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: Common().appName,
        theme: theme,
        home: SelectRole(),
      ),
    );
  }
}
