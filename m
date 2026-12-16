Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457970;
	b=CQefTXppp0RtgJIp7TPLCeNg9oPOHHV8VZGDKHXg7htKWY1yJTRklwjmpRs6eblFuEbe
	 XmbDkHu7ASlkRSUfyBEevj9ENCS0WmlupGVHQM/mhl+IjpT43b9g4HUxJxCKBAoiSFxtq
	 XnK+kSfgiQt/dGMo7lDLpENupnsyJkA0MlZb2COknCMareazgGvq74Y4D8IqNjI7UGDLL
	 MN8ECjVJE+gpsA+G37RD8Jvjz7ISh+cG5i/y7W8w2+0r7JHOxMOZVM5G8PPDxBiCMU5rG
	 BMyg7LSj8z6QT2eeNkuZyfEkGjqqr+qZQ3pW21BOyeuTSegzBFNHS5z63rKzSChMJkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
	b=JFS3mQw9YXgs5cYB63i1V4RSJPLKwrKrewtZ98QPEIlkotz6yiY+ghJXA9w337AEMdXl
	 c5vrPPfqlG8XDP82lTbPEEnz6KduHgv2KZr+LlfEiPAnscq6vIPRGvXtdr8VWWF+ElRS2
	 TzyA/WNB9YrbzEjKpAaDBqa/xRpILllhogJhFBKZkQthSAk4lOzBIiLV5Ns0OfY9Up3cv
	 83FEMQN25SQYYlfwL51Hp2cGz+yEr1K/X1gk/jyE90oW8CYDrFJvbZu4d1yuzI8hcPIbX
	 n2jDMBDrryWE7qVtJONBARusYFMaL1y70WBUIRbv9E5h4S6h7lY76CczGa46B5OM7Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eC/7G5+d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0345606A685
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 21:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0345606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eC/7G5+d
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so1076731fa.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 13:52:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457968; cv=none;
        d=google.com; s=arc-20260327;
        b=QrkxH362rGs9VXchohFo2a0SLJiyB1eKm+i+Si/uvVAEEir+Qyos5DD8Pkn8lMG/Aq
         hVR1X7P+6cA46mkGpfR3soTnXvf3p5iT4mi5ZvVJtYnc5gFIbZFxnYgBckyWJapWHH8q
         jY1l95AkLAMvIG3dJxQkDVoWKcp6ND0PaZdBeN6ul5Lk1bqW6P+wnvE6lfdK/iBEaxr5
         e03D+ijdWNASPIf7WfYZeNYTqAtVhbxiRS2iWGIiIpKgJWrVik6LSMQSNSnEyCOoPeOD
         9bXBp6ndXmGRaj8TB0bD48lGHhD2pdx5gK3L8hxEI0P5GQUEGEtm7NaAc4MpmWGA9CPS
         0uOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
        fh=kJPzDZ10lMA/Cvq3gDUq91yqLpZXJFqbODUxHZ3W/P4=;
        b=hKCIRLNjVZTnJ0NdHleC1wxgWr+MHsuwr4GxrgIE0p9FkiO3Tor73D72aR5R5fTxPC
         cN5Yj7wYOS5rDd1oEdn9pTPmwPEOsSqn+aBSWKRoQ+j9pJnG8qsbTjxDiKdGRzeEA5YA
         TjLKXe5/+b0qh++xpEfTRzAf+vfFwAos8K0bQ/3kJ5tDiifgAa6mNuTZFIGTWRnsQ3Hj
         M1u1q/+mmlUC+0XFJyAzuEOlmTUXujkENQACpyrdtE1/TS1w2u/uLLaRT2YiSD5aAACS
         p2JSAR399m/fdW7xzS5dpDsK/IxE0ssB05R0ZW7hj+WkCfBgve8VUee0El7vBge5hbKs
         xWEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457968; x=1798062768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
        b=eC/7G5+d5X6K1TgA3t+L3nJlKTeGZvWT++LPX4OA10NLrRr4Xl03Glf5l9zMEwzgLH
         uJP4b+lyBsaEqLP9+isGL/+HkOuSmzintFm742O2Ij1lL1GW+wq5x6HSYbbYDk2gUT6p
         7rzUwTBlTHu0iYyBcyoaT4HHSbdqLeWfF85+rs5pfuse6NT6RWP0mFE37HYLIiBBP2P8
         nB1BSzl3sJiTE96DgXcGwcE8QiY/cwfAP52xVX66F1FlfTXIb6MGA8WE4CpDOWpg60Qf
         dOlg3gaqiL2VGusBkoqjE/LYMp9Pt5Q+JFhcZpJWTQBuJIKBT7hfMgnbk+B/sfvYhcir
         DuwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457968; x=1798062768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
        b=qRyjGd8WXi0PYWF/YqN5dPIg1rTVAvbjrMhI8kR87kZAneeqxZI41maBW+GwObqO5d
         8E5ZRTZ+OOxE8qiqydozVF7lF4O+RCAaKetv3RSXoUlonY3TY8vpKUe6QjtqBNCzubxd
         P0fze2DYdiAr+b1bcjwMVi6bgJtwl0xwwqtuJ4W9rxmWusCz6ckCZyMUHrVrlJCqyyoC
         Wh6LPLW37C8CW2P3dLqjbolJEuARAoptKyw1YV/o1VmBuYaYxqri0RySnGWPeNtsnjiq
         ONEd0mzSTXe6ofR6j6NUN1jtEvN/g+k43TWlqmrGwCTyQiMAPUjyEIy2sH99njVP/RAK
         MTsQ==
X-Forwarded-Encrypted: i=1; AL+hErF32DyAN/MOfPt97q4aakDtVi6aPS0iN3vFuJAuL5rZnTWMqhw0RPPj5VXGYaVHcLUYw3XymaUhEgfb297EnVAGvPQJ@vger.kernel.org
X-Gm-Message-State: AB4q+uG7GKxRZORfV3X3a2plNX6WvpUOcEreqgJijxndDM2lCtTpFDTO
	UCIaNegdHRN0KBijtiQ1bJf35+ofb0HngeBkIdMYM6Ax64MSoUFuaSEMVx64uNEtco7Ol1MoKk3
	EagfvpUtlLtHbDfXWj1LFnCY6T+38Xvc=
X-Gm-Gg: AZFdTZfiVDkXvJ31nOdMoRDoP8UuAAgq1pN43lGcVEublrrJeNnqfb7gp79aPl2achw
	oJmtNl2kZoU4+ItDKHDYPyCXTw49Vu6B+kex/758ad9w8BUhj8cl3yeWOu3UXjgo/dkBkMZZF+w
	PETktn7C8kumY3jO+M4m2bmrmqRcETPmgSB9g0BSrUhHXa4V4WmhHVhmv0HkOPpSlnXa9XVIN+d
	rXg+etfI6OQRkvPBw19yDvhD80FrOQyE7PDlZWB+nXDx0iPqxZrB8/tAWU3GkhzhVc76hTpi889
	bLtXGUkTrvksXrDg9i2f15TiNijnsNOyDM95sl8sSiea94VOGJFF6jcm95egakJd4GRgw/GcR/K
	W5drbLCbJVbrI81t7ZUuXFj/sXwYyQS19wyvxlOb/FX7SR3jWT4iHmGCtBPVhZfT5GDhlIL0Puw
	gwMU8VjrTLu9sPFpUJeB4Y58ISY8he4QwlXWysHb1xXlD5DHhnjklPDvrKIXXbUuvxLs91XObNG
	vEAoPSG
X-Received: by 2002:a05:6512:b9d:b0:5c3:99ae:a5ad with SMTP id
 2adb3069b0e04-5c54dd2ae14mr1000742e87.34.1797457968157; Wed, 16 Dec 2026
 13:52:48 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-3-christophm30@gmail.com> <ayHczPljwCTkABL4@ashevche-desk.local>
In-Reply-To: <ayHczPljwCTkABL4@ashevche-desk.local>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 22:52:36 +0100
X-Gm-Features: Aa3M54qxSA1Mbs3h3QKQW-r_dA5I9c9A0A2Q8Sf7BI5zYAWbAYIZuZq3eRi1Ouk
Message-ID: <CAHB2gtRpA0YaxmAO8iP8GhisYhgP2tNn3jFQj849awbC=cMtMA@mail.gmail.com>
Subject: Re: [PATCH 2/5] platform/x86: huawei-wmi: Add keyboard backlight
 support for MateBook 16s
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Ayman Bagabas <ayman.bagabas@gmail.com>, Guenter Roeck <linux@roeck-us.net>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:35=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 16, 2026 at 12:23:38AM +0100, Christoph M=C3=BCllner wrote:
> > The keyboard backlight of the Huawei MateBook 16s (CREF-XX) has three
> > levels, which the EC cycles through when Fn+F3 is pressed. There is no
> > LED device for it so far, and the key ends up as an unknown scancode in
> > atkbd.
> >
> > Add an LED class device on top of the WMI commands 0x0602 (get level) a=
nd
> > 0x0702 (set level). The EC uses the values 0, 2 and 4 for setting the
> > level, but the level is returned in percent.
> >
> > The EC doesn't send a WMI event when the level changes, so use an i8042
> > filter for the scancodes of Fn+F3 and report the new level with
> > led_classdev_notify_brightness_hw_changed(). This also gets rid of the
> > atkbd warnings about the unknown key.
> >
> > Limit this to the tested model.
>
> ...
>
> > +     depends on SERIO_I8042 || SERIO_I8042=3Dn
>
>         depends on SERIO_I8042 if SERIO_I8042
>
> ...
>
> >       help
> >         This driver provides support for Huawei WMI hotkeys, battery ch=
arge
> > -       control, fn-lock, mic-mute LED, and other extra features.
> > +       control, fn-lock, mic-mute LED, keyboard backlight, and other e=
xtra
> > +       features.
>
> To make it scalable you can move to one item per line as a list
>
>           This driver provides support for the following and other extra
>           features:
>           - Huawei WMI hotkeys
>           - battery charge control
>           - fn-lock
>           - keyboard backlight
>           - mic-mute LED
>
> >         To compile this driver as a module, choose M here: the module
> >         will be called huawei-wmi.
>
> ...
>
> > +#include <linux/workqueue.h>
>
> + blank line, while at it.
>
> >  #include <acpi/battery.h>
>
> ...
>
> > +static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_cla=
ssdev *led_cdev)
> > +{
> > +     u8 ret[0x100] =3D { 0 };
>
> '0' is not needed.
>
> > +     int err;
> > +
> > +     err =3D huawei_wmi_cmd(KBD_BACKLIGHT_GET, ret, sizeof(ret));
> > +     if (err)
> > +             return err;
> > +
> > +     /* The level is returned in percent: 0, 50 or 100 */
> > +     return min(ret[2] / 50, KBD_BACKLIGHT_MAX);
> > +}
>
> ...
>
> > +static bool huawei_wmi_i8042_filter(unsigned char data, unsigned char =
str,
> > +                                 struct serio *port, void *context)
> > +{
> > +     struct huawei_wmi *huawei =3D context;
>
> > +     static bool extended;
>
> I was almost about to comment the below conditional, but now I see it's s=
tatic.
> For better maintenance move it outside of the function and name in the gl=
obal
> namespace like huawei_wmi_i8042_extended.

Agreed that it should not be a static in the function. Would a member
of struct huawei_wmi be fine with you as well? The filter already gets
that struct as its context, and the flag would then be reset when the
driver is bound again, which was the second point of the Sashiko review.

All other comments on this patch and on 1/5 and 5/5 are clear, I'll
apply them in v2 (with the Kconfig help text as a list in a separate
patch before this one).

v2 will be smaller: this patch needs a rebase onto Cian Ruane's keyboard
backlight patch that is in for-next now, and 3/5 and 4/5 will most
likely be dropped. Details in my reply to Eren on the cover letter.

Thanks,
Christoph

>
> > +
> > +     if (str & I8042_STR_AUXDATA)
> > +             return false;
> > +
> > +     if (data =3D=3D 0xe0) {
> > +             extended =3D true;
> > +             return true;
> > +     }
>
> > +     if (!extended)
> > +             return false;
> > +
> > +     extended =3D false;
> > +
> > +     switch (data) {
> > +     case KBD_BACKLIGHT_KEYDOWN:
> > +             return true;
> > +     case KBD_BACKLIGHT_KEYUP:
> > +             schedule_work(&huawei->kbd_hotkey_work);
> > +             return true;
> > +     default:
> > +             /* Pass on the filtered 0xe0 before the current byte */
> > +             serio_interrupt(port, 0xe0, 0);
> > +             return false;
> > +     }
> > +}
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
