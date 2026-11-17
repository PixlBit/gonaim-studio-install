# GONAIM Studio 2.0 · BETA — إيه اللي جاهز وإيه اللي لسه

نسخة **2.0.0-beta.1**، بتاريخ 2026-11-18. ده Beta: ممكن تلاقي أخطاء. بلّغ عن أي حاجة غريبة، وبالأخص من جوه بريمير.

## جاهز في الـBeta

| الجزء | الحالة |
|---|---|
| لوحة GONAIM Studio في بريمير (الصوت، الألوان، الموشن، المونتاج، الترسانة، HyperFrames، الفيديو) | جاهزة |
| بلجن GONAIM FX: 207 انتقال حقيقي + إفكت GONAIM Look للـLUT | جاهز |
| المكتبة: 1050 مؤثر صوتي و1257 LUT ولوحات DAEDAL | جاهزة، بتتحمّل من ملفات الإصدار |
| شاشة الألوان (LUT): المعاينة الحية أخف (الفريم بيتجاب صغير في الذاكرة، والقراءة أسرع مرتين، والمصغّرات على دفعات) | اتصلّحت في الإصدار ده |
| محرك الفيديو بالذكاء: تحويل المشهد، الفيديو، القص | جاهز (الفئة الكاملة 20 جيجا+، والخفيفة 8–16 جيجا) |
| أدوات اللقطة: رفع الدقة، سلو موشن، تمديد اللقطة، تعديل منطقة، تغيير المقاس، تنظيف الصوت | جاهزة |
| الكابشن عربي/إنجليزي (faster-whisper) | جاهز |
| التثبيت أونلاين بأمر واحد، وزر «حمّل كل شيء»، و16 اتصال مع بعض، والاستكمال لو النت قطع، والتحقق من بصمة sha256 لكل ملف | جاهز |
| جهاز جديد خالص: المثبّت بيجيب ffmpeg وNode.js وPython وPyTorch وComfyUI ومكتبات المحرك والموديلات من مصادرها الرسمية | جاهز |

## اتجرّب إزاي، وإيه اللي ما اتجرّبش
- **اتجرّب:** كل أداة من أدوات الذكاء بكود اللوحة نفسه، بمحرك منفصل وعلى مقاطع تجريبية محايدة. ومحرّك التنزيل على ملفات حقيقية من Hugging Face وpython.org وGitHub (بما فيها قطع التنزيل في النص واستكماله).
- **ما اتجرّبش لسه:**
  - أدوات اللقطة الستة جوه بريمير نفسه.
  - تخفيف شاشة LUT جوه بريمير (اتجرّب في المتصفح بس).
  - التثبيت الكامل على جهاز تاني نضيف (اتجرّب على مجلد تجربة معزول على نفس الجهاز).
  - رفع الدقة لـ1440p و4K.
  - التمديد وتعديل المنطقة وتغيير المقاس على لقطات فيها ناس ووشوش.

## لسه ما اتعملش (الخطة الجاية)
1. **الكور بتاعك جوه البلجن:** المهارات والذاكرة والستايلات وأسلوب GONAIM في المشاريع (الأبسكيل والجريد وحركات الشعار والانتقالات وغيرها)، وبتتحدث تلقائي مع كل تحديث للكور. ومعاها نحدد هل نربط Claude باللوحة وإزاي.
2. **تصحيح جملة مع الشفايف:** تغيّر كلمات في جملة والصوت وحركة الفم يتعملوا من جديد. لسه في مرحلة الاختبار ومستني تجربة الكلام العربي.
3. **فئة وسط لكروت 12 جيجا** (ملفات H3 الأخف). اتأجلت بقرار منك.
4. **مميزات LTX 2.5:** مسح وإضافة عناصر بالرسم على أول فريم، وإعادة الإضاءة.
5. **نص إلى فيديو** من غير كليب أصلي.
6. **المساعد الذكي** (تبويب الأوامر بالكلام). مخفي في الـBeta.
7. **سيرفر الترخيص والتحديثات:** محتاج حساباتك على Cloudflare وResend وGitHub. الـBeta شغّالة من غير تفعيل لحد ما يتنشر.
8. **حماية كود اللوحة** (تشفير JS + فحص الترخيص جوه البلجن الأصلي).
9. **الترسانة (72 أداة):** مش في التثبيت الأونلاين لحد ما نراجع رخصة كل أداة.
10. **مراجعة رخص المكتبة** (LUTs والأصوات) قبل أي بيع أو نشر عام.

## حدود الـBeta
- ويندوز 10 (2004) أو أحدث، 64-bit. مفيش ماك.
- محرك الذكاء محتاج كرت NVIDIA بتعريف 580 أو أحدث. من غيره كل حاجة تانية شغّالة.
- بريمير 2022 (22.0) أو أحدث.

---

# GONAIM Studio 2.0 · BETA — status (English)

**Ready:** Premiere panel (sound, colour, motion, edit, HyperFrames, AI video), GONAIM FX native plugin (207 transitions + GONAIM Look), library (1050 SFX, 1257 LUTs, DAEDAL panels), lighter live LUT preview, AI engine (scene change, video, cutout), clip tools (upscale, slow motion, extend, region edit, reshape, sound clean-up), Arabic/English captions, one-line online install with a "download everything" button, 16-connection resumable sha256-checked downloads, clean-PC install (ffmpeg, Node.js, Python, PyTorch, ComfyUI, models from their official sources).

**Not verified yet:** the clip tools and the LUT preview change inside Premiere itself, a full install on a second clean PC, 1440p/4K upscale, extend/region/reshape on shots with people.

**Next:** GONAIM core (skills, memory, styles, motion/upscale/transition know-how) inside the plugin; line retake with lip sync; 12 GB mid tier; LTX 2.5 features; text-to-video; the assistant tab; licence/update server; code protection; Arsenal in the online install; library licence review.
