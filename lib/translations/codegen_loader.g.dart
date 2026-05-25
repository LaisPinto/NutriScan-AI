// DO NOT EDIT. This is code generated via package:easy_localization/generate.dart

// ignore_for_file: prefer_single_quotes, avoid_renaming_method_parameters, constant_identifier_names

import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader{
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String,dynamic> _en_US = {
  "nav": {
    "home": "Home",
    "scanner": "Scanner",
    "history": "History",
    "profile": "Profile"
  },
  "common": {
    "macro_protein_abbr": "P",
    "macro_carbs_abbr": "C",
    "macro_fat_abbr": "F"
  },
  "dashboard": {
    "header": {
      "greeting_morning": "Good morning",
      "greeting_afternoon": "Good afternoon",
      "greeting_evening": "Good evening",
      "date_format": "EEEE, MMMM d"
    },
    "ring": {
      "title": "Daily Goal",
      "label_goal": "Goal",
      "label_exceeded": "Exceeded",
      "label_remaining": "Remaining",
      "label_protein": "Protein",
      "label_carb": "Carbohydrate",
      "label_fat": "Fat"
    },
    "meals": {
      "title": "Today's Meals"
    },
    "empty": {
      "title": "No meals today",
      "subtitle": "Use the scanner to identify\nyour foods with AI.",
      "btn_scan": "Scan food"
    }
  },
  "onboarding": {
    "splash": {
      "title": "NutriScan AI",
      "subtitle": "Intelligent nutrition with AI"
    },
    "page": {
      "error_goal": "Error calculating goal."
    },
    "common": {
      "btn_continue": "Continue"
    },
    "welcome": {
      "title": "Welcome to\nNutriScan AI",
      "subtitle": "Scan your food with AI and\ntrack your nutrition intelligently.",
      "chip_ai": "Advanced AI",
      "chip_macros": "Macronutrients",
      "chip_goal": "Custom goal",
      "btn_start": "Get started"
    },
    "sex": {
      "title": "What is your sex?",
      "subtitle": "We use this information to calculate your basal metabolic rate.",
      "male": "Male",
      "female": "Female"
    },
    "age": {
      "title": "How old are you?",
      "subtitle": "Age directly influences your metabolism.",
      "unit": "years"
    },
    "weight": {
      "title": "What is your weight?",
      "subtitle": "Your current weight in kilograms."
    },
    "height": {
      "title": "What is your height?",
      "subtitle": "Your height in centimeters."
    },
    "goal": {
      "title": "What is your goal?",
      "subtitle": "We customize your caloric goal based on this.",
      "lose_weight_desc": "Reduce body fat",
      "maintain_desc": "Maintain current weight",
      "gain_muscle_desc": "Increase muscle mass"
    },
    "activity": {
      "title": "Activity level",
      "subtitle": "How many times a week do you exercise?",
      "btn_calculate": "Calculate my goal",
      "sedentary_desc": "Office work, almost no exercise",
      "light_desc": "Light exercise 1–3x per week",
      "moderate_desc": "Moderate exercise 3–5x per week",
      "active_desc": "Intense exercise 6–7x per week",
      "very_active_desc": "Athlete or heavy physical work"
    },
    "result": {
      "title": "Your goal is ready!",
      "subtitle": "Based on your profile, your daily\ncalorie goal is:",
      "unit": "kcal / day",
      "btn_dashboard": "Go to Dashboard"
    }
  },
  "history": {
    "page": {
      "title": "History",
      "filter_7days": "7 days",
      "filter_30days": "30 days",
      "filter_all": "All",
      "empty_title": "No records found",
      "empty_subtitle": "Start logging your meals\nto see the history here.",
      "btn_scan": "Scan food",
      "error": "Error loading history.",
      "btn_retry": "Try again"
    },
    "card": {
      "today": "Today",
      "yesterday": "Yesterday",
      "meal_count": {
        "one": "{} meal",
        "other": "{} meals"
      },
      "date_format": "EEEE, MMM d",
      "of_goal": "of {goal} kcal"
    }
  },
  "profile": {
    "page": {
      "title": "My Profile",
      "section_physical": "Physical Data",
      "label_weight": "Weight",
      "label_height": "Height",
      "label_age": "Age",
      "age_value": "{age} years",
      "section_goal": "Goal & Activity",
      "label_activity": "Activity level",
      "label_goal": "Goal",
      "section_appearance": "Appearance",
      "label_theme": "Theme",
      "section_account": "Account",
      "btn_redo": "Redo initial questionnaire",
      "dialog_title": "Redo questionnaire?",
      "dialog_content": "Your profile data will be updated with the new information.",
      "btn_cancel": "Cancel",
      "btn_continue": "Continue",
      "daily_goal_label": "Daily Caloric Goal",
      "theme_light": "☀️ Light",
      "theme_dark": "🌙 Dark",
      "theme_auto": "🔄 Auto",
      "not_found": "Profile not found.\nComplete the initial questionnaire.",
      "btn_onboarding": "Go to Onboarding"
    }
  },
  "enums": {
    "sex": {
      "male": "Male",
      "female": "Female"
    },
    "activity": {
      "sedentary": "Sedentary",
      "light": "Lightly active",
      "moderate": "Moderately active",
      "active": "Active",
      "very_active": "Very active"
    },
    "goal": {
      "lose_weight": "Lose weight",
      "maintain": "Maintain weight",
      "gain_muscle": "Gain muscle"
    },
    "meal_type": {
      "breakfast": "Breakfast",
      "lunch": "Lunch",
      "dinner": "Dinner",
      "snack": "Snack"
    }
  },
  "scanner": {
    "page": {
      "title": "AI Scanner",
      "meal_added_success": "Meal added successfully!",
      "error_analyzing": "Error analyzing image."
    },
    "idle": {
      "title": "Scan Food",
      "subtitle": "Take a photo of the food and our AI\nwill identify the nutrients automatically.",
      "btn_camera": "Use camera",
      "btn_gallery": "Choose from gallery"
    },
    "loading": {
      "title": "Analyzing with AI...",
      "subtitle": "Identifying food and calculating\nnutritional values."
    },
    "result": {
      "badge_identified": "Food identified!",
      "per_portion": "{grams}g per serving",
      "label_calories": "Calories",
      "label_protein": "Protein",
      "label_carbs": "Carbs",
      "label_fat": "Fat",
      "btn_add": "Add to meal",
      "btn_rescan": "Scan again"
    },
    "add_meal": {
      "title": "Add to meal",
      "meal_type_label": "Meal type",
      "portion_label": "Portion",
      "btn_confirm": "Confirm — {meal}"
    }
  }
};
static const Map<String,dynamic> _es_ES = {
  "nav": {
    "home": "Inicio",
    "scanner": "Escáner",
    "history": "Historial",
    "profile": "Perfil"
  },
  "common": {
    "macro_protein_abbr": "P",
    "macro_carbs_abbr": "C",
    "macro_fat_abbr": "G"
  },
  "dashboard": {
    "header": {
      "greeting_morning": "Buenos días",
      "greeting_afternoon": "Buenas tardes",
      "greeting_evening": "Buenas noches",
      "date_format": "EEEE, d 'de' MMMM"
    },
    "ring": {
      "title": "Meta Diaria",
      "label_goal": "Meta",
      "label_exceeded": "Excedido",
      "label_remaining": "Quedan",
      "label_protein": "Proteína",
      "label_carb": "Carbohidrato",
      "label_fat": "Grasa"
    },
    "meals": {
      "title": "Comidas de Hoy"
    },
    "empty": {
      "title": "Sin comidas hoy",
      "subtitle": "Usa el escáner para identificar\ntus alimentos con IA.",
      "btn_scan": "Escanear alimento"
    }
  },
  "onboarding": {
    "splash": {
      "title": "NutriScan AI",
      "subtitle": "Nutrición inteligente con IA"
    },
    "page": {
      "error_goal": "Error al calcular la meta."
    },
    "common": {
      "btn_continue": "Continuar"
    },
    "welcome": {
      "title": "Bienvenido a\nNutriScan AI",
      "subtitle": "Escanea tus alimentos con IA y\nsigue tu nutrición de forma inteligente.",
      "chip_ai": "IA Avanzada",
      "chip_macros": "Macronutrientes",
      "chip_goal": "Meta personalizada",
      "btn_start": "Comenzar"
    },
    "sex": {
      "title": "¿Cuál es tu sexo?",
      "subtitle": "Usamos esta información para calcular tu tasa metabólica basal.",
      "male": "Masculino",
      "female": "Femenino"
    },
    "age": {
      "title": "¿Cuántos años tienes?",
      "subtitle": "La edad influye directamente en tu metabolismo.",
      "unit": "años"
    },
    "weight": {
      "title": "¿Cuál es tu peso?",
      "subtitle": "Tu peso actual en kilogramos."
    },
    "height": {
      "title": "¿Cuál es tu altura?",
      "subtitle": "Tu altura en centímetros."
    },
    "goal": {
      "title": "¿Cuál es tu objetivo?",
      "subtitle": "Personalizamos tu meta calórica en base a esto.",
      "lose_weight_desc": "Reducir grasa corporal",
      "maintain_desc": "Mantener el peso actual",
      "gain_muscle_desc": "Aumentar masa muscular"
    },
    "activity": {
      "title": "Nivel de actividad",
      "subtitle": "¿Cuántas veces por semana te ejercitas?",
      "btn_calculate": "Calcular mi meta",
      "sedentary_desc": "Trabajo de oficina, casi sin ejercicio",
      "light_desc": "Ejercicio leve 1–3x por semana",
      "moderate_desc": "Ejercicio moderado 3–5x por semana",
      "active_desc": "Ejercicio intenso 6–7x por semana",
      "very_active_desc": "Atleta o trabajo físico pesado"
    },
    "result": {
      "title": "¡Tu meta está lista!",
      "subtitle": "Según tu perfil, tu meta\ndiaria de calorías es:",
      "unit": "kcal / día",
      "btn_dashboard": "Ir al Dashboard"
    }
  },
  "history": {
    "page": {
      "title": "Historial",
      "filter_7days": "7 días",
      "filter_30days": "30 días",
      "filter_all": "Todo",
      "empty_title": "Sin registros encontrados",
      "empty_subtitle": "Empieza a registrar tus comidas\npara ver el historial aquí.",
      "btn_scan": "Escanear alimento",
      "error": "Error al cargar el historial.",
      "btn_retry": "Intentar de nuevo"
    },
    "card": {
      "today": "Hoy",
      "yesterday": "Ayer",
      "meal_count": {
        "one": "{} comida",
        "other": "{} comidas"
      },
      "date_format": "EEEE, d 'de' MMM",
      "of_goal": "de {goal} kcal"
    }
  },
  "profile": {
    "page": {
      "title": "Mi Perfil",
      "section_physical": "Datos Físicos",
      "label_weight": "Peso",
      "label_height": "Altura",
      "label_age": "Edad",
      "age_value": "{age} años",
      "section_goal": "Objetivo y Actividad",
      "label_activity": "Nivel de actividad",
      "label_goal": "Objetivo",
      "section_appearance": "Apariencia",
      "label_theme": "Tema",
      "section_account": "Cuenta",
      "btn_redo": "Rehacer cuestionario inicial",
      "dialog_title": "¿Rehacer cuestionario?",
      "dialog_content": "Tus datos de perfil se actualizarán con la nueva información.",
      "btn_cancel": "Cancelar",
      "btn_continue": "Continuar",
      "daily_goal_label": "Meta Calórica Diaria",
      "theme_light": "☀️ Claro",
      "theme_dark": "🌙 Oscuro",
      "theme_auto": "🔄 Auto",
      "not_found": "Perfil no encontrado.\nCompleta el cuestionario inicial.",
      "btn_onboarding": "Ir al Onboarding"
    }
  },
  "enums": {
    "sex": {
      "male": "Masculino",
      "female": "Femenino"
    },
    "activity": {
      "sedentary": "Sedentario",
      "light": "Ligeramente activo",
      "moderate": "Moderadamente activo",
      "active": "Activo",
      "very_active": "Muy activo"
    },
    "goal": {
      "lose_weight": "Perder peso",
      "maintain": "Mantener peso",
      "gain_muscle": "Ganar músculo"
    },
    "meal_type": {
      "breakfast": "Desayuno",
      "lunch": "Almuerzo",
      "dinner": "Cena",
      "snack": "Merienda"
    }
  },
  "scanner": {
    "page": {
      "title": "Escáner IA",
      "meal_added_success": "¡Comida añadida con éxito!",
      "error_analyzing": "Error al analizar la imagen."
    },
    "idle": {
      "title": "Escanear Alimento",
      "subtitle": "Toma una foto del alimento y nuestra IA\nidentificará los nutrientes automáticamente.",
      "btn_camera": "Usar cámara",
      "btn_gallery": "Elegir de galería"
    },
    "loading": {
      "title": "Analizando con IA...",
      "subtitle": "Identificando alimento y calculando\nlos valores nutricionales."
    },
    "result": {
      "badge_identified": "¡Alimento identificado!",
      "per_portion": "{grams}g por porción",
      "label_calories": "Calorías",
      "label_protein": "Proteína",
      "label_carbs": "Carbohidratos",
      "label_fat": "Grasa",
      "btn_add": "Añadir a la comida",
      "btn_rescan": "Escanear de nuevo"
    },
    "add_meal": {
      "title": "Añadir a la comida",
      "meal_type_label": "Tipo de comida",
      "portion_label": "Porción",
      "btn_confirm": "Confirmar — {meal}"
    }
  }
};
static const Map<String,dynamic> _pt_BR = {
  "nav": {
    "home": "Início",
    "scanner": "Scanner",
    "history": "Histórico",
    "profile": "Perfil"
  },
  "common": {
    "macro_protein_abbr": "P",
    "macro_carbs_abbr": "C",
    "macro_fat_abbr": "G"
  },
  "dashboard": {
    "header": {
      "greeting_morning": "Bom dia",
      "greeting_afternoon": "Boa tarde",
      "greeting_evening": "Boa noite",
      "date_format": "EEEE, d 'de' MMMM"
    },
    "ring": {
      "title": "Meta Diária",
      "label_goal": "Meta",
      "label_exceeded": "Excedido",
      "label_remaining": "Restam",
      "label_protein": "Proteína",
      "label_carb": "Carboidrato",
      "label_fat": "Gordura"
    },
    "meals": {
      "title": "Refeições de Hoje"
    },
    "empty": {
      "title": "Nenhuma refeição hoje",
      "subtitle": "Use o scanner para identificar\nseus alimentos com IA.",
      "btn_scan": "Escanear alimento"
    }
  },
  "onboarding": {
    "splash": {
      "title": "NutriScan AI",
      "subtitle": "Nutrição inteligente com IA"
    },
    "page": {
      "error_goal": "Erro ao calcular meta."
    },
    "common": {
      "btn_continue": "Continuar"
    },
    "welcome": {
      "title": "Bem-vindo ao\nNutriScan AI",
      "subtitle": "Escaneie seus alimentos com IA e\nacompanhe sua nutrição de forma inteligente.",
      "chip_ai": "IA Avançada",
      "chip_macros": "Macronutrientes",
      "chip_goal": "Meta personalizada",
      "btn_start": "Começar"
    },
    "sex": {
      "title": "Qual é o seu sexo?",
      "subtitle": "Usamos essa informação para calcular sua taxa metabólica basal.",
      "male": "Masculino",
      "female": "Feminino"
    },
    "age": {
      "title": "Quantos anos você tem?",
      "subtitle": "A idade influencia diretamente no seu metabolismo.",
      "unit": "anos"
    },
    "weight": {
      "title": "Qual é o seu peso?",
      "subtitle": "Seu peso atual em quilogramas."
    },
    "height": {
      "title": "Qual é a sua altura?",
      "subtitle": "Sua altura em centímetros."
    },
    "goal": {
      "title": "Qual é o seu objetivo?",
      "subtitle": "Personalizamos sua meta calórica com base nisso.",
      "lose_weight_desc": "Reduzir gordura corporal",
      "maintain_desc": "Manter o peso atual",
      "gain_muscle_desc": "Aumentar massa muscular"
    },
    "activity": {
      "title": "Nível de atividade",
      "subtitle": "Quantas vezes por semana você se exercita?",
      "btn_calculate": "Calcular minha meta",
      "sedentary_desc": "Trabalho de escritório, quase sem exercício",
      "light_desc": "Exercício leve 1–3x por semana",
      "moderate_desc": "Exercício moderado 3–5x por semana",
      "active_desc": "Exercício intenso 6–7x por semana",
      "very_active_desc": "Atleta ou trabalho físico pesado"
    },
    "result": {
      "title": "Sua meta está pronta!",
      "subtitle": "Com base no seu perfil, sua meta\ndiária de calorias é:",
      "unit": "kcal / dia",
      "btn_dashboard": "Ir para o Dashboard"
    }
  },
  "history": {
    "page": {
      "title": "Histórico",
      "filter_7days": "7 dias",
      "filter_30days": "30 dias",
      "filter_all": "Tudo",
      "empty_title": "Nenhum registro encontrado",
      "empty_subtitle": "Comece a registrar suas refeições\npara ver o histórico aqui.",
      "btn_scan": "Escanear alimento",
      "error": "Erro ao carregar histórico.",
      "btn_retry": "Tentar novamente"
    },
    "card": {
      "today": "Hoje",
      "yesterday": "Ontem",
      "meal_count": {
        "one": "{} refeição",
        "other": "{} refeições"
      },
      "date_format": "EEEE, d 'de' MMM",
      "of_goal": "de {goal} kcal"
    }
  },
  "profile": {
    "page": {
      "title": "Meu Perfil",
      "section_physical": "Dados Físicos",
      "label_weight": "Peso",
      "label_height": "Altura",
      "label_age": "Idade",
      "age_value": "{age} anos",
      "section_goal": "Objetivo & Atividade",
      "label_activity": "Nível de atividade",
      "label_goal": "Objetivo",
      "section_appearance": "Aparência",
      "label_theme": "Tema",
      "section_account": "Conta",
      "btn_redo": "Refazer questionário inicial",
      "dialog_title": "Refazer questionário?",
      "dialog_content": "Seus dados de perfil serão atualizados com as novas informações.",
      "btn_cancel": "Cancelar",
      "btn_continue": "Continuar",
      "daily_goal_label": "Meta Calórica Diária",
      "theme_light": "☀️ Claro",
      "theme_dark": "🌙 Escuro",
      "theme_auto": "🔄 Auto",
      "not_found": "Perfil não encontrado.\nComplete o questionário inicial.",
      "btn_onboarding": "Ir para o Onboarding"
    }
  },
  "enums": {
    "sex": {
      "male": "Masculino",
      "female": "Feminino"
    },
    "activity": {
      "sedentary": "Sedentário",
      "light": "Levemente ativo",
      "moderate": "Moderadamente ativo",
      "active": "Ativo",
      "very_active": "Muito ativo"
    },
    "goal": {
      "lose_weight": "Perder peso",
      "maintain": "Manter peso",
      "gain_muscle": "Ganhar massa"
    },
    "meal_type": {
      "breakfast": "Café da manhã",
      "lunch": "Almoço",
      "dinner": "Jantar",
      "snack": "Lanche"
    }
  },
  "scanner": {
    "page": {
      "title": "Scanner IA",
      "meal_added_success": "Refeição adicionada com sucesso!",
      "error_analyzing": "Erro ao analisar imagem."
    },
    "idle": {
      "title": "Escanear Alimento",
      "subtitle": "Tire uma foto do alimento e nossa IA\nidentificará os nutrientes automaticamente.",
      "btn_camera": "Usar câmera",
      "btn_gallery": "Escolher da galeria"
    },
    "loading": {
      "title": "Analisando com IA...",
      "subtitle": "Identificando alimento e calculando\nos valores nutricionais."
    },
    "result": {
      "badge_identified": "Alimento identificado!",
      "per_portion": "{grams}g por porção",
      "label_calories": "Calorias",
      "label_protein": "Proteína",
      "label_carbs": "Carbs",
      "label_fat": "Gordura",
      "btn_add": "Adicionar à refeição",
      "btn_rescan": "Escanear novamente"
    },
    "add_meal": {
      "title": "Adicionar à refeição",
      "meal_type_label": "Tipo de refeição",
      "portion_label": "Porção",
      "btn_confirm": "Confirmar — {meal}"
    }
  }
};
static const Map<String, Map<String,dynamic>> mapLocales = {"en_US": _en_US, "es_ES": _es_ES, "pt_BR": _pt_BR};
}
