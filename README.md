# GONAIM Studio 2.0 · BETA

لوحة **GONAIM Studio** لـ Adobe Premiere Pro من gonaim.com: صوت، ألوان (1257 LUT)، 26 انتقال GONAIM Pro، موشن HyperFrames، كابشن عربي/إنجليزي، وفيديو بالذكاء الاصطناعي **على جهازك** (تحويل المشهد، رفع الدقة، سلو موشن، تمديد اللقطة، تعديل منطقة، تغيير المقاس، تنظيف الصوت).

> **BETA:** نسخة تجريبية. ممكن تلاقي أخطاء، والمطلوب منك تبلّغ عنها. الحالة الكاملة في [BETA-STATUS.md](BETA-STATUS.md).

## التثبيت (أي جهاز ويندوز، حتى لو جديد خالص)

> التثبيت **بكلمة سر** بتاخدها من gonaim.com.

1. اقفل Adobe Premiere Pro.
2. نزّل ملف التثبيت: **[GONAIM-Studio-Installer.exe](https://github.com/PixlBit/gonaim-studio-install/releases/latest/download/GONAIM-Studio-Installer.exe)**
3. دوس عليه دبل كليك. لو ظهرت رسالة زرقا «Windows protected your PC»: اضغط **More info** وبعدها **Run anyway** (الملف لسه مش موقّع بشهادة).
4. اكتب **كلمة السر** واضغط **ثبّت**.
5. هيفتح لك **GONAIM Studio Setup** (ويندوز هيطلب صلاحية المسؤول مرة واحدة). اضغط **«حمّل كل شيء»**: هينزل كل حاجة جهازك محتاجها. أو اختار بنفسك، وكل خاصية مكتوب جنبها هتنزّل إيه وحجمه قد إيه.
6. افتح بريمير ← **Window › Extensions › GONAIM Studio**.

**طريقة تانية (PowerShell):** الصق السطر ده، وهيسألك عن كلمة السر:

```powershell
irm https://github.com/PixlBit/gonaim-studio-install/releases/latest/download/install.ps1 | iex
```

### المثبّت بيجيب إيه من النت
كل حاجة بتتحمّل من **مصدرها الرسمي** وبيتأكد من بصمتها (sha256) قبل ما تتثبت:

| الحاجة | من فين |
|---|---|
| اللوحة + بلجن GONAIM FX + المكتبة (الأصوات وLUTs) | ملفات الإصدار في الريبو ده |
| ffmpeg 9.0.2 | gyan.dev (GitHub: GyanD/codexffmpeg) |
| Node.js 24 LTS (لـ HyperFrames) | nodejs.org |
| Python 3.11 + PyTorch + مكتبات المحرك | python.org · pypi.org · download.pytorch.org |
| ComfyUI 0.42.1 (محرك الذكاء) | github.com/Comfy-Org |
| موديلات الذكاء (Qwen Image، MiniMax H3، FLUX 3 Klein، Wan 2.2، SAM 3.1، SeedVR2، FILM، Whisper) | Hugging Face، كل موديل برخصته (بتظهر لك قبل التنزيل وتوافق عليها) |

- **السرعة:** بيستخدم سرعة النت كلها (16 اتصال مع بعض)، ولو النت قطع اضغط تثبيت تاني ويكمّل من مكانه.
- **المساحة:** الفئة الكاملة حوالي 118 جيجا، والخفيفة حوالي 43 جيجا، والفئتين مع بعض حوالي 145 جيجا، ومن غير محرك الذكاء حوالي 2 جيجا.
- **موديل FLUX 3 Klein** (الفئة الخفيفة بس) صاحبه بيطلب إنك توافق على رخصته في Hugging Face بحسابك. المثبّت بيوريك الخطوات.

### المتطلبات
- ويندوز 10 (2004) أو أحدث، 64-bit.
- Adobe Premiere Pro 2022 (22.0) أو أحدث.
- محرك الذكاء: كرت NVIDIA بتعريف 580 أو أحدث. **الفئة الكاملة:** كرت 20 جيجا ورام 64 جيجا. **الخفيفة:** كرت 8–16 جيجا. من غير كرت NVIDIA، باقي اللوحة كلها شغّالة.

---

## Install (English)

Installing needs a **password** from gonaim.com. Close Premiere, download **[GONAIM-Studio-Installer.exe](https://github.com/PixlBit/gonaim-studio-install/releases/latest/download/GONAIM-Studio-Installer.exe)** and double-click it (if Windows SmartScreen shows "Windows protected your PC", choose *More info → Run anyway*; the file is not code-signed yet), enter the password. Or, in PowerShell:

```powershell
irm https://github.com/PixlBit/gonaim-studio-install/releases/latest/download/install.ps1 | iex
```

GONAIM Studio Setup opens. Press **DOWNLOAD EVERYTHING** (or pick components; every feature shows what it downloads and its size). Everything comes from its official source and is checked against its sha256: the panel, plugin and library from this repository's releases; ffmpeg (gyan.dev), Node.js (nodejs.org), Python / PyTorch / engine libraries (python.org, pypi.org, pytorch.org), ComfyUI (github.com/Comfy-Org) and the AI models from Hugging Face under their own licences. Downloads use 16 connections at once and resume where they stopped.

Requirements: Windows 10 2004+ (64-bit), Premiere Pro 22.0+, NVIDIA driver 580+ for the AI engine (full tier: 20 GB card + 64 GB RAM; light tier: 8–16 GB card).

**This is a BETA.** See [BETA-STATUS.md](BETA-STATUS.md) for what is ready, what is not verified yet and what comes next.

GONAIM Studio is the interface. The AI models are not part of it and are not sold with it: each one belongs to its publisher and is used under its own licence.

© gonaim.com
