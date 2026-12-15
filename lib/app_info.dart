/// Values come from .env through --dart-define-from-file=.env.
/// The defaults apply when the app is run without it.
const appName = String.fromEnvironment(
  'APP_NAME_LOCAL',
  defaultValue: 'নূর আত-তিলাওয়াহ',
);
const appDescription = String.fromEnvironment(
  'APP_DESCRIPTION',
  defaultValue: 'শূন্য থেকে ধাপে ধাপে হরফ, তাজবীদ ও কুরআন পড়া শেখা।',
);
const appVersion = String.fromEnvironment(
  'APP_VERSION',
  defaultValue: '0.2.0',
);
const developerName = String.fromEnvironment(
  'DEVELOPER_NAME',
  defaultValue: 'Helal Uddin',
);
const developerRole = String.fromEnvironment(
  'DEVELOPER_ROLE',
  defaultValue: 'অ্যাপ ডেভেলপার',
);
const developerEmail = String.fromEnvironment(
  'DEVELOPER_EMAIL',
  defaultValue: '',
);
const developerPhone = String.fromEnvironment(
  'DEVELOPER_PHONE',
  defaultValue: '',
);
const developerWebsite = String.fromEnvironment(
  'DEVELOPER_WEBSITE',
  defaultValue: '',
);
const repoUrl = String.fromEnvironment(
  'REPO_URL',
  defaultValue: 'https://github.com/Helalbrur/Noor-al-Tilawah',
);
