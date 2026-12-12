Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797109600;
	b=U61aguMK74FGb+7fEiFeRN9qTOp+9zyaaaodcTF4W0ZF+9ydJ53QhYhX7YTdvjvxu+Al
	 yNWGqDMI+IoxGf7UIINPHmjLm/OV/E4+ugLwwq9mkMCDAaFHmB/uupEM2UgFjFx0qDVon
	 vK/TAjDKFozCii2khVRn0MFL2pSj6hT1koXsfDIVF5Z+e3+g+GRs2Ipek+0T1c2k1Xjpa
	 r6yRAQ0xBOxwtLTUSbR+nHLCMByJAnRFoxO76488rEUPILTQWliKR84X6jD/GvlPToq1F
	 LoELPc0wUCyyzqlQ5yAFq+qlE5RapxNGSsCP2EY0Ca8ezDw6FPdufdwud3Q+rICmAAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6N+i3lA/6u1zcqu0H0i+VW0X2GNLXjHo3pFbD85eyVQ=;
	b=d48+f2aBq2GV9icI/B+HqHTSJdIvyPDJaJBu9EKdou9cx0LCz910G6OEvfz1IGG1ZT7f
	 Dhrtmwh7/+wzs3ab95ZTtYI10uDTwYZSpn57ZEm3d8VOUZrs1qVoyAFUHx23dY/mWObYy
	 KJwIKZK23hOGHQE2b9QUyYdeX9ypQUm+KdKd4BmSZMSOcisiGLf8mArGLK+DXeSChIqXT
	 GR+qPvgKJET9on21jouAL5Ad65JpceP/S980D6iF40pTNohESHmsz4P7wqQ1DKGpBeXSe
	 v0YvUQbmJuZNiZMYP/x7dEStYfkxnmBj77L/392X5c0PFG0NasUDVUN7qOakY/7RJaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0THb9nG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174FE606A32E
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 21:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174FE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0THb9nG
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so19033891fa.2
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 13:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797109598; cv=none;
        d=google.com; s=arc-20260327;
        b=a3RLcPoh3IYwSAXRO+RUQ3unaYEnyoaPc/CD6iC7rSswHMaORLZjrbsKtk/4k0nY/n
         OxdxCKtzmekN6yEEd1v4SERQNKLcctB+nwuZRJFgWpedLfe0/TvYGJDPA8262Oy8+fDc
         ynx5ajpy48G/Ms/sFyJ2gKdHBOc7U4p0dbmBDWyv0JUTe+fTJH7tQr4a9C4gOFXa5put
         1JWd2gI/bnJJlfAmWHjBbqeiC+AYQaglNwXA6Gz67gVjIRUTJL6W2HJjtxjBXbGaEXDH
         ObIqASEcYw/b+KqKa3YCYC5piRG1MbUqHA1qnspS4MUg0+JHYzgQuszuprQNGJRFSsgE
         tnng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6N+i3lA/6u1zcqu0H0i+VW0X2GNLXjHo3pFbD85eyVQ=;
        fh=2M74UWSxMVNVf5WT259z4aICsrDpsplRXSdiKwXECfM=;
        b=d0eM2TEA4LoqnAAAYm1YICodK7Lq0+0FZCipi+xDwyIZyX08vJk82hxrxgQBSnBFjD
         GpHYK7Z8+3+gG3IHSCa/aFP9327XXIDssUdqvLxms9WwXeHNKwTOK3p6mLPFk9LCDIl8
         t8oEAnXFb1WhSXq/zCcSHftwjp/8pomR8N0kuwo3osbHHvn1RNW/y/D29xhrFAe6yJDX
         Gnni2kErINqAQH1sXXvjYOZO1Yz5t82vUOyNZUkEIckPblpRi6Vg7WarEVTaeV+rzoKz
         YbVh+aFjI3zWn3SJiVan+MEp6Zbqr589rBd6a5ZXV2TLllnf50/4i20OXmqsSztnuOaw
         la7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797109598; x=1797714398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6N+i3lA/6u1zcqu0H0i+VW0X2GNLXjHo3pFbD85eyVQ=;
        b=X0THb9nGt1hGCPalBYS0BwFg5qnUY+BgWTcoT0bEz+jh2IefVusTnnTc4y+m1EHzuU
         fVost9n8BK3uW9i547VkPtnFutWljtdkRG+csrDv98/3yPe5cYg4597xJrsCGQGqfilv
         dLweBkEhUNFqgppEpphLTjYsq+B3tmYt2loZ+YhwrrHUSJ1H6IGiHr3Zkc2KOvKegFvK
         NyHrbAzbj/KbzY6zc5ME22TSxUzTyM1a2iKrFgP2R/A0CWoBoXbyycFsGUeAutTz6o0q
         wzZP7tQmZ0NI7IsVHMoZ7RjlHpdN11cp23CX+OSD+IkLEf2CW6mv+uiXLOBmGx7M0HBt
         F2Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109598; x=1797714398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N+i3lA/6u1zcqu0H0i+VW0X2GNLXjHo3pFbD85eyVQ=;
        b=topdmsLA9Yz6kXTZA0BW+bPES8n7MJl6mUfRdKBwNkRuEDbwkwVnKGm+KVK+HcAcj8
         9hvLUq+OziQqST57x+I9aO7pMA0XM7GiS0NtmrJhyULoF0mllx3Rd//+/v626YV0fTgx
         U/UwU614JmvuLmHwXTRrVZSdGsgSOH2GhbbH0sKtHKpW0LOIbR5f6ATuaobsbz3kOipy
         YNvG5zVV55ZyL4yeh0jrWKY1iDxAInGd9KwcN8vGQYfcAR20uA2fNJX+dq8zwNMT9czH
         ZRecwBv945UFw8X9KZ22LAAvdvx5GHns7IEuNSM1cMfLrNwMJQPRpe4IezTC/lyT/GTs
         iNvQ==
X-Forwarded-Encrypted: i=1; AL+hErFp2CslB0/UFW736JXQu5c5v49PbiQkGrhju4re+RaB1liFm0vDseL0q1YwZ/E/B9EH2IlVuajibfi7toubdAW38EGS@vger.kernel.org
X-Gm-Message-State: AB4q+uHPgO4cjBFYLeW+NHIK8/HpKEtjiSqJS7l1dpv3Svz06CIO7NTC
	oV9Q5rvjYQj35cqsa7Hj3xIdTLVbvdI2TJNr6MVzxuX1wAREk4uElK49ieivOeiN3w6uyKGVm4Z
	TwejT7YlCqeT11usvkXLRbhQj7/rQTQ==
X-Gm-Gg: AZFdTZdZLvC/0vobPcPJWFbTCpoUHdmoHOssM22kzYLUB8P0dxEZBzWR1WFk2todXd2
	PFO9o0BLSYOhyEbqwHqcH6Mb8R0LhXUsLrj3MZh5BjUpd6fzZQnk3Plhq4jt+Q+kyPp2DNtZFYw
	gtjaYc2npyNywBiQGH/1z4qEbi1XdtC/I92ra+UvGyq0/8YydH4acNgjdh7xy62wLNe58Y2aVZO
	NATTBBfMAuYLcSqYkjBNM1WsHUwuR4kkYbMTs/0hYpWxXSBHvp4qQd9eTItP+bOLdni3s00v4St
	sY5DJDnk0dwrtIhnEQPUxuJq5v7p25me8FUJcbeCySYRExfKmWhiZIOi0krMG5KtY101ndpd/oE
	QcjglwwTudYmGxUWtxMGulsgk3/0dsIXqGIq4nsTAdmdaTdIl91rF6pkaCW5UHw846UQqyJEMZ6
	0Uo27hVYBgHVFGb9IxhTAdsJPq5tufVk3TgzlG0dWNftGLvCSd
X-Received: by 2002:a05:6512:1054:b0:5c5:1042:f306 with SMTP id
 2adb3069b0e04-5c5160f2764mr509339e87.53.1797109597944; Sat, 12 Dec 2026
 13:06:37 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212190600.370177-1-denis@mfthesun.ru> <20261212190600.370177-3-denis@mfthesun.ru>
In-Reply-To: <20261212190600.370177-3-denis@mfthesun.ru>
From: Ayman Bagabas <ayman.bagabas@gmail.com>
Date: Sat, 12 Dec 2026 16:06:26 -0500
X-Gm-Features: Aa3M54rFgI_BytBEVOUNpalqMHnTtuP94BV95R9XT7f7ZLg3u4CsInP8kmPj8SM
Message-ID: <CAB3uXr59Avwvn-nDTk9_PTBoRq-o7f9nE1uHm73Fo1vNwsRrKg@mail.gmail.com>
Subject: Re: [PATCH v8 2/4] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
To: Denis Yakovlev <denis@mfthesun.ru>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>, 
	Fuwei Xie <12313607@mail.sustech.edu.cn>, Nikita Dubrovskih <testname142@gmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Denis Yakovlev <mfthesun@vivaldi.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Denis,

Please ensure that the changes introduced here are compatible with the
out-of-tree module.

On Sat, Dec 12, 2026 at 2:12=E2=80=AFPM Denis Yakovlev <denis@mfthesun.ru> =
wrote:
>
> From: Denis Yakovlev <mfthesun@vivaldi.net>
>
> HONOR MagicBook laptops such as the MagicBook Pro 16 (2024, DRA-XX)
> control keyboard backlight via the HWMI methods \GKBM (0x1306), \SKBM
> (0x1406), \GKBT (0x1206) and \SKBT (0x1106), and emit WMI events
> 0x2b1-0x2b4 when Fn+Space cycles modes (off, low, high, auto).
>
> Register a platform::kbd_backlight LED class device with max_brightness=
=3D2
> (0=3Doff, 1=3Dlow, 2=3Dhigh) using LED_BRIGHT_HW_CHANGED when \GKBM/\SKBM
> are present and report a known mode, and expose stop_timeout when
> \GKBT/\SKBT are present.
>
> The driver has no PM callbacks and leaves the EC state untouched during
> suspend/resume. The firmware preserves raw modes, including AUTO, across
> s2idle. The stop_timeout ABI accepts decimal values with s/m/h/d suffixes
> and reads back in seconds with an s suffix.
>
> Tested on HONOR MagicBook Pro 16 DRA-XX, including HIGH, OFF and AUTO
> across suspend/resume.
>
> Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
> ---
>  .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
>  drivers/platform/x86/huawei-wmi.c             | 280 +++++++++++++++++-
>  2 files changed, 284 insertions(+), 8 deletions(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huaw=
ei-wmi
>
> diff --git a/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi =
b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> new file mode 100644
> index 000000000..11757daa7
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> @@ -0,0 +1,12 @@
> +What:          /sys/class/leds/platform::kbd_backlight/stop_timeout
> +Date:          December 2026
> +KernelVersion: 7.5
> +Contact:       platform-driver-x86@vger.kernel.org
> +Description:
> +               Read/write keyboard backlight auto-off timeout, provided =
by
> +               the huawei-wmi driver. Accepted values are 0..65535 secon=
ds,
> +               with an optional suffix: 's' (seconds), 'm' (minutes),
> +               'h' (hours), or 'd' (days). Values are parsed in decimal.
> +               Writing 0 or 0s disables automatic turn-off. Reading retu=
rns
> +               the timeout in seconds followed by 's' (for example, "30s=
").
> +               Exposed only when the ACPI \GKBT and \SKBT methods are pr=
esent.
> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 6671bdca1..13c820b41 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c
> @@ -39,6 +39,10 @@ enum {
>         FN_LOCK_GET                     =3D 0x00000604, /* \GFRS */
>         FN_LOCK_SET                     =3D 0x00000704, /* \SFRS */
>         MICMUTE_LED_SET                 =3D 0x00000b04, /* \SMLS */
> +       KBDLIGHT_TIMEOUT_SET            =3D 0x00001106, /* \SKBT */
> +       KBDLIGHT_TIMEOUT_GET            =3D 0x00001206, /* \GKBT */
> +       KBDLIGHT_MODE_GET               =3D 0x00001306, /* \GKBM */
> +       KBDLIGHT_MODE_SET               =3D 0x00001406, /* \SKBM */
>  };
>
>  union hwmi_arg {
> @@ -65,6 +69,8 @@ struct huawei_wmi {
>
>         struct huawei_wmi_debug debug;
>         struct led_classdev cdev;
> +       struct led_classdev kbd_cdev;
> +       bool kbd_available;
>         struct device *dev;
>
>         struct mutex wmi_lock;
> @@ -94,6 +100,11 @@ static const struct key_entry huawei_wmi_keymap[] =3D=
 {
>         { KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
>         /* Touchpad disabled by the EC, see 0x283 */
>         { KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
> +       /* Keyboard backlight mode changed by the EC (Fn+Space) */
> +       { KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
> +       { KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
> +       { KE_IGNORE, 0x2b3, { KEY_KBDILLUMTOGGLE } },
> +       { KE_IGNORE, 0x2b4, { KEY_KBDILLUMTOGGLE } },
>         // Ignore Ambient Light Sensoring
>         { KE_KEY,    0x2c1, { KEY_RESERVED } },
>         { KE_END,        0 }
> @@ -311,6 +322,236 @@ static int huawei_wmi_micmute_led_set(struct led_cl=
assdev *led_cdev,
>         }
>  }
>
> +#define HWMI_KBD_MODE_OFF      0x02
> +#define HWMI_KBD_MODE_LOW      0x03
> +#define HWMI_KBD_MODE_HIGH     0x04
> +#define HWMI_KBD_MODE_AUTO     0x10
> +
> +static int huawei_wmi_kbd_mode_to_brightness(u8 mode)
> +{
> +       switch (mode) {
> +       case HWMI_KBD_MODE_OFF:
> +               return 0;
> +       case HWMI_KBD_MODE_LOW:
> +       case HWMI_KBD_MODE_AUTO:
> +               return 1;
> +       case HWMI_KBD_MODE_HIGH:
> +               return 2;
> +       default:
> +               return -EINVAL;
> +       }
> +}
> +
> +static int huawei_wmi_kbd_mode_get(u8 *mode)
> +{
> +       u8 ret[0x100] =3D { 0 };
> +       int err;
> +
> +       err =3D huawei_wmi_cmd(KBDLIGHT_MODE_GET, ret, sizeof(ret));
> +       if (err)
> +               return err;
> +
> +       *mode =3D ret[1];
> +       return 0;
> +}
> +
> +static int huawei_wmi_kbd_mode_set(u8 mode)
> +{
> +       union hwmi_arg arg;
> +
> +       arg.cmd =3D KBDLIGHT_MODE_SET;
> +       arg.args[2] =3D mode;
> +       return huawei_wmi_cmd(arg.cmd, NULL, 0);
> +}
> +
> +static enum led_brightness huawei_wmi_kbd_led_get(struct led_classdev *l=
ed_cdev)
> +{
> +       u8 mode;
> +       int b;
> +
> +       if (huawei_wmi_kbd_mode_get(&mode))
> +               return 0;
> +
> +       b =3D huawei_wmi_kbd_mode_to_brightness(mode);
> +       return b < 0 ? 0 : b;
> +}
> +
> +static int huawei_wmi_kbd_led_set(struct led_classdev *led_cdev,
> +                                 enum led_brightness brightness)
> +{
> +       static const u8 modes[] =3D {
> +               HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW, HWMI_KBD_MODE_HIGH,
> +       };
> +
> +       if (brightness >=3D ARRAY_SIZE(modes))
> +               return -EINVAL;
> +
> +       return huawei_wmi_kbd_mode_set(modes[brightness]);
> +}
> +
> +static int huawei_wmi_kbd_timeout_get(u16 *seconds)
> +{
> +       u8 ret[0x100] =3D { 0 };
> +       int err;
> +
> +       err =3D huawei_wmi_cmd(KBDLIGHT_TIMEOUT_GET, ret, sizeof(ret));
> +       if (err)
> +               return err;
> +
> +       *seconds =3D ret[1] | (ret[2] << 8);
> +       return 0;
> +}
> +
> +static int huawei_wmi_kbd_timeout_set(u16 seconds)
> +{
> +       union hwmi_arg arg;
> +
> +       arg.cmd =3D KBDLIGHT_TIMEOUT_SET;
> +       arg.args[2] =3D seconds & 0xff;
> +       arg.args[3] =3D (seconds >> 8) & 0xff;
> +       return huawei_wmi_cmd(arg.cmd, NULL, 0);
> +}
> +
> +static ssize_t stop_timeout_show(struct device *dev,
> +                                struct device_attribute *attr, char *buf=
)
> +{
> +       u16 seconds =3D 0;
> +       int err;
> +
> +       err =3D huawei_wmi_kbd_timeout_get(&seconds);
> +       if (err)
> +               return err;
> +
> +       return sysfs_emit(buf, "%us\n", seconds);
> +}
> +
> +static ssize_t stop_timeout_store(struct device *dev,
> +                                 struct device_attribute *attr,
> +                                 const char *buf, size_t count)
> +{
> +       u32 multiplier =3D 1;
> +       u32 seconds =3D 0;
> +       size_t len =3D count;
> +       u32 max;
> +       int err;
> +       size_t i;
> +
> +       if (len && buf[len - 1] =3D=3D '\n')
> +               len--;
> +
> +       if (len) {
> +               switch (buf[len - 1]) {
> +               case 's':
> +                       len--;
> +                       break;
> +               case 'm':
> +                       multiplier =3D 60;
> +                       len--;
> +                       break;
> +               case 'h':
> +                       multiplier =3D 3600;
> +                       len--;
> +                       break;
> +               case 'd':
> +                       multiplier =3D 86400;
> +                       len--;
> +                       break;
> +               }
> +       }
> +
> +       if (!len)
> +               return -EINVAL;
> +
> +       max =3D U16_MAX / multiplier;
> +       for (i =3D 0; i < len; i++) {
> +               u32 digit;
> +
> +               if (buf[i] < '0' || buf[i] > '9')
> +                       return -EINVAL;
> +
> +               digit =3D buf[i] - '0';
> +               if (seconds > max / 10 ||
> +                   (seconds =3D=3D max / 10 && digit > max % 10))
> +                       return -ERANGE;
> +               seconds =3D seconds * 10 + digit;
> +       }
> +
> +       err =3D huawei_wmi_kbd_timeout_set(seconds * multiplier);
> +       if (err)
> +               return err;
> +
> +       return count;
> +}
> +
> +static DEVICE_ATTR_RW(stop_timeout);
> +
> +static umode_t huawei_wmi_kbd_attr_is_visible(struct kobject *kobj,
> +                                             struct attribute *attr, int=
 n)
> +{
> +       if (!acpi_has_method(NULL, "\\GKBT") || !acpi_has_method(NULL, "\=
\SKBT"))
> +               return 0;
> +
> +       return attr->mode;
> +}
> +
> +static struct attribute *huawei_wmi_kbd_attrs[] =3D {
> +       &dev_attr_stop_timeout.attr,
> +       NULL
> +};
> +
> +static const struct attribute_group huawei_wmi_kbd_group =3D {
> +       .is_visible =3D huawei_wmi_kbd_attr_is_visible,
> +       .attrs =3D huawei_wmi_kbd_attrs,
> +};
> +
> +static const struct attribute_group *huawei_wmi_kbd_groups[] =3D {
> +       &huawei_wmi_kbd_group,
> +       NULL
> +};
> +
> +static void huawei_wmi_kbd_led_setup(struct device *dev)
> +{
> +       struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> +       u8 mode =3D 0;
> +       int err;
> +
> +       huawei->kbd_available =3D false;
> +
> +       if (!acpi_has_method(NULL, "\\GKBM") || !acpi_has_method(NULL, "\=
\SKBM"))
> +               return;
> +
> +       err =3D huawei_wmi_kbd_mode_get(&mode);
> +       if (err || huawei_wmi_kbd_mode_to_brightness(mode) < 0)
> +               return;
> +       huawei->kbd_cdev.name =3D "platform::kbd_backlight";
> +       huawei->kbd_cdev.max_brightness =3D 2;
> +       huawei->kbd_cdev.brightness_set_blocking =3D huawei_wmi_kbd_led_s=
et;
> +       huawei->kbd_cdev.brightness_get =3D huawei_wmi_kbd_led_get;
> +       huawei->kbd_cdev.flags =3D LED_BRIGHT_HW_CHANGED;
> +       huawei->kbd_cdev.groups =3D huawei_wmi_kbd_groups;
> +
> +       if (!devm_led_classdev_register(dev, &huawei->kbd_cdev))
> +               huawei->kbd_available =3D true;
> +}
> +
> +static void huawei_wmi_kbd_led_notify(int code)
> +{
> +       static const u8 modes[] =3D {
> +               HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW,
> +               HWMI_KBD_MODE_HIGH, HWMI_KBD_MODE_AUTO,
> +       };
> +       int b;
> +
> +       if (!huawei_wmi || !huawei_wmi->kbd_available)
> +               return;
> +
> +       b =3D huawei_wmi_kbd_mode_to_brightness(modes[code - 0x2b1]);
> +       if (b < 0)
> +               return;
> +
> +       led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cdev, =
b);
> +}
> +
>  static void huawei_wmi_leds_setup(struct device *dev)
>  {
>         struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> @@ -827,6 +1068,9 @@ static void huawei_wmi_process_key(struct input_dev =
*idev, int code)
>                 kfree(response.pointer);
>         }
>
> +       if (code >=3D 0x2b1 && code <=3D 0x2b4)
> +               huawei_wmi_kbd_led_notify(code);
> +
>         key =3D sparse_keymap_entry_from_scancode(idev, code);
>         if (!key) {
>                 dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n=
", code);
> @@ -902,28 +1146,46 @@ static int huawei_wmi_probe(struct platform_device=
 *pdev)
>         platform_set_drvdata(pdev, huawei_wmi);
>         huawei_wmi->dev =3D &pdev->dev;
>
> +       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> +               mutex_init(&huawei_wmi->wmi_lock);
> +
> +               huawei_wmi_leds_setup(&pdev->dev);
> +               huawei_wmi_kbd_led_setup(&pdev->dev);
> +               huawei_wmi_fn_lock_setup(&pdev->dev);
> +               huawei_wmi_battery_setup(&pdev->dev);
> +               huawei_wmi_debugfs_setup(&pdev->dev);
> +       }
> +
>         while (*guid->guid_string) {
>                 if (wmi_has_guid(guid->guid_string)) {
>                         err =3D huawei_wmi_input_setup(&pdev->dev, guid->=
guid_string);
>                         if (err) {
>                                 dev_err(&pdev->dev, "Failed to setup inpu=
t on %s\n", guid->guid_string);
> -                               return err;
> +                               goto err_input;
>                         }
>                 }
>
>                 guid++;
>         }
>
> -       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> -               mutex_init(&huawei_wmi->wmi_lock);
> +       return 0;
>
> -               huawei_wmi_leds_setup(&pdev->dev);
> -               huawei_wmi_fn_lock_setup(&pdev->dev);
> -               huawei_wmi_battery_setup(&pdev->dev);
> -               huawei_wmi_debugfs_setup(&pdev->dev);
> +err_input:
> +       while (guid > huawei_wmi_events_id_table) {
> +               guid--;
> +               if (wmi_has_guid(guid->guid_string))
> +                       huawei_wmi_input_exit(&pdev->dev, guid->guid_stri=
ng);
>         }
>
> -       return 0;
> +       huawei_wmi->kbd_available =3D false;
> +
> +       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> +               huawei_wmi_debugfs_exit(&pdev->dev);
> +               huawei_wmi_battery_exit(&pdev->dev);
> +               huawei_wmi_fn_lock_exit(&pdev->dev);
> +       }
> +
> +       return err;
>  }
>
>  static void huawei_wmi_remove(struct platform_device *pdev)
> @@ -937,6 +1199,8 @@ static void huawei_wmi_remove(struct platform_device=
 *pdev)
>                 guid++;
>         }
>
> +       huawei_wmi->kbd_available =3D false;
> +
>         if (wmi_has_guid(HWMI_METHOD_GUID)) {
>                 huawei_wmi_debugfs_exit(&pdev->dev);
>                 huawei_wmi_battery_exit(&pdev->dev);
> --
> 2.53.0
>
