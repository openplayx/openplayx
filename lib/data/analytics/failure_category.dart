/// Converts internal error codes into a bounded analytics value. Messages and
/// provider-supplied codes never leave the call site.
String analyticsFailureCategory(String? code) => switch (code) {
  'configurationRequired' ||
  'missingKey' ||
  'token_missing' ||
  'invalid_url' ||
  'https_required' ||
  'incompatible' ||
  'remoteUnavailable' => 'configuration',
  'authRequired' ||
  'authenticationFailed' ||
  'unauthorized' ||
  'external_http_403' ||
  'external_unauthorized' => 'authentication',
  'timeout' ||
  'requestTimeout' ||
  'turnTimeout' ||
  'upstream_timeout' ||
  'external_http_504' ||
  'external_timeout' => 'timeout',
  'networkUnavailable' ||
  'network_unavailable' ||
  'unreachable' ||
  'tls_failed' ||
  'external_unreachable' ||
  'external_tls_failed' => 'network',
  'cellularDenied' ||
  'networkPolicyUnavailable' ||
  'permissionDenied' => 'policy',
  'protocolMismatch' ||
  'incompleteResponse' ||
  'emptyResponse' ||
  'incompleteToolCall' ||
  'invalidCallIds' ||
  'textToolCall' ||
  'invalidArtwork' ||
  'invalidMetadata' ||
  'lengthMismatch' ||
  'external_invalid_response' => 'protocol',
  'requestBudget' ||
  'outputLimit' ||
  'tokenBudget' ||
  'toolBudget' ||
  'contextBudget' ||
  'quotaExceeded' => 'budget',
  'providerRequestFailed' ||
  'providerUnavailable' ||
  'providerBusy' ||
  'requestRateLimited' ||
  'dailyQuotaExceeded' ||
  'rateLimited' ||
  'external_http_429' ||
  'external_http_500' ||
  'external_http_502' ||
  'external_http_503' ||
  'external_tool_error' => 'provider',
  'notFound' => 'not_found',
  'unsupported' => 'unsupported',
  'invalidInput' => 'invalid_input',
  'cancelled' => 'cancelled',
  'conflict' ||
  'resumeConflict' ||
  'writeFailed' ||
  'historySaveFailed' => 'storage',
  _ => 'unknown',
};
