import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book_model.dart';
import '../models/spell_model.dart';

class ApiService {
  static const String booksUrl = 'https://potterapi-fedeperin.vercel.app/en/books';
  static const String spellsUrl = 'https://potterapi-fedeperin.vercel.app/en/spells';

  static Future<List<BookModel>> fetchBooks() async {
    try {
      final response = await http.get(Uri.parse(booksUrl));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => BookModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal mengambil data buku');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  static Future<List<SpellModel>> fetchSpells() async {
    try {
      final response = await http.get(Uri.parse(spellsUrl));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => SpellModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal mengambil data spell');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}
