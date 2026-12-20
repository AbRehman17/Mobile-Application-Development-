// All visible text in two languages. t(lang, 'key') returns the right one.
const _en = {
  'home': 'Home',
  'qibla': 'Qibla',
  'times': 'Times',
  'alerts': 'Alerts',
  'settings': 'Settings',
  'language': 'Language',
  'method': 'Calculation method',
  'location': 'Location',
  'timeFormat': 'Time format',
  'notifications': 'Notifications',
  'darkMode': 'Dark mode',
  'about': 'About and data source',
  'english': 'English',
  'urdu': 'Urdu',
  'chooseLanguage': 'Choose language',
  'ltr': 'Left to right',
  'rtl': 'Right to left (RTL)',
  'rtlNote': 'Urdu mode flips the whole layout. You can change this later in Settings.',
  'continue': 'Continue',
};

const _ur = {
  'home': 'ہوم',
  'qibla': 'قبلہ',
  'times': 'اوقات',
  'alerts': 'یاد دہانی',
  'settings': 'ترتیبات',
  'language': 'زبان',
  'method': 'حساب کا طریقہ',
  'location': 'مقام',
  'timeFormat': 'وقت کا انداز',
  'notifications': 'اطلاعات',
  'darkMode': 'ڈارک موڈ',
  'about': 'معلومات اور ڈیٹا کا ماخذ',
  'english': 'انگریزی',
  'urdu': 'اردو',
  'chooseLanguage': 'زبان منتخب کریں',
  'ltr': 'بائیں سے دائیں',
  'rtl': 'دائیں سے بائیں',
  'rtlNote': 'اردو موڈ پورا لے آؤٹ الٹ دیتا ہے۔ آپ اسے بعد میں ترتیبات میں بدل سکتے ہیں۔',
  'continue': 'جاری رکھیں',
};

String t(String lang, String key) =>
    (lang == 'UR' ? _ur : _en)[key] ?? _en[key] ?? key;
