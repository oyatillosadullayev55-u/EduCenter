# EduCenter

Flutter va Provider asosidagi o‘quv markazi uchun mahalliy CRM prototipi. Administrator guruh va foydalanuvchilarni boshqaradi, o‘qituvchi davomat oladi, o‘quvchi o‘z ma’lumotlarini ko‘radi.

## Ishga tushirish

Dart 3.13.4 yoki unga mos yangi 3.x versiyali Flutter SDK bilan loyiha ildizida bajaring.

```sh
flutter pub get
flutter test
flutter analyze
flutter run
```

## To‘lovni tekshirish

1. Demo administrator bilan kiring, o‘quvchini guruhga biriktiring.
2. To‘lovlar oynasida qurilmaning mahalliy yili va oyini tekshiring.
3. Jami to‘langan summani kiriting. Masalan, avval 200 000, keyin yana 50 000 so‘m olinsa, yangi jami 250000 bo‘ladi.
4. Oyna ochiq turganda oy o‘zgarsa, uni qayta oching. Avvalgi yozuvlar saqlanadi. Eski versiyada 2025-03 sifatida yozilgan summalarni avtomatik boshqa oyga ko‘chirmaymiz.

Hisob kaliti o‘quvchi, guruh va oydan iborat. Joriy forma 0 dan oylik narxgacha bo‘lgan qiymatlarni qabul qiladi. Avans alohida hisoblanmaydi. [Testlar](test/billing_test.dart) yil almashishi, summa va saqlangan yozuvlarni tekshiradi.

## Foydalanish chegarasi

Ma’lumot va parollar qurilmada SharedPreferences orqali ochiq saqlanadi. Demo hisob mavjud. Haqiqiy o‘quvchilar ma’lumotlarini kiritmang. Amaliy joriy etishdan oldin server autentifikatsiyasi, rollarni serverda tekshirish, tranzaksiyalar va zaxira nusxalar zarur.
