# یادداشت اصلاح نسخه 2.0.1

## رفع خطای GitHub Actions

در فایل `src/BatchVideoStudio.App/Services/FfmpegService.cs` فضای نام `System.IO` به‌صورت صریح اضافه شد. این اصلاح خطاهای مربوط به شناخته‌نشدن `Path`، `File`، `Directory`، `FileInfo` و `FileNotFoundException` را برطرف می‌کند.

## نحوه اعمال

- اگر می‌خواهید فقط خطای فعلی را رفع کنید، کافی است فایل `FfmpegService.cs` را با نسخه داخل این بسته جایگزین کنید.
- اگر کل بسته را جایگزین می‌کنید، محتویات پوشه `BatchVideoStudio_Native` را در ریشه Repository کپی کنید و پوشه مخفی `.github` را هم نگه دارید.
- سپس Commit و Push کنید تا Workflow دوباره اجرا شود.

نسخه پروژه و نصب‌کننده به `2.0.1` افزایش یافته است.

**توجه:** این محیط .NET SDK ندارد؛ بنابراین این اصلاح به‌صورت استاتیک بازبینی شده و Build نهایی باید در GitHub Actions تأیید شود.
