import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:veru/src/common_widgets/pending_section.dart';
import 'package:veru/src/common_widgets/primary_button.dart';
import 'package:veru/src/common_widgets/screen_scaffold.dart';
import 'package:veru/src/constants/app_sizes.dart';
import 'package:veru/src/features/onboarding/application/onboarding_service.dart';
import 'package:veru/src/routing/app_router.dart';

/// Screen 2 — Agregar cuenta.
class AddAccountScreen extends ConsumerStatefulWidget {
  const AddAccountScreen({super.key});

  @override
  ConsumerState<AddAccountScreen> createState() => _AddAccountScreenState();
}

class _AddAccountScreenState extends ConsumerState<AddAccountScreen> {
  final _accountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _accountController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _accountController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final onboardingService = ref.read(onboardingServiceProvider);
    // Where to go afterwards depends on how this screen was reached: during
    // onboarding it is the last step before Inicio, later it is pushed from
    // Mis cuentas and should just pop back to it.
    final wasOnboarding = !onboardingService.isReady;

    // TODO(build-order step 3): validate the CLABE check digit, detect the bank
    // from the first 3 digits and store the account in flutter_secure_storage
    // before marking onboarding complete.
    await onboardingService.markAccountSaved();

    if (!mounted) return;
    // Always a location, never a pop: saving the first account fires the
    // onboarding stream, and that rebuilds the stack from the current URL.
    context.goNamed(
      wasOnboarding ? AppRoute.home.name : AppRoute.accounts.name,
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final canSave = _accountController.text.trim().isNotEmpty;

    return ScreenScaffold(
      scrollable: true,
      bottom: PrimaryButton(
        text: 'Guardar cuenta',
        onPressed: canSave ? _save : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Donde recibes tus pagos?', style: text.headlineMedium),
          gapH24,
          TextField(
            controller: _accountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'CLABE, tarjeta o celular',
              hintText: '18 digitos',
            ),
          ),
          gapH24,
          const PendingSection(
            note: 'Validacion en vivo del digito verificador, deteccion de '
                'banco por los primeros 3 digitos, apodo opcional y nota de '
                'privacidad (docs/design/source/AddAccount.dc.html).',
          ),
        ],
      ),
    );
  }
}
