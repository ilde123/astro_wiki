import 'package:astro_wiki/app/app_state.dart';
import 'package:flutter/material.dart';

final ValueNotifier<AppState> appStateNotifier =
    ValueNotifier<AppState>(AppState.initial());
