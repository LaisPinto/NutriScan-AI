# NutriScan AI

Aplicativo Flutter de rastreamento nutricional inteligente. O usuário fotografa um prato e o app usa a API Gemini Vision para identificar todos os alimentos, somar os macronutrientes e registrar a refeição no diário diário. Um widget Android exibe o resumo calórico na tela inicial do dispositivo.

---

## Stack técnica

| Camada                | Tecnologia                                       |
|-----------------------|--------------------------------------------------|
| UI / Estado           | Flutter 3 + flutter_bloc (Cubit)                 |
| IA                    | Google Gemini 2.5 Flash (`google_generative_ai`) |
| Roteamento            | go_router (ShellRoute + BottomNav)               |
| DI                    | get_it + injectable                              |
| Persistência          | shared_preferences                               |
| Programação funcional | fpdart (`Either<Failure, T>`)                    |
| Localização           | easy_localization (pt-BR, en-US, es-ES)          |
| Home Widget           | home_widget (Android)                            |
| Testes                | flutter_test + mockito                           |

---

## Arquitetura

O projeto segue **Clean Architecture** em três camadas por feature:

```
lib/
├── core/
│   ├── error/          # Failures e Exceptions tipados
│   ├── router/         # GoRouter + nomes de rota
│   ├── services/       # HomeWidgetService, WidgetLaunchService
│   ├── theme/          # AppTheme claro/escuro + ThemeCubit
│   ├── usecases/       # Contratos UseCase e UseCaseNoParams
│   └── utils/          # Enums (Sex, ActivityLevel, Goal, MealType…)
│
└── features/
    ├── scanner/
    │   ├── data/       # GeminiVisionDatasourceImpl, FoodRepositoryImpl
    │   ├── domain/     # FoodEntity, IFoodRepository, ScanFoodUseCase
    │   └── presentation/ # ScannerCubit/State, ScannerPage, widgets
    │
    ├── dashboard/
    │   ├── data/       # MealLocalDatasourceImpl, MealRepositoryImpl
    │   ├── domain/     # MealEntryEntity, IMealRepository, 4 UseCases
    │   └── presentation/ # DashboardCubit/State, DashboardPage
    │
    ├── onboarding/
    │   ├── data/       # UserProfileLocalDatasourceImpl
    │   ├── domain/     # UserProfileEntity, 3 UseCases (calc, save, get)
    │   └── presentation/ # OnboardingPage, SplashPage
    │
    ├── history/        # Histórico de refeições por data
    └── profile/        # Visualização e edição do perfil do usuário
```

Todas as operações assíncronas retornam `Either<Failure, T>` via **fpdart** — nunca lançam exceções pela camada de apresentação.

---

## Fluxo principal

```
SplashPage
  ├── sem perfil → OnboardingPage → /dashboard
  └── com perfil → /dashboard
        │
        ├── Tab: Dashboard   (DashboardCubit)
        ├── Tab: Scanner     (ScannerCubit)  ← foco principal
        ├── Tab: History
        └── Tab: Profile
```

### Scanner (fluxo de análise)

1. Usuário abre câmera ou galeria via `ImagePicker` (qualidade 85%, max 1024 px).
2. `ScannerCubit` chama `ScanFoodUseCase → FoodRepositoryImpl → GeminiVisionDatasourceImpl`.
3. O datasource envia a imagem ao **Gemini 2.5 Flash** com um prompt em português e schema JSON estruturado.
4. O Gemini retorna nome do prato, calorias, proteína, carboidratos, gordura, grama da porção e descrição.
5. `ScannerCubit` emite `ScannerStatus.result`; usuário confirma o tipo de refeição e a porção.
6. `AddMealUseCase` persiste a entrada; `HomeWidgetService.updateWidgets()` atualiza o widget Android.

### Gemini — schema de resposta

O modelo é configurado com `responseMimeType: 'application/json'` e um `responseSchema` obrigatório:

```json
{
  "name": "string",
  "calories": "number",
  "protein": "number",
  "carbs": "number",
  "fat": "number",
  "portion_grams": "number",
  "portion_description": "string"
}
```

A chave da API é injetada em tempo de build via `--dart-define`:

```bash
flutter run --dart-define=GEMINI_API_KEY=<sua_chave>
```

---

## Entidades do domínio

### `FoodEntity`
| Campo              | Tipo   | Descrição                          |
|--------------------|--------|------------------------------------|
| id                 | String | Timestamp em ms                    |
| name               | String | Nome do prato (gerado pelo Gemini) |
| calories           | double | kcal totais                        |
| protein            | double | g de proteína                      |
| carbs              | double | g de carboidratos                  |
| fat                | double | g de gordura                       |
| portionGrams       | double | Peso da porção em gramas           |
| portionDescription | String | Descrição textual da porção        |

### `MealEntryEntity`
Agrega `FoodEntity` com metadados de registro. Computed getters (`totalCalories`, `totalProtein`, `totalCarbs`, `totalFat`, `totalGrams`) multiplicam os valores pelo `portionMultiplier`.

### `UserProfileEntity`
Armazena sexo, idade, peso, altura, nível de atividade e objetivo. O `CalculateDailyGoalUseCase` aplica a fórmula de **Mifflin-St Jeor** + fator TDEE + ajuste de objetivo (−500 / 0 / +300 kcal) com clamp entre 1 200 e 4 000 kcal.

---

## Home Widget Android

Widget único `DashboardMediumWidget` (4×2 células) registrado no `AndroidManifest.xml`. Lê dados do `HomeWidgetPreferences` (SharedPreferences nativo) e exibe kcal consumidas, meta calórica e barras de progresso de proteína, carboidratos e gordura.

A sincronização acontece em dois momentos:
- `DashboardCubit._syncWidgets()` — após cada carregamento do dashboard.
- `ScannerCubit.confirmMeal()` — imediatamente após confirmar uma refeição escaneada.

O split de metas de macros usado pelo `HomeWidgetService.fromDashboard`:

| Macro       | Fórmula               |
|-------------|-----------------------|
| Proteína    | `kcalGoal × 0,30 ÷ 4` |
| Carboidrato | `kcalGoal × 0,45 ÷ 4` |
| Gordura     | `kcalGoal × 0,25 ÷ 9` |

---

## Dependency Injection

`injectable` gera `injection.config.dart` automaticamente. Após adicionar ou remover uma anotação, execute:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Singletons manuais (não gerenciados pelo gerador) são registrados em `injection.dart`:

```
getIt.registerLazySingleton(() => HomeWidgetService());
getIt.registerLazySingleton(() => ThemeCubit());
getIt.registerLazySingleton(() => DashboardCubit(...));
```

---

## Localização

Arquivos de tradução em `assets/translations/` (formato JSON, chaves geradas em `locale_keys.g.dart`). Locales suportados: **pt-BR** (padrão), **en-US**, **es-ES**.

Para regenerar as chaves após editar os JSONs:

```bash
flutter pub run easy_localization:generate -S assets/translations -O lib/core/localization
```

---

## Testes

```
test/
├── widget_test.dart                          # placeholder
├── core/
│   └── home_widget_service_test.dart         # HomeWidgetService.fromDashboard (6)
└── features/
    ├── dashboard/
    │   ├── entities/
    │   │   └── meal_entry_entity_test.dart   # computed getters + copyWith (9)
    │   └── usecases/
    │       └── dashboard_usecases_test.dart  # Add/Get/Remove/GetDays (10)
    ├── onboarding/
    │   ├── calculate_daily_goal_usecase_test.dart  # TMB + clamp (5)
    │   └── save_get_user_profile_usecase_test.dart # Save/Get + falhas (8)
    └── scanner/
        └── scan_food_usecase_test.dart       # ScanFoodUseCase (6)
```

**Total: 44 testes unitários.**

Para rodar toda a suite:

```bash
flutter test
```

---

## Como executar

```bash
# Instalar dependências
flutter pub get

# Gerar código (DI + mocks)
flutter pub run build_runner build --delete-conflicting-outputs

# Rodar no dispositivo/emulador com a chave Gemini
flutter run --dart-define=GEMINI_API_KEY=<sua_chave>

# Build de release Android
flutter build apk --dart-define=GEMINI_API_KEY=<sua_chave>
```

> A chave da API Gemini é **obrigatória** para o scanner funcionar. Sem ela, o datasource lança `ServerException` e o app exibe erro ao tentar escanear.