# Simple Student

تطبيق Flutter تعليمي لإدارة قائمة طلاب بسيطة، يوضح أساسيات بناء واجهات متعددة الشاشات وإدارة الحالة باستخدام Provider.

## المميزات

- عرض بيانات الطلاب في قائمة.
- إضافة طالب جديد.
- تعديل طالب موجود بالضغط عليه.
- تخزين البيانات مؤقتًا داخل الذاكرة أثناء تشغيل التطبيق.

## المفاهيم المستخدمة

- Widgets الأساسية مثل `Scaffold` و`TextField` و`ListView`.
- التنقل بين الشاشات باستخدام `Navigator`.
- نماذج البيانات وتحويلها إلى/من `Map`.
- إدارة الحالة بـ `ChangeNotifier` و`Provider`.

## تشغيل المشروع

```bash
cd simple_student
flutter pub get
flutter run
```

## الاختبارات والتحليل

```bash
flutter analyze
flutter test
```

## هيكل المجلدات

```text
lib/
├── main.dart                  # تشغيل التطبيق وتهيئة Provider
├── home_screen.dart           # عرض قائمة الطلاب
├── edit_student_screen.dart   # إضافة وتعديل بيانات الطالب
├── student_model.dart         # نموذج بيانات الطالب
└── student_provider.dart      # إدارة قائمة الطلاب
```

للمزيد من المعلومات عن Flutter، راجع [توثيق Flutter الرسمي](https://docs.flutter.dev/).
