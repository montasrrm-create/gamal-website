### خطوات الرفع مجانًا على Netlify Drop
1) افتح هذا الرابط: https://app.netlify.com/drop
2) اسحب مجلد المشروع (الذي يحتوي على index.html و style.css و _headers و robots.txt) وأفلته هناك.
3) بعد ثوانٍ سيظهر لك رابط مثل: https://something.netlify.app — انسخه وارسله للتيم.

- لتعديل أسماء الأزرار أو الروابط: افتح index.html وغيّر روابط Google Sheets.
- هذا الموقع **غير مفهرس** لمحركات البحث بفضل:
  - ملف `_headers` الذي يضيف X-Robots-Tag: noindex,nofollow
  - ملف `robots.txt` الذي يمنع الزحف
  - ووسم `<meta name="robots" content="noindex, nofollow">` داخل الصفحة
- ملاحظة: الرابط ليس محميًا بكلمة سر، لكنه غير قابل للفهرسة. لا تشارك الرابط إلا مع فريقك.
