Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009345;
	b=EArplj+eLNrb7W5NDnZdOHj7zFFta4SLrvCu0AfU78B32Hv2SOOOmkhN/Bj4ChWxnhVu
	 i2u3LlYMyys/FV6I8PL9VEJjv2OEc6s22/94FOrdXpmzhWe+hElVmWGbK08XxeKADDt3o
	 kkDlvQyCi5+gsGrNHZRqTIpjl+DyuBekSrs/5iDqywYc8/nfWjIgxM19ksFYyS21YgkWz
	 VOovvp0tHk3/nPmlxhTmSimnQEVo84hjDRf+32NIaRqL7va4OrJYMizP8s++6cf2KQRSW
	 n6KdahL9tsNK6z5tWsFLjZQQ00CxyRaCWErHIbD7z9d5xU+lh0olmYobCl9a7cLFByA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
	b=Y/uD7xBL1qlZhwVhie8lIsCpp/iPBDGv6ejAWzXiUaKFVdD3f+E/WwfDDZCMUkEX0FIP
	 48tnd3GgP1MhU/kFNUwxrePqEbpD/FbYWdjeDuR3/2QWNBhvUw/YBdb55VyMUaCZ8s+D6
	 FM9hJLcF7GqaflQLMfabqR0wwnE8C/vm/lxlwaP0HX8b2/QaZ06xtUov6m0DsizYa6rAk
	 XAP8Zc7wRZtzDCpf5qZl3jo88w98fubPnhZAjq8KZgZ2GRzKVQzBFl6jEvDpPkT3hD5DC
	 kR0lzhdg6DC7y3RPRbt9HTv87+Ky9ns/QJ31f9YTR7aIwPiJumtSWw5fnNHOWJrGGGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKdpi27G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D55606A331
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 17:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D55606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKdpi27G
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0082525edso10914581fa.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 09:15:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009343; cv=none;
        d=google.com; s=arc-20260327;
        b=U7ahiIn4TmZNBHJ2Q4XC1jP+0O4+XbLyOrUUUGpH/h1n/h/sxKZwxEkQ3jDWwY7Rne
         0tWjY0zDPwSKB9iosk7i5qWRNHEFwBGYcQ8pxBZKiIkR5YCfnAi4kVHR/FWfg58fSA4x
         BqDa47oXZk+wHqy1CHk0epEgd6V7l9cHfSpVuqb4m4W55dTBXF3CTeSCG3JjkHCXeBq8
         BtHcMl8eYIgatRVyKpIdjlmFy/QR8IwASuF3gcIHR/GC4FCcjpOWo5uqugSS0iDh2ApD
         d82NDGXxlRxCTipxlOhZqFmBByYZygMr4BLpEo7lhukItN7on1M8LdLRzpTAjAslnHUz
         wwIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
        fh=sYNvIdn1UbbSZg2JQ6fStlQ+VBbqz7QDFHbS4FWdE4Y=;
        b=ZapRxJkSmj3m7p/D0VXZ7/qPTBsYy5KNbVi52r5EV5siXeeIjnHRMBMGnwudkPEiya
         cmGvI8GR5OfCOrvyZW9cMNtjfe7+LZfTjtl49tFA9hYYCWEwQ4jzvY6ztRyl3UQVZ9xi
         8NFcocGZYzb+9NCs0vApgM0CPCa6hiuXL2fEicTtpCRhXDP15ne7FPvUIPYflkBWfC1X
         2FPQXg4OrwM0uzTvwJitW+nt35tH9rJzz+HcY8zGF+iXhFuAvcxnIpfmtTuTsfp3RNVl
         +J/edj1bauC4Gw14RJ6TuRP+eUjdNl9oYQQy4SaSSva4deM0VxiEglnr1EdPlxsxNpN1
         Qo6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009343; x=1797614143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
        b=ZKdpi27GKmunVDGwPDL+Zfz3LPTQH1zIuVNQEM7VjV64dlAVt4fh76BFx8+umyc08g
         P5haGRA5FEVrcS2KXdNd3/Q/ImeqlpfRcouU2a71WOKCw1zV4gkbI4tUH8svghU9zKvS
         deHID69+YfLMPNnfvImlxNxWCLxpKg569ktzSYUf9CMOIjjmpnpsGe7B0X5zbPk4VwXy
         h9zRBcDsgFcX3kJq1Sob9FylHKW8NEL6B+/9wnInehlLzLKngzn7aWbslOcr5vK0ygNB
         +08zV3EtQYyGbMa/2H/1A3IJQymOAypuDOZLJsPtjZ/gJW5F506Bei6pVvjWB1EU3vkY
         KD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009343; x=1797614143;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
        b=Zua/xzRCvxXJnFv6NMeu3PKRjY1RAcb/u4LqVAdsyciBGT6qoqYV0ygdSgy8ezi6Iy
         etq9B48zDPqXe/98hC+heSU7ToIubdjGLbFXbLIJsmvrs0GsdZzDiS9lkMC1hGh1tbQr
         OI71oBjh7zFN6ZVO4g8h/EGkazrcEgL4XjbGEY3N4MxfJBQ/5GqKnkr8egv83YPY5zh3
         NWjzGphaefQnmcMQbgALhTryhGY+6CF7Swq91xrcqSwRKquxjut7hAGTdzuuSxwyjoon
         bMq4J3aRjA5TGiusvN4lDd+MxCvDZIEqypZMO7vt5nEMMYR08ZbkVRwlHPMWO0J3jOoK
         BvPw==
X-Forwarded-Encrypted: i=1; AL+hErEQHV/O7QFev5mwtOJXz+k9KW74S0OVLdIgsBttKsZd/N9OalKj/jK2myjL6xW5mTb/2yH5UkF6PI1qF0XFfHgzaJPl@vger.kernel.org
X-Gm-Message-State: AB4q+uGQNZwXY8arCz7NvkGmF7zdB+PPuusRTHY8WHLPjS/KG29Wp/Hn
	Z+KlKIdfoc1qV7+L/s8WHvLPaw5yoDm3MUvBLNAFPmqgWohZ3dUeXXSN03cE+wThIaZ6cGBAdVI
	H5bBpjW6ZkINbomW9RZ6edfO3gviPuQ==
X-Gm-Gg: AZFdTZd3zPnSY+2bNkdh8f5DvodkivHbaBk3Qk1rcxM+EEuy7WDkIrEptPw92LelCtX
	hXqOR2BAOa8i0rwiK2ldo0unXv77y8GweeZO8DRl6a+GELuzimDHQ8zaOT3AqPRsanTSj//1es/
	oK5Gmkvy0mUYAeaJp8IQ8DocbnjV43G/UlDe+8mfkFdPnpIpJm9WyWg7Or8tzGmrF4fP0n9nj8s
	xp7seakSCvEho9FKLnlC/mQkvcjj+NC+kLV+gFIvN8gojTvwmHt+ZkteHTwB+xiMWYbvgrcWyuO
	nOXaKMtW4VmRSxHP9Psvf7tXvEQt2ehiM5NjnEDLKpNTlVQfBE2g/YLEoHHU68uXYyMdnZ7llra
	V64dXd1q4jT72RkZG/65x7GyoIti22AGuf2spmI2acZf9TAq/JOCow2pEX0/P6nkMlAbgycfzGC
	CHUe7OFGfAL23fDPK/3/OKmbZkZqDeqZ5eBxtfX+JkarHgImww
X-Received: by 2002:a05:6512:a92:b0:5c3:ad49:b8cc with SMTP id
 2adb3069b0e04-5c505531eabmr837757e87.27.1797009342979; Fri, 11 Dec 2026
 09:15:42 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
From: Ayman Bagabas <ayman.bagabas@gmail.com>
Date: Fri, 11 Dec 2026 12:15:31 -0500
X-Gm-Features: Aa3M54qyl8J5Ca8aQ_O8MvvbafSLGsM2vIsSXVc7Nbn43aZpLbdJ4fDXsueIuUY
Message-ID: <CAB3uXr4_=TzvhM+XEtAf+-YdOG0e6T_z1nHjYwULXd1sK5nV+g@mail.gmail.com>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
To: Denis Yakovlev <mfthesun@vivaldi.net>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Denis,

Thank you for introducing these changes. Could you port them to the
out-of-tree module?
https://github.com/aymanbagabas/Huawei-WMI

Best regards,
Ayman


On Thu, Dec 10, 2026 at 1:46=E2=80=AFPM Denis Yakovlev <mfthesun@vivaldi.ne=
t> wrote:
>
> This series adds support for the HONOR MagicBook Pro 16 (2024, DRA-XX)
> WMI/ACPI features in huawei-wmi:
>
> 1. Map EC touchpad toggle events (0x283 / 0x2a3) to KEY_TOUCHPAD_ON
>    and KEY_TOUCHPAD_OFF.
> 2. Register the platform::kbd_backlight LED class device (\GKBM/\SKBM)
>    with hardware-change notifications (0x2b1-0x2b4), suspend/resume
>    handling, and the stop_timeout sysfs attribute (\GKBT/\SKBT) with
>    ABI documentation.
> 3. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
> 4. Expose read-only hwmon fan speed sensors (fan1_input, fan2_input)
>    via \GFNS (0x0802).
> 5. Register platform_profile ("huawei-wmi") via \STUB (0x0E04 / 0x0F04)
>    and handle Fn+P EC events (0x2a0 / 0x2a1) via platform_profile_notify(=
).
>
> All patches were tested on HONOR MagicBook Pro 16 (2024, DRA-XX) and
> compile-tested against pdx86/for-next.
>
> Denis Yakovlev (5):
>   platform/x86: huawei-wmi: add touchpad toggle keys
>   platform/x86: huawei-wmi: add keyboard backlight LED and timeout
>   platform/x86: huawei-wmi: add refresh rate toggle key
>   platform/x86: huawei-wmi: add hwmon fan speed sensors
>   platform/x86: huawei-wmi: add platform_profile support
>
>  .../testing/sysfs-class-led-driver-huawei-wmi |   8 +
>  drivers/platform/x86/Kconfig                  |   2 +
>  drivers/platform/x86/huawei-wmi.c             | 386 ++++++++++++++++++
>  3 files changed, 396 insertions(+)
>  create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huaw=
ei-wmi
>
> --
> 2.53.0
>
