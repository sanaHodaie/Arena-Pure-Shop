# Arena Pure | آرنا پیور

فروشگاه فارسی و راست‌به‌چپ محصولات آرایشی، مراقبت پوست و مو، بهداشت، پاک‌کننده و عطر؛ همراه با پنل مدیریت React، API مبتنی بر Django و دیتابیس PostgreSQL.

> وضعیت فعلی: سفارش و پرداخت **آزمایشی** هستند. درگاه پرداخت واقعی متصل نیست و فاکتور خروجی سند مالیاتی رسمی نیست. قیمت و موجودی اولیه باید پیش از فروش واقعی بازبینی شوند.

## فهرست مطالب

- [امکانات](#امکانات)
- [پک‌ساز هدیه](#پکساز-هدیه)
- [بازخورد ثبت نظر](#بازخورد-ثبت-نظر)
- [معماری و ساختار](#معماری-و-ساختار)
- [پیش‌نیازها](#پیشنیازها)
- [نصب و اجرای لوکال](#نصب-و-اجرای-لوکال)
- [اجرای روزمره](#اجرای-روزمره)
- [متغیرهای محیطی](#متغیرهای-محیطی)
- [ادمین و دسترسی‌ها](#ادمین-و-دسترسیها)
- [سفارش و فاکتور آزمایشی](#سفارش-و-فاکتور-آزمایشی)
- [مسیرهای API](#مسیرهای-api)
- [تست و ساخت](#تست-و-ساخت)
- [دیپلوی](#دیپلوی)
- [تصاویر و محتوا](#تصاویر-و-محتوا)
- [رفع اشکال](#رفع-اشکال)
- [مشارکت و محدودیت‌ها](#مشارکت-و-محدودیتها)

## امکانات

- پک‌ساز هدیه با بودجه فارسی، انتخاب سلیقه، کارت پیام و ثبت اطلاعات در فاکتور.

- دسته‌بندی‌های مراقبت مو، پوست، ضدآفتاب، بهداشت شخصی، پاک‌کننده‌ها، عطر و آرایشی.
- صفحات محصول، جست‌وجو، سبد خرید، علاقه‌مندی و مقایسه محصولات.
- پیشنهاد روتین و راهنمای انتخاب عطر در فرانت‌اند.
- حساب مشتری، مشخصات و آدرس، تاریخچه سفارش و پرداخت آزمایشی.
- فاکتور مشترک مشتری و مدیر با چاپ و ذخیره PDF از مرورگر.
- خواندنی‌ها با صفحه اختصاصی و مطالب مرتبط.
- پنل مدیریت محصولات، تصاویر، ورود اطلاعات Excel، مقالات و نظرات.
- گزارش فروش و خروجی Excel، تاریخچه ورود مدیر و سفارش‌ها.
- رابط واکنش‌گرا، راست‌به‌چپ و حالت روشن فروشگاه.

بعضی قابلیت‌ها به API نیاز دارند؛ اجرای فرانت‌اند به‌تنهایی به معنی فعال‌بودن مدیریت، حساب مشتری و ثبت سفارش نیست.

## معماری و ساختار

```text
React storefront + React management
        │
        ├── local: Vite proxy → Django :8000
        └── production: Vercel functions / rewrites → Render Django
                                                       │
                                                  PostgreSQL (Neon)
```

| مسیر | کاربرد |
| --- | --- |
| `src/` | فروشگاه React و صفحات مشتری |
| `src/data/` | کاتالوگ اولیه، اتصال API و داده‌های کمکی |
| `management/` | پنل مدیریت React |
| `shared/Invoice.jsx` | نمایش فاکتور در هر دو پنل |
| `backend/arena/` | تنظیمات Django، URLها و WSGI |
| `backend/catalog/` | مدل‌ها، APIها، migrations، تست‌ها و seed |
| `api/` | پراکسی‌های سمت سرور Vercel |
| `public/images/` | تصاویر عمومی محصولات، پوسترها و مقالات |
| `tests/` | تست‌های JavaScript |
| `vite.config.ts` | ساخت دو ورودی فروشگاه و مدیریت و پراکسی توسعه |
| `vercel.json` | rewrite، header و تنظیمات توابع Vercel |
| `render.yaml` | تنظیمات سرویس Django در Render |
| `backend/README.md` | جزئیات تکمیلی بک‌اند |
| `dist/` | خروجی تولیدشده build؛ وارد Git نمی‌شود |

تکنولوژی‌ها: React 19، Vite 8، Tailwind CSS 4، Lucide، Motion، Django 5.2، Django REST Framework، psycopg، PostgreSQL، Gunicorn، WhiteNoise و openpyxl. نسخه دقیق وابستگی‌ها در فایل‌های lock و `backend/requirements.txt` ثبت شده است.

## پیش‌نیازها

- Node.js با نسخه سازگار با Vite نصب‌شده: `20.19+` در شاخه 20 یا `22.12+`.
- Python 3.12؛ فایل `backend/.python-version` نسخه مدنظر دیپلوی را مشخص می‌کند.
- PostgreSQL برای توسعه مشابه محیط آنلاین.
- Git و دو ترمینال برای اجرای هم‌زمان بک‌اند و فرانت‌اند.

دستورهای زیر برای Windows PowerShell هستند. در Linux/macOS فعال‌سازی محیط مجازی با `source .venv/bin/activate` و تنظیم متغیرها با `export NAME=value` انجام می‌شود.

## اجرای یک‌مرحله‌ای با Docker Compose

پس از باز کردن Docker Desktop، از ریشهٔ ریپو اجرا کنید:

```powershell
docker compose up --build -d --wait
docker compose exec backend python manage.py createsuperuser
```

فروشگاه در `http://localhost:3000` و پنل ادمین در `http://localhost:3000/admin` باز می‌شوند. PostgreSQL محلی و مهاجرت‌ها خودکار آماده می‌شوند. [راهنمای تغییر پورت، لاگ و توقف سرویس‌ها](backend/README.md#اجرای-محلی-با-docker-compose)

## نصب و اجرای لوکال

### ۱. دریافت پروژه

```powershell
git clone https://github.com/sanaHodaie/Arena-Pure-Shop.git
cd Arena-Pure-Shop
npm.cmd ci
```

اگر ریپو از قبل در `D:\webProject` موجود است، همان پوشه را استفاده کنید.

### ۲. آماده‌سازی دیتابیس

در PostgreSQL یک دیتابیس توسعه مثل `arena_pure` و کاربر دارای مجوز آن بسازید. سرویس PostgreSQL باید روشن باشد. از حساب و دیتابیس اختصاصی توسعه استفاده کنید.

در صورت داشتن Docker، راه جایگزین:

```powershell
docker run --name arena-pure-db -d -p 127.0.0.1:5432:5432 -e POSTGRES_DB=arena_pure -e POSTGRES_USER=arena -e POSTGRES_PASSWORD=arena_local_dev -v arena-pure-db:/var/lib/postgresql/data postgres:17-alpine
```

این رمز فقط نمونه توسعه محلی است. برای اجرای بعدی کانتینر موجود:

```powershell
docker start arena-pure-db
```

### ۳. نصب و اجرای بک‌اند

از ریشه پروژه:

```powershell
cd backend
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt

$env:DJANGO_DEBUG = "1"
$env:DATABASE_URL = "postgresql://LOCAL_USER:LOCAL_PASSWORD@127.0.0.1:5432/arena_pure"

python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
```

`LOCAL_USER` و `LOCAL_PASSWORD` را جایگزین کنید. نویسه‌های ویژه رمز در URL باید URL-encode شوند. migrations اولیه دسته‌ها و کاتالوگ seed را بارگذاری می‌کنند؛ اجرای مجدد migrate برای اعمال تغییرات جدید است.

اگر فعال‌سازی PowerShell مسدود بود:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\.venv\Scripts\Activate.ps1
```

یا بدون فعال‌سازی، مستقیماً `.\.venv\Scripts\python.exe manage.py runserver` را با همان متغیرهای محیطی اجرا کنید.

### ۴. اجرای فرانت‌اند

در ترمینال دوم از ریشه ریپو:

```powershell
$env:VITE_API_BASE_URL = "http://127.0.0.1:8000"
npm.cmd run dev
```

| بخش | آدرس لوکال |
| --- | --- |
| فروشگاه | http://localhost:3000 |
| پنل مدیریت React | http://localhost:3000/admin |
| بک‌اند | http://127.0.0.1:8000 |
| سلامت دیتابیس | http://127.0.0.1:8000/healthz/ |

پنل مدیریت این پروژه React است؛ `/admin` را روی پورت فرانت‌اند باز کنید.

برای تثبیت آدرس API فرانت‌اند می‌توانید این خط را در `.env.local` ریشه قرار دهید:

```dotenv
VITE_API_BASE_URL=http://127.0.0.1:8000
```

Vite فایل محیطی خود را می‌خواند؛ تنظیمات فعلی Django فایل `.env` را خودکار بارگذاری نمی‌کنند. متغیرهای بک‌اند را در ترمینال یا ابزار اجرای خود تنظیم کنید. `VITE_*` وارد کد مرورگر می‌شود و نباید حاوی رمز یا کلید خصوصی باشد.

### اجرای بدون PostgreSQL

فقط برای توسعه سریع، با `DJANGO_DEBUG=1` و بدون `DATABASE_URL`، Django از SQLite محلی استفاده می‌کند:

```powershell
Remove-Item Env:DATABASE_URL -ErrorAction SilentlyContinue
python manage.py migrate
python manage.py runserver
```

اطلاعات SQLite، PostgreSQL لوکال و Neon مستقل‌اند. ساخت ادمین در یکی، در دیگری حساب ایجاد نمی‌کند.

## اجرای روزمره

نیازی به ساخت مجدد venv یا نصب دوباره وابستگی‌ها در هر اجرا نیست.

ترمینال اول:

```powershell
cd D:\webProject\backend
.\.venv\Scripts\Activate.ps1
$env:DJANGO_DEBUG = "1"
$env:DATABASE_URL = "postgresql://LOCAL_USER:LOCAL_PASSWORD@127.0.0.1:5432/arena_pure"
python manage.py migrate
python manage.py runserver
```

ترمینال دوم:

```powershell
cd D:\webProject
npm.cmd run dev
```

اگر `.env.local` ندارید، پیش از اجرا `VITE_API_BASE_URL` را مانند بخش نصب تنظیم کنید. متغیرهای `$env:` فقط در همان ترمینال و فرایندهای فرزند آن برقرارند.

- توقف سرور: `Ctrl+C`.
- خروج از محیط مجازی: `deactivate`.
- پس از تغییر requirements: `python -m pip install -r requirements.txt`.
- پس از دریافت تغییرات دارای migration: `python manage.py migrate`.

## متغیرهای محیطی

| متغیر | محل | توضیح |
| --- | --- | --- |
| `DJANGO_DEBUG` | بک‌اند | `1` برای توسعه؛ در محیط آنلاین خاموش |
| `DJANGO_SECRET_KEY` | بک‌اند | در production الزامی؛ محرمانه و پایدار |
| `DATABASE_URL` | بک‌اند | PostgreSQL لوکال یا Neon؛ در production الزامی |
| `DJANGO_ALLOWED_HOSTS` | بک‌اند | نام میزبان‌ها با کاما؛ بدون scheme |
| `CORS_ALLOWED_ORIGINS` | بک‌اند | originهای مجاز با scheme و پورت، جداشده با کاما |
| `ADMIN_FRONTEND_ORIGINS` | بک‌اند | originهای مورد اعتماد CSRF پنل؛ در نبود آن از CORS استفاده می‌شود |
| `RENDER_EXTERNAL_HOSTNAME` | Render | میزبان سرویس؛ خودکار به allowed hosts اضافه می‌شود |
| `SALES_REPORT_DEMO` | بک‌اند | پیش‌فرض `1`: آمار تولیدشده نمایشی؛ `0`: خاموش‌کردن آمار نمایشی |
| `VITE_API_BASE_URL` | فرانت‌اند/build | origin بک‌اند برای کاتالوگ؛ بدون مسیر API |
| `API_PROXY_TARGET` | Vite | مقصد پراکسی توسعه؛ پیش‌فرض `http://127.0.0.1:8000` |

نمونه production:

```dotenv
DJANGO_DEBUG=0
DJANGO_SECRET_KEY=<generated-secret>
DATABASE_URL=postgresql://<user>:<password>@<host>/<database>?sslmode=require
CORS_ALLOWED_ORIGINS=https://your-store.example
ADMIN_FRONTEND_ORIGINS=https://your-store.example
VITE_API_BASE_URL=https://your-backend.example
```

این نمونه شامل مقدار واقعی نیست. مقادیر محرمانه را در Git، README، اسکرین‌شات یا پیام عمومی قرار ندهید. فایل `.env.example` ریشه تعدادی متغیر قدیمی AI Studio هم دارد؛ وجود آن‌ها به معنی نیاز اجرای معمول فروشگاه به Gemini نیست.

## ادمین و دسترسی‌ها

پنل از حساب مدیر Django استفاده می‌کند؛ حساب ثبت‌نام مشتری با ادمین متفاوت است. ورود مدیر با **username** انجام می‌شود، نه جست‌وجوی خودکار ایمیل.

```powershell
python manage.py createsuperuser --username YOUR_ADMIN_USERNAME --email YOUR_ADMIN_EMAIL
```

تغییر رمز حساب موجود:

```powershell
python manage.py changepassword YOUR_ADMIN_USERNAME
```

برای مدیر آنلاین، `DATABASE_URL` همان ترمینال باید دقیقاً به دیتابیس استفاده‌شده در Render متصل باشد. آن را از Environment سرویس بردارید؛ URL صفحه کنسول Neon، connection string نیست.

بررسی مقصد بدون نمایش رمز:

```powershell
python manage.py shell -c "from django.conf import settings; d=settings.DATABASES['default']; print(d['ENGINE']); print(d.get('HOST')); print(d['NAME'])"
```

مدیر باید فعال و staff باشد؛ مجوزهای مدل‌ها نمایش و ویرایش را کنترل می‌کنند. دسترسی سفارش‌ها برای superuser یا دارنده `catalog.view_customerorder` است.

## سفارش و فاکتور آزمایشی

1. با حساب مشتری وارد شوید و مشخصات و آدرس را تکمیل کنید.
2. از کاتالوگ متصل به API، محصول موجود به سبد اضافه کنید.
3. ثبت سفارش، سفارش را در دیتابیس سرور ذخیره می‌کند؛ قیمت ارسالی مرورگر مبنای محاسبه نیست.
4. در حساب مشتری → تاریخچه سفارش‌ها، نتیجه پرداخت آزمایشی را انتخاب کنید.
5. همان فاکتور در پنل مدیر → سفارش‌ها و فاکتورها قابل مشاهده است.
6. با دکمه چاپ، از مرورگر چاپ یا Save as PDF بگیرید.

فاکتور شامل شماره، زمان، خریدار و نشانی، تلفن، اقلام، تعداد، قیمت واحد، جمع، ارسال، تخفیف، مالیات محاسبه‌شده، مبلغ نهایی و شناسه و وضعیت آزمایشی است. اطلاعات ثبت‌نشده با برچسب مشخص نمایش داده می‌شوند.

**محدودیت‌ها:** پرداخت واقعی، اعتبارسنجی درگاه، صدور سند مالیاتی، محاسبه مالیات قانونی و گردش عملیاتی ارسال پیاده‌سازی نشده‌اند. مالیات و تخفیف فعلاً صفرند. سفارش آزمایشی رزرو یا کسر موجودی انجام نمی‌دهد. پنل فعلاً آخرین ۲۰۰ سفارش را می‌گیرد. گزارش فروش همچنان از آمار نمایشی مستقل استفاده می‌کند و به سفارش‌های جدید وصل نشده؛ با `SALES_REPORT_DEMO=0` مقادیر نمایشی صفر می‌شوند.

## مسیرهای API

آدرس‌های زیر مربوط به Django هستند:

| مسیر | کاربرد |
| --- | --- |
| `GET /healthz/` | سلامت اتصال دیتابیس |
| `GET /api/v1/catalog/` | کاتالوگ فروشگاه |
| `GET /api/v1/categories/` | دسته‌ها |
| `GET /api/v1/categories/<slug>/` | جزئیات دسته |
| `GET /api/v1/products/` | محصولات با جست‌وجو، فیلتر و صفحه‌بندی |
| `GET /api/v1/products/<slug>/` | جزئیات محصول |
| `GET /api/v1/articles/` | مقاله‌های عمومی |
| `/api/v1/products/<slug>/reviews/` | نظرات محصول؛ روش نوشتن نیازمند حساب است |
| `GET/POST /api/v1/account/session/` | نشست، ورود، ثبت‌نام و خروج مشتری |
| `GET/POST /api/v1/account/profile/` | مشخصات مشتری |
| `GET/POST /api/v1/account/orders/` | سفارش‌های مشتری و عملیات آزمایشی |
| `GET/POST /api/management/session/` | نشست و ورود مدیر |
| `GET /api/management/catalog/` | کاتالوگ مدیریت |
| `/api/management/products/...` | ایجاد و ویرایش محصول و عملیات آن |
| `/api/management/articles/...` | مدیریت مقاله |
| `/api/management/reviews/...` | مدیریت نظر |
| `/api/management/workbook/` | ورود و نمونه Excel |
| `/api/management/sales/` | گزارش فروش |
| `/api/management/sales/export/` | خروجی گزارش |
| `/api/management/login-logs/` | تاریخچه ورود مدیر |
| `GET /api/management/orders/` | سفارش‌ها و فاکتورها |

در production درخواست مرورگر برای حساب از `/api/customer-account?endpoint=session|profile|orders` و برای مدیریت از `/api/admin-panel?path=...` عبور می‌کند. مسیرهای Django را با مسیر تابع Vercel اشتباه نگیرید. درخواست‌های نوشتن نشست‌محور نیازمند CSRF هستند؛ endpointها و جزئیات بدنه در کد view و client مشخص‌اند.

## تست و ساخت

از ریشه:

```powershell
npm.cmd run lint
node --test tests/*.test.js
npm.cmd run build
npm.cmd run preview
```

`lint` در این پروژه اجرای `tsc --noEmit` است. `preview` فقط خروجی build را نمایش می‌دهد و توابع Vercel را اجرا نمی‌کند؛ برای تست کامل حساب و پنل جایگزین `dev` یا محیط Vercel نیست.

از پوشه backend با محیط توسعه و دیتابیس تست مناسب:

```powershell
python manage.py check
python manage.py makemigrations --check --dry-run
python manage.py test
```

کاربر PostgreSQL برای تست‌های Django باید مجوز ساخت دیتابیس تست داشته باشد. تست‌ها را به دیتابیس production متصل نکنید. تست‌های سفارش در `catalog.test_orders` قیمت سمت سرور و وضعیت پرداخت آزمایشی را بررسی می‌کنند.

## دیپلوی

### Neon

- پروژه و شاخه مخصوص محیط آنلاین را انتخاب کنید.
- Connection string PostgreSQL را با TLS در `DATABASE_URL` سرویس Django قرار دهید.
- هیچ connection string دیتابیس در متغیرهای `VITE_*` قرار نگیرد.
- پیش از migration یا تغییرات مهم، نسخه پشتیبان یا نقطه بازیابی مناسب داشته باشید.

### Render — بک‌اند

ریپو را به سرویس Python با root directory برابر `backend` متصل کنید. تنظیمات نسخه‌شده در `render.yaml` هستند.

Build command:

```bash
pip install -r requirements.txt && python manage.py collectstatic --noinput
```

Start command:

```bash
python manage.py migrate --noinput && python manage.py prune_admin_logins && gunicorn arena.wsgi:application --bind 0.0.0.0:$PORT
```

Health check: `/healthz/`. متغیرهای secret، database و origins را تنظیم کنید. اگر Auto Deploy خاموش است، پس از پوش تغییرات بک‌اند باید **Deploy latest commit** اجرا شود. وضعیت Live و مسیر API مورد تغییر را هر دو بررسی کنید؛ موفقیت build به‌تنهایی کافی نیست.

### Vercel — فرانت‌اند و پراکسی‌ها

- Root directory: ریشه ریپو.
- Build: `npm run build`.
- Output directory: `dist`.
- مقدار `VITE_API_BASE_URL`: origin بک‌اند Render.
- فایل `vercel.json` و پوشه `api` باید در منبع deployment باشند.
- پس از تغییر متغیرهای `VITE_*` دوباره build/deploy لازم است.

خروجی فروشگاه و مدیریت در یک build تولید می‌شود. کاتالوگ production برای origin فعلی از `/_catalog` هم استفاده می‌کند. توابع حساب و پنل کوکی‌ها و هدر CSRF را به بک‌اند منتقل می‌کنند.

**تغییر دامنه یا بک‌اند:** آدرس Render در `api/customer-account.js`، `api/admin-panel.js`، پراکسی قدیمی `api/management/[...path].js`، `vercel.json` و شرط origin در `src/main.jsx` ثبت شده است؛ همه نقاط مرتبط، CSP، allowed hosts و trusted origins را هماهنگ کنید.

نشانی‌های پیکربندی‌شده فعلی (تضمین در دسترس بودن لحظه‌ای نیست):

- فروشگاه: https://arena-pure-shop.vercel.app
- پنل: https://arena-pure-shop.vercel.app/admin
- بک‌اند: https://arena-pure-catalog.onrender.com

Compute رایگان ممکن است پس از بیکاری دیر پاسخ دهد. محدودیت شبکه کاربران نیز مستقل از سالم بودن build است.

## تصاویر و محتوا

- تصاویر عمومی محصول: `public/images/products/`.
- پوسترها: `public/images/banners/`.
- تصاویر مقالات: `public/images/articles/`.
- مسیر مصرف در مرورگر از `/images/...` شروع می‌شود؛ `public` بخشی از URL نیست.
- نگاشت بخشی از تصاویر اولیه در `src/data/productImages.js` است.
- ترجیحاً WebP با نام قابل تشخیص و ابعاد یکدست استفاده کنید.
- تغییر تصویر در seed فرانت‌اند، رکورد موجود دیتابیس را خودکار تغییر نمی‌دهد؛ محصول آنلاین را از پنل یا روش migration/seed آگاهانه ویرایش کنید.
- تصاویر آپلودی محصولات و مقاله‌ها در مدل‌های مربوطه در دیتابیس نگهداری و از مسیر media عرضه می‌شوند؛ فقط فایل محلی Render مبنای ماندگاری آپلودها نیست.

پوسترهای تولیدشده و یادداشت پرامپت‌ها در پوشه banners موجودند. پیش از انتشار عمومی، مجوز استفاده از تصاویر، علائم و محتوای ورودی را بررسی کنید.

## رفع اشکال

| نشانه | بررسی |
| --- | --- |
| `Activate.ps1 cannot be loaded` | ExecutionPolicy در همان Process یا اجرای مستقیم Python venv |
| `ModuleNotFoundError` | Python درست و نصب requirements داخل همان venv |
| `KeyboardInterrupt` | اجرای دستور قطع شده؛ آخر traceback را بررسی کنید و بدون قطع زودهنگام دوباره اجرا کنید |
| خطای اتصال PostgreSQL | سرویس، host، port، نام دیتابیس، کاربر و رمز را بررسی کنید |
| ادمین ساخته شده ولی ورود آنلاین ناموفق است | HOST و NAME دیتابیس زمان createsuperuser را با Render تطبیق دهید |
| نام کاربری یا رمز مدیر نادرست | username واقعی، رمز، فعال‌بودن و staff بودن حساب |
| ۴۰۴ در پنل | پاسخ تابع Vercel و مسیر Django و کامیت فعال Render را جدا بررسی کنید |
| `Invalid management path` | نسخه جدید پراکسی مدیریت باید پارامترهای query را جدا پردازش کند؛ فرانت‌اند و پراکسی را هم‌زمان دیپلوی کنید |
| ۴۰۳ یا خطای CSRF | origin پنل، trusted origins، HTTPS و کوکی‌های نشست را بررسی کنید |
| migration اعمال‌نشده | در محیط و دیتابیس درست `python manage.py migrate` اجرا کنید |
| سایت بدون تغییرات جدید | کامیت Production هر دو سرویس، نتیجه deploy و سپس cache مرورگر را بررسی کنید |
| حساب در preview کار نمی‌کند | `vite preview` توابع Vercel را اجرا نمی‌کند |
| کاتالوگ نمایشی یا سفارش غیرفعال | `VITE_API_BASE_URL` و سلامت API زنده را بررسی کنید |
| Timeout فقط در یک شبکه | با شبکه دیگر مقایسه کنید؛ Timeout به‌تنهایی دلیل قطعی فیلترینگ نیست |

برای گزارش خطا، URL، مرحله بازتولید، status و متن پاسخ Network و کامیت فعال را بفرستید؛ cookie، رمز، secret و connection string را حذف کنید.

## پک‌ساز هدیه

صفحه `/gift-builder` برای ساخت پک متناسب با بودجه در دسترس است. ورودی آن در منوی هدر و بنر صفحه اصلی، بلافاصله بعد از دسته‌بندی‌ها قرار دارد. گزینه‌های آرایشی و عطر از هدر حذف شده‌اند و همچنان در دسته‌بندی‌های فروشگاه وجود دارند.

### روش استفاده

1. بودجه کل را با اعداد فارسی یا انگلیسی وارد کنید، از اسلایدر کمک بگیرید یا یکی از مبلغ‌های پیشنهادی را انتخاب کنید. رقم‌ها به فارسی نمایش داده می‌شوند.
2. مناسبت و سلیقه را از منوهای انتخاب استایل‌شده تعیین کنید.
3. «پیشنهاد متناسب با بودجه» را بزنید؛ حداکثر سه محصول موجود با احتساب هزینه ارسال پیشنهاد می‌شوند. انتخاب فعلی بر مبنای قیمت است و از مدل هوش مصنوعی استفاده نمی‌کند.
4. پس از پیشنهاد، فقط محصولات منتخب نمایش داده می‌شوند. با «ویرایش پک و دیدن همه محصولات» می‌توانید فهرست را باز کنید و اقلام را تغییر دهید.
5. رنگ کارت و پیام دلخواه تا ۲۰۰ نویسه را تعیین کنید.
6. پک را به سبد اضافه کنید. محصولات قبلی سبد حفظ می‌شوند؛ قیمت نهایی و هزینه ارسال کل سبد را پیش از ثبت سفارش بررسی کنید.

جمع اقلام، ارسال و بودجه باقی‌مانده در خلاصه پک نمایش داده می‌شوند. در موبایل، مبلغ و دکمه افزودن پایین صفحه ثابت هستند. افزودن پک خالی، پک بالاتر از بودجه یا هنگام قطع کاتالوگ زنده غیرفعال است.

### سفارش و محدودیت‌ها

- کارت و انتخاب رنگ در نسخه فعلی رایگان و آزمایشی‌اند؛ بسته‌بندی فیزیکی تضمین نمی‌شود.
- مناسبت، رنگ و پیام در snapshot سفارش دیتابیس ذخیره و در فاکتور مشتری و مدیر نمایش داده می‌شوند؛ migration جدیدی برای این ویژگی لازم نیست.
- اطلاعات هدیه تا پیش از ثبت سفارش در state فرانت‌اند است و با رفرش صفحه از بین می‌رود.
- اطلاعات هدیه در سطح سفارش نگهداری می‌شود؛ افزودن پک بعدی، مشخصات هدیه قبلی را جایگزین می‌کند. چند بسته مستقل در یک سفارش پشتیبانی نشده است.
- تغییر قیمت یا موجودی سرور می‌تواند نتیجه ثبت سفارش را عوض کند؛ قیمت و موجودی معتبر را بک‌اند تعیین می‌کند.
- پرداخت و فاکتور همچنان آزمایشی‌اند.

### فایل‌های مرتبط

| فایل | کاربرد |
| --- | --- |
| `src/pages/GiftBuilder.jsx` | صفحه، پیشنهادها، انتخاب‌ها و بنر ورودی |
| `src/pages/GiftBuilder.css` | پوستر، فرم، منوهای انتخاب و چیدمان موبایل |
| `src/components/SelectMenu.jsx` | انتخاب‌گر مشترک با کنترل صفحه‌کلید |
| `public/images/banners/gift-studio-v1.webp` | پوستر فشرده WebP، حدود ۶۶ کیبی‌بایت |
| `backend/catalog/order_views.py` | اعتبارسنجی و ذخیره اطلاعات هدیه |
| `shared/Invoice.jsx` | نمایش کارت هدیه در فاکتور دو پنل |

پس از تغییر این فایل‌ها در اجرای Docker، از ریشه ریپو `docker compose up -d --build` را اجرا کنید. برای محیط آنلاین، تغییرات فرانت‌اند و تابع‌ها روی Vercel و تغییرات بک‌اند روی Render باید جداگانه فعال شوند.

## بازخورد ثبت نظر

فرم نظر محصول، متن خالی یا صرفاً فاصله را با پیام فارسی رد می‌کند. متن باید حداقل پنج نویسه داشته باشد و نام نمایشی نیز الزامی است. پس از پاسخ موفق سرور، پیام ثبت موفق و انتظار تأیید مدیر نمایش داده می‌شود؛ نمایش عمومی نظر تابع تأیید مدیریت است. متن نظر قبل از ارسال از فاصله‌های ابتدا و انتها پاک می‌شود.

## مشارکت و محدودیت‌ها

1. تغییر را در شاخه مجزا آماده کنید.
2. تست مرتبط و build/type-check را اجرا کنید.
3. برای مدل جدید migration نسخه‌شده بسازید.
4. با پیام انگلیسی مطابق الگوی ریپو کامیت کنید: `feat:`، `fix:`، `style:`، `docs:`.
5. در توضیح تغییر، رفتار جدید، روش بررسی و محدودیت‌ها را بنویسید.

`npm run clean` فعلی از دستور Unix استفاده می‌کند و برای PowerShell خالص قابل اتکا نیست. برای اجرای عادی نیاز به آن نیست.

بخش مشتریان پنل هنوز placeholder است. این ریپو برای فروش واقعی به تکمیل پرداخت، مدیریت موجودی و ارسال، اطلاعات قانونی فاکتور و اتصال گزارش‌های واقعی نیاز دارد. README ادعای آماده‌بودن این بخش‌ها برای production ندارد.

فایل LICENSE در ریشه فعلی وجود ندارد؛ این README مجوز مستقلی برای بازنشر کد یا دارایی‌ها اعطا نمی‌کند.

جزئیات بیشتر: [راهنمای بک‌اند](backend/README.md)، [تنظیم Render](render.yaml)، [تنظیم Vercel](vercel.json).
