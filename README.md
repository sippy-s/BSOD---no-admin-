# Windows Hard Error – BSOD Demonstration

## Overview

This project is a Windows Batch and PowerShell script that uses C# interoperability to communicate with low-level Windows Native APIs.

Its primary purpose is to demonstrate how Windows handles critical system errors through native system functions.

**Important:** This is not a visual BSOD simulator. Under certain conditions, executing the script may trigger a real Windows system crash.

## Technologies Used

- **Batch:** Script initialization and PowerShell execution.
- **PowerShell:** Runtime execution and C# compilation.
- **C#:** Access to native Windows functions.
- **Windows Native API:** Interaction with low-level system error-handling mechanisms.

## Native APIs

### RtlAdjustPrivilege

A Windows Native API function used to adjust privileges associated with a process or thread.

### NtRaiseHardError

A Windows Native API function used to raise a hard error and request a system-defined response.

## How It Works

The script follows this general sequence:

1. Initializes the Batch environment.
2. Extracts and executes the embedded PowerShell code.
3. Defines C# methods for accessing Windows Native APIs.
4. Attempts to adjust the required system privilege.
5. Invokes the native hard-error mechanism.
6. Reports the returned status if execution continues.

## Requirements

- Windows operating system
- Windows PowerShell
- .NET Framework support for `Add-Type`
- Appropriate system permissions

## Security Warning

**This script can cause an actual Windows system crash.**

Potential consequences include:

- Unexpected system interruption.
- Loss of unsaved work.
- Data corruption in certain circumstances.
- Unexpected behavior depending on Windows version and system configuration.

Do not execute this script on your primary computer or a system containing important data.

## Limitations

- Native API behavior can vary between Windows versions.
- Successful privilege adjustment does not guarantee a particular system response.
- The script does not guarantee that Windows will recover without problems.
- A successful API call does not necessarily mean that a BSOD occurred.

## Disclaimer

This project is intended for educational research into Windows Native APIs and operating-system error handling.

The author assumes no responsibility for data loss, system instability, or damage resulting from execution.

---

**Project:** Windows Hard Error – BSOD Demonstration  
**Language:** Batch / PowerShell / C#  
**Platform:** Microsoft Windows  
**Category:** Windows Internals / Native API Research





# خطای بحرانی ویندوز – نمایش صفحه مرگ آبی (BSOD)

## معرفی پروژه

این پروژه یک اسکریپت ترکیبی مبتنی بر Batch، PowerShell و C# است که از طریق توابع سطح پایین ویندوز (Windows Native API) با سیستم‌عامل ارتباط برقرار می‌کند.

هدف اصلی آن بررسی نحوه مدیریت خطاهای بحرانی در ویندوز و سازوکار ایجاد خطاهای سیستمی است.

**توجه:** این پروژه یک شبیه‌ساز تصویری BSOD نیست. اجرای آن در شرایط خاص ممکن است باعث بروز صفحه مرگ آبی واقعی و از کار افتادن سیستم شود.

## فناوری‌های استفاده‌شده

- **Batch:** راه‌اندازی اولیه اسکریپت و اجرای PowerShell.
- **PowerShell:** اجرای دستورات و کامپایل کد C#.
- **C#:** برقراری ارتباط با توابع داخلی ویندوز.
- **Windows Native API:** تعامل با سازوکارهای سطح پایین سیستم‌عامل.

## توابع اصلی ویندوز

### RtlAdjustPrivilege

یکی از توابع داخلی ویندوز برای تغییر وضعیت مجوزهای امنیتی مربوط به یک فرایند یا نخ اجرایی است.

### NtRaiseHardError

تابعی از Windows Native API برای ایجاد یک خطای بحرانی و درخواست واکنش مشخص از سیستم‌عامل است.

## نحوه عملکرد

اسکریپت به‌صورت کلی مراحل زیر را دنبال می‌کند:

1. محیط اولیه Batch را آماده می‌کند.
2. کد PowerShell تعبیه‌شده را استخراج و اجرا می‌کند.
3. توابع C# موردنیاز برای ارتباط با Windows Native API را تعریف می‌کند.
4. تلاش می‌کند مجوز سیستمی موردنیاز را تغییر دهد.
5. مکانیزم ایجاد خطای بحرانی ویندوز را فراخوانی می‌کند.
6. در صورت ادامه اجرای برنامه، وضعیت بازگشتی عملیات را نمایش می‌دهد.

## پیش‌نیازها

- سیستم‌عامل ویندوز
- Windows PowerShell
- پشتیبانی از .NET Framework و دستور Add-Type
- مجوزهای امنیتی متناسب با عملیات موردنظر

## هشدارهای امنیتی

**اجرای این اسکریپت ممکن است باعث Crash واقعی ویندوز شود.**

پیامدهای احتمالی عبارت‌اند از:

- توقف ناگهانی عملکرد سیستم.
- از دست رفتن اطلاعات ذخیره‌نشده.
- احتمال آسیب به داده‌ها در شرایط خاص.
- رفتارهای پیش‌بینی‌نشده با توجه به نسخه ویندوز و پیکربندی سیستم.

این اسکریپت را روی رایانه اصلی یا سیستمی که اطلاعات مهمی در آن قرار دارد اجرا نکنید.

## محدودیت‌ها

- رفتار توابع Native API ممکن است در نسخه‌های مختلف ویندوز متفاوت باشد.
- موفقیت در تغییر مجوزها لزوماً به معنای موفقیت عملیات بعدی نیست.
- هیچ تضمینی برای بازیابی بدون مشکل ویندوز پس از اجرای اسکریپت وجود ندارد.
- دریافت پاسخ موفق از یک تابع API الزاماً به معنای رخ دادن BSOD نیست.

## سلب مسئولیت

این پروژه با هدف آموزشی و تحقیقاتی، برای آشنایی با Windows Native API و نحوه مدیریت خطاهای بحرانی در سیستم‌عامل ویندوز تهیه شده است.

نویسنده مسئولیتی در قبال از دست رفتن اطلاعات، ناپایداری سیستم یا خسارات ناشی از اجرای این اسکریپت بر عهده نمی‌گیرد.

---

**نام پروژه:** Windows Hard Error – BSOD Demonstration

**زبان‌های برنامه‌نویسی:** Batch / PowerShell / C#

**سیستم‌عامل هدف:** Microsoft Windows

**دسته‌بندی:** Windows Internals / Native API Research

**نوع پروژه:** تحقیق و بررسی سازوکار خطاهای بحرانی ویندوز
