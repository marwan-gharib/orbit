///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$app$en app = Translations$app$en._(_root);
	late final Translations$home$en home = Translations$home$en._(_root);
	late final Translations$errors$en errors = Translations$errors$en._(_root);
	late final Translations$validators$en validators = Translations$validators$en._(_root);
	late final Translations$splash$en splash = Translations$splash$en._(_root);
	late final Translations$onboarding$en onboarding = Translations$onboarding$en._(_root);
	late final Translations$auth$en auth = Translations$auth$en._(_root);
	late final Translations$crm$en crm = Translations$crm$en._(_root);
	late final Translations$hr$en hr = Translations$hr$en._(_root);
}

// Path: app
class Translations$app$en {
	Translations$app$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Orbit'
	String get title => 'Orbit';

	late final Translations$app$homePlaceholder$en homePlaceholder = Translations$app$homePlaceholder$en._(_root);
	late final Translations$app$a11y$en a11y = Translations$app$a11y$en._(_root);
}

// Path: home
class Translations$home$en {
	Translations$home$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get title => 'Home';
}

// Path: errors
class Translations$errors$en {
	Translations$errors$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You're offline. Check your internet connection and try again.'
	String get offline => 'You\'re offline. Check your internet connection and try again.';

	/// en: 'We couldn't reach the server. Please try again in a moment.'
	String get unreachable => 'We couldn\'t reach the server. Please try again in a moment.';

	/// en: 'The server is taking too long to respond. Please try again.'
	String get timeout => 'The server is taking too long to respond. Please try again.';

	/// en: 'We couldn't make a secure connection. Check your network and your device's date and time, then try again.'
	String get certificate => 'We couldn\'t make a secure connection. Check your network and your device\'s date and time, then try again.';

	/// en: 'The request was cancelled.'
	String get cancelled => 'The request was cancelled.';

	/// en: 'We couldn't verify your identity. Please sign in again.'
	String get unauthorized => 'We couldn\'t verify your identity. Please sign in again.';

	/// en: 'Your session has expired. Please sign in again.'
	String get sessionExpired => 'Your session has expired. Please sign in again.';

	/// en: 'Your email or password is incorrect. Please check them and try again.'
	String get invalidCredentials => 'Your email or password is incorrect. Please check them and try again.';

	/// en: 'You don't have permission to do this.'
	String get forbidden => 'You don\'t have permission to do this.';

	/// en: 'We couldn't find what you were looking for.'
	String get notFound => 'We couldn\'t find what you were looking for.';

	/// en: 'This is no longer available.'
	String get gone => 'This is no longer available.';

	/// en: 'Please check the highlighted fields and try again.'
	String get validation => 'Please check the highlighted fields and try again.';

	/// en: 'Too many attempts. Please wait a moment and try again.'
	String get rateLimit => 'Too many attempts. Please wait a moment and try again.';

	/// en: 'Too many attempts. Please try again in {wait}.'
	String rateLimitWait({required Object wait}) => 'Too many attempts. Please try again in ${wait}.';

	/// en: '(one) {1 second} (other) {{n} seconds}'
	String waitSeconds({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 second',
		other: '${n} seconds',
	);

	/// en: '(one) {1 minute} (other) {{n} minutes}'
	String waitMinutes({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 minute',
		other: '${n} minutes',
	);

	/// en: 'We couldn't complete your request. Please try again.'
	String get request => 'We couldn\'t complete your request. Please try again.';

	/// en: 'We couldn't process your request. Please check your input and try again.'
	String get request400 => 'We couldn\'t process your request. Please check your input and try again.';

	/// en: 'This action isn't supported right now. Please update the app or contact support.'
	String get request405 => 'This action isn\'t supported right now. Please update the app or contact support.';

	/// en: 'This conflicts with existing data. Refresh and try again.'
	String get request409 => 'This conflicts with existing data. Refresh and try again.';

	/// en: 'The file or data you're sending is too large.'
	String get request413 => 'The file or data you\'re sending is too large.';

	/// en: 'This item is locked right now. Please try again later.'
	String get request423 => 'This item is locked right now. Please try again later.';

	/// en: 'This content isn't available in your region.'
	String get request451 => 'This content isn\'t available in your region.';

	/// en: 'Something went wrong on our side. Please try again later.'
	String get server => 'Something went wrong on our side. Please try again later.';

	/// en: 'Our servers are having trouble responding. Please try again shortly.'
	String get server502 => 'Our servers are having trouble responding. Please try again shortly.';

	/// en: 'The service is temporarily unavailable. Please try again soon.'
	String get server503 => 'The service is temporarily unavailable. Please try again soon.';

	/// en: 'The service is temporarily unavailable. Please try again in {wait}.'
	String server503Wait({required Object wait}) => 'The service is temporarily unavailable. Please try again in ${wait}.';

	/// en: 'We received unexpected data from the server. Please try again.'
	String get parsing => 'We received unexpected data from the server. Please try again.';

	/// en: 'We couldn't read the saved data on your device.'
	String get cache => 'We couldn\'t read the saved data on your device.';

	/// en: 'We couldn't access secure data on your device. Please sign in again.'
	String get storage => 'We couldn\'t access secure data on your device. Please sign in again.';

	/// en: 'Something unexpected happened. Please try again.'
	String get unknown => 'Something unexpected happened. Please try again.';
}

// Path: validators
class Translations$validators$en {
	Translations$validators$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'This field is required.'
	String get required => 'This field is required.';

	/// en: 'Enter a valid email address.'
	String get email => 'Enter a valid email address.';

	/// en: 'Password must be at least 8 characters.'
	String get passwordLength => 'Password must be at least 8 characters.';

	/// en: 'Password must contain an uppercase letter.'
	String get passwordUppercase => 'Password must contain an uppercase letter.';

	/// en: 'Password must contain a lowercase letter.'
	String get passwordLowercase => 'Password must contain a lowercase letter.';

	/// en: 'Password must contain a digit.'
	String get passwordDigit => 'Password must contain a digit.';

	/// en: 'Password must contain a special character.'
	String get passwordSpecial => 'Password must contain a special character.';

	/// en: 'Passwords do not match.'
	String get passwordMismatch => 'Passwords do not match.';

	/// en: 'Use letters only. Spaces, numbers, and symbols aren't allowed.'
	String get name => 'Use letters only. Spaces, numbers, and symbols aren\'t allowed.';

	/// en: 'Enter a valid phone number.'
	String get phone => 'Enter a valid phone number.';

	/// en: 'Enter numbers only.'
	String get numeric => 'Enter numbers only.';
}

// Path: splash
class Translations$splash$en {
	Translations$splash$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Every project. Every team. One orbit.'
	String get tagline => 'Every project. Every team. One orbit.';

	List<String> get taglineWords => [
		'Every',
		'project.',
		'Every',
		'team.',
		'One',
		'orbit.',
	];
	late final Translations$splash$modules$en modules = Translations$splash$modules$en._(_root);

	/// en: 'Orbit startup screen. Five modules orbit the logo and converge into one unified system. Every project. Every team. One orbit.'
	String get accessibilityLabel => 'Orbit startup screen. Five modules orbit the logo and converge into one unified system. Every project. Every team. One orbit.';
}

// Path: onboarding
class Translations$onboarding$en {
	Translations$onboarding$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Get started'
	String get getStarted => 'Get started';

	late final Translations$onboarding$illustration$en illustration = Translations$onboarding$illustration$en._(_root);
	late final Translations$onboarding$slide1$en slide1 = Translations$onboarding$slide1$en._(_root);
	late final Translations$onboarding$slide2$en slide2 = Translations$onboarding$slide2$en._(_root);
	late final Translations$onboarding$slide3$en slide3 = Translations$onboarding$slide3$en._(_root);
	late final Translations$onboarding$slide4$en slide4 = Translations$onboarding$slide4$en._(_root);
	late final Translations$onboarding$a11y$en a11y = Translations$onboarding$a11y$en._(_root);
}

// Path: auth
class Translations$auth$en {
	Translations$auth$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$auth$login$en login = Translations$auth$login$en._(_root);
	late final Translations$auth$signup$en signup = Translations$auth$signup$en._(_root);
	late final Translations$auth$pending$en pending = Translations$auth$pending$en._(_root);
}

// Path: crm
class Translations$crm$en {
	Translations$crm$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'CRM'
	String get title => 'CRM';

	late final Translations$crm$tabs$en tabs = Translations$crm$tabs$en._(_root);
	late final Translations$crm$dashboard$en dashboard = Translations$crm$dashboard$en._(_root);
	late final Translations$crm$editor$en editor = Translations$crm$editor$en._(_root);
	late final Translations$crm$common$en common = Translations$crm$common$en._(_root);
	late final Translations$crm$crmOpportunities$en crmOpportunities = Translations$crm$crmOpportunities$en._(_root);
	late final Translations$crm$crmInteractions$en crmInteractions = Translations$crm$crmInteractions$en._(_root);
	late final Translations$crm$crmNotes$en crmNotes = Translations$crm$crmNotes$en._(_root);
}

// Path: hr
class Translations$hr$en {
	Translations$hr$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'HR'
	String get title => 'HR';

	late final Translations$hr$common$en common = Translations$hr$common$en._(_root);
	late final Translations$hr$hub$en hub = Translations$hr$hub$en._(_root);
	late final Translations$hr$employees$en employees = Translations$hr$employees$en._(_root);
	late final Translations$hr$skillCategories$en skillCategories = Translations$hr$skillCategories$en._(_root);
	late final Translations$hr$skills$en skills = Translations$hr$skills$en._(_root);
	late final Translations$hr$attendance$en attendance = Translations$hr$attendance$en._(_root);
	late final Translations$hr$employeeSkills$en employeeSkills = Translations$hr$employeeSkills$en._(_root);
	late final Translations$hr$contracts$en contracts = Translations$hr$contracts$en._(_root);
	late final Translations$hr$documents$en documents = Translations$hr$documents$en._(_root);
	late final Translations$hr$history$en history = Translations$hr$history$en._(_root);
	late final Translations$hr$shell$en shell = Translations$hr$shell$en._(_root);
	late final Translations$hr$dashboard$en dashboard = Translations$hr$dashboard$en._(_root);
	late final Translations$hr$workSchedules$en workSchedules = Translations$hr$workSchedules$en._(_root);
	late final Translations$hr$publicHolidays$en publicHolidays = Translations$hr$publicHolidays$en._(_root);
	late final Translations$hr$departments$en departments = Translations$hr$departments$en._(_root);
	late final Translations$hr$jobPositions$en jobPositions = Translations$hr$jobPositions$en._(_root);
	late final Translations$hr$recruitmentJobs$en recruitmentJobs = Translations$hr$recruitmentJobs$en._(_root);
	late final Translations$hr$applicants$en applicants = Translations$hr$applicants$en._(_root);
	late final Translations$hr$appraisals$en appraisals = Translations$hr$appraisals$en._(_root);
	late final Translations$hr$payrolls$en payrolls = Translations$hr$payrolls$en._(_root);
	late final Translations$hr$leave$en leave = Translations$hr$leave$en._(_root);
}

// Path: app.homePlaceholder
class Translations$app$homePlaceholder$en {
	Translations$app$homePlaceholder$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home (Placeholder)'
	String get title => 'Home (Placeholder)';

	/// en: 'Home screen not yet implemented'
	String get body => 'Home screen not yet implemented';
}

// Path: app.a11y
class Translations$app$a11y$en {
	Translations$app$a11y$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Show password'
	String get showPassword => 'Show password';

	/// en: 'Hide password'
	String get hidePassword => 'Hide password';
}

// Path: splash.modules
class Translations$splash$modules$en {
	Translations$splash$modules$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Projects'
	String get projects => 'Projects';

	/// en: 'People'
	String get people => 'People';

	/// en: 'Finance'
	String get finance => 'Finance';

	/// en: 'Clients'
	String get clients => 'Clients';

	/// en: 'Insights'
	String get insights => 'Insights';
}

// Path: onboarding.illustration
class Translations$onboarding$illustration$en {
	Translations$onboarding$illustration$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'EGP {amount}'
	String profitNumber({required Object amount}) => 'EGP ${amount}';
}

// Path: onboarding.slide1
class Translations$onboarding$slide1$en {
	Translations$onboarding$slide1$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Every project, always in view'
	String get headline => 'Every project, always in view';

	/// en: 'Track tasks, timelines, and budgets in real time, and catch delays before they grow.'
	String get body => 'Track tasks, timelines, and budgets in real time, and catch delays before they grow.';
}

// Path: onboarding.slide2
class Translations$onboarding$slide2$en {
	Translations$onboarding$slide2$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your team, right in your pocket'
	String get headline => 'Your team, right in your pocket';

	/// en: 'Check in, request leave, and approve requests from anywhere, in seconds.'
	String get body => 'Check in, request leave, and approve requests from anywhere, in seconds.';
}

// Path: onboarding.slide3
class Translations$onboarding$slide3$en {
	Translations$onboarding$slide3$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'From closed deal to real profit'
	String get headline => 'From closed deal to real profit';

	/// en: 'Won deals become projects automatically, and costs follow the hours your team logs.'
	String get body => 'Won deals become projects automatically, and costs follow the hours your team logs.';
}

// Path: onboarding.slide4
class Translations$onboarding$slide4$en {
	Translations$onboarding$slide4$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Decisions backed by live data'
	String get headline => 'Decisions backed by live data';

	/// en: 'Dashboards and early-warning alerts keep you one step ahead of project risk.'
	String get body => 'Dashboards and early-warning alerts keep you one step ahead of project risk.';
}

// Path: onboarding.a11y
class Translations$onboarding$a11y$en {
	Translations$onboarding$a11y$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Skip onboarding'
	String get skipButton => 'Skip onboarding';

	/// en: 'Go to next page'
	String get nextButton => 'Go to next page';

	/// en: 'Go to previous page'
	String get backButton => 'Go to previous page';

	/// en: 'Complete onboarding and continue to login'
	String get getStartedButton => 'Complete onboarding and continue to login';

	/// en: 'Page {current} of {total}'
	String pageIndicator({required Object current, required Object total}) => 'Page ${current} of ${total}';
}

// Path: auth.login
class Translations$auth$login$en {
	Translations$auth$login$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome back'
	String get title => 'Welcome back';

	/// en: 'Sign in to pick up where your team left off.'
	String get subtitle => 'Sign in to pick up where your team left off.';

	/// en: 'Work email'
	String get emailLabel => 'Work email';

	/// en: 'you@company.com'
	String get emailHint => 'you@company.com';

	/// en: 'Password'
	String get passwordLabel => 'Password';

	/// en: 'Sign in'
	String get submit => 'Sign in';

	/// en: 'New to Orbit?'
	String get noAccount => 'New to Orbit?';

	/// en: 'Create an account'
	String get createAccount => 'Create an account';

	/// en: 'Couldn't sign you in'
	String get errorTitle => 'Couldn\'t sign you in';

	/// en: 'or'
	String get orDivider => 'or';

	/// en: 'Continue with Google'
	String get googleSignIn => 'Continue with Google';

	/// en: 'Signing in…'
	String get googleSignInLoading => 'Signing in…';

	/// en: 'Couldn't sign you in with Google'
	String get googleSignInError => 'Couldn\'t sign you in with Google';

	late final Translations$auth$login$a11y$en a11y = Translations$auth$login$a11y$en._(_root);
}

// Path: auth.signup
class Translations$auth$signup$en {
	Translations$auth$signup$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Create your account'
	String get title => 'Create your account';

	/// en: 'Tell us who you are. Your team will take it from there.'
	String get subtitle => 'Tell us who you are. Your team will take it from there.';

	/// en: 'First name'
	String get firstNameLabel => 'First name';

	/// en: 'Last name'
	String get lastNameLabel => 'Last name';

	/// en: 'Work email'
	String get workEmailLabel => 'Work email';

	/// en: 'you@company.com'
	String get workEmailHint => 'you@company.com';

	/// en: 'Password'
	String get passwordLabel => 'Password';

	/// en: 'Confirm password'
	String get confirmPasswordLabel => 'Confirm password';

	/// en: 'Create account'
	String get submit => 'Create account';

	/// en: 'Already have an account?'
	String get haveAccount => 'Already have an account?';

	/// en: 'Sign in'
	String get signIn => 'Sign in';

	/// en: 'Couldn't create your account'
	String get errorTitle => 'Couldn\'t create your account';

	/// en: 'Your password needs'
	String get checklistTitle => 'Your password needs';

	/// en: 'Password strength'
	String get strengthLabel => 'Password strength';

	late final Translations$auth$signup$requirements$en requirements = Translations$auth$signup$requirements$en._(_root);
	late final Translations$auth$signup$strength$en strength = Translations$auth$signup$strength$en._(_root);
	late final Translations$auth$signup$a11y$en a11y = Translations$auth$signup$a11y$en._(_root);
}

// Path: auth.pending
class Translations$auth$pending$en {
	Translations$auth$pending$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Your account is on its way'
	String get title => 'Your account is on its way';

	/// en: 'An admin needs to approve your request before you can sign in.'
	String get subtitle => 'An admin needs to approve your request before you can sign in.';

	/// en: 'Work email'
	String get emailLabel => 'Work email';

	/// en: 'Registered with Google'
	String get registeredWithGoogle => 'Registered with Google';

	/// en: 'Approval status'
	String get statusLabel => 'Approval status';

	late final Translations$auth$pending$statuses$en statuses = Translations$auth$pending$statuses$en._(_root);

	/// en: 'Last checked: never'
	String get lastCheckedNever => 'Last checked: never';

	/// en: 'Last checked: {time}'
	String lastCheckedAt({required Object time}) => 'Last checked: ${time}';

	/// en: 'Check status'
	String get checkStatus => 'Check status';

	/// en: 'You can check again in a moment.'
	String get cooldown => 'You can check again in a moment.';

	/// en: 'No change yet. Your request is still under review.'
	String get unchanged => 'No change yet. Your request is still under review.';

	/// en: 'Couldn't check your status'
	String get errorTitle => 'Couldn\'t check your status';

	/// en: 'Hi, {name}'
	String greeting({required Object name}) => 'Hi, ${name}';

	late final Translations$auth$pending$stepper$en stepper = Translations$auth$pending$stepper$en._(_root);
	late final Translations$auth$pending$moments$en moments = Translations$auth$pending$moments$en._(_root);
	late final Translations$auth$pending$a11y$en a11y = Translations$auth$pending$a11y$en._(_root);
}

// Path: crm.tabs
class Translations$crm$tabs$en {
	Translations$crm$tabs$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Dashboard'
	String get dashboard => 'Dashboard';

	/// en: 'Opportunities'
	String get opportunities => 'Opportunities';

	/// en: 'Interactions'
	String get interactions => 'Interactions';
}

// Path: crm.dashboard
class Translations$crm$dashboard$en {
	Translations$crm$dashboard$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sales dashboard'
	String get title => 'Sales dashboard';

	/// en: 'Live overview of your pipeline'
	String get subtitle => 'Live overview of your pipeline';

	late final Translations$crm$dashboard$hero$en hero = Translations$crm$dashboard$hero$en._(_root);
	late final Translations$crm$dashboard$kpi$en kpi = Translations$crm$dashboard$kpi$en._(_root);
	late final Translations$crm$dashboard$winRatio$en winRatio = Translations$crm$dashboard$winRatio$en._(_root);
	late final Translations$crm$dashboard$pipeline$en pipeline = Translations$crm$dashboard$pipeline$en._(_root);
	late final Translations$crm$dashboard$closings$en closings = Translations$crm$dashboard$closings$en._(_root);
	late final Translations$crm$dashboard$team$en team = Translations$crm$dashboard$team$en._(_root);
	late final Translations$crm$dashboard$empty$en empty = Translations$crm$dashboard$empty$en._(_root);
}

// Path: crm.editor
class Translations$crm$editor$en {
	Translations$crm$editor$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Log interaction'
	String get titleAdd => 'Log interaction';

	/// en: 'Edit interaction'
	String get titleEdit => 'Edit interaction';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Subject'
	String get subject => 'Subject';

	/// en: 'Description'
	String get description => 'Description';

	/// en: 'Date'
	String get date => 'Date';

	/// en: 'Contact (optional)'
	String get contactOptional => 'Contact (optional)';

	/// en: 'None'
	String get contactNone => 'None';

	/// en: 'Call'
	String get typeCall => 'Call';

	/// en: 'Email'
	String get typeEmail => 'Email';

	/// en: 'Meeting'
	String get typeMeeting => 'Meeting';

	/// en: 'Save'
	String get submit => 'Save';

	/// en: 'Subject is required'
	String get subjectRequired => 'Subject is required';

	/// en: 'Date is required'
	String get dateRequired => 'Date is required';

	/// en: 'Discard changes?'
	String get discardTitle => 'Discard changes?';

	/// en: 'You have unsaved changes. Discard them?'
	String get discardBody => 'You have unsaved changes. Discard them?';
}

// Path: crm.common
class Translations$crm$common$en {
	Translations$crm$common$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Loading…'
	String get loading => 'Loading…';

	/// en: 'Clear filters'
	String get clearFilters => 'Clear filters';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';

	/// en: 'End of list'
	String get endOfList => 'End of list';

	/// en: 'Refresh failed — previous data kept'
	String get refreshFailedNotice => 'Refresh failed — previous data kept';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';

	/// en: 'Call'
	String get call => 'Call';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'More actions'
	String get moreActions => 'More actions';

	/// en: 'Couldn't launch {app}. Try again later.'
	String launchFailed({required Object app}) => 'Couldn\'t launch ${app}. Try again later.';

	/// en: '{n} active filters'
	String activeFilters({required Object n}) => '${n} active filters';

	/// en: 'Updated'
	String get updated => 'Updated';

	/// en: 'Saved'
	String get saved => 'Saved';

	/// en: 'Deleted'
	String get deleted => 'Deleted';

	/// en: 'Invalid opportunity ID'
	String get invalidId => 'Invalid opportunity ID';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Not found'
	String get notFound => 'Not found';

	late final Translations$crm$common$a11y$en a11y = Translations$crm$common$a11y$en._(_root);
}

// Path: crm.crmOpportunities
class Translations$crm$crmOpportunities$en {
	Translations$crm$crmOpportunities$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search opportunities by title'
	String get searchHint => 'Search opportunities by title';

	/// en: 'Filter by stage'
	String get filterTitle => 'Filter by stage';

	late final Translations$crm$crmOpportunities$status$en status = Translations$crm$crmOpportunities$status$en._(_root);
	late final Translations$crm$crmOpportunities$stage$en stage = Translations$crm$crmOpportunities$stage$en._(_root);
	late final Translations$crm$crmOpportunities$card$en card = Translations$crm$crmOpportunities$card$en._(_root);

	/// en: 'No opportunities'
	String get listEmpty => 'No opportunities';

	/// en: 'No opportunities match your filters'
	String get listNoResults => 'No opportunities match your filters';

	/// en: '1 opportunity'
	String get listOpportunityCountOne => '1 opportunity';

	/// en: '{n} opportunities'
	String listOpportunityCountOther({required Object n}) => '${n} opportunities';

	/// en: 'Loading opportunities.'
	String get loadingOpportunities => 'Loading opportunities.';

	/// en: 'Loading opportunity.'
	String get loadingOpportunityDetail => 'Loading opportunity.';

	late final Translations$crm$crmOpportunities$detail$en detail = Translations$crm$crmOpportunities$detail$en._(_root);
}

// Path: crm.crmInteractions
class Translations$crm$crmInteractions$en {
	Translations$crm$crmInteractions$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search interactions by subject or description'
	String get searchHint => 'Search interactions by subject or description';

	late final Translations$crm$crmInteractions$type$en type = Translations$crm$crmInteractions$type$en._(_root);
	late final Translations$crm$crmInteractions$item$en item = Translations$crm$crmInteractions$item$en._(_root);

	/// en: 'No interactions'
	String get feedEmpty => 'No interactions';

	/// en: 'Interactions you add will appear here.'
	String get feedEmptyMessage => 'Interactions you add will appear here.';

	/// en: 'No interactions match your filters'
	String get feedNoResults => 'No interactions match your filters';

	/// en: 'Loading interactions…'
	String get loading => 'Loading interactions…';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'No interactions logged'
	String get interactionsEmpty => 'No interactions logged';

	late final Translations$crm$crmInteractions$deleteConfirm$en deleteConfirm = Translations$crm$crmInteractions$deleteConfirm$en._(_root);
}

// Path: crm.crmNotes
class Translations$crm$crmNotes$en {
	Translations$crm$crmNotes$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Notes'
	String get threadTitle => 'Notes';

	/// en: '1 note'
	String get countOne => '1 note';

	/// en: '{n} notes'
	String countOther({required Object n}) => '${n} notes';

	/// en: 'Loading notes…'
	String get loading => 'Loading notes…';

	/// en: 'Notes you add for this customer will appear here.'
	String get emptyMessage => 'Notes you add for this customer will appear here.';

	/// en: 'Note'
	String get composerLabel => 'Note';

	/// en: 'Add a note…'
	String get composerHint => 'Add a note…';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Send note'
	String get sendA11y => 'Send note';

	/// en: 'Sending note'
	String get sending => 'Sending note';

	/// en: 'Note sent'
	String get sent => 'Note sent';

	/// en: 'Couldn't send the note. Try again.'
	String get sendFailed => 'Couldn\'t send the note. Try again.';

	/// en: 'Show more'
	String get showMore => 'Show more';

	/// en: 'Show less'
	String get showLess => 'Show less';

	/// en: 'Discard'
	String get discard => 'Discard';

	/// en: 'Note actions'
	String get moreActions => 'Note actions';

	/// en: '{relative}, {date}'
	String timestampA11y({required Object relative, required Object date}) => '${relative}, ${date}';

	/// en: 'Couldn't refresh notes. Showing the last loaded notes.'
	String get refreshFailed => 'Couldn\'t refresh notes. Showing the last loaded notes.';

	/// en: 'No notes yet'
	String get empty => 'No notes yet';

	/// en: 'Edit note'
	String get edit => 'Edit note';

	/// en: 'Delete note'
	String get delete => 'Delete note';

	late final Translations$crm$crmNotes$deleteConfirm$en deleteConfirm = Translations$crm$crmNotes$deleteConfirm$en._(_root);
	late final Translations$crm$crmNotes$relative$en relative = Translations$crm$crmNotes$relative$en._(_root);
}

// Path: hr.common
class Translations$hr$common$en {
	Translations$hr$common$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Clear search'
	String get searchClear => 'Clear search';

	/// en: 'Filters'
	String get filtersButton => 'Filters';

	/// en: 'Filters, {count} active'
	String filtersActive({required Object count}) => 'Filters, ${count} active';

	/// en: 'All'
	String get all => 'All';

	/// en: 'Clear all'
	String get clearAll => 'Clear all';

	/// en: 'Remove filter'
	String get removeFilter => 'Remove filter';

	/// en: 'Show results'
	String get applyFilters => 'Show results';

	/// en: 'Reset'
	String get resetFilters => 'Reset';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Loading'
	String get loading => 'Loading';

	/// en: 'Clear filters'
	String get clearFilters => 'Clear filters';

	/// en: 'No matches'
	String get filteredEmptyTitle => 'No matches';

	/// en: 'Nothing fits your search or filters. Try removing one of them.'
	String get filteredEmptyMessage => 'Nothing fits your search or filters. Try removing one of them.';

	/// en: 'Clear date'
	String get clearDate => 'Clear date';

	/// en: 'Copied to clipboard'
	String get copied => 'Copied to clipboard';

	/// en: 'Show'
	String get show => 'Show';

	/// en: 'Hide'
	String get hide => 'Hide';

	/// en: 'Not provided'
	String get notProvided => 'Not provided';

	/// en: 'Unknown'
	String get unknown => 'Unknown';

	/// en: 'Not found'
	String get notFound => 'Not found';

	/// en: 'This link isn't valid.'
	String get invalidId => 'This link isn\'t valid.';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Employee: {name}'
	String employeeChip({required Object name}) => 'Employee: ${name}';

	/// en: 'Employee #{id}'
	String employeeFallback({required Object id}) => 'Employee #${id}';

	/// en: '—'
	String get dash => '—';

	/// en: 'View employee'
	String get viewEmployee => 'View employee';
}

// Path: hr.hub
class Translations$hr$hub$en {
	Translations$hr$hub$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Human resources'
	String get title => 'Human resources';

	late final Translations$hr$hub$employees$en employees = Translations$hr$hub$employees$en._(_root);
	late final Translations$hr$hub$skillCategories$en skillCategories = Translations$hr$hub$skillCategories$en._(_root);
	late final Translations$hr$hub$skills$en skills = Translations$hr$hub$skills$en._(_root);
	late final Translations$hr$hub$attendance$en attendance = Translations$hr$hub$attendance$en._(_root);
	late final Translations$hr$hub$employeeSkills$en employeeSkills = Translations$hr$hub$employeeSkills$en._(_root);
	late final Translations$hr$hub$contracts$en contracts = Translations$hr$hub$contracts$en._(_root);
	late final Translations$hr$hub$documents$en documents = Translations$hr$hub$documents$en._(_root);
	late final Translations$hr$hub$history$en history = Translations$hr$hub$history$en._(_root);
	late final Translations$hr$hub$workSchedules$en workSchedules = Translations$hr$hub$workSchedules$en._(_root);
	late final Translations$hr$hub$publicHolidays$en publicHolidays = Translations$hr$hub$publicHolidays$en._(_root);
	late final Translations$hr$hub$departments$en departments = Translations$hr$hub$departments$en._(_root);
	late final Translations$hr$hub$jobPositions$en jobPositions = Translations$hr$hub$jobPositions$en._(_root);
	late final Translations$hr$hub$recruitmentJobs$en recruitmentJobs = Translations$hr$hub$recruitmentJobs$en._(_root);
	late final Translations$hr$hub$applicants$en applicants = Translations$hr$hub$applicants$en._(_root);
	late final Translations$hr$hub$appraisals$en appraisals = Translations$hr$hub$appraisals$en._(_root);
	late final Translations$hr$hub$payrolls$en payrolls = Translations$hr$hub$payrolls$en._(_root);
	late final Translations$hr$hub$leave$en leave = Translations$hr$hub$leave$en._(_root);
}

// Path: hr.employees
class Translations$hr$employees$en {
	Translations$hr$employees$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Employees'
	String get title => 'Employees';

	/// en: 'Search by {field}'
	String searchLabel({required Object field}) => 'Search by ${field}';

	/// en: 'Search by'
	String get searchBy => 'Search by';

	late final Translations$hr$employees$searchFields$en searchFields = Translations$hr$employees$searchFields$en._(_root);

	/// en: '(one) {1 employee} (other) {{n} employees}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 employee',
		other: '${n} employees',
	);

	/// en: 'No employees yet'
	String get emptyTitle => 'No employees yet';

	/// en: 'Employees you add will show up here.'
	String get emptyMessage => 'Employees you add will show up here.';

	late final Translations$hr$employees$filter$en filter = Translations$hr$employees$filter$en._(_root);
	late final Translations$hr$employees$gender$en gender = Translations$hr$employees$gender$en._(_root);
	late final Translations$hr$employees$status$en status = Translations$hr$employees$status$en._(_root);
	late final Translations$hr$employees$type$en type = Translations$hr$employees$type$en._(_root);
	late final Translations$hr$employees$chips$en chips = Translations$hr$employees$chips$en._(_root);
	late final Translations$hr$employees$details$en details = Translations$hr$employees$details$en._(_root);
}

// Path: hr.skillCategories
class Translations$hr$skillCategories$en {
	Translations$hr$skillCategories$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Skill categories'
	String get title => 'Skill categories';

	/// en: 'Search by name'
	String get searchLabel => 'Search by name';

	/// en: '(one) {1 category} (other) {{n} categories}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 category',
		other: '${n} categories',
	);

	/// en: 'No skill categories'
	String get emptyTitle => 'No skill categories';

	/// en: 'Categories you add will show up here.'
	String get emptyMessage => 'Categories you add will show up here.';

	/// en: 'No description'
	String get noDescription => 'No description';

	late final Translations$hr$skillCategories$chips$en chips = Translations$hr$skillCategories$chips$en._(_root);

	/// en: 'View skills in {name}'
	String viewSkills({required Object name}) => 'View skills in ${name}';
}

// Path: hr.skills
class Translations$hr$skills$en {
	Translations$hr$skills$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Skills'
	String get title => 'Skills';

	/// en: 'Search by name'
	String get searchLabel => 'Search by name';

	/// en: '(one) {1 skill} (other) {{n} skills}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 skill',
		other: '${n} skills',
	);

	/// en: 'No skills yet'
	String get emptyTitle => 'No skills yet';

	/// en: 'Skills you add will show up here.'
	String get emptyMessage => 'Skills you add will show up here.';

	late final Translations$hr$skills$chips$en chips = Translations$hr$skills$chips$en._(_root);

	/// en: 'See who has {name}'
	String viewPeople({required Object name}) => 'See who has ${name}';
}

// Path: hr.attendance
class Translations$hr$attendance$en {
	Translations$hr$attendance$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Attendance'
	String get title => 'Attendance';

	/// en: '(one) {1 record} (other) {{n} records}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 record',
		other: '${n} records',
	);

	/// en: 'No attendance records'
	String get emptyTitle => 'No attendance records';

	/// en: 'Records for the selected day will show up here.'
	String get emptyMessage => 'Records for the selected day will show up here.';

	/// en: 'Attendance records will show up here.'
	String get emptyAllMessage => 'Attendance records will show up here.';

	/// en: '—'
	String get noTime => '—';

	/// en: '{hours}h {minutes}m'
	String duration({required Object hours, required Object minutes}) => '${hours}h ${minutes}m';

	late final Translations$hr$attendance$day$en day = Translations$hr$attendance$day$en._(_root);
	late final Translations$hr$attendance$card$en card = Translations$hr$attendance$card$en._(_root);
	late final Translations$hr$attendance$filter$en filter = Translations$hr$attendance$filter$en._(_root);
	late final Translations$hr$attendance$status$en status = Translations$hr$attendance$status$en._(_root);
	late final Translations$hr$attendance$chips$en chips = Translations$hr$attendance$chips$en._(_root);
}

// Path: hr.employeeSkills
class Translations$hr$employeeSkills$en {
	Translations$hr$employeeSkills$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Employee skills'
	String get title => 'Employee skills';

	/// en: '(one) {1 skill record} (other) {{n} skill records}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 skill record',
		other: '${n} skill records',
	);

	/// en: 'No employee skills yet'
	String get emptyTitle => 'No employee skills yet';

	/// en: 'Skills assigned to employees will show up here.'
	String get emptyMessage => 'Skills assigned to employees will show up here.';

	/// en: '(one) {1 year} (other) {{n} years}'
	String years({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 year',
		other: '${n} years',
	);

	late final Translations$hr$employeeSkills$filter$en filter = Translations$hr$employeeSkills$filter$en._(_root);
	late final Translations$hr$employeeSkills$level$en level = Translations$hr$employeeSkills$level$en._(_root);
	late final Translations$hr$employeeSkills$chips$en chips = Translations$hr$employeeSkills$chips$en._(_root);
}

// Path: hr.contracts
class Translations$hr$contracts$en {
	Translations$hr$contracts$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Contracts'
	String get title => 'Contracts';

	/// en: 'Search contracts'
	String get searchLabel => 'Search contracts';

	/// en: '(one) {1 contract} (other) {{n} contracts}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 contract',
		other: '${n} contracts',
	);

	/// en: 'No contracts yet'
	String get emptyTitle => 'No contracts yet';

	/// en: 'Employment contracts will show up here.'
	String get emptyMessage => 'Employment contracts will show up here.';

	/// en: 'Open-ended'
	String get openEnded => 'Open-ended';

	/// en: '{start} – {end}'
	String period({required Object start, required Object end}) => '${start} – ${end}';

	late final Translations$hr$contracts$filter$en filter = Translations$hr$contracts$filter$en._(_root);
	late final Translations$hr$contracts$type$en type = Translations$hr$contracts$type$en._(_root);
	late final Translations$hr$contracts$status$en status = Translations$hr$contracts$status$en._(_root);
	late final Translations$hr$contracts$currency$en currency = Translations$hr$contracts$currency$en._(_root);
	late final Translations$hr$contracts$chips$en chips = Translations$hr$contracts$chips$en._(_root);
	late final Translations$hr$contracts$details$en details = Translations$hr$contracts$details$en._(_root);
}

// Path: hr.documents
class Translations$hr$documents$en {
	Translations$hr$documents$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Documents'
	String get title => 'Documents';

	/// en: 'Search documents'
	String get searchLabel => 'Search documents';

	/// en: '(one) {1 document} (other) {{n} documents}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 document',
		other: '${n} documents',
	);

	/// en: 'No documents yet'
	String get emptyTitle => 'No documents yet';

	/// en: 'Employee documents will show up here.'
	String get emptyMessage => 'Employee documents will show up here.';

	/// en: 'Uploaded by {name}'
	String uploadedBy({required Object name}) => 'Uploaded by ${name}';

	/// en: 'Uploaded {date}'
	String uploadedOn({required Object date}) => 'Uploaded ${date}';

	/// en: 'Download'
	String get download => 'Download';

	/// en: 'Cancel download'
	String get cancelDownload => 'Cancel download';

	/// en: 'Downloading'
	String get downloading => 'Downloading';

	late final Translations$hr$documents$expiry$en expiry = Translations$hr$documents$expiry$en._(_root);
	late final Translations$hr$documents$filter$en filter = Translations$hr$documents$filter$en._(_root);
	late final Translations$hr$documents$type$en type = Translations$hr$documents$type$en._(_root);
	late final Translations$hr$documents$chips$en chips = Translations$hr$documents$chips$en._(_root);
	late final Translations$hr$documents$saved$en saved = Translations$hr$documents$saved$en._(_root);
	late final Translations$hr$documents$fileProblem$en fileProblem = Translations$hr$documents$fileProblem$en._(_root);
	late final Translations$hr$documents$details$en details = Translations$hr$documents$details$en._(_root);
}

// Path: hr.history
class Translations$hr$history$en {
	Translations$hr$history$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Career history'
	String get title => 'Career history';

	/// en: 'Search history'
	String get searchLabel => 'Search history';

	/// en: '(one) {1 change} (other) {{n} changes}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 change',
		other: '${n} changes',
	);

	/// en: 'No history yet'
	String get emptyTitle => 'No history yet';

	/// en: 'Promotions, transfers and other changes will show up here.'
	String get emptyMessage => 'Promotions, transfers and other changes will show up here.';

	/// en: '{previous} → {next}'
	String change({required Object previous, required Object next}) => '${previous} → ${next}';

	/// en: 'Recorded by {name}'
	String recordedBy({required Object name}) => 'Recorded by ${name}';

	late final Translations$hr$history$filter$en filter = Translations$hr$history$filter$en._(_root);
	late final Translations$hr$history$type$en type = Translations$hr$history$type$en._(_root);
	late final Translations$hr$history$chips$en chips = Translations$hr$history$chips$en._(_root);
	late final Translations$hr$history$details$en details = Translations$hr$history$details$en._(_root);
}

// Path: hr.shell
class Translations$hr$shell$en {
	Translations$hr$shell$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$hr$shell$tabs$en tabs = Translations$hr$shell$tabs$en._(_root);
	late final Translations$hr$shell$people$en people = Translations$hr$shell$people$en._(_root);
	late final Translations$hr$shell$time$en time = Translations$hr$shell$time$en._(_root);
	late final Translations$hr$shell$talent$en talent = Translations$hr$shell$talent$en._(_root);
}

// Path: hr.dashboard
class Translations$hr$dashboard$en {
	Translations$hr$dashboard$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'HR overview'
	String get title => 'HR overview';

	/// en: 'Headcount, attendance, payroll and hiring at a glance'
	String get subtitle => 'Headcount, attendance, payroll and hiring at a glance';

	/// en: 'Try again'
	String get retry => 'Try again';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';

	/// en: 'Couldn't refresh the dashboard. Showing the last figures.'
	String get refreshFailedNotice => 'Couldn\'t refresh the dashboard. Showing the last figures.';

	late final Translations$hr$dashboard$empty$en empty = Translations$hr$dashboard$empty$en._(_root);
	late final Translations$hr$dashboard$filters$en filters = Translations$hr$dashboard$filters$en._(_root);
	late final Translations$hr$dashboard$common$en common = Translations$hr$dashboard$common$en._(_root);
	late final Translations$hr$dashboard$hero$en hero = Translations$hr$dashboard$hero$en._(_root);
	late final Translations$hr$dashboard$kpi$en kpi = Translations$hr$dashboard$kpi$en._(_root);
	late final Translations$hr$dashboard$trends$en trends = Translations$hr$dashboard$trends$en._(_root);
	late final Translations$hr$dashboard$attendance$en attendance = Translations$hr$dashboard$attendance$en._(_root);
	late final Translations$hr$dashboard$attention$en attention = Translations$hr$dashboard$attention$en._(_root);
	late final Translations$hr$dashboard$hiresExits$en hiresExits = Translations$hr$dashboard$hiresExits$en._(_root);
	late final Translations$hr$dashboard$workforce$en workforce = Translations$hr$dashboard$workforce$en._(_root);
	late final Translations$hr$dashboard$departments$en departments = Translations$hr$dashboard$departments$en._(_root);
	late final Translations$hr$dashboard$payroll$en payroll = Translations$hr$dashboard$payroll$en._(_root);
	late final Translations$hr$dashboard$pipeline$en pipeline = Translations$hr$dashboard$pipeline$en._(_root);
}

// Path: hr.workSchedules
class Translations$hr$workSchedules$en {
	Translations$hr$workSchedules$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{value} h / week'
	String hoursPerWeek({required Object value}) => '${value} h / week';

	/// en: '(one) {1 employee} (other) {{n} employees}'
	String employeesCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 employee',
		other: '${n} employees',
	);

	/// en: '(one) {1 contract} (other) {{n} contracts}'
	String contractsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 contract',
		other: '${n} contracts',
	);

	/// en: 'No break'
	String get noBreak => 'No break';

	/// en: '{n} min break'
	String breakMinutes({required Object n}) => '${n} min break';

	/// en: '{start} – {end}'
	String timeRange({required Object start, required Object end}) => '${start} – ${end}';

	late final Translations$hr$workSchedules$details$en details = Translations$hr$workSchedules$details$en._(_root);
	late final Translations$hr$workSchedules$days$en days = Translations$hr$workSchedules$days$en._(_root);
	late final Translations$hr$workSchedules$status$en status = Translations$hr$workSchedules$status$en._(_root);

	/// en: 'Active'
	String get quickActive => 'Active';

	/// en: 'Inactive'
	String get quickInactive => 'Inactive';

	/// en: 'Work schedules'
	String get title => 'Work schedules';

	/// en: '(one) {1 work schedule} (other) {{n} work schedules}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 work schedule',
		other: '${n} work schedules',
	);

	/// en: 'No work schedules yet'
	String get emptyTitle => 'No work schedules yet';

	/// en: 'Working schedules will show up here.'
	String get emptyMessage => 'Working schedules will show up here.';

	/// en: 'Search work schedules'
	String get searchLabel => 'Search work schedules';
}

// Path: hr.publicHolidays
class Translations$hr$publicHolidays$en {
	Translations$hr$publicHolidays$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$hr$publicHolidays$type$en type = Translations$hr$publicHolidays$type$en._(_root);

	/// en: 'Same date'
	String get sameDate => 'Same date';

	late final Translations$hr$publicHolidays$yearView$en yearView = Translations$hr$publicHolidays$yearView$en._(_root);
	late final Translations$hr$publicHolidays$chips$en chips = Translations$hr$publicHolidays$chips$en._(_root);
	late final Translations$hr$publicHolidays$filter$en filter = Translations$hr$publicHolidays$filter$en._(_root);
	late final Translations$hr$publicHolidays$details$en details = Translations$hr$publicHolidays$details$en._(_root);

	/// en: 'Public holidays'
	String get title => 'Public holidays';

	/// en: '(one) {1 public holiday} (other) {{n} public holidays}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 public holiday',
		other: '${n} public holidays',
	);

	/// en: 'No public holidays yet'
	String get emptyTitle => 'No public holidays yet';

	/// en: 'Public holidays will show up here.'
	String get emptyMessage => 'Public holidays will show up here.';

	/// en: 'Search public holidays'
	String get searchLabel => 'Search public holidays';
}

// Path: hr.departments
class Translations$hr$departments$en {
	Translations$hr$departments$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$hr$departments$status$en status = Translations$hr$departments$status$en._(_root);
	late final Translations$hr$departments$details$en details = Translations$hr$departments$details$en._(_root);

	/// en: 'Active'
	String get quickActive => 'Active';

	/// en: 'Inactive'
	String get quickInactive => 'Inactive';

	/// en: 'Departments'
	String get title => 'Departments';

	/// en: '(one) {1 department} (other) {{n} departments}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 department',
		other: '${n} departments',
	);

	/// en: 'No departments yet'
	String get emptyTitle => 'No departments yet';

	/// en: 'Departments will show up here.'
	String get emptyMessage => 'Departments will show up here.';
}

// Path: hr.jobPositions
class Translations$hr$jobPositions$en {
	Translations$hr$jobPositions$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {1 expected} (other) {{n} expected}'
	String expectedCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 expected',
		other: '${n} expected',
	);

	late final Translations$hr$jobPositions$status$en status = Translations$hr$jobPositions$status$en._(_root);
	late final Translations$hr$jobPositions$details$en details = Translations$hr$jobPositions$details$en._(_root);

	/// en: 'Active'
	String get quickActive => 'Active';

	/// en: 'Inactive'
	String get quickInactive => 'Inactive';

	/// en: 'Job positions'
	String get title => 'Job positions';

	/// en: '(one) {1 job position} (other) {{n} job positions}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 job position',
		other: '${n} job positions',
	);

	/// en: 'No job positions yet'
	String get emptyTitle => 'No job positions yet';

	/// en: 'Job positions will show up here.'
	String get emptyMessage => 'Job positions will show up here.';
}

// Path: hr.recruitmentJobs
class Translations$hr$recruitmentJobs$en {
	Translations$hr$recruitmentJobs$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '(one) {1 opening} (other) {{n} openings}'
	String openingsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 opening',
		other: '${n} openings',
	);

	/// en: '(one) {1 applicant} (other) {{n} applicants}'
	String applicantsCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 applicant',
		other: '${n} applicants',
	);

	/// en: 'View applicants'
	String get viewApplicants => 'View applicants';

	late final Translations$hr$recruitmentJobs$status$en status = Translations$hr$recruitmentJobs$status$en._(_root);
	late final Translations$hr$recruitmentJobs$details$en details = Translations$hr$recruitmentJobs$details$en._(_root);

	/// en: 'Recruitment jobs'
	String get title => 'Recruitment jobs';

	/// en: '(one) {1 recruitment job} (other) {{n} recruitment jobs}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 recruitment job',
		other: '${n} recruitment jobs',
	);

	/// en: 'No job openings yet'
	String get emptyTitle => 'No job openings yet';

	/// en: 'Job openings will show up here.'
	String get emptyMessage => 'Job openings will show up here.';

	/// en: 'Search recruitment jobs'
	String get searchLabel => 'Search recruitment jobs';
}

// Path: hr.applicants
class Translations$hr$applicants$en {
	Translations$hr$applicants$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No interview yet'
	String get noInterview => 'No interview yet';

	/// en: 'Interview on {date}'
	String interviewOn({required Object date}) => 'Interview on ${date}';

	late final Translations$hr$applicants$chips$en chips = Translations$hr$applicants$chips$en._(_root);
	late final Translations$hr$applicants$cv$en cv = Translations$hr$applicants$cv$en._(_root);
	late final Translations$hr$applicants$stage$en stage = Translations$hr$applicants$stage$en._(_root);
	late final Translations$hr$applicants$filter$en filter = Translations$hr$applicants$filter$en._(_root);
	late final Translations$hr$applicants$details$en details = Translations$hr$applicants$details$en._(_root);

	/// en: 'Applicants'
	String get title => 'Applicants';

	/// en: '(one) {1 applicant} (other) {{n} applicants}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 applicant',
		other: '${n} applicants',
	);

	/// en: 'No applicants yet'
	String get emptyTitle => 'No applicants yet';

	/// en: 'Applicants will show up here.'
	String get emptyMessage => 'Applicants will show up here.';

	/// en: 'Search applicants'
	String get searchLabel => 'Search applicants';
}

// Path: hr.appraisals
class Translations$hr$appraisals$en {
	Translations$hr$appraisals$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Not rated'
	String get notRated => 'Not rated';

	/// en: '(one) {{n} star} (other) {{n} stars}'
	String ratingValue({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} star',
		other: '${n} stars',
	);

	/// en: '{start} – {end}'
	String period({required Object start, required Object end}) => '${start} – ${end}';

	late final Translations$hr$appraisals$status$en status = Translations$hr$appraisals$status$en._(_root);
	late final Translations$hr$appraisals$chips$en chips = Translations$hr$appraisals$chips$en._(_root);
	late final Translations$hr$appraisals$filter$en filter = Translations$hr$appraisals$filter$en._(_root);
	late final Translations$hr$appraisals$details$en details = Translations$hr$appraisals$details$en._(_root);

	/// en: 'Appraisals'
	String get title => 'Appraisals';

	/// en: '(one) {1 appraisal} (other) {{n} appraisals}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 appraisal',
		other: '${n} appraisals',
	);

	/// en: 'No appraisals yet'
	String get emptyTitle => 'No appraisals yet';

	/// en: 'Performance appraisals will show up here.'
	String get emptyMessage => 'Performance appraisals will show up here.';
}

// Path: hr.payrolls
class Translations$hr$payrolls$en {
	Translations$hr$payrolls$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{start} – {end}'
	String period({required Object start, required Object end}) => '${start} – ${end}';

	/// en: 'Not paid yet'
	String get notPaidYet => 'Not paid yet';

	/// en: 'Paid on {date}'
	String paidOn({required Object date}) => 'Paid on ${date}';

	late final Translations$hr$payrolls$status$en status = Translations$hr$payrolls$status$en._(_root);
	late final Translations$hr$payrolls$details$en details = Translations$hr$payrolls$details$en._(_root);

	/// en: 'Payrolls'
	String get title => 'Payrolls';

	/// en: '(one) {1 payroll} (other) {{n} payrolls}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 payroll',
		other: '${n} payrolls',
	);

	/// en: 'No payrolls yet'
	String get emptyTitle => 'No payrolls yet';

	/// en: 'Payroll records will show up here.'
	String get emptyMessage => 'Payroll records will show up here.';
}

// Path: hr.leave
class Translations$hr$leave$en {
	Translations$hr$leave$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{start} – {end}'
	String period({required Object start, required Object end}) => '${start} – ${end}';

	/// en: '(one) {1 day} (other) {{n} days}'
	String daysCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 day',
		other: '${n} days',
	);

	/// en: '(one) {1 hour} (other) {{n} hours}'
	String hoursCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 hour',
		other: '${n} hours',
	);

	late final Translations$hr$leave$scope$en scope = Translations$hr$leave$scope$en._(_root);
	late final Translations$hr$leave$balances$en balances = Translations$hr$leave$balances$en._(_root);
	late final Translations$hr$leave$form$en form = Translations$hr$leave$form$en._(_root);
	late final Translations$hr$leave$preview$en preview = Translations$hr$leave$preview$en._(_root);
	late final Translations$hr$leave$actions$en actions = Translations$hr$leave$actions$en._(_root);
	late final Translations$hr$leave$status$en status = Translations$hr$leave$status$en._(_root);
	late final Translations$hr$leave$chips$en chips = Translations$hr$leave$chips$en._(_root);
	late final Translations$hr$leave$filter$en filter = Translations$hr$leave$filter$en._(_root);
	late final Translations$hr$leave$details$en details = Translations$hr$leave$details$en._(_root);

	/// en: 'Leave requests'
	String get title => 'Leave requests';

	/// en: '(one) {1 leave request} (other) {{n} leave requests}'
	String summary({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '1 leave request',
		other: '${n} leave requests',
	);

	/// en: 'No leave requests yet'
	String get emptyTitle => 'No leave requests yet';

	/// en: 'Leave requests will show up here.'
	String get emptyMessage => 'Leave requests will show up here.';

	/// en: 'Search leave requests'
	String get searchLabel => 'Search leave requests';
}

// Path: auth.login.a11y
class Translations$auth$login$a11y$en {
	Translations$auth$login$a11y$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sign in to your account'
	String get submit => 'Sign in to your account';

	/// en: 'Sign in with your Google account'
	String get googleSignIn => 'Sign in with your Google account';
}

// Path: auth.signup.requirements
class Translations$auth$signup$requirements$en {
	Translations$auth$signup$requirements$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'At least {n} characters'
	String minLength({required Object n}) => 'At least ${n} characters';

	/// en: 'One uppercase letter'
	String get uppercase => 'One uppercase letter';

	/// en: 'One lowercase letter'
	String get lowercase => 'One lowercase letter';

	/// en: 'One number'
	String get digit => 'One number';

	/// en: 'One special character'
	String get special => 'One special character';
}

// Path: auth.signup.strength
class Translations$auth$signup$strength$en {
	Translations$auth$signup$strength$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Weak'
	String get weak => 'Weak';

	/// en: 'Fair'
	String get fair => 'Fair';

	/// en: 'Good'
	String get good => 'Good';

	/// en: 'Strong'
	String get strong => 'Strong';
}

// Path: auth.signup.a11y
class Translations$auth$signup$a11y$en {
	Translations$auth$signup$a11y$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Create your account'
	String get submit => 'Create your account';

	/// en: 'Met'
	String get ruleMet => 'Met';

	/// en: 'Not met yet'
	String get ruleNotMet => 'Not met yet';
}

// Path: auth.pending.statuses
class Translations$auth$pending$statuses$en {
	Translations$auth$pending$statuses$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pending approval'
	String get pending => 'Pending approval';

	/// en: 'Approved'
	String get approved => 'Approved';

	/// en: 'Not approved'
	String get rejected => 'Not approved';

	/// en: 'Under review'
	String get unknown => 'Under review';
}

// Path: auth.pending.stepper
class Translations$auth$pending$stepper$en {
	Translations$auth$pending$stepper$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Submitted'
	String get submitted => 'Submitted';

	/// en: 'In review'
	String get review => 'In review';

	/// en: 'Decision'
	String get decision => 'Decision';
}

// Path: auth.pending.moments
class Translations$auth$pending$moments$en {
	Translations$auth$pending$moments$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You're approved. Taking you to sign in.'
	String get approved => 'You\'re approved. Taking you to sign in.';

	/// en: 'This request wasn't approved. Taking you back to sign up.'
	String get rejected => 'This request wasn\'t approved. Taking you back to sign up.';
}

// Path: auth.pending.a11y
class Translations$auth$pending$a11y$en {
	Translations$auth$pending$a11y$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Orbit approval status'
	String get hero => 'Orbit approval status';

	/// en: 'Approval progress'
	String get stepper => 'Approval progress';

	/// en: 'Check your approval status'
	String get checkStatus => 'Check your approval status';
}

// Path: crm.dashboard.hero
class Translations$crm$dashboard$hero$en {
	Translations$crm$dashboard$hero$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Open pipeline'
	String get openPipeline => 'Open pipeline';

	/// en: '{count} open opportunities'
	String opportunities({required Object count}) => '${count} open opportunities';

	/// en: 'Forecast coverage'
	String get forecastCoverage => 'Forecast coverage';

	/// en: 'Weighted forecast vs open pipeline'
	String get weightedOfOpen => 'Weighted forecast vs open pipeline';
}

// Path: crm.dashboard.kpi
class Translations$crm$dashboard$kpi$en {
	Translations$crm$dashboard$kpi$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Won revenue'
	String get won => 'Won revenue';

	/// en: '{count} deals won'
	String wonDeals({required Object count}) => '${count} deals won';

	/// en: 'Weighted forecast'
	String get weighted => 'Weighted forecast';

	/// en: 'Adjusted by probability'
	String get weightedHint => 'Adjusted by probability';

	/// en: 'Avg. open deal'
	String get avgDeal => 'Avg. open deal';

	/// en: 'Per open opportunity'
	String get avgDealHint => 'Per open opportunity';

	/// en: 'Past close date'
	String get pastDue => 'Past close date';

	/// en: 'Open deals overdue'
	String get pastDueHint => 'Open deals overdue';

	/// en: 'All on schedule'
	String get pastDueClear => 'All on schedule';
}

// Path: crm.dashboard.winRatio
class Translations$crm$dashboard$winRatio$en {
	Translations$crm$dashboard$winRatio$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Win ratio'
	String get title => 'Win ratio';

	/// en: 'Won vs lost deals'
	String get subtitle => 'Won vs lost deals';

	/// en: 'Won'
	String get won => 'Won';

	/// en: 'Lost'
	String get lost => 'Lost';

	/// en: '{count} closed deals'
	String closedDeals({required Object count}) => '${count} closed deals';

	/// en: 'No closed deals yet'
	String get noClosed => 'No closed deals yet';
}

// Path: crm.dashboard.pipeline
class Translations$crm$dashboard$pipeline$en {
	Translations$crm$dashboard$pipeline$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pipeline by stage'
	String get title => 'Pipeline by stage';

	/// en: 'Where your open deals are'
	String get subtitle => 'Where your open deals are';

	/// en: 'Funnel'
	String get viewFunnel => 'Funnel';

	/// en: 'Donut'
	String get viewDonut => 'Donut';

	/// en: 'Bars'
	String get viewBars => 'Bars';

	/// en: 'Value'
	String get metricValue => 'Value';

	/// en: 'Count'
	String get metricCount => 'Count';

	/// en: 'Total'
	String get total => 'Total';

	/// en: '{count} deals'
	String dealsCount({required Object count}) => '${count} deals';

	/// en: 'No open deals in the pipeline'
	String get empty => 'No open deals in the pipeline';
}

// Path: crm.dashboard.closings
class Translations$crm$dashboard$closings$en {
	Translations$crm$dashboard$closings$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expected closings'
	String get title => 'Expected closings';

	/// en: 'Deals by expected close month'
	String get subtitle => 'Deals by expected close month';

	/// en: 'Bars'
	String get viewBars => 'Bars';

	/// en: 'Trend'
	String get viewLine => 'Trend';

	/// en: 'Deal value'
	String get deal => 'Deal value';

	/// en: 'Weighted'
	String get weighted => 'Weighted';

	/// en: 'Best month'
	String get bestMonth => 'Best month';

	/// en: 'No expected closings'
	String get empty => 'No expected closings';
}

// Path: crm.dashboard.team
class Translations$crm$dashboard$team$en {
	Translations$crm$dashboard$team$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sales team'
	String get title => 'Sales team';

	/// en: 'Ranked by won revenue'
	String get subtitle => 'Ranked by won revenue';

	/// en: '{count} won'
	String wonDeals({required Object count}) => '${count} won';

	/// en: 'No won deals yet'
	String get empty => 'No won deals yet';

	/// en: 'Top performer'
	String get topPerformer => 'Top performer';
}

// Path: crm.dashboard.empty
class Translations$crm$dashboard$empty$en {
	Translations$crm$dashboard$empty$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Nothing to show yet'
	String get title => 'Nothing to show yet';

	/// en: 'Dashboard figures appear once your team has opportunities.'
	String get message => 'Dashboard figures appear once your team has opportunities.';
}

// Path: crm.common.a11y
class Translations$crm$common$a11y$en {
	Translations$crm$common$a11y$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Clear search'
	String get clearSearch => 'Clear search';

	/// en: 'Filters'
	String get filterButton => 'Filters';

	/// en: 'Selected'
	String get chipSelected => 'Selected';
}

// Path: crm.crmOpportunities.status
class Translations$crm$crmOpportunities$status$en {
	Translations$crm$crmOpportunities$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get all => 'All';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Won'
	String get won => 'Won';

	/// en: 'Lost'
	String get lost => 'Lost';
}

// Path: crm.crmOpportunities.stage
class Translations$crm$crmOpportunities$stage$en {
	Translations$crm$crmOpportunities$stage$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get all => 'All';

	/// en: 'Lead'
	String get lead => 'Lead';

	/// en: 'Qualified'
	String get qualified => 'Qualified';

	/// en: 'Proposal'
	String get proposal => 'Proposal';

	/// en: 'Negotiation'
	String get negotiation => 'Negotiation';

	/// en: 'Closed'
	String get closed => 'Closed';
}

// Path: crm.crmOpportunities.card
class Translations$crm$crmOpportunities$card$en {
	Translations$crm$crmOpportunities$card$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Overdue'
	String get overdue => 'Overdue';

	/// en: 'Estimated value'
	String get valueA11y => 'Estimated value';

	/// en: 'Probability'
	String get probabilityA11y => 'Probability';
}

// Path: crm.crmOpportunities.detail
class Translations$crm$crmOpportunities$detail$en {
	Translations$crm$crmOpportunities$detail$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final Translations$crm$crmOpportunities$detail$tabs$en tabs = Translations$crm$crmOpportunities$detail$tabs$en._(_root);

	/// en: 'Open'
	String get statusOpen => 'Open';

	/// en: 'Won'
	String get statusWon => 'Won';

	/// en: 'Lost'
	String get statusLost => 'Lost';

	/// en: 'No reason recorded'
	String get lostReasonEmpty => 'No reason recorded';

	late final Translations$crm$crmOpportunities$detail$facts$en facts = Translations$crm$crmOpportunities$detail$facts$en._(_root);
	late final Translations$crm$crmOpportunities$detail$contacts$en contacts = Translations$crm$crmOpportunities$detail$contacts$en._(_root);

	/// en: 'No contacts for this customer'
	String get contactsEmpty => 'No contacts for this customer';

	/// en: 'No interactions logged'
	String get interactionsEmpty => 'No interactions logged';

	/// en: 'No notes yet'
	String get notesEmpty => 'No notes yet';

	late final Translations$crm$crmOpportunities$detail$logIt$en logIt = Translations$crm$crmOpportunities$detail$logIt$en._(_root);
}

// Path: crm.crmInteractions.type
class Translations$crm$crmInteractions$type$en {
	Translations$crm$crmInteractions$type$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get all => 'All';

	/// en: 'Call'
	String get call => 'Call';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Meeting'
	String get meeting => 'Meeting';
}

// Path: crm.crmInteractions.item
class Translations$crm$crmInteractions$item$en {
	Translations$crm$crmInteractions$item$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No description'
	String get noDescription => 'No description';

	/// en: 'Opportunity'
	String get openOpportunity => 'Opportunity';
}

// Path: crm.crmInteractions.deleteConfirm
class Translations$crm$crmInteractions$deleteConfirm$en {
	Translations$crm$crmInteractions$deleteConfirm$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Delete interaction?'
	String get title => 'Delete interaction?';

	/// en: 'This interaction will be removed permanently.'
	String get body => 'This interaction will be removed permanently.';
}

// Path: crm.crmNotes.deleteConfirm
class Translations$crm$crmNotes$deleteConfirm$en {
	Translations$crm$crmNotes$deleteConfirm$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Delete note?'
	String get title => 'Delete note?';

	/// en: 'This note will be removed permanently.'
	String get body => 'This note will be removed permanently.';
}

// Path: crm.crmNotes.relative
class Translations$crm$crmNotes$relative$en {
	Translations$crm$crmNotes$relative$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Just now'
	String get now => 'Just now';

	/// en: '1 minute ago'
	String get minuteAgo => '1 minute ago';

	/// en: '{n} minutes ago'
	String minutesAgo({required Object n}) => '${n} minutes ago';

	/// en: '1 hour ago'
	String get hourAgo => '1 hour ago';

	/// en: '{n} hours ago'
	String hoursAgo({required Object n}) => '${n} hours ago';

	/// en: '1 day ago'
	String get dayAgo => '1 day ago';

	/// en: '{n} days ago'
	String daysAgo({required Object n}) => '${n} days ago';
}

// Path: hr.hub.employees
class Translations$hr$hub$employees$en {
	Translations$hr$hub$employees$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Employees'
	String get title => 'Employees';

	/// en: 'Directory, roles and employment details'
	String get description => 'Directory, roles and employment details';
}

// Path: hr.hub.skillCategories
class Translations$hr$hub$skillCategories$en {
	Translations$hr$hub$skillCategories$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Skill categories'
	String get title => 'Skill categories';

	/// en: 'How your team's skills are grouped'
	String get description => 'How your team\'s skills are grouped';
}

// Path: hr.hub.skills
class Translations$hr$hub$skills$en {
	Translations$hr$hub$skills$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Skills'
	String get title => 'Skills';

	/// en: 'Every skill tracked across the company'
	String get description => 'Every skill tracked across the company';
}

// Path: hr.hub.attendance
class Translations$hr$hub$attendance$en {
	Translations$hr$hub$attendance$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Attendance'
	String get title => 'Attendance';

	/// en: 'Check-ins, hours and absences by day'
	String get description => 'Check-ins, hours and absences by day';
}

// Path: hr.hub.employeeSkills
class Translations$hr$hub$employeeSkills$en {
	Translations$hr$hub$employeeSkills$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Employee skills'
	String get title => 'Employee skills';

	/// en: 'Who has which skill, and how well'
	String get description => 'Who has which skill, and how well';
}

// Path: hr.hub.contracts
class Translations$hr$hub$contracts$en {
	Translations$hr$hub$contracts$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Contracts'
	String get title => 'Contracts';

	/// en: 'Employment contracts, terms and status'
	String get description => 'Employment contracts, terms and status';
}

// Path: hr.hub.documents
class Translations$hr$hub$documents$en {
	Translations$hr$hub$documents$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Documents'
	String get title => 'Documents';

	/// en: 'IDs, certificates and files, ready to download'
	String get description => 'IDs, certificates and files, ready to download';
}

// Path: hr.hub.history
class Translations$hr$hub$history$en {
	Translations$hr$hub$history$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Career history'
	String get title => 'Career history';

	/// en: 'Promotions, transfers and other changes'
	String get description => 'Promotions, transfers and other changes';
}

// Path: hr.hub.workSchedules
class Translations$hr$hub$workSchedules$en {
	Translations$hr$hub$workSchedules$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Work schedules'
	String get title => 'Work schedules';

	/// en: 'Weekly working hours and daily shifts'
	String get description => 'Weekly working hours and daily shifts';
}

// Path: hr.hub.publicHolidays
class Translations$hr$hub$publicHolidays$en {
	Translations$hr$hub$publicHolidays$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Public holidays'
	String get title => 'Public holidays';

	/// en: 'Official days off, one-off and yearly'
	String get description => 'Official days off, one-off and yearly';
}

// Path: hr.hub.departments
class Translations$hr$hub$departments$en {
	Translations$hr$hub$departments$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Departments'
	String get title => 'Departments';

	/// en: 'Company structure and department managers'
	String get description => 'Company structure and department managers';
}

// Path: hr.hub.jobPositions
class Translations$hr$hub$jobPositions$en {
	Translations$hr$hub$jobPositions$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Job positions'
	String get title => 'Job positions';

	/// en: 'Roles and how many people each needs'
	String get description => 'Roles and how many people each needs';
}

// Path: hr.hub.recruitmentJobs
class Translations$hr$hub$recruitmentJobs$en {
	Translations$hr$hub$recruitmentJobs$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Recruitment jobs'
	String get title => 'Recruitment jobs';

	/// en: 'Open positions you are hiring for'
	String get description => 'Open positions you are hiring for';
}

// Path: hr.hub.applicants
class Translations$hr$hub$applicants$en {
	Translations$hr$hub$applicants$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Applicants'
	String get title => 'Applicants';

	/// en: 'Candidates and where they are in hiring'
	String get description => 'Candidates and where they are in hiring';
}

// Path: hr.hub.appraisals
class Translations$hr$hub$appraisals$en {
	Translations$hr$hub$appraisals$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Appraisals'
	String get title => 'Appraisals';

	/// en: 'Performance reviews and ratings'
	String get description => 'Performance reviews and ratings';
}

// Path: hr.hub.payrolls
class Translations$hr$hub$payrolls$en {
	Translations$hr$hub$payrolls$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Payrolls'
	String get title => 'Payrolls';

	/// en: 'Monthly pay records and their status'
	String get description => 'Monthly pay records and their status';
}

// Path: hr.hub.leave
class Translations$hr$hub$leave$en {
	Translations$hr$hub$leave$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Leave requests'
	String get title => 'Leave requests';

	/// en: 'Time-off requests, balances and approvals'
	String get description => 'Time-off requests, balances and approvals';
}

// Path: hr.employees.searchFields
class Translations$hr$employees$searchFields$en {
	Translations$hr$employees$searchFields$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'First name'
	String get firstName => 'First name';

	/// en: 'Last name'
	String get lastName => 'Last name';

	/// en: 'Employee code'
	String get employeeCode => 'Employee code';

	/// en: 'Work email'
	String get workEmail => 'Work email';

	/// en: 'Phone'
	String get phone => 'Phone';

	/// en: 'National ID'
	String get nationalId => 'National ID';
}

// Path: hr.employees.filter
class Translations$hr$employees$filter$en {
	Translations$hr$employees$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Filter employees'
	String get title => 'Filter employees';

	/// en: 'Gender'
	String get gender => 'Gender';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Employment type'
	String get type => 'Employment type';

	/// en: 'Hire date'
	String get hireDate => 'Hire date';
}

// Path: hr.employees.gender
class Translations$hr$employees$gender$en {
	Translations$hr$employees$gender$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Male'
	String get male => 'Male';

	/// en: 'Female'
	String get female => 'Female';

	/// en: 'Not specified'
	String get unknown => 'Not specified';
}

// Path: hr.employees.status
class Translations$hr$employees$status$en {
	Translations$hr$employees$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'On leave'
	String get onLeave => 'On leave';

	/// en: 'Suspended'
	String get suspended => 'Suspended';

	/// en: 'Terminated'
	String get terminated => 'Terminated';

	/// en: 'On probation'
	String get probation => 'On probation';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.employees.type
class Translations$hr$employees$type$en {
	Translations$hr$employees$type$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Full time'
	String get fullTime => 'Full time';

	/// en: 'Part time'
	String get partTime => 'Part time';

	/// en: 'Contract'
	String get contract => 'Contract';

	/// en: 'Intern'
	String get intern => 'Intern';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.employees.chips
class Translations$hr$employees$chips$en {
	Translations$hr$employees$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '{field}: {value}'
	String search({required Object field, required Object value}) => '${field}: ${value}';

	/// en: 'Gender: {value}'
	String gender({required Object value}) => 'Gender: ${value}';

	/// en: 'Status: {value}'
	String status({required Object value}) => 'Status: ${value}';

	/// en: 'Type: {value}'
	String type({required Object value}) => 'Type: ${value}';

	/// en: 'Hired {date}'
	String hireDate({required Object date}) => 'Hired ${date}';
}

// Path: hr.employees.details
class Translations$hr$employees$details$en {
	Translations$hr$employees$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Employee'
	String get title => 'Employee';

	/// en: 'Loading employee'
	String get loadingLabel => 'Loading employee';

	/// en: 'Contact'
	String get sectionContact => 'Contact';

	/// en: 'Employment'
	String get sectionEmployment => 'Employment';

	/// en: 'Personal'
	String get sectionPersonal => 'Personal';

	/// en: 'Work email'
	String get workEmail => 'Work email';

	/// en: 'Phone'
	String get phone => 'Phone';

	/// en: 'Employee code'
	String get employeeCode => 'Employee code';

	/// en: 'Role'
	String get role => 'Role';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Employment type'
	String get type => 'Employment type';

	/// en: 'Hire date'
	String get hireDate => 'Hire date';

	/// en: 'Gender'
	String get gender => 'Gender';

	/// en: 'National ID'
	String get nationalId => 'National ID';

	/// en: 'Related records'
	String get sectionRelated => 'Related records';

	late final Translations$hr$employees$details$related$en related = Translations$hr$employees$details$related$en._(_root);
}

// Path: hr.skillCategories.chips
class Translations$hr$skillCategories$chips$en {
	Translations$hr$skillCategories$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Name: {value}'
	String name({required Object value}) => 'Name: ${value}';
}

// Path: hr.skills.chips
class Translations$hr$skills$chips$en {
	Translations$hr$skills$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Name: {value}'
	String name({required Object value}) => 'Name: ${value}';

	/// en: 'Category: {name}'
	String category({required Object name}) => 'Category: ${name}';
}

// Path: hr.attendance.day
class Translations$hr$attendance$day$en {
	Translations$hr$attendance$day$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'All dates'
	String get allDates => 'All dates';

	/// en: 'Previous day'
	String get previous => 'Previous day';

	/// en: 'Next day'
	String get next => 'Next day';

	/// en: 'Pick a day'
	String get pick => 'Pick a day';
}

// Path: hr.attendance.card
class Translations$hr$attendance$card$en {
	Translations$hr$attendance$card$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'In'
	String get checkIn => 'In';

	/// en: 'Out'
	String get checkOut => 'Out';

	/// en: 'Worked'
	String get worked => 'Worked';

	/// en: 'Overtime'
	String get overtime => 'Overtime';
}

// Path: hr.attendance.filter
class Translations$hr$attendance$filter$en {
	Translations$hr$attendance$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Filter attendance'
	String get title => 'Filter attendance';

	/// en: 'Status'
	String get status => 'Status';
}

// Path: hr.attendance.status
class Translations$hr$attendance$status$en {
	Translations$hr$attendance$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Present'
	String get present => 'Present';

	/// en: 'Absent'
	String get absent => 'Absent';

	/// en: 'Late'
	String get late => 'Late';

	/// en: 'Half day'
	String get halfDay => 'Half day';

	/// en: 'On leave'
	String get onLeave => 'On leave';

	/// en: 'Holiday'
	String get holiday => 'Holiday';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.attendance.chips
class Translations$hr$attendance$chips$en {
	Translations$hr$attendance$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Status: {value}'
	String status({required Object value}) => 'Status: ${value}';
}

// Path: hr.employeeSkills.filter
class Translations$hr$employeeSkills$filter$en {
	Translations$hr$employeeSkills$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Filter employee skills'
	String get title => 'Filter employee skills';

	/// en: 'Level'
	String get level => 'Level';

	/// en: 'Years of experience'
	String get years => 'Years of experience';

	/// en: 'Exact number of years'
	String get yearsHint => 'Exact number of years';

	/// en: 'Any'
	String get yearsAny => 'Any';

	/// en: 'Decrease years of experience'
	String get yearsDecrease => 'Decrease years of experience';

	/// en: 'Increase years of experience'
	String get yearsIncrease => 'Increase years of experience';
}

// Path: hr.employeeSkills.level
class Translations$hr$employeeSkills$level$en {
	Translations$hr$employeeSkills$level$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Beginner'
	String get beginner => 'Beginner';

	/// en: 'Intermediate'
	String get intermediate => 'Intermediate';

	/// en: 'Advanced'
	String get advanced => 'Advanced';

	/// en: 'Expert'
	String get expert => 'Expert';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.employeeSkills.chips
class Translations$hr$employeeSkills$chips$en {
	Translations$hr$employeeSkills$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Level: {value}'
	String level({required Object value}) => 'Level: ${value}';

	/// en: 'Experience: {years} years'
	String years({required Object years}) => 'Experience: ${years} years';

	/// en: 'Skill: {name}'
	String skill({required Object name}) => 'Skill: ${name}';
}

// Path: hr.contracts.filter
class Translations$hr$contracts$filter$en {
	Translations$hr$contracts$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Filter contracts'
	String get title => 'Filter contracts';

	/// en: 'Contract type'
	String get type => 'Contract type';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Currency'
	String get currency => 'Currency';

	/// en: 'Starts from'
	String get startFrom => 'Starts from';

	/// en: 'Starts until'
	String get startTo => 'Starts until';

	/// en: 'Ends from'
	String get endFrom => 'Ends from';

	/// en: 'Ends until'
	String get endTo => 'Ends until';
}

// Path: hr.contracts.type
class Translations$hr$contracts$type$en {
	Translations$hr$contracts$type$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Permanent'
	String get permanent => 'Permanent';

	/// en: 'Fixed term'
	String get fixedTerm => 'Fixed term';

	/// en: 'Temporary'
	String get temporary => 'Temporary';

	/// en: 'Intern'
	String get intern => 'Intern';

	/// en: 'Contractor'
	String get contractor => 'Contractor';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.contracts.status
class Translations$hr$contracts$status$en {
	Translations$hr$contracts$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'Running'
	String get running => 'Running';

	/// en: 'Expired'
	String get expired => 'Expired';

	/// en: 'Terminated'
	String get terminated => 'Terminated';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.contracts.currency
class Translations$hr$contracts$currency$en {
	Translations$hr$contracts$currency$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'EGP'
	String get egp => 'EGP';

	/// en: 'USD'
	String get usd => 'USD';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.contracts.chips
class Translations$hr$contracts$chips$en {
	Translations$hr$contracts$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search: {value}'
	String search({required Object value}) => 'Search: ${value}';

	/// en: 'Type: {value}'
	String type({required Object value}) => 'Type: ${value}';

	/// en: 'Status: {value}'
	String status({required Object value}) => 'Status: ${value}';

	/// en: 'Currency: {value}'
	String currency({required Object value}) => 'Currency: ${value}';

	/// en: 'Starts from {date}'
	String startFrom({required Object date}) => 'Starts from ${date}';

	/// en: 'Starts until {date}'
	String startTo({required Object date}) => 'Starts until ${date}';

	/// en: 'Ends from {date}'
	String endFrom({required Object date}) => 'Ends from ${date}';

	/// en: 'Ends until {date}'
	String endTo({required Object date}) => 'Ends until ${date}';
}

// Path: hr.contracts.details
class Translations$hr$contracts$details$en {
	Translations$hr$contracts$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Contract'
	String get title => 'Contract';

	/// en: 'Loading contract'
	String get loadingLabel => 'Loading contract';

	/// en: 'Contract'
	String get sectionContract => 'Contract';

	/// en: 'Period'
	String get sectionPeriod => 'Period';

	/// en: 'Compensation'
	String get sectionCompensation => 'Compensation';

	/// en: 'Record'
	String get sectionRecord => 'Record';

	/// en: 'Contract number'
	String get number => 'Contract number';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Position'
	String get position => 'Position';

	/// en: 'Schedule'
	String get schedule => 'Schedule';

	/// en: 'Start date'
	String get startDate => 'Start date';

	/// en: 'End date'
	String get endDate => 'End date';

	/// en: 'Wage'
	String get wage => 'Wage';

	/// en: 'Employee'
	String get employee => 'Employee';

	/// en: 'Created'
	String get created => 'Created';

	/// en: 'Last updated'
	String get updated => 'Last updated';
}

// Path: hr.documents.expiry
class Translations$hr$documents$expiry$en {
	Translations$hr$documents$expiry$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expired'
	String get expired => 'Expired';

	/// en: '(one) {Expires in 1 day} (other) {Expires in {n} days}'
	String expiresSoon({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: 'Expires in 1 day',
		other: 'Expires in ${n} days',
	);

	/// en: 'Valid until {date}'
	String valid({required Object date}) => 'Valid until ${date}';

	/// en: 'No expiry'
	String get none => 'No expiry';
}

// Path: hr.documents.filter
class Translations$hr$documents$filter$en {
	Translations$hr$documents$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Filter documents'
	String get title => 'Filter documents';

	/// en: 'Document type'
	String get type => 'Document type';

	/// en: 'Expires from'
	String get expiryFrom => 'Expires from';

	/// en: 'Expires until'
	String get expiryTo => 'Expires until';
}

// Path: hr.documents.type
class Translations$hr$documents$type$en {
	Translations$hr$documents$type$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'National ID'
	String get nationalId => 'National ID';

	/// en: 'Passport'
	String get passport => 'Passport';

	/// en: 'Contract'
	String get contract => 'Contract';

	/// en: 'CV'
	String get cv => 'CV';

	/// en: 'Certificate'
	String get certificate => 'Certificate';

	/// en: 'Other'
	String get other => 'Other';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.documents.chips
class Translations$hr$documents$chips$en {
	Translations$hr$documents$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search: {value}'
	String search({required Object value}) => 'Search: ${value}';

	/// en: 'Type: {value}'
	String type({required Object value}) => 'Type: ${value}';

	/// en: 'Expires from {date}'
	String expiryFrom({required Object date}) => 'Expires from ${date}';

	/// en: 'Expires until {date}'
	String expiryTo({required Object date}) => 'Expires until ${date}';
}

// Path: hr.documents.saved
class Translations$hr$documents$saved$en {
	Translations$hr$documents$saved$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Document saved'
	String get title => 'Document saved';

	/// en: '{name} is on this device.'
	String body({required Object name}) => '${name} is on this device.';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Share'
	String get share => 'Share';

	/// en: 'Done'
	String get done => 'Done';
}

// Path: hr.documents.fileProblem
class Translations$hr$documents$fileProblem$en {
	Translations$hr$documents$fileProblem$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No app can open this file. Try sharing it instead.'
	String get noAppToOpen => 'No app can open this file. Try sharing it instead.';

	/// en: 'The file is no longer on this device. Download it again.'
	String get fileNotFound => 'The file is no longer on this device. Download it again.';

	/// en: 'The file couldn't be opened. Try sharing it instead.'
	String get permissionDenied => 'The file couldn\'t be opened. Try sharing it instead.';

	/// en: 'The file couldn't be opened.'
	String get openFailed => 'The file couldn\'t be opened.';

	/// en: 'Sharing isn't available right now.'
	String get shareUnavailable => 'Sharing isn\'t available right now.';
}

// Path: hr.documents.details
class Translations$hr$documents$details$en {
	Translations$hr$documents$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Document'
	String get title => 'Document';

	/// en: 'Loading document'
	String get loadingLabel => 'Loading document';

	/// en: 'Document'
	String get sectionDocument => 'Document';

	/// en: 'Validity'
	String get sectionValidity => 'Validity';

	/// en: 'Upload'
	String get sectionUpload => 'Upload';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Employee'
	String get employee => 'Employee';

	/// en: 'Expiry date'
	String get expiryDate => 'Expiry date';

	/// en: 'Uploaded by'
	String get uploadedBy => 'Uploaded by';

	/// en: 'Uploaded on'
	String get uploadedAt => 'Uploaded on';
}

// Path: hr.history.filter
class Translations$hr$history$filter$en {
	Translations$hr$history$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Filter history'
	String get title => 'Filter history';

	/// en: 'Change type'
	String get type => 'Change type';

	/// en: 'Changed from'
	String get from => 'Changed from';

	/// en: 'Changed until'
	String get to => 'Changed until';
}

// Path: hr.history.type
class Translations$hr$history$type$en {
	Translations$hr$history$type$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Promotion'
	String get promotion => 'Promotion';

	/// en: 'Transfer'
	String get transfer => 'Transfer';

	/// en: 'Salary change'
	String get salaryChange => 'Salary change';

	/// en: 'Status change'
	String get statusChange => 'Status change';

	/// en: 'Position change'
	String get positionChange => 'Position change';

	/// en: 'Other'
	String get other => 'Other';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.history.chips
class Translations$hr$history$chips$en {
	Translations$hr$history$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search: {value}'
	String search({required Object value}) => 'Search: ${value}';

	/// en: 'Type: {value}'
	String type({required Object value}) => 'Type: ${value}';

	/// en: 'From {date}'
	String from({required Object date}) => 'From ${date}';

	/// en: 'Until {date}'
	String to({required Object date}) => 'Until ${date}';
}

// Path: hr.history.details
class Translations$hr$history$details$en {
	Translations$hr$history$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'History entry'
	String get title => 'History entry';

	/// en: 'Loading history entry'
	String get loadingLabel => 'Loading history entry';

	/// en: 'Change'
	String get sectionChange => 'Change';

	/// en: 'Record'
	String get sectionRecord => 'Record';

	/// en: 'Change type'
	String get type => 'Change type';

	/// en: 'Previous value'
	String get previous => 'Previous value';

	/// en: 'New value'
	String get next => 'New value';

	/// en: 'Notes'
	String get notes => 'Notes';

	/// en: 'Change date'
	String get date => 'Change date';

	/// en: 'Employee'
	String get employee => 'Employee';

	/// en: 'Employee code'
	String get code => 'Employee code';

	/// en: 'Recorded by'
	String get recordedBy => 'Recorded by';

	/// en: 'Recorded on'
	String get recordedAt => 'Recorded on';
}

// Path: hr.shell.tabs
class Translations$hr$shell$tabs$en {
	Translations$hr$shell$tabs$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Dashboard'
	String get dashboard => 'Dashboard';

	/// en: 'People'
	String get people => 'People';

	/// en: 'Time'
	String get time => 'Time';

	/// en: 'Talent & pay'
	String get talent => 'Talent & pay';
}

// Path: hr.shell.people
class Translations$hr$shell$people$en {
	Translations$hr$shell$people$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'People & organisation'
	String get title => 'People & organisation';

	/// en: 'Employees, contracts, documents and skills'
	String get subtitle => 'Employees, contracts, documents and skills';
}

// Path: hr.shell.time
class Translations$hr$shell$time$en {
	Translations$hr$shell$time$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Time & attendance'
	String get title => 'Time & attendance';

	/// en: 'Attendance, leave and working schedules'
	String get subtitle => 'Attendance, leave and working schedules';
}

// Path: hr.shell.talent
class Translations$hr$shell$talent$en {
	Translations$hr$shell$talent$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Talent & payroll'
	String get title => 'Talent & payroll';

	/// en: 'Recruitment, appraisals and payroll'
	String get subtitle => 'Recruitment, appraisals and payroll';
}

// Path: hr.dashboard.empty
class Translations$hr$dashboard$empty$en {
	Translations$hr$dashboard$empty$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Nothing to show yet'
	String get title => 'Nothing to show yet';

	/// en: 'Figures appear here once employees, attendance and payroll are recorded.'
	String get message => 'Figures appear here once employees, attendance and payroll are recorded.';
}

// Path: hr.dashboard.filters
class Translations$hr$dashboard$filters$en {
	Translations$hr$dashboard$filters$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Overview filters'
	String get title => 'Overview filters';

	/// en: 'Period'
	String get period => 'Period';

	/// en: '6 months'
	String get months6 => '6 months';

	/// en: '12 months'
	String get months12 => '12 months';

	/// en: 'Branch'
	String get branch => 'Branch';

	/// en: 'All branches'
	String get allBranches => 'All branches';

	/// en: '{period} · {branch}'
	String summary({required Object period, required Object branch}) => '${period} · ${branch}';
}

// Path: hr.dashboard.common
class Translations$hr$dashboard$common$en {
	Translations$hr$dashboard$common$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No data for this period.'
	String get empty => 'No data for this period.';

	/// en: 'Total'
	String get total => 'Total';

	/// en: 'Not set'
	String get unknown => 'Not set';

	/// en: 'Others'
	String get others => 'Others';

	/// en: 'Donut'
	String get viewDonut => 'Donut';

	/// en: 'Bars'
	String get viewBars => 'Bars';

	/// en: 'Line'
	String get viewLine => 'Line';

	/// en: 'List'
	String get viewList => 'List';

	/// en: 'Funnel'
	String get viewFunnel => 'Funnel';

	/// en: 'Rings'
	String get viewRings => 'Rings';

	/// en: 'Table'
	String get viewTable => 'Table';

	/// en: 'Grid'
	String get viewGrid => 'Grid';

	/// en: 'Net'
	String get viewNet => 'Net';

	/// en: '(one) {{n} employee} (other) {{n} employees}'
	String employeesCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} employee',
		other: '${n} employees',
	);
}

// Path: hr.dashboard.hero
class Translations$hr$dashboard$hero$en {
	Translations$hr$dashboard$hero$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Total headcount'
	String get headcount => 'Total headcount';

	/// en: 'As of {date}'
	String asOf({required Object date}) => 'As of ${date}';

	/// en: '{value} this month'
	String deltaMonth({required Object value}) => '${value} this month';

	/// en: 'Attendance today'
	String get attendanceToday => 'Attendance today';

	/// en: 'No change data'
	String get noDelta => 'No change data';
}

// Path: hr.dashboard.kpi
class Translations$hr$dashboard$kpi$en {
	Translations$hr$dashboard$kpi$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Headcount'
	String get headcount => 'Headcount';

	/// en: 'Attendance'
	String get attendance => 'Attendance';

	/// en: 'Turnover'
	String get turnover => 'Turnover';

	/// en: 'Payroll'
	String get payroll => 'Payroll';

	/// en: '(one) {{n} exit} (other) {{n} exits}'
	String exits({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} exit',
		other: '${n} exits',
	);

	/// en: '{checkedIn} of {total} in'
	String checkedInHint({required Object checkedIn, required Object total}) => '${checkedIn} of ${total} in';

	/// en: '{value} pts'
	String deltaPoints({required Object value}) => '${value} pts';

	/// en: '{value}%'
	String deltaPercent({required Object value}) => '${value}%';

	/// en: 'vs last month'
	String get vsLastMonth => 'vs last month';

	/// en: 'For {month}'
	String payrollMonth({required Object month}) => 'For ${month}';
}

// Path: hr.dashboard.trends
class Translations$hr$dashboard$trends$en {
	Translations$hr$dashboard$trends$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'KPI trends'
	String get title => 'KPI trends';

	/// en: 'Last months at a glance'
	String get subtitle => 'Last months at a glance';

	/// en: 'Headcount'
	String get metricHeadcount => 'Headcount';

	/// en: 'Attendance'
	String get metricAttendance => 'Attendance';

	/// en: 'Payroll'
	String get metricPayroll => 'Payroll';
}

// Path: hr.dashboard.attendance
class Translations$hr$dashboard$attendance$en {
	Translations$hr$dashboard$attendance$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Attendance'
	String get title => 'Attendance';

	/// en: '{checkedIn} of {total} employees · {rate}'
	String subtitle({required Object checkedIn, required Object total, required Object rate}) => '${checkedIn} of ${total} employees · ${rate}';

	/// en: 'Public holiday: attendance isn't expected today.'
	String get holidayNotice => 'Public holiday: attendance isn\'t expected today.';

	/// en: 'Today'
	String get sectionToday => 'Today';

	/// en: 'Daily trend'
	String get sectionTrend => 'Daily trend';

	/// en: 'Present'
	String get present => 'Present';

	/// en: 'Late'
	String get late => 'Late';

	/// en: 'On leave'
	String get onLeave => 'On leave';

	/// en: 'Absent'
	String get absent => 'Absent';

	/// en: 'Holiday'
	String get holiday => 'Holiday';

	/// en: 'Rate'
	String get rate => 'Rate';
}

// Path: hr.dashboard.attention
class Translations$hr$dashboard$attention$en {
	Translations$hr$dashboard$attention$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Needs attention'
	String get title => 'Needs attention';

	/// en: 'Items waiting for an action'
	String get subtitle => 'Items waiting for an action';

	/// en: 'All clear'
	String get allClear => 'All clear';

	/// en: 'Nothing is waiting for your attention.'
	String get allClearMessage => 'Nothing is waiting for your attention.';

	/// en: 'Registration requests'
	String get registrations => 'Registration requests';

	/// en: 'Documents expiring'
	String get documents => 'Documents expiring';

	/// en: 'Contracts ending'
	String get contracts => 'Contracts ending';

	/// en: 'Appraisals in progress'
	String get appraisals => 'Appraisals in progress';

	/// en: 'Payroll drafts'
	String get payrolls => 'Payroll drafts';

	/// en: '(one) {{n} item} (other) {{n} items}'
	String total({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} item',
		other: '${n} items',
	);
}

// Path: hr.dashboard.hiresExits
class Translations$hr$dashboard$hiresExits$en {
	Translations$hr$dashboard$hiresExits$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Hires & exits'
	String get title => 'Hires & exits';

	/// en: 'Monthly movement of the workforce'
	String get subtitle => 'Monthly movement of the workforce';

	/// en: 'Hires'
	String get hires => 'Hires';

	/// en: 'Exits'
	String get exits => 'Exits';

	/// en: 'Net'
	String get net => 'Net';

	/// en: 'Net change'
	String get totalNet => 'Net change';
}

// Path: hr.dashboard.workforce
class Translations$hr$dashboard$workforce$en {
	Translations$hr$dashboard$workforce$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Workforce mix'
	String get title => 'Workforce mix';

	/// en: 'How the team is made up'
	String get subtitle => 'How the team is made up';

	/// en: 'Employment'
	String get employmentType => 'Employment';

	/// en: 'Gender'
	String get gender => 'Gender';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Branch'
	String get branch => 'Branch';
}

// Path: hr.dashboard.departments
class Translations$hr$dashboard$departments$en {
	Translations$hr$dashboard$departments$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Headcount by department'
	String get title => 'Headcount by department';

	/// en: 'Where people work'
	String get subtitle => 'Where people work';
}

// Path: hr.dashboard.payroll
class Translations$hr$dashboard$payroll$en {
	Translations$hr$dashboard$payroll$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Payroll trend'
	String get title => 'Payroll trend';

	/// en: 'Monthly total in {currency}'
	String subtitle({required Object currency}) => 'Monthly total in ${currency}';

	/// en: 'This month'
	String get current => 'This month';

	/// en: 'Payslips this month'
	String get statusLabel => 'Payslips this month';

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'Approved'
	String get approved => 'Approved';

	/// en: 'Paid'
	String get paid => 'Paid';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: '{label} · {count}'
	String statusCount({required Object label, required Object count}) => '${label} · ${count}';

	/// en: 'Payroll in other currencies isn't included in these totals.'
	String get otherCurrencies => 'Payroll in other currencies isn\'t included in these totals.';
}

// Path: hr.dashboard.pipeline
class Translations$hr$dashboard$pipeline$en {
	Translations$hr$dashboard$pipeline$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Hiring pipeline'
	String get title => 'Hiring pipeline';

	/// en: 'Open jobs and candidates by stage'
	String get subtitle => 'Open jobs and candidates by stage';

	/// en: 'Open jobs'
	String get openJobs => 'Open jobs';

	/// en: 'Open positions'
	String get openPositions => 'Open positions';

	/// en: 'Candidates'
	String get candidates => 'Candidates';
}

// Path: hr.workSchedules.details
class Translations$hr$workSchedules$details$en {
	Translations$hr$workSchedules$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Working days'
	String get sectionDays => 'Working days';

	/// en: 'No working days are set.'
	String get noDays => 'No working days are set.';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Timezone'
	String get timezone => 'Timezone';

	/// en: 'Hours per week'
	String get hours => 'Hours per week';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Schedule'
	String get sectionSchedule => 'Schedule';

	/// en: 'Employees'
	String get employees => 'Employees';

	/// en: 'Contracts'
	String get contracts => 'Contracts';

	/// en: 'In use by'
	String get sectionUsage => 'In use by';

	/// en: 'Work schedule'
	String get title => 'Work schedule';

	/// en: 'Loading work schedule'
	String get loadingLabel => 'Loading work schedule';
}

// Path: hr.workSchedules.days
class Translations$hr$workSchedules$days$en {
	Translations$hr$workSchedules$days$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Saturday'
	String get saturday => 'Saturday';

	/// en: 'Sunday'
	String get sunday => 'Sunday';

	/// en: 'Monday'
	String get monday => 'Monday';

	/// en: 'Tuesday'
	String get tuesday => 'Tuesday';

	/// en: 'Wednesday'
	String get wednesday => 'Wednesday';

	/// en: 'Thursday'
	String get thursday => 'Thursday';

	/// en: 'Friday'
	String get friday => 'Friday';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.workSchedules.status
class Translations$hr$workSchedules$status$en {
	Translations$hr$workSchedules$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'Inactive'
	String get inactive => 'Inactive';
}

// Path: hr.publicHolidays.type
class Translations$hr$publicHolidays$type$en {
	Translations$hr$publicHolidays$type$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Recurring'
	String get recurring => 'Recurring';

	/// en: 'One-off'
	String get oneOff => 'One-off';
}

// Path: hr.publicHolidays.yearView
class Translations$hr$publicHolidays$yearView$en {
	Translations$hr$publicHolidays$yearView$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Holidays by year'
	String get title => 'Holidays by year';

	/// en: 'Previous year'
	String get previous => 'Previous year';

	/// en: 'Next year'
	String get next => 'Next year';

	/// en: 'No holidays this year'
	String get emptyTitle => 'No holidays this year';

	/// en: 'Nothing is set for this year.'
	String get emptyMessage => 'Nothing is set for this year.';

	/// en: 'View by year'
	String get openTooltip => 'View by year';

	/// en: 'Loading holidays'
	String get loadingLabel => 'Loading holidays';
}

// Path: hr.publicHolidays.chips
class Translations$hr$publicHolidays$chips$en {
	Translations$hr$publicHolidays$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Type: {value}'
	String recurring({required Object value}) => 'Type: ${value}';

	/// en: 'From {date}'
	String dateFrom({required Object date}) => 'From ${date}';

	/// en: 'Until {date}'
	String dateTo({required Object date}) => 'Until ${date}';
}

// Path: hr.publicHolidays.filter
class Translations$hr$publicHolidays$filter$en {
	Translations$hr$publicHolidays$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Type'
	String get recurring => 'Type';

	/// en: 'Recurring every year'
	String get recurringOption => 'Recurring every year';

	/// en: 'One-off'
	String get oneOffOption => 'One-off';

	/// en: 'From'
	String get dateFrom => 'From';

	/// en: 'Until'
	String get dateTo => 'Until';

	/// en: 'Filter public holidays'
	String get title => 'Filter public holidays';
}

// Path: hr.publicHolidays.details
class Translations$hr$publicHolidays$details$en {
	Translations$hr$publicHolidays$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Date'
	String get date => 'Date';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Holiday'
	String get sectionHoliday => 'Holiday';

	/// en: 'Public holiday'
	String get title => 'Public holiday';

	/// en: 'Loading public holiday'
	String get loadingLabel => 'Loading public holiday';
}

// Path: hr.departments.status
class Translations$hr$departments$status$en {
	Translations$hr$departments$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'Inactive'
	String get inactive => 'Inactive';
}

// Path: hr.departments.details
class Translations$hr$departments$details$en {
	Translations$hr$departments$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Manager'
	String get manager => 'Manager';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Created'
	String get created => 'Created';

	/// en: 'Last updated'
	String get updated => 'Last updated';

	/// en: 'Department'
	String get title => 'Department';
}

// Path: hr.jobPositions.status
class Translations$hr$jobPositions$status$en {
	Translations$hr$jobPositions$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'Inactive'
	String get inactive => 'Inactive';
}

// Path: hr.jobPositions.details
class Translations$hr$jobPositions$details$en {
	Translations$hr$jobPositions$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expected employees'
	String get expected => 'Expected employees';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Created'
	String get created => 'Created';

	/// en: 'Last updated'
	String get updated => 'Last updated';

	/// en: 'Job position'
	String get title => 'Job position';
}

// Path: hr.recruitmentJobs.status
class Translations$hr$recruitmentJobs$status$en {
	Translations$hr$recruitmentJobs$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Closed'
	String get closed => 'Closed';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.recruitmentJobs.details
class Translations$hr$recruitmentJobs$details$en {
	Translations$hr$recruitmentJobs$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Position'
	String get position => 'Position';

	/// en: 'Openings'
	String get openings => 'Openings';

	/// en: 'Recruiter'
	String get recruiter => 'Recruiter';

	/// en: 'Applicants'
	String get applicants => 'Applicants';

	/// en: 'Opened'
	String get opened => 'Opened';

	/// en: 'Closed'
	String get closed => 'Closed';

	/// en: 'Description'
	String get description => 'Description';

	/// en: 'Created'
	String get created => 'Created';

	/// en: 'Job opening'
	String get title => 'Job opening';
}

// Path: hr.applicants.chips
class Translations$hr$applicants$chips$en {
	Translations$hr$applicants$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Job: {name}'
	String jobChip({required Object name}) => 'Job: ${name}';

	/// en: 'Interview from {date}'
	String interviewFrom({required Object date}) => 'Interview from ${date}';

	/// en: 'Interview until {date}'
	String interviewTo({required Object date}) => 'Interview until ${date}';
}

// Path: hr.applicants.cv
class Translations$hr$applicants$cv$en {
	Translations$hr$applicants$cv$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Download CV'
	String get download => 'Download CV';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Open CV'
	String get open => 'Open CV';

	/// en: 'Share CV'
	String get share => 'Share CV';

	/// en: 'CV saved'
	String get saved => 'CV saved';

	/// en: 'No app can open this file.'
	String get noApp => 'No app can open this file.';

	/// en: 'The file was not found.'
	String get notFound => 'The file was not found.';

	/// en: 'Permission denied.'
	String get permission => 'Permission denied.';

	/// en: 'Couldn't open the file.'
	String get openFailed => 'Couldn\'t open the file.';

	/// en: 'Couldn't share the file.'
	String get shareFailed => 'Couldn\'t share the file.';

	/// en: 'No CV attached'
	String get none => 'No CV attached';
}

// Path: hr.applicants.stage
class Translations$hr$applicants$stage$en {
	Translations$hr$applicants$stage$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New'
	String get newApplicant => 'New';

	/// en: 'Screening'
	String get screening => 'Screening';

	/// en: 'Interview'
	String get interview => 'Interview';

	/// en: 'Offer'
	String get offer => 'Offer';

	/// en: 'Hired'
	String get hired => 'Hired';

	/// en: 'Refused'
	String get refused => 'Refused';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.applicants.filter
class Translations$hr$applicants$filter$en {
	Translations$hr$applicants$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Interview from'
	String get interviewFrom => 'Interview from';

	/// en: 'Interview until'
	String get interviewTo => 'Interview until';

	/// en: 'Filter applicants'
	String get title => 'Filter applicants';
}

// Path: hr.applicants.details
class Translations$hr$applicants$details$en {
	Translations$hr$applicants$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Phone'
	String get phone => 'Phone';

	/// en: 'Interview'
	String get interview => 'Interview';

	/// en: 'Hired as employee'
	String get hired => 'Hired as employee';

	/// en: 'Notes'
	String get notes => 'Notes';

	/// en: 'Applied'
	String get applied => 'Applied';

	/// en: 'Applicant'
	String get title => 'Applicant';
}

// Path: hr.appraisals.status
class Translations$hr$appraisals$status$en {
	Translations$hr$appraisals$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'In progress'
	String get inProgress => 'In progress';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.appraisals.chips
class Translations$hr$appraisals$chips$en {
	Translations$hr$appraisals$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Rating: {value}'
	String rating({required Object value}) => 'Rating: ${value}';
}

// Path: hr.appraisals.filter
class Translations$hr$appraisals$filter$en {
	Translations$hr$appraisals$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Rating'
	String get rating => 'Rating';

	/// en: '(one) {{n} star} (other) {{n} stars}'
	String ratingOption({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} star',
		other: '${n} stars',
	);

	/// en: 'Filter appraisals'
	String get title => 'Filter appraisals';
}

// Path: hr.appraisals.details
class Translations$hr$appraisals$details$en {
	Translations$hr$appraisals$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Period'
	String get period => 'Period';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Rating'
	String get rating => 'Rating';

	/// en: 'Reviewer'
	String get reviewer => 'Reviewer';

	/// en: 'Appraisal'
	String get sectionAppraisal => 'Appraisal';

	/// en: 'Goals'
	String get goals => 'Goals';

	/// en: 'Employee feedback'
	String get employeeFeedback => 'Employee feedback';

	/// en: 'Manager feedback'
	String get managerFeedback => 'Manager feedback';

	/// en: 'Feedback'
	String get sectionFeedback => 'Feedback';

	/// en: 'Employee'
	String get employee => 'Employee';

	/// en: 'Created'
	String get created => 'Created';

	/// en: 'Record'
	String get sectionRecord => 'Record';

	/// en: 'Appraisal'
	String get title => 'Appraisal';

	/// en: 'Loading appraisal'
	String get loadingLabel => 'Loading appraisal';
}

// Path: hr.payrolls.status
class Translations$hr$payrolls$status$en {
	Translations$hr$payrolls$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'Approved'
	String get approved => 'Approved';

	/// en: 'Paid'
	String get paid => 'Paid';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.payrolls.details
class Translations$hr$payrolls$details$en {
	Translations$hr$payrolls$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Period'
	String get period => 'Period';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Payment'
	String get payment => 'Payment';

	/// en: 'Payroll'
	String get sectionPayroll => 'Payroll';

	/// en: 'Base salary'
	String get baseSalary => 'Base salary';

	/// en: 'Allowances'
	String get allowances => 'Allowances';

	/// en: 'Deductions'
	String get deductions => 'Deductions';

	/// en: 'Net pay'
	String get netPay => 'Net pay';

	/// en: 'Amounts'
	String get sectionAmounts => 'Amounts';

	/// en: 'Employee'
	String get employee => 'Employee';

	/// en: 'Created'
	String get created => 'Created';

	/// en: 'Record'
	String get sectionRecord => 'Record';

	/// en: 'Payroll'
	String get title => 'Payroll';

	/// en: 'Loading payroll'
	String get loadingLabel => 'Loading payroll';
}

// Path: hr.leave.scope
class Translations$hr$leave$scope$en {
	Translations$hr$leave$scope$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get all => 'All';

	/// en: 'Mine'
	String get mine => 'Mine';

	/// en: 'To review'
	String get review => 'To review';
}

// Path: hr.leave.balances
class Translations$hr$leave$balances$en {
	Translations$hr$leave$balances$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Leave balances'
	String get title => 'Leave balances';

	/// en: 'Leave balances'
	String get openTooltip => 'Leave balances';

	/// en: 'No balances'
	String get emptyTitle => 'No balances';

	/// en: 'Leave types with a balance will show up here.'
	String get emptyMessage => 'Leave types with a balance will show up here.';

	/// en: 'Loading balances'
	String get loadingLabel => 'Loading balances';

	/// en: 'No limit'
	String get noLimit => 'No limit';

	/// en: 'Allocated'
	String get allocated => 'Allocated';

	/// en: 'Used'
	String get used => 'Used';

	/// en: 'Pending'
	String get pending => 'Pending';

	/// en: 'Remaining'
	String get remaining => 'Remaining';

	/// en: 'Valid {from} – {to}'
	String validity({required Object from, required Object to}) => 'Valid ${from} – ${to}';

	/// en: 'days'
	String get unitDays => 'days';

	/// en: 'hours'
	String get unitHours => 'hours';

	/// en: '{value} {unit}'
	String amount({required Object value, required Object unit}) => '${value} ${unit}';
}

// Path: hr.leave.form
class Translations$hr$leave$form$en {
	Translations$hr$leave$form$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New leave request'
	String get title => 'New leave request';

	/// en: 'New request'
	String get newRequest => 'New request';

	/// en: 'Leave type'
	String get type => 'Leave type';

	/// en: 'From'
	String get from => 'From';

	/// en: 'From'
	String get fromLabel => 'From';

	/// en: 'To'
	String get toLabel => 'To';

	/// en: 'Hours requested'
	String get hours => 'Hours requested';

	/// en: 'e.g. 2'
	String get hoursHint => 'e.g. 2';

	/// en: 'Enter the number of hours.'
	String get hoursInvalid => 'Enter the number of hours.';

	/// en: 'Comment (optional)'
	String get comment => 'Comment (optional)';

	/// en: 'Save as draft'
	String get saveDraft => 'Save as draft';

	/// en: 'Submit request'
	String get submit => 'Submit request';

	/// en: 'Couldn't load leave types.'
	String get typesError => 'Couldn\'t load leave types.';

	/// en: 'No leave types are available.'
	String get noTypes => 'No leave types are available.';

	/// en: 'Request saved'
	String get created => 'Request saved';

	/// en: 'Request submitted'
	String get submitted => 'Request submitted';
}

// Path: hr.leave.preview
class Translations$hr$leave$preview$en {
	Translations$hr$leave$preview$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'What this request counts'
	String get title => 'What this request counts';

	/// en: 'Counted'
	String get counted => 'Counted';

	/// en: 'Weekend days'
	String get weekends => 'Weekend days';

	/// en: 'Public holidays'
	String get holidays => 'Public holidays';

	/// en: 'Requested'
	String get requested => 'Requested';

	/// en: 'Balance left'
	String get balance => 'Balance left';

	/// en: 'You have enough balance.'
	String get enough => 'You have enough balance.';

	/// en: 'Not enough balance for this request.'
	String get notEnough => 'Not enough balance for this request.';

	/// en: 'These dates overlap another request.'
	String get overlaps => 'These dates overlap another request.';

	/// en: 'Couldn't preview this request.'
	String get error => 'Couldn\'t preview this request.';

	/// en: 'Pick a type and both dates to see how this request counts.'
	String get pick => 'Pick a type and both dates to see how this request counts.';
}

// Path: hr.leave.actions
class Translations$hr$leave$actions$en {
	Translations$hr$leave$actions$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Submit'
	String get submit => 'Submit';

	/// en: 'Approve'
	String get approve => 'Approve';

	/// en: 'Refuse'
	String get refuse => 'Refuse';

	/// en: 'Cancel request'
	String get cancel => 'Cancel request';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Submit this request?'
	String get submitTitle => 'Submit this request?';

	/// en: 'It will be sent to the approver.'
	String get submitMessage => 'It will be sent to the approver.';

	/// en: 'Approve this request?'
	String get approveTitle => 'Approve this request?';

	/// en: 'Refuse this request?'
	String get refuseTitle => 'Refuse this request?';

	/// en: 'Cancel this request?'
	String get cancelTitle => 'Cancel this request?';

	/// en: 'The request will be cancelled.'
	String get cancelMessage => 'The request will be cancelled.';

	/// en: 'Delete this draft?'
	String get deleteTitle => 'Delete this draft?';

	/// en: 'This draft will be removed for good.'
	String get deleteMessage => 'This draft will be removed for good.';

	/// en: 'Comment (optional)'
	String get commentLabel => 'Comment (optional)';

	/// en: 'Keep it'
	String get back => 'Keep it';

	/// en: 'Request submitted'
	String get doneSubmit => 'Request submitted';

	/// en: 'Request approved'
	String get doneApprove => 'Request approved';

	/// en: 'Request refused'
	String get doneRefuse => 'Request refused';

	/// en: 'Request cancelled'
	String get doneCancel => 'Request cancelled';

	/// en: 'Draft deleted'
	String get doneDelete => 'Draft deleted';
}

// Path: hr.leave.status
class Translations$hr$leave$status$en {
	Translations$hr$leave$status$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Draft'
	String get draft => 'Draft';

	/// en: 'Submitted'
	String get submitted => 'Submitted';

	/// en: 'Approved'
	String get approved => 'Approved';

	/// en: 'Refused'
	String get refused => 'Refused';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Unknown'
	String get unknown => 'Unknown';
}

// Path: hr.leave.chips
class Translations$hr$leave$chips$en {
	Translations$hr$leave$chips$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'From {date}'
	String dateFrom({required Object date}) => 'From ${date}';

	/// en: 'Until {date}'
	String dateTo({required Object date}) => 'Until ${date}';
}

// Path: hr.leave.filter
class Translations$hr$leave$filter$en {
	Translations$hr$leave$filter$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'From'
	String get dateFrom => 'From';

	/// en: 'Until'
	String get dateTo => 'Until';

	/// en: 'Filter leave requests'
	String get title => 'Filter leave requests';
}

// Path: hr.leave.details
class Translations$hr$leave$details$en {
	Translations$hr$leave$details$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Leave type'
	String get type => 'Leave type';

	/// en: 'Period'
	String get period => 'Period';

	/// en: 'Amount'
	String get amount => 'Amount';

	/// en: 'Status'
	String get status => 'Status';

	/// en: 'Request'
	String get sectionRequest => 'Request';

	/// en: 'Approver'
	String get approver => 'Approver';

	/// en: 'Employee comment'
	String get employeeComment => 'Employee comment';

	/// en: 'Reviewer comment'
	String get reviewerComment => 'Reviewer comment';

	/// en: 'Review'
	String get sectionReview => 'Review';

	/// en: 'Employee'
	String get employee => 'Employee';

	/// en: 'Created'
	String get created => 'Created';

	/// en: 'Last updated'
	String get updated => 'Last updated';

	/// en: 'Record'
	String get sectionRecord => 'Record';

	/// en: 'Leave request'
	String get title => 'Leave request';

	/// en: 'Loading leave request'
	String get loadingLabel => 'Loading leave request';
}

// Path: crm.crmOpportunities.detail.tabs
class Translations$crm$crmOpportunities$detail$tabs$en {
	Translations$crm$crmOpportunities$detail$tabs$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Overview'
	String get overview => 'Overview';

	/// en: 'Contacts'
	String get contacts => 'Contacts';

	/// en: 'Interactions'
	String get interactions => 'Interactions';

	/// en: 'Notes'
	String get notes => 'Notes';
}

// Path: crm.crmOpportunities.detail.facts
class Translations$crm$crmOpportunities$detail$facts$en {
	Translations$crm$crmOpportunities$detail$facts$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Created'
	String get created => 'Created';

	/// en: 'Expected close'
	String get expectedClose => 'Expected close';

	/// en: 'Closed'
	String get closedAt => 'Closed';

	/// en: 'Owner'
	String get owner => 'Owner';

	/// en: 'Lead source'
	String get leadSource => 'Lead source';

	/// en: 'Customer code'
	String get customerCode => 'Customer code';

	/// en: 'Company'
	String get company => 'Company';

	/// en: 'Address'
	String get address => 'Address';

	/// en: 'Phone'
	String get phone => 'Phone';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Stage'
	String get stage => 'Stage';

	/// en: 'Probability'
	String get probability => 'Probability';
}

// Path: crm.crmOpportunities.detail.contacts
class Translations$crm$crmOpportunities$detail$contacts$en {
	Translations$crm$crmOpportunities$detail$contacts$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Primary'
	String get primary => 'Primary';

	/// en: 'No contacts'
	String get empty => 'No contacts';
}

// Path: crm.crmOpportunities.detail.logIt
class Translations$crm$crmOpportunities$detail$logIt$en {
	Translations$crm$crmOpportunities$detail$logIt$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Log this call?'
	String get callTitle => 'Log this call?';

	/// en: 'Log this email?'
	String get emailTitle => 'Log this email?';

	/// en: 'Log this interaction under this opportunity?'
	String get body => 'Log this interaction under this opportunity?';

	/// en: 'Log it'
	String get log => 'Log it';

	/// en: 'Not now'
	String get notNow => 'Not now';
}

// Path: hr.employees.details.related
class Translations$hr$employees$details$related$en {
	Translations$hr$employees$details$related$en._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Attendance'
	String get attendance => 'Attendance';

	/// en: 'Skills'
	String get skills => 'Skills';

	/// en: 'Contracts'
	String get contracts => 'Contracts';

	/// en: 'Documents'
	String get documents => 'Documents';

	/// en: 'Career history'
	String get history => 'Career history';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.title' => 'Orbit',
			'app.homePlaceholder.title' => 'Home (Placeholder)',
			'app.homePlaceholder.body' => 'Home screen not yet implemented',
			'app.a11y.showPassword' => 'Show password',
			'app.a11y.hidePassword' => 'Hide password',
			'home.title' => 'Home',
			'errors.offline' => 'You\'re offline. Check your internet connection and try again.',
			'errors.unreachable' => 'We couldn\'t reach the server. Please try again in a moment.',
			'errors.timeout' => 'The server is taking too long to respond. Please try again.',
			'errors.certificate' => 'We couldn\'t make a secure connection. Check your network and your device\'s date and time, then try again.',
			'errors.cancelled' => 'The request was cancelled.',
			'errors.unauthorized' => 'We couldn\'t verify your identity. Please sign in again.',
			'errors.sessionExpired' => 'Your session has expired. Please sign in again.',
			'errors.invalidCredentials' => 'Your email or password is incorrect. Please check them and try again.',
			'errors.forbidden' => 'You don\'t have permission to do this.',
			'errors.notFound' => 'We couldn\'t find what you were looking for.',
			'errors.gone' => 'This is no longer available.',
			'errors.validation' => 'Please check the highlighted fields and try again.',
			'errors.rateLimit' => 'Too many attempts. Please wait a moment and try again.',
			'errors.rateLimitWait' => ({required Object wait}) => 'Too many attempts. Please try again in ${wait}.',
			'errors.waitSeconds' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 second', other: '${n} seconds', ), 
			'errors.waitMinutes' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 minute', other: '${n} minutes', ), 
			'errors.request' => 'We couldn\'t complete your request. Please try again.',
			'errors.request400' => 'We couldn\'t process your request. Please check your input and try again.',
			'errors.request405' => 'This action isn\'t supported right now. Please update the app or contact support.',
			'errors.request409' => 'This conflicts with existing data. Refresh and try again.',
			'errors.request413' => 'The file or data you\'re sending is too large.',
			'errors.request423' => 'This item is locked right now. Please try again later.',
			'errors.request451' => 'This content isn\'t available in your region.',
			'errors.server' => 'Something went wrong on our side. Please try again later.',
			'errors.server502' => 'Our servers are having trouble responding. Please try again shortly.',
			'errors.server503' => 'The service is temporarily unavailable. Please try again soon.',
			'errors.server503Wait' => ({required Object wait}) => 'The service is temporarily unavailable. Please try again in ${wait}.',
			'errors.parsing' => 'We received unexpected data from the server. Please try again.',
			'errors.cache' => 'We couldn\'t read the saved data on your device.',
			'errors.storage' => 'We couldn\'t access secure data on your device. Please sign in again.',
			'errors.unknown' => 'Something unexpected happened. Please try again.',
			'validators.required' => 'This field is required.',
			'validators.email' => 'Enter a valid email address.',
			'validators.passwordLength' => 'Password must be at least 8 characters.',
			'validators.passwordUppercase' => 'Password must contain an uppercase letter.',
			'validators.passwordLowercase' => 'Password must contain a lowercase letter.',
			'validators.passwordDigit' => 'Password must contain a digit.',
			'validators.passwordSpecial' => 'Password must contain a special character.',
			'validators.passwordMismatch' => 'Passwords do not match.',
			'validators.name' => 'Use letters only. Spaces, numbers, and symbols aren\'t allowed.',
			'validators.phone' => 'Enter a valid phone number.',
			'validators.numeric' => 'Enter numbers only.',
			'splash.tagline' => 'Every project. Every team. One orbit.',
			'splash.taglineWords.0' => 'Every',
			'splash.taglineWords.1' => 'project.',
			'splash.taglineWords.2' => 'Every',
			'splash.taglineWords.3' => 'team.',
			'splash.taglineWords.4' => 'One',
			'splash.taglineWords.5' => 'orbit.',
			'splash.modules.projects' => 'Projects',
			'splash.modules.people' => 'People',
			'splash.modules.finance' => 'Finance',
			'splash.modules.clients' => 'Clients',
			'splash.modules.insights' => 'Insights',
			'splash.accessibilityLabel' => 'Orbit startup screen. Five modules orbit the logo and converge into one unified system. Every project. Every team. One orbit.',
			'onboarding.skip' => 'Skip',
			'onboarding.next' => 'Next',
			'onboarding.back' => 'Back',
			'onboarding.getStarted' => 'Get started',
			'onboarding.illustration.profitNumber' => ({required Object amount}) => 'EGP ${amount}',
			'onboarding.slide1.headline' => 'Every project, always in view',
			'onboarding.slide1.body' => 'Track tasks, timelines, and budgets in real time, and catch delays before they grow.',
			'onboarding.slide2.headline' => 'Your team, right in your pocket',
			'onboarding.slide2.body' => 'Check in, request leave, and approve requests from anywhere, in seconds.',
			'onboarding.slide3.headline' => 'From closed deal to real profit',
			'onboarding.slide3.body' => 'Won deals become projects automatically, and costs follow the hours your team logs.',
			'onboarding.slide4.headline' => 'Decisions backed by live data',
			'onboarding.slide4.body' => 'Dashboards and early-warning alerts keep you one step ahead of project risk.',
			'onboarding.a11y.skipButton' => 'Skip onboarding',
			'onboarding.a11y.nextButton' => 'Go to next page',
			'onboarding.a11y.backButton' => 'Go to previous page',
			'onboarding.a11y.getStartedButton' => 'Complete onboarding and continue to login',
			'onboarding.a11y.pageIndicator' => ({required Object current, required Object total}) => 'Page ${current} of ${total}',
			'auth.login.title' => 'Welcome back',
			'auth.login.subtitle' => 'Sign in to pick up where your team left off.',
			'auth.login.emailLabel' => 'Work email',
			'auth.login.emailHint' => 'you@company.com',
			'auth.login.passwordLabel' => 'Password',
			'auth.login.submit' => 'Sign in',
			'auth.login.noAccount' => 'New to Orbit?',
			'auth.login.createAccount' => 'Create an account',
			'auth.login.errorTitle' => 'Couldn\'t sign you in',
			'auth.login.orDivider' => 'or',
			'auth.login.googleSignIn' => 'Continue with Google',
			'auth.login.googleSignInLoading' => 'Signing in…',
			'auth.login.googleSignInError' => 'Couldn\'t sign you in with Google',
			'auth.login.a11y.submit' => 'Sign in to your account',
			'auth.login.a11y.googleSignIn' => 'Sign in with your Google account',
			'auth.signup.title' => 'Create your account',
			'auth.signup.subtitle' => 'Tell us who you are. Your team will take it from there.',
			'auth.signup.firstNameLabel' => 'First name',
			'auth.signup.lastNameLabel' => 'Last name',
			'auth.signup.workEmailLabel' => 'Work email',
			'auth.signup.workEmailHint' => 'you@company.com',
			'auth.signup.passwordLabel' => 'Password',
			'auth.signup.confirmPasswordLabel' => 'Confirm password',
			'auth.signup.submit' => 'Create account',
			'auth.signup.haveAccount' => 'Already have an account?',
			'auth.signup.signIn' => 'Sign in',
			'auth.signup.errorTitle' => 'Couldn\'t create your account',
			'auth.signup.checklistTitle' => 'Your password needs',
			'auth.signup.strengthLabel' => 'Password strength',
			'auth.signup.requirements.minLength' => ({required Object n}) => 'At least ${n} characters',
			'auth.signup.requirements.uppercase' => 'One uppercase letter',
			'auth.signup.requirements.lowercase' => 'One lowercase letter',
			'auth.signup.requirements.digit' => 'One number',
			'auth.signup.requirements.special' => 'One special character',
			'auth.signup.strength.weak' => 'Weak',
			'auth.signup.strength.fair' => 'Fair',
			'auth.signup.strength.good' => 'Good',
			'auth.signup.strength.strong' => 'Strong',
			'auth.signup.a11y.submit' => 'Create your account',
			'auth.signup.a11y.ruleMet' => 'Met',
			'auth.signup.a11y.ruleNotMet' => 'Not met yet',
			'auth.pending.title' => 'Your account is on its way',
			'auth.pending.subtitle' => 'An admin needs to approve your request before you can sign in.',
			'auth.pending.emailLabel' => 'Work email',
			'auth.pending.registeredWithGoogle' => 'Registered with Google',
			'auth.pending.statusLabel' => 'Approval status',
			'auth.pending.statuses.pending' => 'Pending approval',
			'auth.pending.statuses.approved' => 'Approved',
			'auth.pending.statuses.rejected' => 'Not approved',
			'auth.pending.statuses.unknown' => 'Under review',
			'auth.pending.lastCheckedNever' => 'Last checked: never',
			'auth.pending.lastCheckedAt' => ({required Object time}) => 'Last checked: ${time}',
			'auth.pending.checkStatus' => 'Check status',
			'auth.pending.cooldown' => 'You can check again in a moment.',
			'auth.pending.unchanged' => 'No change yet. Your request is still under review.',
			'auth.pending.errorTitle' => 'Couldn\'t check your status',
			'auth.pending.greeting' => ({required Object name}) => 'Hi, ${name}',
			'auth.pending.stepper.submitted' => 'Submitted',
			'auth.pending.stepper.review' => 'In review',
			'auth.pending.stepper.decision' => 'Decision',
			'auth.pending.moments.approved' => 'You\'re approved. Taking you to sign in.',
			'auth.pending.moments.rejected' => 'This request wasn\'t approved. Taking you back to sign up.',
			'auth.pending.a11y.hero' => 'Orbit approval status',
			'auth.pending.a11y.stepper' => 'Approval progress',
			'auth.pending.a11y.checkStatus' => 'Check your approval status',
			'crm.title' => 'CRM',
			'crm.tabs.dashboard' => 'Dashboard',
			'crm.tabs.opportunities' => 'Opportunities',
			'crm.tabs.interactions' => 'Interactions',
			'crm.dashboard.title' => 'Sales dashboard',
			'crm.dashboard.subtitle' => 'Live overview of your pipeline',
			'crm.dashboard.hero.openPipeline' => 'Open pipeline',
			'crm.dashboard.hero.opportunities' => ({required Object count}) => '${count} open opportunities',
			'crm.dashboard.hero.forecastCoverage' => 'Forecast coverage',
			'crm.dashboard.hero.weightedOfOpen' => 'Weighted forecast vs open pipeline',
			'crm.dashboard.kpi.won' => 'Won revenue',
			'crm.dashboard.kpi.wonDeals' => ({required Object count}) => '${count} deals won',
			'crm.dashboard.kpi.weighted' => 'Weighted forecast',
			'crm.dashboard.kpi.weightedHint' => 'Adjusted by probability',
			'crm.dashboard.kpi.avgDeal' => 'Avg. open deal',
			'crm.dashboard.kpi.avgDealHint' => 'Per open opportunity',
			'crm.dashboard.kpi.pastDue' => 'Past close date',
			'crm.dashboard.kpi.pastDueHint' => 'Open deals overdue',
			'crm.dashboard.kpi.pastDueClear' => 'All on schedule',
			'crm.dashboard.winRatio.title' => 'Win ratio',
			'crm.dashboard.winRatio.subtitle' => 'Won vs lost deals',
			'crm.dashboard.winRatio.won' => 'Won',
			'crm.dashboard.winRatio.lost' => 'Lost',
			'crm.dashboard.winRatio.closedDeals' => ({required Object count}) => '${count} closed deals',
			'crm.dashboard.winRatio.noClosed' => 'No closed deals yet',
			'crm.dashboard.pipeline.title' => 'Pipeline by stage',
			'crm.dashboard.pipeline.subtitle' => 'Where your open deals are',
			'crm.dashboard.pipeline.viewFunnel' => 'Funnel',
			'crm.dashboard.pipeline.viewDonut' => 'Donut',
			'crm.dashboard.pipeline.viewBars' => 'Bars',
			'crm.dashboard.pipeline.metricValue' => 'Value',
			'crm.dashboard.pipeline.metricCount' => 'Count',
			'crm.dashboard.pipeline.total' => 'Total',
			'crm.dashboard.pipeline.dealsCount' => ({required Object count}) => '${count} deals',
			'crm.dashboard.pipeline.empty' => 'No open deals in the pipeline',
			'crm.dashboard.closings.title' => 'Expected closings',
			'crm.dashboard.closings.subtitle' => 'Deals by expected close month',
			'crm.dashboard.closings.viewBars' => 'Bars',
			'crm.dashboard.closings.viewLine' => 'Trend',
			'crm.dashboard.closings.deal' => 'Deal value',
			'crm.dashboard.closings.weighted' => 'Weighted',
			'crm.dashboard.closings.bestMonth' => 'Best month',
			'crm.dashboard.closings.empty' => 'No expected closings',
			'crm.dashboard.team.title' => 'Sales team',
			'crm.dashboard.team.subtitle' => 'Ranked by won revenue',
			'crm.dashboard.team.wonDeals' => ({required Object count}) => '${count} won',
			'crm.dashboard.team.empty' => 'No won deals yet',
			'crm.dashboard.team.topPerformer' => 'Top performer',
			'crm.dashboard.empty.title' => 'Nothing to show yet',
			'crm.dashboard.empty.message' => 'Dashboard figures appear once your team has opportunities.',
			'crm.editor.titleAdd' => 'Log interaction',
			'crm.editor.titleEdit' => 'Edit interaction',
			'crm.editor.type' => 'Type',
			'crm.editor.subject' => 'Subject',
			'crm.editor.description' => 'Description',
			'crm.editor.date' => 'Date',
			'crm.editor.contactOptional' => 'Contact (optional)',
			'crm.editor.contactNone' => 'None',
			'crm.editor.typeCall' => 'Call',
			'crm.editor.typeEmail' => 'Email',
			'crm.editor.typeMeeting' => 'Meeting',
			'crm.editor.submit' => 'Save',
			'crm.editor.subjectRequired' => 'Subject is required',
			'crm.editor.dateRequired' => 'Date is required',
			'crm.editor.discardTitle' => 'Discard changes?',
			'crm.editor.discardBody' => 'You have unsaved changes. Discard them?',
			'crm.common.retry' => 'Retry',
			'crm.common.loading' => 'Loading…',
			'crm.common.clearFilters' => 'Clear filters',
			'crm.common.cancel' => 'Cancel',
			'crm.common.save' => 'Save',
			'crm.common.delete' => 'Delete',
			'crm.common.edit' => 'Edit',
			'crm.common.today' => 'Today',
			'crm.common.yesterday' => 'Yesterday',
			'crm.common.endOfList' => 'End of list',
			'crm.common.refreshFailedNotice' => 'Refresh failed — previous data kept',
			'crm.common.dismiss' => 'Dismiss',
			'crm.common.call' => 'Call',
			'crm.common.email' => 'Email',
			'crm.common.moreActions' => 'More actions',
			'crm.common.launchFailed' => ({required Object app}) => 'Couldn\'t launch ${app}. Try again later.',
			'crm.common.activeFilters' => ({required Object n}) => '${n} active filters',
			'crm.common.updated' => 'Updated',
			'crm.common.saved' => 'Saved',
			'crm.common.deleted' => 'Deleted',
			'crm.common.invalidId' => 'Invalid opportunity ID',
			'crm.common.back' => 'Back',
			'crm.common.notFound' => 'Not found',
			'crm.common.a11y.search' => 'Search',
			'crm.common.a11y.clearSearch' => 'Clear search',
			'crm.common.a11y.filterButton' => 'Filters',
			'crm.common.a11y.chipSelected' => 'Selected',
			'crm.crmOpportunities.searchHint' => 'Search opportunities by title',
			'crm.crmOpportunities.filterTitle' => 'Filter by stage',
			'crm.crmOpportunities.status.all' => 'All',
			'crm.crmOpportunities.status.open' => 'Open',
			'crm.crmOpportunities.status.won' => 'Won',
			'crm.crmOpportunities.status.lost' => 'Lost',
			'crm.crmOpportunities.stage.all' => 'All',
			'crm.crmOpportunities.stage.lead' => 'Lead',
			'crm.crmOpportunities.stage.qualified' => 'Qualified',
			'crm.crmOpportunities.stage.proposal' => 'Proposal',
			'crm.crmOpportunities.stage.negotiation' => 'Negotiation',
			'crm.crmOpportunities.stage.closed' => 'Closed',
			'crm.crmOpportunities.card.overdue' => 'Overdue',
			'crm.crmOpportunities.card.valueA11y' => 'Estimated value',
			'crm.crmOpportunities.card.probabilityA11y' => 'Probability',
			'crm.crmOpportunities.listEmpty' => 'No opportunities',
			'crm.crmOpportunities.listNoResults' => 'No opportunities match your filters',
			'crm.crmOpportunities.listOpportunityCountOne' => '1 opportunity',
			'crm.crmOpportunities.listOpportunityCountOther' => ({required Object n}) => '${n} opportunities',
			'crm.crmOpportunities.loadingOpportunities' => 'Loading opportunities.',
			'crm.crmOpportunities.loadingOpportunityDetail' => 'Loading opportunity.',
			'crm.crmOpportunities.detail.tabs.overview' => 'Overview',
			'crm.crmOpportunities.detail.tabs.contacts' => 'Contacts',
			'crm.crmOpportunities.detail.tabs.interactions' => 'Interactions',
			'crm.crmOpportunities.detail.tabs.notes' => 'Notes',
			'crm.crmOpportunities.detail.statusOpen' => 'Open',
			'crm.crmOpportunities.detail.statusWon' => 'Won',
			'crm.crmOpportunities.detail.statusLost' => 'Lost',
			'crm.crmOpportunities.detail.lostReasonEmpty' => 'No reason recorded',
			'crm.crmOpportunities.detail.facts.created' => 'Created',
			'crm.crmOpportunities.detail.facts.expectedClose' => 'Expected close',
			'crm.crmOpportunities.detail.facts.closedAt' => 'Closed',
			'crm.crmOpportunities.detail.facts.owner' => 'Owner',
			'crm.crmOpportunities.detail.facts.leadSource' => 'Lead source',
			'crm.crmOpportunities.detail.facts.customerCode' => 'Customer code',
			'crm.crmOpportunities.detail.facts.company' => 'Company',
			'crm.crmOpportunities.detail.facts.address' => 'Address',
			'crm.crmOpportunities.detail.facts.phone' => 'Phone',
			'crm.crmOpportunities.detail.facts.email' => 'Email',
			'crm.crmOpportunities.detail.facts.stage' => 'Stage',
			'crm.crmOpportunities.detail.facts.probability' => 'Probability',
			'crm.crmOpportunities.detail.contacts.primary' => 'Primary',
			'crm.crmOpportunities.detail.contacts.empty' => 'No contacts',
			'crm.crmOpportunities.detail.contactsEmpty' => 'No contacts for this customer',
			'crm.crmOpportunities.detail.interactionsEmpty' => 'No interactions logged',
			'crm.crmOpportunities.detail.notesEmpty' => 'No notes yet',
			'crm.crmOpportunities.detail.logIt.callTitle' => 'Log this call?',
			'crm.crmOpportunities.detail.logIt.emailTitle' => 'Log this email?',
			'crm.crmOpportunities.detail.logIt.body' => 'Log this interaction under this opportunity?',
			'crm.crmOpportunities.detail.logIt.log' => 'Log it',
			'crm.crmOpportunities.detail.logIt.notNow' => 'Not now',
			'crm.crmInteractions.searchHint' => 'Search interactions by subject or description',
			'crm.crmInteractions.type.all' => 'All',
			'crm.crmInteractions.type.call' => 'Call',
			'crm.crmInteractions.type.email' => 'Email',
			'crm.crmInteractions.type.meeting' => 'Meeting',
			'crm.crmInteractions.item.noDescription' => 'No description',
			'crm.crmInteractions.item.openOpportunity' => 'Opportunity',
			'crm.crmInteractions.feedEmpty' => 'No interactions',
			'crm.crmInteractions.feedEmptyMessage' => 'Interactions you add will appear here.',
			'crm.crmInteractions.feedNoResults' => 'No interactions match your filters',
			'crm.crmInteractions.loading' => 'Loading interactions…',
			'crm.crmInteractions.edit' => 'Edit',
			'crm.crmInteractions.delete' => 'Delete',
			'crm.crmInteractions.interactionsEmpty' => 'No interactions logged',
			'crm.crmInteractions.deleteConfirm.title' => 'Delete interaction?',
			'crm.crmInteractions.deleteConfirm.body' => 'This interaction will be removed permanently.',
			'crm.crmNotes.threadTitle' => 'Notes',
			'crm.crmNotes.countOne' => '1 note',
			'crm.crmNotes.countOther' => ({required Object n}) => '${n} notes',
			'crm.crmNotes.loading' => 'Loading notes…',
			'crm.crmNotes.emptyMessage' => 'Notes you add for this customer will appear here.',
			'crm.crmNotes.composerLabel' => 'Note',
			'crm.crmNotes.composerHint' => 'Add a note…',
			'crm.crmNotes.send' => 'Send',
			'crm.crmNotes.sendA11y' => 'Send note',
			'crm.crmNotes.sending' => 'Sending note',
			'crm.crmNotes.sent' => 'Note sent',
			'crm.crmNotes.sendFailed' => 'Couldn\'t send the note. Try again.',
			'crm.crmNotes.showMore' => 'Show more',
			'crm.crmNotes.showLess' => 'Show less',
			'crm.crmNotes.discard' => 'Discard',
			'crm.crmNotes.moreActions' => 'Note actions',
			'crm.crmNotes.timestampA11y' => ({required Object relative, required Object date}) => '${relative}, ${date}',
			'crm.crmNotes.refreshFailed' => 'Couldn\'t refresh notes. Showing the last loaded notes.',
			'crm.crmNotes.empty' => 'No notes yet',
			'crm.crmNotes.edit' => 'Edit note',
			'crm.crmNotes.delete' => 'Delete note',
			'crm.crmNotes.deleteConfirm.title' => 'Delete note?',
			'crm.crmNotes.deleteConfirm.body' => 'This note will be removed permanently.',
			'crm.crmNotes.relative.now' => 'Just now',
			'crm.crmNotes.relative.minuteAgo' => '1 minute ago',
			'crm.crmNotes.relative.minutesAgo' => ({required Object n}) => '${n} minutes ago',
			'crm.crmNotes.relative.hourAgo' => '1 hour ago',
			'crm.crmNotes.relative.hoursAgo' => ({required Object n}) => '${n} hours ago',
			'crm.crmNotes.relative.dayAgo' => '1 day ago',
			'crm.crmNotes.relative.daysAgo' => ({required Object n}) => '${n} days ago',
			'hr.title' => 'HR',
			'hr.common.searchClear' => 'Clear search',
			'hr.common.filtersButton' => 'Filters',
			'hr.common.filtersActive' => ({required Object count}) => 'Filters, ${count} active',
			'hr.common.all' => 'All',
			'hr.common.clearAll' => 'Clear all',
			'hr.common.removeFilter' => 'Remove filter',
			'hr.common.applyFilters' => 'Show results',
			'hr.common.resetFilters' => 'Reset',
			'hr.common.retry' => 'Retry',
			'hr.common.loading' => 'Loading',
			'hr.common.clearFilters' => 'Clear filters',
			'hr.common.filteredEmptyTitle' => 'No matches',
			'hr.common.filteredEmptyMessage' => 'Nothing fits your search or filters. Try removing one of them.',
			'hr.common.clearDate' => 'Clear date',
			'hr.common.copied' => 'Copied to clipboard',
			'hr.common.show' => 'Show',
			'hr.common.hide' => 'Hide',
			'hr.common.notProvided' => 'Not provided',
			'hr.common.unknown' => 'Unknown',
			'hr.common.notFound' => 'Not found',
			'hr.common.invalidId' => 'This link isn\'t valid.',
			'hr.common.back' => 'Back',
			'hr.common.employeeChip' => ({required Object name}) => 'Employee: ${name}',
			'hr.common.employeeFallback' => ({required Object id}) => 'Employee #${id}',
			'hr.common.dash' => '—',
			'hr.common.viewEmployee' => 'View employee',
			'hr.hub.title' => 'Human resources',
			'hr.hub.employees.title' => 'Employees',
			'hr.hub.employees.description' => 'Directory, roles and employment details',
			'hr.hub.skillCategories.title' => 'Skill categories',
			'hr.hub.skillCategories.description' => 'How your team\'s skills are grouped',
			'hr.hub.skills.title' => 'Skills',
			'hr.hub.skills.description' => 'Every skill tracked across the company',
			'hr.hub.attendance.title' => 'Attendance',
			'hr.hub.attendance.description' => 'Check-ins, hours and absences by day',
			'hr.hub.employeeSkills.title' => 'Employee skills',
			'hr.hub.employeeSkills.description' => 'Who has which skill, and how well',
			'hr.hub.contracts.title' => 'Contracts',
			'hr.hub.contracts.description' => 'Employment contracts, terms and status',
			'hr.hub.documents.title' => 'Documents',
			'hr.hub.documents.description' => 'IDs, certificates and files, ready to download',
			'hr.hub.history.title' => 'Career history',
			'hr.hub.history.description' => 'Promotions, transfers and other changes',
			'hr.hub.workSchedules.title' => 'Work schedules',
			'hr.hub.workSchedules.description' => 'Weekly working hours and daily shifts',
			'hr.hub.publicHolidays.title' => 'Public holidays',
			'hr.hub.publicHolidays.description' => 'Official days off, one-off and yearly',
			'hr.hub.departments.title' => 'Departments',
			'hr.hub.departments.description' => 'Company structure and department managers',
			'hr.hub.jobPositions.title' => 'Job positions',
			'hr.hub.jobPositions.description' => 'Roles and how many people each needs',
			'hr.hub.recruitmentJobs.title' => 'Recruitment jobs',
			'hr.hub.recruitmentJobs.description' => 'Open positions you are hiring for',
			'hr.hub.applicants.title' => 'Applicants',
			'hr.hub.applicants.description' => 'Candidates and where they are in hiring',
			'hr.hub.appraisals.title' => 'Appraisals',
			'hr.hub.appraisals.description' => 'Performance reviews and ratings',
			'hr.hub.payrolls.title' => 'Payrolls',
			'hr.hub.payrolls.description' => 'Monthly pay records and their status',
			'hr.hub.leave.title' => 'Leave requests',
			'hr.hub.leave.description' => 'Time-off requests, balances and approvals',
			'hr.employees.title' => 'Employees',
			'hr.employees.searchLabel' => ({required Object field}) => 'Search by ${field}',
			'hr.employees.searchBy' => 'Search by',
			'hr.employees.searchFields.firstName' => 'First name',
			'hr.employees.searchFields.lastName' => 'Last name',
			'hr.employees.searchFields.employeeCode' => 'Employee code',
			'hr.employees.searchFields.workEmail' => 'Work email',
			'hr.employees.searchFields.phone' => 'Phone',
			'hr.employees.searchFields.nationalId' => 'National ID',
			'hr.employees.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 employee', other: '${n} employees', ), 
			'hr.employees.emptyTitle' => 'No employees yet',
			'hr.employees.emptyMessage' => 'Employees you add will show up here.',
			'hr.employees.filter.title' => 'Filter employees',
			'hr.employees.filter.gender' => 'Gender',
			'hr.employees.filter.status' => 'Status',
			'hr.employees.filter.type' => 'Employment type',
			'hr.employees.filter.hireDate' => 'Hire date',
			'hr.employees.gender.male' => 'Male',
			'hr.employees.gender.female' => 'Female',
			'hr.employees.gender.unknown' => 'Not specified',
			'hr.employees.status.active' => 'Active',
			'hr.employees.status.onLeave' => 'On leave',
			'hr.employees.status.suspended' => 'Suspended',
			'hr.employees.status.terminated' => 'Terminated',
			'hr.employees.status.probation' => 'On probation',
			'hr.employees.status.unknown' => 'Unknown',
			'hr.employees.type.fullTime' => 'Full time',
			'hr.employees.type.partTime' => 'Part time',
			'hr.employees.type.contract' => 'Contract',
			'hr.employees.type.intern' => 'Intern',
			'hr.employees.type.unknown' => 'Unknown',
			'hr.employees.chips.search' => ({required Object field, required Object value}) => '${field}: ${value}',
			'hr.employees.chips.gender' => ({required Object value}) => 'Gender: ${value}',
			'hr.employees.chips.status' => ({required Object value}) => 'Status: ${value}',
			'hr.employees.chips.type' => ({required Object value}) => 'Type: ${value}',
			'hr.employees.chips.hireDate' => ({required Object date}) => 'Hired ${date}',
			'hr.employees.details.title' => 'Employee',
			'hr.employees.details.loadingLabel' => 'Loading employee',
			'hr.employees.details.sectionContact' => 'Contact',
			'hr.employees.details.sectionEmployment' => 'Employment',
			'hr.employees.details.sectionPersonal' => 'Personal',
			'hr.employees.details.workEmail' => 'Work email',
			'hr.employees.details.phone' => 'Phone',
			'hr.employees.details.employeeCode' => 'Employee code',
			'hr.employees.details.role' => 'Role',
			'hr.employees.details.status' => 'Status',
			'hr.employees.details.type' => 'Employment type',
			'hr.employees.details.hireDate' => 'Hire date',
			'hr.employees.details.gender' => 'Gender',
			'hr.employees.details.nationalId' => 'National ID',
			'hr.employees.details.sectionRelated' => 'Related records',
			'hr.employees.details.related.attendance' => 'Attendance',
			'hr.employees.details.related.skills' => 'Skills',
			'hr.employees.details.related.contracts' => 'Contracts',
			'hr.employees.details.related.documents' => 'Documents',
			'hr.employees.details.related.history' => 'Career history',
			'hr.skillCategories.title' => 'Skill categories',
			'hr.skillCategories.searchLabel' => 'Search by name',
			'hr.skillCategories.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 category', other: '${n} categories', ), 
			'hr.skillCategories.emptyTitle' => 'No skill categories',
			'hr.skillCategories.emptyMessage' => 'Categories you add will show up here.',
			'hr.skillCategories.noDescription' => 'No description',
			'hr.skillCategories.chips.name' => ({required Object value}) => 'Name: ${value}',
			'hr.skillCategories.viewSkills' => ({required Object name}) => 'View skills in ${name}',
			'hr.skills.title' => 'Skills',
			'hr.skills.searchLabel' => 'Search by name',
			'hr.skills.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 skill', other: '${n} skills', ), 
			'hr.skills.emptyTitle' => 'No skills yet',
			'hr.skills.emptyMessage' => 'Skills you add will show up here.',
			'hr.skills.chips.name' => ({required Object value}) => 'Name: ${value}',
			'hr.skills.chips.category' => ({required Object name}) => 'Category: ${name}',
			'hr.skills.viewPeople' => ({required Object name}) => 'See who has ${name}',
			'hr.attendance.title' => 'Attendance',
			'hr.attendance.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 record', other: '${n} records', ), 
			'hr.attendance.emptyTitle' => 'No attendance records',
			'hr.attendance.emptyMessage' => 'Records for the selected day will show up here.',
			'hr.attendance.emptyAllMessage' => 'Attendance records will show up here.',
			'hr.attendance.noTime' => '—',
			'hr.attendance.duration' => ({required Object hours, required Object minutes}) => '${hours}h ${minutes}m',
			'hr.attendance.day.today' => 'Today',
			'hr.attendance.day.allDates' => 'All dates',
			'hr.attendance.day.previous' => 'Previous day',
			'hr.attendance.day.next' => 'Next day',
			'hr.attendance.day.pick' => 'Pick a day',
			'hr.attendance.card.checkIn' => 'In',
			'hr.attendance.card.checkOut' => 'Out',
			'hr.attendance.card.worked' => 'Worked',
			'hr.attendance.card.overtime' => 'Overtime',
			'hr.attendance.filter.title' => 'Filter attendance',
			'hr.attendance.filter.status' => 'Status',
			'hr.attendance.status.present' => 'Present',
			'hr.attendance.status.absent' => 'Absent',
			'hr.attendance.status.late' => 'Late',
			'hr.attendance.status.halfDay' => 'Half day',
			'hr.attendance.status.onLeave' => 'On leave',
			'hr.attendance.status.holiday' => 'Holiday',
			'hr.attendance.status.unknown' => 'Unknown',
			'hr.attendance.chips.status' => ({required Object value}) => 'Status: ${value}',
			'hr.employeeSkills.title' => 'Employee skills',
			'hr.employeeSkills.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 skill record', other: '${n} skill records', ), 
			'hr.employeeSkills.emptyTitle' => 'No employee skills yet',
			'hr.employeeSkills.emptyMessage' => 'Skills assigned to employees will show up here.',
			'hr.employeeSkills.years' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 year', other: '${n} years', ), 
			'hr.employeeSkills.filter.title' => 'Filter employee skills',
			'hr.employeeSkills.filter.level' => 'Level',
			'hr.employeeSkills.filter.years' => 'Years of experience',
			'hr.employeeSkills.filter.yearsHint' => 'Exact number of years',
			'hr.employeeSkills.filter.yearsAny' => 'Any',
			'hr.employeeSkills.filter.yearsDecrease' => 'Decrease years of experience',
			'hr.employeeSkills.filter.yearsIncrease' => 'Increase years of experience',
			'hr.employeeSkills.level.beginner' => 'Beginner',
			'hr.employeeSkills.level.intermediate' => 'Intermediate',
			'hr.employeeSkills.level.advanced' => 'Advanced',
			'hr.employeeSkills.level.expert' => 'Expert',
			'hr.employeeSkills.level.unknown' => 'Unknown',
			'hr.employeeSkills.chips.level' => ({required Object value}) => 'Level: ${value}',
			_ => null,
		} ?? switch (path) {
			'hr.employeeSkills.chips.years' => ({required Object years}) => 'Experience: ${years} years',
			'hr.employeeSkills.chips.skill' => ({required Object name}) => 'Skill: ${name}',
			'hr.contracts.title' => 'Contracts',
			'hr.contracts.searchLabel' => 'Search contracts',
			'hr.contracts.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 contract', other: '${n} contracts', ), 
			'hr.contracts.emptyTitle' => 'No contracts yet',
			'hr.contracts.emptyMessage' => 'Employment contracts will show up here.',
			'hr.contracts.openEnded' => 'Open-ended',
			'hr.contracts.period' => ({required Object start, required Object end}) => '${start} – ${end}',
			'hr.contracts.filter.title' => 'Filter contracts',
			'hr.contracts.filter.type' => 'Contract type',
			'hr.contracts.filter.status' => 'Status',
			'hr.contracts.filter.currency' => 'Currency',
			'hr.contracts.filter.startFrom' => 'Starts from',
			'hr.contracts.filter.startTo' => 'Starts until',
			'hr.contracts.filter.endFrom' => 'Ends from',
			'hr.contracts.filter.endTo' => 'Ends until',
			'hr.contracts.type.permanent' => 'Permanent',
			'hr.contracts.type.fixedTerm' => 'Fixed term',
			'hr.contracts.type.temporary' => 'Temporary',
			'hr.contracts.type.intern' => 'Intern',
			'hr.contracts.type.contractor' => 'Contractor',
			'hr.contracts.type.unknown' => 'Unknown',
			'hr.contracts.status.draft' => 'Draft',
			'hr.contracts.status.running' => 'Running',
			'hr.contracts.status.expired' => 'Expired',
			'hr.contracts.status.terminated' => 'Terminated',
			'hr.contracts.status.unknown' => 'Unknown',
			'hr.contracts.currency.egp' => 'EGP',
			'hr.contracts.currency.usd' => 'USD',
			'hr.contracts.currency.unknown' => 'Unknown',
			'hr.contracts.chips.search' => ({required Object value}) => 'Search: ${value}',
			'hr.contracts.chips.type' => ({required Object value}) => 'Type: ${value}',
			'hr.contracts.chips.status' => ({required Object value}) => 'Status: ${value}',
			'hr.contracts.chips.currency' => ({required Object value}) => 'Currency: ${value}',
			'hr.contracts.chips.startFrom' => ({required Object date}) => 'Starts from ${date}',
			'hr.contracts.chips.startTo' => ({required Object date}) => 'Starts until ${date}',
			'hr.contracts.chips.endFrom' => ({required Object date}) => 'Ends from ${date}',
			'hr.contracts.chips.endTo' => ({required Object date}) => 'Ends until ${date}',
			'hr.contracts.details.title' => 'Contract',
			'hr.contracts.details.loadingLabel' => 'Loading contract',
			'hr.contracts.details.sectionContract' => 'Contract',
			'hr.contracts.details.sectionPeriod' => 'Period',
			'hr.contracts.details.sectionCompensation' => 'Compensation',
			'hr.contracts.details.sectionRecord' => 'Record',
			'hr.contracts.details.number' => 'Contract number',
			'hr.contracts.details.type' => 'Type',
			'hr.contracts.details.status' => 'Status',
			'hr.contracts.details.position' => 'Position',
			'hr.contracts.details.schedule' => 'Schedule',
			'hr.contracts.details.startDate' => 'Start date',
			'hr.contracts.details.endDate' => 'End date',
			'hr.contracts.details.wage' => 'Wage',
			'hr.contracts.details.employee' => 'Employee',
			'hr.contracts.details.created' => 'Created',
			'hr.contracts.details.updated' => 'Last updated',
			'hr.documents.title' => 'Documents',
			'hr.documents.searchLabel' => 'Search documents',
			'hr.documents.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 document', other: '${n} documents', ), 
			'hr.documents.emptyTitle' => 'No documents yet',
			'hr.documents.emptyMessage' => 'Employee documents will show up here.',
			'hr.documents.uploadedBy' => ({required Object name}) => 'Uploaded by ${name}',
			'hr.documents.uploadedOn' => ({required Object date}) => 'Uploaded ${date}',
			'hr.documents.download' => 'Download',
			'hr.documents.cancelDownload' => 'Cancel download',
			'hr.documents.downloading' => 'Downloading',
			'hr.documents.expiry.expired' => 'Expired',
			'hr.documents.expiry.expiresSoon' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: 'Expires in 1 day', other: 'Expires in ${n} days', ), 
			'hr.documents.expiry.valid' => ({required Object date}) => 'Valid until ${date}',
			'hr.documents.expiry.none' => 'No expiry',
			'hr.documents.filter.title' => 'Filter documents',
			'hr.documents.filter.type' => 'Document type',
			'hr.documents.filter.expiryFrom' => 'Expires from',
			'hr.documents.filter.expiryTo' => 'Expires until',
			'hr.documents.type.nationalId' => 'National ID',
			'hr.documents.type.passport' => 'Passport',
			'hr.documents.type.contract' => 'Contract',
			'hr.documents.type.cv' => 'CV',
			'hr.documents.type.certificate' => 'Certificate',
			'hr.documents.type.other' => 'Other',
			'hr.documents.type.unknown' => 'Unknown',
			'hr.documents.chips.search' => ({required Object value}) => 'Search: ${value}',
			'hr.documents.chips.type' => ({required Object value}) => 'Type: ${value}',
			'hr.documents.chips.expiryFrom' => ({required Object date}) => 'Expires from ${date}',
			'hr.documents.chips.expiryTo' => ({required Object date}) => 'Expires until ${date}',
			'hr.documents.saved.title' => 'Document saved',
			'hr.documents.saved.body' => ({required Object name}) => '${name} is on this device.',
			'hr.documents.saved.open' => 'Open',
			'hr.documents.saved.share' => 'Share',
			'hr.documents.saved.done' => 'Done',
			'hr.documents.fileProblem.noAppToOpen' => 'No app can open this file. Try sharing it instead.',
			'hr.documents.fileProblem.fileNotFound' => 'The file is no longer on this device. Download it again.',
			'hr.documents.fileProblem.permissionDenied' => 'The file couldn\'t be opened. Try sharing it instead.',
			'hr.documents.fileProblem.openFailed' => 'The file couldn\'t be opened.',
			'hr.documents.fileProblem.shareUnavailable' => 'Sharing isn\'t available right now.',
			'hr.documents.details.title' => 'Document',
			'hr.documents.details.loadingLabel' => 'Loading document',
			'hr.documents.details.sectionDocument' => 'Document',
			'hr.documents.details.sectionValidity' => 'Validity',
			'hr.documents.details.sectionUpload' => 'Upload',
			'hr.documents.details.name' => 'Name',
			'hr.documents.details.type' => 'Type',
			'hr.documents.details.employee' => 'Employee',
			'hr.documents.details.expiryDate' => 'Expiry date',
			'hr.documents.details.uploadedBy' => 'Uploaded by',
			'hr.documents.details.uploadedAt' => 'Uploaded on',
			'hr.history.title' => 'Career history',
			'hr.history.searchLabel' => 'Search history',
			'hr.history.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 change', other: '${n} changes', ), 
			'hr.history.emptyTitle' => 'No history yet',
			'hr.history.emptyMessage' => 'Promotions, transfers and other changes will show up here.',
			'hr.history.change' => ({required Object previous, required Object next}) => '${previous} → ${next}',
			'hr.history.recordedBy' => ({required Object name}) => 'Recorded by ${name}',
			'hr.history.filter.title' => 'Filter history',
			'hr.history.filter.type' => 'Change type',
			'hr.history.filter.from' => 'Changed from',
			'hr.history.filter.to' => 'Changed until',
			'hr.history.type.promotion' => 'Promotion',
			'hr.history.type.transfer' => 'Transfer',
			'hr.history.type.salaryChange' => 'Salary change',
			'hr.history.type.statusChange' => 'Status change',
			'hr.history.type.positionChange' => 'Position change',
			'hr.history.type.other' => 'Other',
			'hr.history.type.unknown' => 'Unknown',
			'hr.history.chips.search' => ({required Object value}) => 'Search: ${value}',
			'hr.history.chips.type' => ({required Object value}) => 'Type: ${value}',
			'hr.history.chips.from' => ({required Object date}) => 'From ${date}',
			'hr.history.chips.to' => ({required Object date}) => 'Until ${date}',
			'hr.history.details.title' => 'History entry',
			'hr.history.details.loadingLabel' => 'Loading history entry',
			'hr.history.details.sectionChange' => 'Change',
			'hr.history.details.sectionRecord' => 'Record',
			'hr.history.details.type' => 'Change type',
			'hr.history.details.previous' => 'Previous value',
			'hr.history.details.next' => 'New value',
			'hr.history.details.notes' => 'Notes',
			'hr.history.details.date' => 'Change date',
			'hr.history.details.employee' => 'Employee',
			'hr.history.details.code' => 'Employee code',
			'hr.history.details.recordedBy' => 'Recorded by',
			'hr.history.details.recordedAt' => 'Recorded on',
			'hr.shell.tabs.dashboard' => 'Dashboard',
			'hr.shell.tabs.people' => 'People',
			'hr.shell.tabs.time' => 'Time',
			'hr.shell.tabs.talent' => 'Talent & pay',
			'hr.shell.people.title' => 'People & organisation',
			'hr.shell.people.subtitle' => 'Employees, contracts, documents and skills',
			'hr.shell.time.title' => 'Time & attendance',
			'hr.shell.time.subtitle' => 'Attendance, leave and working schedules',
			'hr.shell.talent.title' => 'Talent & payroll',
			'hr.shell.talent.subtitle' => 'Recruitment, appraisals and payroll',
			'hr.dashboard.title' => 'HR overview',
			'hr.dashboard.subtitle' => 'Headcount, attendance, payroll and hiring at a glance',
			'hr.dashboard.retry' => 'Try again',
			'hr.dashboard.dismiss' => 'Dismiss',
			'hr.dashboard.refreshFailedNotice' => 'Couldn\'t refresh the dashboard. Showing the last figures.',
			'hr.dashboard.empty.title' => 'Nothing to show yet',
			'hr.dashboard.empty.message' => 'Figures appear here once employees, attendance and payroll are recorded.',
			'hr.dashboard.filters.title' => 'Overview filters',
			'hr.dashboard.filters.period' => 'Period',
			'hr.dashboard.filters.months6' => '6 months',
			'hr.dashboard.filters.months12' => '12 months',
			'hr.dashboard.filters.branch' => 'Branch',
			'hr.dashboard.filters.allBranches' => 'All branches',
			'hr.dashboard.filters.summary' => ({required Object period, required Object branch}) => '${period} · ${branch}',
			'hr.dashboard.common.empty' => 'No data for this period.',
			'hr.dashboard.common.total' => 'Total',
			'hr.dashboard.common.unknown' => 'Not set',
			'hr.dashboard.common.others' => 'Others',
			'hr.dashboard.common.viewDonut' => 'Donut',
			'hr.dashboard.common.viewBars' => 'Bars',
			'hr.dashboard.common.viewLine' => 'Line',
			'hr.dashboard.common.viewList' => 'List',
			'hr.dashboard.common.viewFunnel' => 'Funnel',
			'hr.dashboard.common.viewRings' => 'Rings',
			'hr.dashboard.common.viewTable' => 'Table',
			'hr.dashboard.common.viewGrid' => 'Grid',
			'hr.dashboard.common.viewNet' => 'Net',
			'hr.dashboard.common.employeesCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} employee', other: '${n} employees', ), 
			'hr.dashboard.hero.headcount' => 'Total headcount',
			'hr.dashboard.hero.asOf' => ({required Object date}) => 'As of ${date}',
			'hr.dashboard.hero.deltaMonth' => ({required Object value}) => '${value} this month',
			'hr.dashboard.hero.attendanceToday' => 'Attendance today',
			'hr.dashboard.hero.noDelta' => 'No change data',
			'hr.dashboard.kpi.headcount' => 'Headcount',
			'hr.dashboard.kpi.attendance' => 'Attendance',
			'hr.dashboard.kpi.turnover' => 'Turnover',
			'hr.dashboard.kpi.payroll' => 'Payroll',
			'hr.dashboard.kpi.exits' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} exit', other: '${n} exits', ), 
			'hr.dashboard.kpi.checkedInHint' => ({required Object checkedIn, required Object total}) => '${checkedIn} of ${total} in',
			'hr.dashboard.kpi.deltaPoints' => ({required Object value}) => '${value} pts',
			'hr.dashboard.kpi.deltaPercent' => ({required Object value}) => '${value}%',
			'hr.dashboard.kpi.vsLastMonth' => 'vs last month',
			'hr.dashboard.kpi.payrollMonth' => ({required Object month}) => 'For ${month}',
			'hr.dashboard.trends.title' => 'KPI trends',
			'hr.dashboard.trends.subtitle' => 'Last months at a glance',
			'hr.dashboard.trends.metricHeadcount' => 'Headcount',
			'hr.dashboard.trends.metricAttendance' => 'Attendance',
			'hr.dashboard.trends.metricPayroll' => 'Payroll',
			'hr.dashboard.attendance.title' => 'Attendance',
			'hr.dashboard.attendance.subtitle' => ({required Object checkedIn, required Object total, required Object rate}) => '${checkedIn} of ${total} employees · ${rate}',
			'hr.dashboard.attendance.holidayNotice' => 'Public holiday: attendance isn\'t expected today.',
			'hr.dashboard.attendance.sectionToday' => 'Today',
			'hr.dashboard.attendance.sectionTrend' => 'Daily trend',
			'hr.dashboard.attendance.present' => 'Present',
			'hr.dashboard.attendance.late' => 'Late',
			'hr.dashboard.attendance.onLeave' => 'On leave',
			'hr.dashboard.attendance.absent' => 'Absent',
			'hr.dashboard.attendance.holiday' => 'Holiday',
			'hr.dashboard.attendance.rate' => 'Rate',
			'hr.dashboard.attention.title' => 'Needs attention',
			'hr.dashboard.attention.subtitle' => 'Items waiting for an action',
			'hr.dashboard.attention.allClear' => 'All clear',
			'hr.dashboard.attention.allClearMessage' => 'Nothing is waiting for your attention.',
			'hr.dashboard.attention.registrations' => 'Registration requests',
			'hr.dashboard.attention.documents' => 'Documents expiring',
			'hr.dashboard.attention.contracts' => 'Contracts ending',
			'hr.dashboard.attention.appraisals' => 'Appraisals in progress',
			'hr.dashboard.attention.payrolls' => 'Payroll drafts',
			'hr.dashboard.attention.total' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} item', other: '${n} items', ), 
			'hr.dashboard.hiresExits.title' => 'Hires & exits',
			'hr.dashboard.hiresExits.subtitle' => 'Monthly movement of the workforce',
			'hr.dashboard.hiresExits.hires' => 'Hires',
			'hr.dashboard.hiresExits.exits' => 'Exits',
			'hr.dashboard.hiresExits.net' => 'Net',
			'hr.dashboard.hiresExits.totalNet' => 'Net change',
			'hr.dashboard.workforce.title' => 'Workforce mix',
			'hr.dashboard.workforce.subtitle' => 'How the team is made up',
			'hr.dashboard.workforce.employmentType' => 'Employment',
			'hr.dashboard.workforce.gender' => 'Gender',
			'hr.dashboard.workforce.status' => 'Status',
			'hr.dashboard.workforce.branch' => 'Branch',
			'hr.dashboard.departments.title' => 'Headcount by department',
			'hr.dashboard.departments.subtitle' => 'Where people work',
			'hr.dashboard.payroll.title' => 'Payroll trend',
			'hr.dashboard.payroll.subtitle' => ({required Object currency}) => 'Monthly total in ${currency}',
			'hr.dashboard.payroll.current' => 'This month',
			'hr.dashboard.payroll.statusLabel' => 'Payslips this month',
			'hr.dashboard.payroll.draft' => 'Draft',
			'hr.dashboard.payroll.approved' => 'Approved',
			'hr.dashboard.payroll.paid' => 'Paid',
			'hr.dashboard.payroll.cancelled' => 'Cancelled',
			'hr.dashboard.payroll.statusCount' => ({required Object label, required Object count}) => '${label} · ${count}',
			'hr.dashboard.payroll.otherCurrencies' => 'Payroll in other currencies isn\'t included in these totals.',
			'hr.dashboard.pipeline.title' => 'Hiring pipeline',
			'hr.dashboard.pipeline.subtitle' => 'Open jobs and candidates by stage',
			'hr.dashboard.pipeline.openJobs' => 'Open jobs',
			'hr.dashboard.pipeline.openPositions' => 'Open positions',
			'hr.dashboard.pipeline.candidates' => 'Candidates',
			'hr.workSchedules.hoursPerWeek' => ({required Object value}) => '${value} h / week',
			'hr.workSchedules.employeesCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 employee', other: '${n} employees', ), 
			'hr.workSchedules.contractsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 contract', other: '${n} contracts', ), 
			'hr.workSchedules.noBreak' => 'No break',
			'hr.workSchedules.breakMinutes' => ({required Object n}) => '${n} min break',
			'hr.workSchedules.timeRange' => ({required Object start, required Object end}) => '${start} – ${end}',
			'hr.workSchedules.details.sectionDays' => 'Working days',
			'hr.workSchedules.details.noDays' => 'No working days are set.',
			'hr.workSchedules.details.name' => 'Name',
			'hr.workSchedules.details.timezone' => 'Timezone',
			'hr.workSchedules.details.hours' => 'Hours per week',
			'hr.workSchedules.details.status' => 'Status',
			'hr.workSchedules.details.sectionSchedule' => 'Schedule',
			'hr.workSchedules.details.employees' => 'Employees',
			'hr.workSchedules.details.contracts' => 'Contracts',
			'hr.workSchedules.details.sectionUsage' => 'In use by',
			'hr.workSchedules.details.title' => 'Work schedule',
			'hr.workSchedules.details.loadingLabel' => 'Loading work schedule',
			'hr.workSchedules.days.saturday' => 'Saturday',
			'hr.workSchedules.days.sunday' => 'Sunday',
			'hr.workSchedules.days.monday' => 'Monday',
			'hr.workSchedules.days.tuesday' => 'Tuesday',
			'hr.workSchedules.days.wednesday' => 'Wednesday',
			'hr.workSchedules.days.thursday' => 'Thursday',
			'hr.workSchedules.days.friday' => 'Friday',
			'hr.workSchedules.days.unknown' => 'Unknown',
			'hr.workSchedules.status.active' => 'Active',
			'hr.workSchedules.status.inactive' => 'Inactive',
			'hr.workSchedules.quickActive' => 'Active',
			'hr.workSchedules.quickInactive' => 'Inactive',
			'hr.workSchedules.title' => 'Work schedules',
			'hr.workSchedules.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 work schedule', other: '${n} work schedules', ), 
			'hr.workSchedules.emptyTitle' => 'No work schedules yet',
			'hr.workSchedules.emptyMessage' => 'Working schedules will show up here.',
			'hr.workSchedules.searchLabel' => 'Search work schedules',
			'hr.publicHolidays.type.recurring' => 'Recurring',
			'hr.publicHolidays.type.oneOff' => 'One-off',
			'hr.publicHolidays.sameDate' => 'Same date',
			'hr.publicHolidays.yearView.title' => 'Holidays by year',
			'hr.publicHolidays.yearView.previous' => 'Previous year',
			'hr.publicHolidays.yearView.next' => 'Next year',
			'hr.publicHolidays.yearView.emptyTitle' => 'No holidays this year',
			'hr.publicHolidays.yearView.emptyMessage' => 'Nothing is set for this year.',
			'hr.publicHolidays.yearView.openTooltip' => 'View by year',
			'hr.publicHolidays.yearView.loadingLabel' => 'Loading holidays',
			'hr.publicHolidays.chips.recurring' => ({required Object value}) => 'Type: ${value}',
			'hr.publicHolidays.chips.dateFrom' => ({required Object date}) => 'From ${date}',
			'hr.publicHolidays.chips.dateTo' => ({required Object date}) => 'Until ${date}',
			'hr.publicHolidays.filter.recurring' => 'Type',
			'hr.publicHolidays.filter.recurringOption' => 'Recurring every year',
			'hr.publicHolidays.filter.oneOffOption' => 'One-off',
			'hr.publicHolidays.filter.dateFrom' => 'From',
			'hr.publicHolidays.filter.dateTo' => 'Until',
			'hr.publicHolidays.filter.title' => 'Filter public holidays',
			'hr.publicHolidays.details.name' => 'Name',
			'hr.publicHolidays.details.date' => 'Date',
			'hr.publicHolidays.details.type' => 'Type',
			'hr.publicHolidays.details.sectionHoliday' => 'Holiday',
			'hr.publicHolidays.details.title' => 'Public holiday',
			'hr.publicHolidays.details.loadingLabel' => 'Loading public holiday',
			'hr.publicHolidays.title' => 'Public holidays',
			'hr.publicHolidays.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 public holiday', other: '${n} public holidays', ), 
			'hr.publicHolidays.emptyTitle' => 'No public holidays yet',
			'hr.publicHolidays.emptyMessage' => 'Public holidays will show up here.',
			'hr.publicHolidays.searchLabel' => 'Search public holidays',
			'hr.departments.status.active' => 'Active',
			'hr.departments.status.inactive' => 'Inactive',
			'hr.departments.details.manager' => 'Manager',
			'hr.departments.details.status' => 'Status',
			'hr.departments.details.created' => 'Created',
			'hr.departments.details.updated' => 'Last updated',
			'hr.departments.details.title' => 'Department',
			'hr.departments.quickActive' => 'Active',
			'hr.departments.quickInactive' => 'Inactive',
			'hr.departments.title' => 'Departments',
			'hr.departments.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 department', other: '${n} departments', ), 
			'hr.departments.emptyTitle' => 'No departments yet',
			'hr.departments.emptyMessage' => 'Departments will show up here.',
			'hr.jobPositions.expectedCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 expected', other: '${n} expected', ), 
			'hr.jobPositions.status.active' => 'Active',
			'hr.jobPositions.status.inactive' => 'Inactive',
			'hr.jobPositions.details.expected' => 'Expected employees',
			'hr.jobPositions.details.status' => 'Status',
			'hr.jobPositions.details.created' => 'Created',
			'hr.jobPositions.details.updated' => 'Last updated',
			'hr.jobPositions.details.title' => 'Job position',
			'hr.jobPositions.quickActive' => 'Active',
			'hr.jobPositions.quickInactive' => 'Inactive',
			'hr.jobPositions.title' => 'Job positions',
			'hr.jobPositions.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 job position', other: '${n} job positions', ), 
			'hr.jobPositions.emptyTitle' => 'No job positions yet',
			'hr.jobPositions.emptyMessage' => 'Job positions will show up here.',
			'hr.recruitmentJobs.openingsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 opening', other: '${n} openings', ), 
			'hr.recruitmentJobs.applicantsCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 applicant', other: '${n} applicants', ), 
			'hr.recruitmentJobs.viewApplicants' => 'View applicants',
			'hr.recruitmentJobs.status.draft' => 'Draft',
			'hr.recruitmentJobs.status.open' => 'Open',
			'hr.recruitmentJobs.status.closed' => 'Closed',
			'hr.recruitmentJobs.status.cancelled' => 'Cancelled',
			'hr.recruitmentJobs.status.unknown' => 'Unknown',
			'hr.recruitmentJobs.details.position' => 'Position',
			'hr.recruitmentJobs.details.openings' => 'Openings',
			'hr.recruitmentJobs.details.recruiter' => 'Recruiter',
			'hr.recruitmentJobs.details.applicants' => 'Applicants',
			'hr.recruitmentJobs.details.opened' => 'Opened',
			'hr.recruitmentJobs.details.closed' => 'Closed',
			'hr.recruitmentJobs.details.description' => 'Description',
			'hr.recruitmentJobs.details.created' => 'Created',
			'hr.recruitmentJobs.details.title' => 'Job opening',
			'hr.recruitmentJobs.title' => 'Recruitment jobs',
			'hr.recruitmentJobs.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 recruitment job', other: '${n} recruitment jobs', ), 
			'hr.recruitmentJobs.emptyTitle' => 'No job openings yet',
			'hr.recruitmentJobs.emptyMessage' => 'Job openings will show up here.',
			'hr.recruitmentJobs.searchLabel' => 'Search recruitment jobs',
			'hr.applicants.noInterview' => 'No interview yet',
			'hr.applicants.interviewOn' => ({required Object date}) => 'Interview on ${date}',
			'hr.applicants.chips.jobChip' => ({required Object name}) => 'Job: ${name}',
			'hr.applicants.chips.interviewFrom' => ({required Object date}) => 'Interview from ${date}',
			'hr.applicants.chips.interviewTo' => ({required Object date}) => 'Interview until ${date}',
			'hr.applicants.cv.download' => 'Download CV',
			'hr.applicants.cv.cancel' => 'Cancel',
			'hr.applicants.cv.open' => 'Open CV',
			'hr.applicants.cv.share' => 'Share CV',
			'hr.applicants.cv.saved' => 'CV saved',
			'hr.applicants.cv.noApp' => 'No app can open this file.',
			'hr.applicants.cv.notFound' => 'The file was not found.',
			'hr.applicants.cv.permission' => 'Permission denied.',
			'hr.applicants.cv.openFailed' => 'Couldn\'t open the file.',
			'hr.applicants.cv.shareFailed' => 'Couldn\'t share the file.',
			'hr.applicants.cv.none' => 'No CV attached',
			'hr.applicants.stage.newApplicant' => 'New',
			'hr.applicants.stage.screening' => 'Screening',
			'hr.applicants.stage.interview' => 'Interview',
			'hr.applicants.stage.offer' => 'Offer',
			'hr.applicants.stage.hired' => 'Hired',
			'hr.applicants.stage.refused' => 'Refused',
			'hr.applicants.stage.unknown' => 'Unknown',
			'hr.applicants.filter.interviewFrom' => 'Interview from',
			'hr.applicants.filter.interviewTo' => 'Interview until',
			'hr.applicants.filter.title' => 'Filter applicants',
			'hr.applicants.details.email' => 'Email',
			'hr.applicants.details.phone' => 'Phone',
			'hr.applicants.details.interview' => 'Interview',
			'hr.applicants.details.hired' => 'Hired as employee',
			'hr.applicants.details.notes' => 'Notes',
			'hr.applicants.details.applied' => 'Applied',
			'hr.applicants.details.title' => 'Applicant',
			'hr.applicants.title' => 'Applicants',
			'hr.applicants.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 applicant', other: '${n} applicants', ), 
			'hr.applicants.emptyTitle' => 'No applicants yet',
			'hr.applicants.emptyMessage' => 'Applicants will show up here.',
			'hr.applicants.searchLabel' => 'Search applicants',
			'hr.appraisals.notRated' => 'Not rated',
			'hr.appraisals.ratingValue' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} star', other: '${n} stars', ), 
			'hr.appraisals.period' => ({required Object start, required Object end}) => '${start} – ${end}',
			'hr.appraisals.status.draft' => 'Draft',
			'hr.appraisals.status.inProgress' => 'In progress',
			'hr.appraisals.status.done' => 'Done',
			'hr.appraisals.status.cancelled' => 'Cancelled',
			'hr.appraisals.status.unknown' => 'Unknown',
			'hr.appraisals.chips.rating' => ({required Object value}) => 'Rating: ${value}',
			'hr.appraisals.filter.rating' => 'Rating',
			'hr.appraisals.filter.ratingOption' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} star', other: '${n} stars', ), 
			'hr.appraisals.filter.title' => 'Filter appraisals',
			'hr.appraisals.details.period' => 'Period',
			'hr.appraisals.details.status' => 'Status',
			'hr.appraisals.details.rating' => 'Rating',
			'hr.appraisals.details.reviewer' => 'Reviewer',
			'hr.appraisals.details.sectionAppraisal' => 'Appraisal',
			'hr.appraisals.details.goals' => 'Goals',
			'hr.appraisals.details.employeeFeedback' => 'Employee feedback',
			'hr.appraisals.details.managerFeedback' => 'Manager feedback',
			'hr.appraisals.details.sectionFeedback' => 'Feedback',
			'hr.appraisals.details.employee' => 'Employee',
			'hr.appraisals.details.created' => 'Created',
			'hr.appraisals.details.sectionRecord' => 'Record',
			'hr.appraisals.details.title' => 'Appraisal',
			'hr.appraisals.details.loadingLabel' => 'Loading appraisal',
			'hr.appraisals.title' => 'Appraisals',
			'hr.appraisals.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 appraisal', other: '${n} appraisals', ), 
			'hr.appraisals.emptyTitle' => 'No appraisals yet',
			'hr.appraisals.emptyMessage' => 'Performance appraisals will show up here.',
			'hr.payrolls.period' => ({required Object start, required Object end}) => '${start} – ${end}',
			'hr.payrolls.notPaidYet' => 'Not paid yet',
			'hr.payrolls.paidOn' => ({required Object date}) => 'Paid on ${date}',
			'hr.payrolls.status.draft' => 'Draft',
			'hr.payrolls.status.approved' => 'Approved',
			'hr.payrolls.status.paid' => 'Paid',
			'hr.payrolls.status.cancelled' => 'Cancelled',
			'hr.payrolls.status.unknown' => 'Unknown',
			'hr.payrolls.details.period' => 'Period',
			'hr.payrolls.details.status' => 'Status',
			'hr.payrolls.details.payment' => 'Payment',
			'hr.payrolls.details.sectionPayroll' => 'Payroll',
			'hr.payrolls.details.baseSalary' => 'Base salary',
			'hr.payrolls.details.allowances' => 'Allowances',
			'hr.payrolls.details.deductions' => 'Deductions',
			'hr.payrolls.details.netPay' => 'Net pay',
			'hr.payrolls.details.sectionAmounts' => 'Amounts',
			'hr.payrolls.details.employee' => 'Employee',
			'hr.payrolls.details.created' => 'Created',
			'hr.payrolls.details.sectionRecord' => 'Record',
			'hr.payrolls.details.title' => 'Payroll',
			'hr.payrolls.details.loadingLabel' => 'Loading payroll',
			'hr.payrolls.title' => 'Payrolls',
			'hr.payrolls.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 payroll', other: '${n} payrolls', ), 
			'hr.payrolls.emptyTitle' => 'No payrolls yet',
			'hr.payrolls.emptyMessage' => 'Payroll records will show up here.',
			'hr.leave.period' => ({required Object start, required Object end}) => '${start} – ${end}',
			'hr.leave.daysCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 day', other: '${n} days', ), 
			'hr.leave.hoursCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 hour', other: '${n} hours', ), 
			'hr.leave.scope.all' => 'All',
			'hr.leave.scope.mine' => 'Mine',
			'hr.leave.scope.review' => 'To review',
			'hr.leave.balances.title' => 'Leave balances',
			'hr.leave.balances.openTooltip' => 'Leave balances',
			'hr.leave.balances.emptyTitle' => 'No balances',
			'hr.leave.balances.emptyMessage' => 'Leave types with a balance will show up here.',
			'hr.leave.balances.loadingLabel' => 'Loading balances',
			'hr.leave.balances.noLimit' => 'No limit',
			'hr.leave.balances.allocated' => 'Allocated',
			'hr.leave.balances.used' => 'Used',
			'hr.leave.balances.pending' => 'Pending',
			'hr.leave.balances.remaining' => 'Remaining',
			'hr.leave.balances.validity' => ({required Object from, required Object to}) => 'Valid ${from} – ${to}',
			'hr.leave.balances.unitDays' => 'days',
			'hr.leave.balances.unitHours' => 'hours',
			'hr.leave.balances.amount' => ({required Object value, required Object unit}) => '${value} ${unit}',
			'hr.leave.form.title' => 'New leave request',
			'hr.leave.form.newRequest' => 'New request',
			'hr.leave.form.type' => 'Leave type',
			'hr.leave.form.from' => 'From',
			'hr.leave.form.fromLabel' => 'From',
			'hr.leave.form.toLabel' => 'To',
			'hr.leave.form.hours' => 'Hours requested',
			'hr.leave.form.hoursHint' => 'e.g. 2',
			'hr.leave.form.hoursInvalid' => 'Enter the number of hours.',
			'hr.leave.form.comment' => 'Comment (optional)',
			'hr.leave.form.saveDraft' => 'Save as draft',
			'hr.leave.form.submit' => 'Submit request',
			'hr.leave.form.typesError' => 'Couldn\'t load leave types.',
			'hr.leave.form.noTypes' => 'No leave types are available.',
			'hr.leave.form.created' => 'Request saved',
			'hr.leave.form.submitted' => 'Request submitted',
			'hr.leave.preview.title' => 'What this request counts',
			'hr.leave.preview.counted' => 'Counted',
			'hr.leave.preview.weekends' => 'Weekend days',
			'hr.leave.preview.holidays' => 'Public holidays',
			'hr.leave.preview.requested' => 'Requested',
			'hr.leave.preview.balance' => 'Balance left',
			'hr.leave.preview.enough' => 'You have enough balance.',
			'hr.leave.preview.notEnough' => 'Not enough balance for this request.',
			'hr.leave.preview.overlaps' => 'These dates overlap another request.',
			'hr.leave.preview.error' => 'Couldn\'t preview this request.',
			'hr.leave.preview.pick' => 'Pick a type and both dates to see how this request counts.',
			'hr.leave.actions.submit' => 'Submit',
			'hr.leave.actions.approve' => 'Approve',
			'hr.leave.actions.refuse' => 'Refuse',
			'hr.leave.actions.cancel' => 'Cancel request',
			'hr.leave.actions.delete' => 'Delete',
			'hr.leave.actions.submitTitle' => 'Submit this request?',
			'hr.leave.actions.submitMessage' => 'It will be sent to the approver.',
			'hr.leave.actions.approveTitle' => 'Approve this request?',
			_ => null,
		} ?? switch (path) {
			'hr.leave.actions.refuseTitle' => 'Refuse this request?',
			'hr.leave.actions.cancelTitle' => 'Cancel this request?',
			'hr.leave.actions.cancelMessage' => 'The request will be cancelled.',
			'hr.leave.actions.deleteTitle' => 'Delete this draft?',
			'hr.leave.actions.deleteMessage' => 'This draft will be removed for good.',
			'hr.leave.actions.commentLabel' => 'Comment (optional)',
			'hr.leave.actions.back' => 'Keep it',
			'hr.leave.actions.doneSubmit' => 'Request submitted',
			'hr.leave.actions.doneApprove' => 'Request approved',
			'hr.leave.actions.doneRefuse' => 'Request refused',
			'hr.leave.actions.doneCancel' => 'Request cancelled',
			'hr.leave.actions.doneDelete' => 'Draft deleted',
			'hr.leave.status.draft' => 'Draft',
			'hr.leave.status.submitted' => 'Submitted',
			'hr.leave.status.approved' => 'Approved',
			'hr.leave.status.refused' => 'Refused',
			'hr.leave.status.cancelled' => 'Cancelled',
			'hr.leave.status.unknown' => 'Unknown',
			'hr.leave.chips.dateFrom' => ({required Object date}) => 'From ${date}',
			'hr.leave.chips.dateTo' => ({required Object date}) => 'Until ${date}',
			'hr.leave.filter.dateFrom' => 'From',
			'hr.leave.filter.dateTo' => 'Until',
			'hr.leave.filter.title' => 'Filter leave requests',
			'hr.leave.details.type' => 'Leave type',
			'hr.leave.details.period' => 'Period',
			'hr.leave.details.amount' => 'Amount',
			'hr.leave.details.status' => 'Status',
			'hr.leave.details.sectionRequest' => 'Request',
			'hr.leave.details.approver' => 'Approver',
			'hr.leave.details.employeeComment' => 'Employee comment',
			'hr.leave.details.reviewerComment' => 'Reviewer comment',
			'hr.leave.details.sectionReview' => 'Review',
			'hr.leave.details.employee' => 'Employee',
			'hr.leave.details.created' => 'Created',
			'hr.leave.details.updated' => 'Last updated',
			'hr.leave.details.sectionRecord' => 'Record',
			'hr.leave.details.title' => 'Leave request',
			'hr.leave.details.loadingLabel' => 'Loading leave request',
			'hr.leave.title' => 'Leave requests',
			'hr.leave.summary' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '1 leave request', other: '${n} leave requests', ), 
			'hr.leave.emptyTitle' => 'No leave requests yet',
			'hr.leave.emptyMessage' => 'Leave requests will show up here.',
			'hr.leave.searchLabel' => 'Search leave requests',
			_ => null,
		};
	}
}
