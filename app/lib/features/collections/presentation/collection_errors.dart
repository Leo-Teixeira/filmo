import '../../../core/network/api_failure.dart';

String joinErrorMessage(Object error) => switch (error) {
  ApiNotFound() || ApiInvalidRequest() => 'Code d\'invitation invalide.',
  ApiConflict() => 'Tu es déjà membre de cette collection.',
  _ => userMessage(error),
};

String addItemErrorMessage(Object error) => switch (error) {
  ApiConflict() => 'Ce titre est déjà dans cette collection.',
  _ => userMessage(error),
};
