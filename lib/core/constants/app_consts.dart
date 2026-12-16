abstract final class AppConsts {
  /// Key of the backend base URL in `.env` (the only configuration value read
  /// through `AppEnv`). Bundled assets are extractable, so `.env` must only
  /// hold non-secret configuration — real secrets never go there.
  static const String envBaseUrlKey = 'BASE_URL';

  /// Key of the Google Server Client ID in `.env`.
  static const String envGoogleServerClientIdKey = 'GOOGLE_SERVER_CLIENT_ID';

  /// Secure-storage keys for the auth tokens (A2: tokens live ONLY in secure
  /// storage — never in the cache, never in logs, never inside cached user
  /// data). Shared by `AuthInterceptor` (core/network), the auth feature and
  /// splash's startup check, so all three read/write the exact same keys.
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';

  /// Cache key for the cached user profile (non-token display data).
  static const String authUserCacheKey = 'auth_cached_user';

  /// Cache key for the work email of an account created but not yet approved.
  /// Read at startup so the router can resume the pending-approval flow.
  static const String pendingSignupEmailKey = 'pending_signup_email';

  /// Cache key for the flag indicating whether pending signup was via Google SSO.
  static const String pendingSignupGoogleKey = 'pending_signup_google';

  /// Minimum wait between manual approval checks on the pending screen.
  static const Duration pendingCheckCooldown = Duration(seconds: 30);

  /// How long the approved/rejected moment stays before the pending screen
  /// leaves for its next route.
  static const Duration pendingMomentHold = Duration(seconds: 2);

  /// Key for onboarding completion flag in shared preferences (cache).
  /// Read by splash on startup; written by onboarding on completion/skip.
  static const String onboardingSeenKey = 'onboarding_seen';

  /// Extra key used by TokenRefreshInterceptor to prevent infinite retry loop.
  static const String retryAttemptedExtraKey = 'retry_attempted';

  /// Opportunities page size sent as `page_size` (backend default page).
  static const int crmOpportunitiesPageSize = 10;

  /// Wait between CRM list keystrokes before a search request fires.
  static const Duration crmSearchDebounce = Duration(milliseconds: 300);

  /// First page number of every paginated list (the backend starts at 1).
  static const int firstPage = 1;

  /// Page size of a lookup that expects exactly one row (an item fetched
  /// through a filtered list endpoint).
  static const int singleItemPageSize = 1;

  /// HR list page size sent as `page_size` (backend default is 10, max 100).
  static const int hrListPageSize = 20;

  /// Wait between HR list keystrokes before a search request fires.
  static const Duration hrSearchDebounce = Duration(milliseconds: 300);

  /// Highest number of years of experience the employee skills counter can
  /// filter by.
  static const int hrMaxYearsExperience = 60;

  /// App-documents sub-folder that holds downloaded HR documents.
  static const String hrDocumentsDirectory = 'hr_documents';

  /// App-documents sub-folder that holds downloaded applicant CVs.
  static const String hrApplicantCvDirectory = 'hr_applicant_cvs';

  /// Name of a CV the server sent without one: the prefix plus applicant id.
  static const String hrApplicantCvFallbackPrefix = 'cv_';

  /// Employee-name lookups that may run at the same time.
  static const int hrNameLookupConcurrency = 4;

  /// File-name prefix used when neither the server nor the caller names a
  /// downloaded document (`document_<id>`).
  static const String downloadFallbackFileNamePrefix = 'document_';

  /// Progress is reported every this many bytes when the server sends no
  /// content length (percent steps are used otherwise).
  static const int downloadUnknownTotalStepBytes = 65536;

  /// A document whose expiry is this many days away or less is flagged as
  /// expiring soon.
  static const int hrDocumentExpirySoonDays = 30;

  /// Longest file name (characters) kept for a downloaded file.
  static const int downloadMaxFileNameLength = 120;
}
