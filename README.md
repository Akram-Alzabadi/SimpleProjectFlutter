<div align="center">

# 📱 Simple Projects Flutter

<p dir="rtl" align="center">
مجموعة مشاريع بسيطة باستخدام <bdi dir="ltr">Flutter</bdi>، مصممة لمساعدة المبتدئين على تعلم أساسيات تطوير التطبيقات من خلال أمثلة عملية وسهلة الفهم.
</p>

[![Flutter](https://img.shields.io/badge/Flutter-Mobile%20Development-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-Programming%20Language-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![Beginner Friendly](https://img.shields.io/badge/Level-Beginner-22C55E)]()

</div>

<h2 dir="rtl" align="right">👋 نظرة عامة</h2>

<p dir="rtl" align="right">
يحتوي هذا المستودع على مشاريع <bdi dir="ltr">Flutter</bdi> صغيرة وواضحة، تساعدك على التطبيق العملي والتدرّج في تعلم بناء واجهات التطبيقات وإدارة البيانات والتنقل بين الشاشات.
</p>

<h2 dir="rtl" align="right">📚 المشاريع المتوفرة</h2>

<h3 dir="rtl" align="right">تطبيق إدارة الطلاب — <bdi dir="ltr">simple_student</bdi></h3>

<p dir="rtl" align="right">
تطبيق تدريبي بسيط لعرض قائمة الطلاب وإضافة طالب جديد أو تعديل بيانات طالب موجود. يستخدم التطبيق <bdi dir="ltr">Provider</bdi> لإدارة الحالة وتحديث الواجهة عند تغيّر البيانات.
</p>

<p dir="rtl" align="right"><strong>مفاهيم يمكنك تعلمها من المشروع:</strong></p>

<ul dir="rtl" align="right">
  <li>بناء الواجهات باستخدام مكونات <bdi dir="ltr">Flutter Widgets</bdi>.</li>
  <li>عرض العناصر باستخدام <bdi dir="ltr">ListView</bdi>.</li>
  <li>التنقل بين الشاشات باستخدام <bdi dir="ltr">Navigator</bdi>.</li>
  <li>إدارة الحالة باستخدام <bdi dir="ltr">Provider</bdi> و<bdi dir="ltr">ChangeNotifier</bdi>.</li>
  <li>تنظيم بيانات الطالب في نموذج مستقل.</li>
</ul>

<p dir="rtl" align="right"><strong>الميزات الحالية:</strong></p>

<ul dir="rtl" align="right">
  <li>عرض قائمة الطلاب.</li>
  <li>إضافة طالب بالاسم الأول واسم العائلة والعمر.</li>
  <li>فتح شاشة تعديل بيانات الطالب عند اختياره من القائمة.</li>
</ul>

<p dir="rtl" align="right">
<strong>ملاحظة:</strong> تُحفظ البيانات في الذاكرة أثناء تشغيل التطبيق فقط، ولا تبقى بعد إغلاق التطبيق وإعادة تشغيله.
</p>

<h2 dir="rtl" align="right">🧰 المتطلبات</h2>

<ul dir="rtl" align="right">
  <li>تثبيت <bdi dir="ltr">Flutter SDK</bdi>.</li>
  <li>محرر برمجي مثل <bdi dir="ltr">VS Code</bdi> أو <bdi dir="ltr">Android Studio</bdi>.</li>
  <li>محاكي أو جهاز لتشغيل التطبيق.</li>
</ul>

<h2 dir="rtl" align="right">🚀 تشغيل المشروع</h2>

<p dir="rtl" align="right">استنسخ المستودع وانتقل إلى مجلد التطبيق:</p>

```bash
git clone https://github.com/Akram-Alzabadi/SimpleProjectFlutter.git
cd SimpleProjectFlutter/simple_student
```

<p dir="rtl" align="right">نزّل الاعتماديات وشغّل التطبيق:</p>

```bash
flutter pub get
flutter run
```

<p dir="rtl" align="right">لتشغيل الاختبارات:</p>

```bash
flutter test
```

<h2 dir="rtl" align="right">📂 هيكل المشروع</h2>

```text
SimpleProjectFlutter/
├── README.md
└── simple_student/
    ├── lib/
    │   ├── main.dart
    │   ├── home_screen.dart
    │   ├── edit_student_screen.dart
    │   ├── student_model.dart
    │   └── student_provider.dart
    ├── test/
    └── pubspec.yaml
```

<h2 dir="rtl" align="right">💡 أفكار للتطوير</h2>

<p dir="rtl" align="right">يمكنك استخدام المشروع للتدرب على إضافة ميزات جديدة، مثل:</p>

<ul dir="rtl" align="right">
  <li>التحقق من صحة المدخلات وعرض رسائل الخطأ.</li>
  <li>إضافة إمكانية حذف طالب.</li>
  <li>إضافة حقول جديدة، مثل التخصص.</li>
  <li>حفظ البيانات محليًا باستخدام <bdi dir="ltr">SQLite</bdi> أو <bdi dir="ltr">Shared Preferences</bdi>.</li>
  <li>كتابة اختبارات للواجهات باستخدام <bdi dir="ltr">Widget Tests</bdi>.</li>
</ul>

<h2 dir="rtl" align="right">🤝 المساهمة</h2>

<p dir="rtl" align="right">
المساهمات مرحب بها! يمكنك اقتراح مشروع تدريبي جديد، أو تحسين مشروع موجود، أو الإبلاغ عن مشكلة عبر <bdi dir="ltr">Issues</bdi>.
</p>

<p dir="rtl" align="right">قبل إرسال التعديلات، يمكنك تشغيل التحليل والاختبارات:</p>

```bash
flutter analyze
flutter test
```

<hr>

<p dir="rtl" align="center">
إذا وجدت هذا المستودع مفيدًا، أضف له نجمة ⭐ وشاركه مع من يتعلم <bdi dir="ltr">Flutter</bdi>.
</p>