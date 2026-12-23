import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/auth_bloc.dart';
import 'data/auth_repository.dart';
import 'domain/auth_user.dart';

class WalletApp extends StatelessWidget {
  const WalletApp({
    super.key,
    required this.repository,
  });

  final AuthRepository repository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<AuthRepository>.value(
      value: repository,
      child: BlocProvider<AuthBloc>(
        create: (_) => AuthBloc(repository)..add(const AuthStarted()),
        child: MaterialApp(
          title: 'Wallet UNSAAC',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xff7b2638),
            ),
            useMaterial3: true,
          ),
          home: const AuthGate(),
        ),
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthAuthenticated) {
          return WalletHome(user: state.user);
        }

        if (state is AuthInitial || state is AuthLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return const LoginPage();
      },
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final password = TextEditingController();

  bool registering = false;
  String? error;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void submit() {
    setState(() {
      error = null;
    });

    if (!email.text.trim().contains('@')) {
      setState(() {
        error = 'Ingresa un correo válido.';
      });
      return;
    }

    if (password.text.length < 6) {
      setState(() {
        error = 'La contraseña debe tener al menos 6 caracteres.';
      });
      return;
    }

    final bloc = context.read<AuthBloc>();

    if (registering) {
      bloc.add(
        AuthRegisterRequested(
          email.text.trim(),
          password.text,
        ),
      );
    } else {
      bloc.add(
        AuthLoginRequested(
          email.text.trim(),
          password.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 420,
            ),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(26),
                child: BlocListener<AuthBloc, AuthState>(
                  listener: (context, state) {
                    if (state is AuthUnauthenticated && state.message != null) {
                      setState(() {
                        error = state.message;
                      });
                    }
                  },
                  child: BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) {
                      final busy = state is AuthLoading;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Icon(
                            Icons.account_balance_wallet,
                            color: Color(0xff7b2638),
                            size: 58,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Wallet UNSAAC',
                            style: Theme.of(context).textTheme.headlineMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            registering ? 'Crear cuenta' : 'Iniciar sesión',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          TextField(
                            controller: email,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              labelText: 'Correo electrónico',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.email),
                            ),
                          ),
                          const SizedBox(height: 14),
                          TextField(
                            controller: password,
                            obscureText: true,
                            decoration: const InputDecoration(
                              labelText: 'Contraseña (mínimo 6 caracteres)',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.lock),
                            ),
                          ),
                          if (error != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Text(
                                error!,
                                style: const TextStyle(
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          const SizedBox(height: 20),
                          FilledButton(
                            onPressed: busy ? null : submit,
                            child: busy
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(
                                    registering ? 'Registrarme' : 'Ingresar',
                                  ),
                          ),
                          TextButton(
                            onPressed: busy
                                ? null
                                : () {
                                    setState(() {
                                      registering = !registering;
                                      error = null;
                                    });
                                  },
                            child: Text(
                              registering
                                  ? 'Ya tengo cuenta · Iniciar sesión'
                                  : 'Crear una cuenta nueva',
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class WalletHome extends StatelessWidget {
  const WalletHome({
    super.key,
    required this.user,
  });

  final AuthUser user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wallet UNSAAC'),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthBloc>().add(
                    const AuthLogoutRequested(),
                  );
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.verified_user,
                color: Colors.green,
                size: 64,
              ),
              const SizedBox(height: 16),
              Text(
                '¡Sesión iniciada!',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(user.label),
              const SizedBox(height: 20),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(22),
                  child: Column(
                    children: [
                      Icon(
                        Icons.account_balance_wallet,
                        size: 42,
                        color: Color(0xff7b2638),
                      ),
                      Text('Billetera de demostración'),
                      Text('Autenticación y sesión con BLoC'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
