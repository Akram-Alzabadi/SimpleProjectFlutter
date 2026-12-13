<div align="center">

# Simple Projects Flutter

مجموعة من مشاريع Flutter البسيطة والمناسبة للمبتدئين لتعلم أساسيات تطوير التطبيقات خطوة بخطوة.

[![Flutter](https://img.shields.io/badge/Flutter-Mobile%20Development-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-Programming%20Language-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![Beginner Friendly](https://img.shields.io/badge/Level-Beginner-22C55E)]()
[![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-orange.svg)]()

</div>

## نظرة عامة

يهدف هذا المستودع إلى تقديم أمثلة عملية وسهلة الفهم تساعد المبتدئين في الانتقال من قراءة توثيق Flutter إلى بناء تطبيقات حقيقية.
كل مشروع مستقل نسبيًا وتركز الكود على المبدأ التعليمي بدل التعقيد الزائد.

## المشاريع المتوفرة

### 1. تطبيق إدارة الطلاب — `simple_student`

تطبيق تعليمي بسيط لعرض وإضافة وتعديل بيانات الطلاب باستخدام حزمة **Provider** لإدارة الحالة.

**تعلم منه:**

- بناء واجهات Flutter متعددة الشاشات باستخدام `Scaffold` و`ListView` و`TextField`.
- التنقل بين الشاشات باستخدام `Navigator`.
- إنشاء نموذج بيانات وتنفيذ عمليات تحويله إلى `Map` والعكس.
- إدارة الحالة والتحديثات باستخدام `ChangeNotifierProvider` و`Consumer`.
- إضافة وتعديل عناصر ضمن قائمة في الواجهة.

**مميزات التطبيق حاليًا:**

- عرض قائمة الطلاب.
- إضافة طالب جديد برقم معرّف، واسم، واسم عائلة، والعمر.
- تعديل بيانات الطالب الموجود عند الضغط عليه.
- استخدام Provider للإشعار بتغييرات البيانات وتحديث واجهة المستخدم.

> تخزين البيانات حاليًا داخل الذاكرة، لذلك سيتم فقدان القيم عند إعادة تشغيل التطبيق.

## البدء السريع

### المتطلبات

- تثبيت [Flutter SDK](https://docs.flutter.dev/get-started/install)
- محرر مثل [VS Code](https://code.visualstudio.com/) أو [Android Studio](https://developer.android.com/studio)
- محاكي أندرويد، محاكي iOS، أو متصفح مدعوم

تحقق من التثبيت بالأوامر التالية:

```bash
flutter doctor
flutter --version
```

### تشغيل مشروع `simple_student`

```bash
git clone https://github.com/Akram-Alzabadi/SimpleProjectFlutter.git
cd SimpleProjectFlutter/simple_student
flutter pub get
flutter run
```

لشغيل الاختبارات:

```bash
flutter test
```

## هيكل المستودع

```text
SimpleProjectFlutter/
├── README.md
└── simple_student/
    ├── lib/
    │   ├── main.dart                  # نقطة تشغيل التطبيق
    │   ├── home_screen.dart           # شاشة قائمة الطلاب
    │   ├── edit_student_screen.dart   # شاشة الإضافة والتعديل
    │   ├── student_model.dart         # نموذج بيانات الطالب
    │   └── student_provider.dart      # إدارة الحالة بالـ Provider
    ├── test/
    └── pubspec.yaml
```

## خارطة التعلم المقترحة

يمكنك البدء بهذا المشروع ثم تطويره تدريجيًا لإضافة مفاهيم أكثر تقدمًا:

- التحقق من حقول الإدخال وعرض رسائل الخطأ.
- إضافة زر حذف وحالة فارغة عند عدم وجود طلاب.
- إضافة التخصص (`Major`) إلى نموذج الإدخال والشاشة.
- حفظ البيانات باستخدام Shared Preferences أو SQLite.
- استخدام نماذج جديدة مثل BLoC أو Riverpod بعد فهم Provider.
- فصل طبقات البيانات والواجهة باستخدام Repository Pattern.
- كتابة اختبارات Widgets وحالات أكثر اكتمالًا.

## المساهمة

المساهمات مرحب بها، خصوصًا الإضافات التي تبقى بسيطة وواضحة للمبتدئين.

1. أنشئ فرعًا جديدًا من المشروع.
2. أضف مشروعًا أو حسّن مشروعًا موجودًا.
3. شغّل التحليلات والاختبارات قبل رفع التغيير.
4. افتح Pull Request مع شرح مختصر لما أضفته ولماذا هو مفيد.

```bash
flutter analyze
flutter test
```

## المساهمة للمشروع

يمكنك فتح issue لاقتراح مشروع جديد، الإبلاغ عن مشكلة، أو مشاركة فكرة لتحسين تجربة التعلم.

## تابع المستودع

إذا أعجبك المشروع، لا تنسَ ⭐ إضافة نجمة للمستودع ومشاركته مع أي شخص يبدأ رحلته في تعلم Flutter.
