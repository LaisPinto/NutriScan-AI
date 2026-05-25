import 'dart:convert';
import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart' as genai;
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../models/food_model.dart';
import 'food_remote_datasource.dart';

const String _kApiKey = String.fromEnvironment(
  'GEMINI_API_KEY',
  defaultValue: '',
);

@Named('remote')
@Injectable(as: IFoodRemoteDatasource)
class GeminiVisionDatasourceImpl implements IFoodRemoteDatasource {
  @override
  Future<FoodModel> analyzeFood(File imageFile) async {
    if (_kApiKey.isEmpty) {
      throw const ServerException(message: 'GEMINI_API_KEY não configurada.');
    }

    final model = genai.GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: _kApiKey,
      generationConfig: genai.GenerationConfig(
        responseMimeType: 'application/json',
        responseSchema: genai.Schema.object(
          properties: {
            'name': genai.Schema.string(),
            'calories': genai.Schema.number(),
            'protein': genai.Schema.number(),
            'carbs': genai.Schema.number(),
            'fat': genai.Schema.number(),
            'portion_grams': genai.Schema.number(),
            'portion_description': genai.Schema.string(),
          },
          requiredProperties: [
            'name',
            'calories',
            'protein',
            'carbs',
            'fat',
            'portion_grams',
            'portion_description',
          ],
        ),
      ),
    );

    try {
      final imageBytes = await imageFile.readAsBytes();
      final ext = imageFile.path.split('.').last.toLowerCase();
      final mimeType = ext == 'png' ? 'image/png' : 'image/jpeg';

      final response = await model.generateContent([
        genai.Content.multi([
          genai.DataPart(mimeType, imageBytes),
          genai.TextPart(
            'Você é um nutricionista especializado em análise visual de refeições. '
            'Analise a imagem e identifique TODOS os alimentos e preparações visíveis no prato '
            '(ex: carnes, arroz, feijão, massas, saladas, acompanhamentos, bebidas). '
            'Some os valores nutricionais de TODOS os itens identificados para obter os totais da refeição completa. '
            'No campo "name", escreva um título descritivo do prato completo em português brasileiro '
            '(ex: "Prato Feito com Bife, Arroz, Feijão e Fritas"). '
            'No campo "portion_description", liste resumidamente os itens identificados e suas porções estimadas. '
            'Retorne APENAS o JSON no formato exigido, sem textos adicionais.',
          ),
        ]),
      ]);

      final text = response.text;
      if (text == null || text.isEmpty) {
        throw const ServerException(message: 'Resposta vazia do Gemini.');
      }

      final json = jsonDecode(text) as Map<String, dynamic>;
      return FoodModel.fromJson({
        ...json,
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
      });
    } on genai.GenerativeAIException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Erro inesperado: $e');
    }
  }
}
