import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_mvp/main.dart';

void main() {

  testWidgets('La app carga correctamente', (WidgetTester tester) async {

    // Construir la aplicación
    await tester.pumpWidget(App());

    // Verificar que el título aparece
    expect(find.text('Primeros Auxilios'), findsOneWidget);

  });

}