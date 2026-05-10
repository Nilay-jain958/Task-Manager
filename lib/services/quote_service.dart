import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote_model.dart';

class QuoteService {
  static const String _baseUrl = 'https://api.quotable.io/random';

  Future<QuoteModel> fetchRandomQuote() async {
    try {
      final response = await http
          .get(Uri.parse(_baseUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return QuoteModel.fromJson(data);
      } else {
        throw 'Failed to load quote (${response.statusCode})';
      }
    } catch (e) {
      // Return a default quote if the API fails, instead of throwing an error
      return QuoteModel(
        content: 'The secret of getting ahead is getting started.',
        author: 'Mark Twain',
      );
    }
  }
}
