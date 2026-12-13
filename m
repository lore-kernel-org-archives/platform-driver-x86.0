Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797176748;
	b=TYrNWc97m+9pusTdYK9jNfFyueKLu27IYY2fFH+IFip8ObZo7WqVC4OpbmPmh6XHJOP7
	 gpr7RhMIBfGkOLLQKc+ERVoY/fkqb8SM930J8VzWtb/Mz63CnIrguTLNBJBsyB9JGGyCv
	 zfag4uSEbLry2T2106VjYOu7iNcBAWFrhmYtwA8NjjGw2qzU3Mv9nAPaYk+WRtHR/RrrZ
	 o6U9+rx6S1DjfsOWrtrbcfoNZpd/JwQS/At9hJYURvTpiH3NZZGzpRfr/KMlxCMEnt+5E
	 vKgF7/9Njn90W86LUndvgfcuHXapdYVBha3DCQFoHAGGk1ebgflfytLALbUHxewdtsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=eOk6DbKSj1rINzwyYjrzYK8v26jvX82mItNkyen9yV4=;
	b=WNBs33+OPJu+hwLwAAR4YJy9XVeQmoxHRclRoadV/zfn8rrB/9llNwlgfCUDn/KT5V6y
	 Gch1FH92iar4kEQ2LmiIBlMk+3s/mS2VONXKhVOlBmUdHS/avLGy62Zs1d0c1xL+TzA1a
	 N+FoozHl09/ZPZ3VHhzQZKBOYqmYaTE7uZiA1sh3JTDAywViPkqd2qEIognViVVPSS2Js
	 mA0VOY/qxHACNDpWcds1yFfVyGqg35Yi8qIlyk8NKIQC46pL2FrIhROHscSs8AqV8OOCd
	 3dMl4adPqXn5BRg/6aeyc3aItMB/Boj1tsNlPQj6hvPr7yhb6O1849hxeFAu6PAVSBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQW8oMKf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A3B606A31D
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 15:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQW8oMKf
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso1425033c88.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 07:45:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797176746; cv=none;
        d=google.com; s=arc-20260327;
        b=qh2IJfESXLZS1k7HDWcViJ1bmtwmq71k/9sG8URudJpO7KjKKpKiNFbpUYDgTMg8pE
         6pASbTQkHSZWpCC7Dymj3sgfO/mvY4WWAZYFA8f0NCZYybuzj5KOaRdDLBbXyA8uaPKN
         eqjmUX8HfnsaOJItzL7i48UcXkEyfQufdXzrk8Pe/4OEBX0hLQqngMEnuuS6eTo85ZMi
         Tv2zEmmnYYdAxiHNW8oL9Bkf6jCxFVrTQqBs5jwI3UyEXbczwRFeXTnmb5fOMiQazzQ0
         hd3Tphp+zkSTabGahHpVQyfm8gsPAFiJ/j0eRVueC9CZs7sZH9+DyW7hAQztZdDteFvc
         N09w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=eOk6DbKSj1rINzwyYjrzYK8v26jvX82mItNkyen9yV4=;
        fh=G0NuznPoLqQXfGWTuZ4d8EOC9YMZKYJ7IRcOo6BGg/0=;
        b=KHhxj+4QZS5GGmxAJ2LnPd+pd35joVe3hRJf8DxTebrgPLWiW44tNxZiwwuB14aJ+P
         lfzcJQItNsz3byRZIJwVOkA+TH9df6igWk/7aWW+NuB1eqGYJDp8tFvULeIZPXNzUJbS
         KSCKldvaqCRoFfAuCLQv7zm9staUB3gPEu3tj8oNweUEg33NiQtLbSLoRvBdISiVjviD
         nAqGYcwc9K5pDYbt0pYQKHRUY5DOCbbcA8R5SaVSMnU3B4THeSSBj2FL7WZMdd86Mrqj
         M+T+GQAPQwzzcTCJ2sXMGpUHjEY+sSZisIlAUMLUnLRwmNsTmQZlNvsxjCOCyfQLa3s+
         oTJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176746; x=1797781546; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eOk6DbKSj1rINzwyYjrzYK8v26jvX82mItNkyen9yV4=;
        b=mQW8oMKf4wl3H6w8daiuTsTgUT7ujHztnotOjgNnpqePP5zWQvkyOEWz42yUCsY1mT
         Hk4SZLpINnh1mOfIduoASh5MNsnV/4JguNfBpSV8FDkUwLc/JNxm/Pq9oNLg5+1GcJvj
         tzo+VU+zWfFu2PYoe+i5Tg1xJNLtZzQBu0s2QHvT5SBZLNV8pXIbmCFcsdC/ZqKN1yv+
         w3Ah99ZXCLFWmemc8k6YnCScL3T/bOwHGN9ABV1KT6kpRT51TncxnujMO1BoTpUIEGtG
         W20HA5TC8kOg2gqLsJA1PpR4VyiUy+11ZKKtvqAoUWUjPQLRG/YSfSaiQtPYRsgJxTIW
         dZPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176746; x=1797781546;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eOk6DbKSj1rINzwyYjrzYK8v26jvX82mItNkyen9yV4=;
        b=jJqeceSQMYEtmkNLcSCyY3mbDqLejmoZv5M7i+bwIF50+qFRW74Wg3PFlIzglFt97j
         tPtQ7lQyPagWrJtElg7IlXsujgoxA4ozYAc2j8AZo/qKKxNUMh2E4efNZgTQnV55hZEu
         GTBGKzR6K5h0msaosB5hHS5OZjYB5TamEdKC8cSno0H/GdZTwfuxAD1mAktJ3LkJl6O3
         Yp6fwe7DCCeOzpdE6W+iN+bps3xGGm4rs6zHI+giD/eun/gJYW30lAts9b7Ej4o1x91Q
         Mwbjq21hk7RT7ei3UzF6ktp/Soa2k46quDR6oFqRcmFv4OkDVfXlz11juj8MpRjzAKYT
         qyRg==
X-Forwarded-Encrypted: i=1; AL+hErHgT3Yrqjn/0j5Niwty61Ap5OJ7mdvz5fsqi11apmWWbiIYkhqfMVrHmIJPDa8VW8HOE1cHNGJgi8/TfPhs5zeKnb89@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZrUIn6VWx6tYg7EzJa40DlQftgqVBVS7vfHAIhMnRQ3c+LkA2
	aECJr4JeesCBQtsf8ziCfuEb+ECiaef6F/SROD6f+7o0Gujla+Mny2IWHsYT5fPu3UsT8xrjVRq
	5WvMg/X83+z2D29iP6a3ZNVubzbl/Z8c=
X-Gm-Gg: AZFdTZctiRKmYnAhYNfuWxfc0r7NHHwlxcQRCfqfvQmgiLfHr4KTJsxpesOfHZOXRij
	ObUYlhF70DOT1euii6ET7rtdniwCAavHRH08bgcculBta2LOCu5hnq7NWokViMBwqFkUrIpZ9mg
	YmN0J5HsQneKk8rOJAP90WPT4aJaOw4IweYCqWu4ALq5YgNoTZfpEqW+WDCvKiN040Ct5So0VPx
	HGLraMnHThtDnUlLgqgiwfvzed1RRqaAOScUwNAHulugDG1kQilwdeVjoide/tun8zJAUvNQViW
	bGbQBrR5lGWkRBiqIIsri4o7cmp2CKNB4k4VRW3IFzfNgrwYmrFF0Hpi2DCVLemieY2weq43Nln
	SvOD5HsJYbMOF/ODNdQ6Qfw4SFRObS6TxaNBLdQ==
X-Received: by 2002:a05:7023:c9d3:20b0:1b6:1a65:1e81 with SMTP id
 a92af1059eb24-1b621bc91ccmr3523523c88.22.1797176746488; Sun, 13 Dec 2026
 07:45:46 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 10:45:45 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 07:45:37 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Sun, 13 Dec 2026 10:45:45 -0500
X-Gm-Features: Aa3M54quhQ0H_3olkN4p-9NboX560tebYZB-gqOXKGzFkHxW2Ir0yl4U10hsA-o
Message-ID: <CAFJmquDEKu8rNBiNt59qtNOKTVLNVLxFmVep1Bz5Ky28pWn_7Q@mail.gmail.com>
Subject: [PATCH 0/3] platform/x86: bitland-mifs-wmi: Add MIFS v2 support for
 Xiaomi TM2424
To: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org
Cc: qby140326@gmail.com, chris@miget.com
Content-Type: text/plain; charset="UTF-8"

On the Xiaomi Book Pro 14 2026 (board TM2424, BIOS XMAPT4B0P0A0A), the
Bitland MIFS (MiInterface) WMI interface uses MIFS v2 firmware semantics:
several MIFS v1 functions (GPU mode, fan speeds, RGB keyboard backlight,
max fan switch, CPU temperature) are unimplemented (0xE000 /
-EOPNOTSUPP), while function 0x1000 sub-command 0x02 manages battery
charging end thresholds and 0x0A00 sub-command 0x05 controls the
microphone mute LED.

This 3-patch series adds full MIFS v2 support on top of pdx86/for-next
without altering legacy models:

1. Quirk-gate unsupported MIFS v1 sysfs attributes, hwmon, and keyboard
   backlight registration under tm2424_quirks (and hide control sysfs
   attributes on the event WMI device), while marking CapsLock events as
   KE_IGNORE and letting WMI_EVENT_KBD_BRIGHTNESS reach the keymap.
2. Add native battery charge_control_end_threshold support (40%..100%)
   via devm_battery_hook_register() and power_supply_register_extension(),
   plus depends on ACPI_BATTERY in Kconfig.
3. Add native "platform::micmute" LED support with default_trigger set to
   "audio-micmute", suppressing the synthetic 0x21 echo emitted ~150 ms
   after WMAA updates.

Tested on Xiaomi Book Pro 14 2026 (TM2424): verified clean sysfs/hwmon/led
exposure, 40%-100% battery charge limit reads/writes, and ALSA ctl-led
audio-micmute trigger toggling without echo oscillation.

Qianyou Wu (3):
  platform/x86: bitland-mifs-wmi: Quirk-gate unsupported MIFS v1
    features
  platform/x86: bitland-mifs-wmi: Support battery charge end threshold
  platform/x86: bitland-mifs-wmi: Support mic-mute LED on MIFS v2

 drivers/platform/x86/Kconfig            |   1 +
 drivers/platform/x86/bitland-mifs-wmi.c | 357 ++++++++++++++++++++++--
 2 files changed, 330 insertions(+), 28 deletions(-)

-- 
2.56.1
