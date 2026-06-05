//TC 6 – Proyecto final – Desarrollo de app_Implementación
//Molar Molar Juliana Kali - 23328061310032
//Sánchez Azua Miguel Angel - 23328061310042
//6°A Programación T.M.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Vinculamos las partes que guardan los datos para que no se borren al moverse de pantalla
import 'package:musicboxd/providers/auth_provider.dart'; // Controla el inicio de sesión
import 'package:musicboxd/providers/favorites_provider.dart'; // Guarda las canciones favoritas
import 'package:musicboxd/providers/review_provider.dart'; // Guarda las reseñas
import 'package:musicboxd/providers/theme_provider.dart'; // Controla el color de la app 
import 'package:musicboxd/providers/cajitas_provider.dart'; // Controla tus secciones llamadas "cajitas"

import 'package:musicboxd/services/storage_service.dart'; // La memoria que recuerda si ya habías entrado antes.
import 'package:musicboxd/theme/app_theme.dart';       // Los colores oficiales de la app (como el morado).
import 'package:musicboxd/screens/splash/splash_screen.dart'; // La pantalla de bienvenida que sale al cargar.

/// El punto de inicio donde arranca el programa
void main() {
  runApp(const MyApp());
}

// Estructura principal de MeloBoxd.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Guarda la respuesta: ¿El usuario ya estaba conectado? 
  bool? isLoggedIn;

  @override
  void initState() {
    super.initState();
    checkLogin(); // Al abrir la app, lo primero que hace es revisar si ya estabas conectado
  }

  /// Función que busca en la memoria del celular si dejaste la sesión abierta
  Future<void> checkLogin() async {
    final status = await StorageService.getLoginStatus(); // Pregunta a la memoria del teléfono
    
    if (!mounted) return; // Si cerraste la app a mitad de camino, se detiene para evitar errores

    setState(() {
      isLoggedIn = status; // Guarda el resultado para saber qué pantalla mostrar
    });
  }

  @override
  Widget build(BuildContext context) {
    // Pantalla temporal
    if (isLoggedIn == null) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const Scaffold(
          body: Center(
            child: CircularProgressIndicator(
              color: AppTheme.primaryPurple,
            ),
          ),
        ),
      );
    }

    // Si ya estamos conetados
    // Carga todas las secciones (favoritos, reseñas, cajitas) para que estén listas al usarlas
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ReviewProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CajitasProvider()), 
      ],
      child: MaterialApp( 
        debugShowCheckedModeBanner: false,
        title: 'MeloBoxd',
        theme: AppTheme.darkTheme, // Le pone el diseño oscuro a toda la app
        home: const SplashScreen(), // Te manda a la pantalla de bienvenida
      ),
    );
  }
}