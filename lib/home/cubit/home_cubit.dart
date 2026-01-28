import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.context) : super(HomeInitial()) {
    fetchTopHeadlines();
  }
  BuildContext context;
  Future<void> fetchTopHeadlines() async {
    String apiKey = '344f0102e47346e7b26c16490ff50439';
    final url =
        'https://newsapi.org/v2/everything?q=india&sortBy=publishedAt&apiKey=$apiKey';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      debugPrint(response.body);
      final data = json.decode(response.body);
      emit(News(data: data));
    } else {
      throw Exception('something went wrong');
    }
  }
}
