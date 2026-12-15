Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797377459;
	b=x9u2HUQbYDAzN67VXeHlwcLR3DKXPkqML75OQbH9/akBwhU2l1d/Uq2ABIuGMOWdjVeC
	 vhI26IrLdwgFYQ9noT4xFsexUd5Av+3rWg1v/FVAonhs1DjfYCR3gwWik16yxC32RNyLs
	 EyQHDP/uQ8akM1ujeyj9jBXPwC82PVJ20dcwiZw0C7wR5bCW4DV1P2ksR5+H+RWmXGym6
	 ykCz43PgHqv2G7C2oUQqO/uYnEYLuI0uKNyssnN9hbRJhSo8fIEFPWlrd0YvxQgdKz2rq
	 R1ae/099xYTLcdwVUgut6Q5y/lS7UmtzIkYuJS/aaSzzbVVjdOU8OXJoWTjUruEaeSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S4JgLlLozV/1yHh+mm8hed/PWd3A8uuy2qJpaMVoH6Q=;
	b=m3bQjvAVoB/M5yPKIRmW7nULCkmv7XmPz3P/qWx2bcPlEODC72ZFWJ89/W/yYfdcR5Nx
	 K+uD8FcDnH7NTNQfeL0KvXnUGGRV2VcM5HrHH0BJdisLR4CVDGRHTJihcaAOTmF59fhK2
	 SwWWykYzDCcy+XjmTZRQB8E7FFKQpkBFUmFu5jTnQdfaI/Tvsc2TkvJjJJzrTK1hU5ZLm
	 YTOv4vW1PpAlH2qaQLFUFyyLNqNH0hTVyPclSsqLpSWYg6MySj7nTsE3qZSxNpHpkxPK2
	 s/4m0p95eKvyHe9AHWiA3gIL2B41rkfpgvYcbSH55qisdgOSxY2gQGQXLoKh+BbdeHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHyzEONF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BB7606A32E
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 23:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BB7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHyzEONF
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso13371351fa.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 15:30:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797377457; cv=none;
        d=google.com; s=arc-20260327;
        b=FZJAz+K+OWaT9Mwqb19qtQugqe/OTrHgxzKSRRHMKhBw8uzRpXO/MjCS9SdV8b3tRG
         PxFPUV3xKFxF1VN61WT1+s1HMfxlapclYzVwA359iNfRZkEWuk7mS6VxN9brZD1H6d8W
         ZJeN0By5yV3ETlmtvWWrEZ1xB+2+zaomGs2jYdBpq8WQSG8Q4CNZQKqxIICDadiyjoTM
         sYJXYY0ylSEZ/jBhOP//f3npxQY1zGxKFjtZ1vZ9YV8XVnJf+EguoaAoXAJBidKi4ns9
         bx48GaC177LhLyeDlCMhw4BcJpy6muhuHssKTDfAnDiydH384LP4U8Afc9UiKpNoP7Bw
         pOMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S4JgLlLozV/1yHh+mm8hed/PWd3A8uuy2qJpaMVoH6Q=;
        fh=6MzVI+WA/DqbV3iInDFcLR8uMvoasS0uPqUFlZquFPI=;
        b=ErIdeseJmA7z7ubIZmrQ75xdfw9lTKOgAgOjSyLARimHafwvHo82E7ALo7atyBrFqz
         6YLaxlD7RWw3i1jdhL5yYdROdhu/TdAcYn3Z6rwfC9GpiFE6E1nJWg2fCp9utJ1R5nwN
         mkapV9UR3bhRxAd1uvoc85/JeyclmukPzLmCxtFeWckAz3FSZJQ5+bsfGljTZ4twJZmQ
         1bdMN2pwobxOoPXFWNDjQhgqVZNBBUDs45FyYzI5CI72PBb9Fd/uO09aVMPEo3TQRwnk
         ca2iqoZgD06r7Dy52ci+q3eo2wis5GfyN022cpYS1P3eYN0c+LSCmvV9w9NpqdxcyX7J
         bdHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377457; x=1797982257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S4JgLlLozV/1yHh+mm8hed/PWd3A8uuy2qJpaMVoH6Q=;
        b=iHyzEONFf9lcaQkeBlLtwZjR9h1jlM/NoVWQdD/Mn2mU8nYqGMQwNrIs76BCtcCBpK
         yB9IId7uAyDROQ3as5XUhRCahmBwBO8joNKenkkBlQMFodw1LwyoJBleBUcbmZmYxQWD
         n+YRdS/UQ1pI6R6doX6bERgoQyoOknWTPxIHBO7ySOxnresiI5VcLIWHa7gU5Ld5lCuJ
         r4c6e8CnVGlWYa1V/Lw5EOOh3vmqj1wAwnhTiZ5NOY7qecp8AVRtsvx4L/WA7LapmsQA
         4poTZyjIi/1F7tLexgr+v9C+S8Md78l8YKh9Isp2kN3Z3szsTmuXN8cjuo1mKMsosyQS
         L4jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377457; x=1797982257;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S4JgLlLozV/1yHh+mm8hed/PWd3A8uuy2qJpaMVoH6Q=;
        b=K3785hqcL/QaZ4ami613k4WvGeupWQQ2Y59J+HrF5k3taHS/JLX3q+PPdA7bWOu/Xi
         hQIG4c1CsUlczW2lLfLDbldJbwTzm9CGQEeonPCq2lEQBEVsxvkHIz3SF8XKIgGxN+I4
         6csxSILNhvkARCpAvwdejSJCY3lfl8YYdj/NQuzDaja7oFWhO34MBR+4/luHknQZrNyR
         HUSUBRCU0+t3QtXc0WGGBDBqvEBjxnekV8cflZLDOzgyKvxoL3i6H1zXBNVOl63PRXtA
         HqxC4sZXpA/4gbQT0D0ZW2J/GA2nsJSvheBII/NLPEc54C1Xg9Zj53k32doL2xgEKV7L
         S0/A==
X-Forwarded-Encrypted: i=1; AL+hErEyYUhPOYE3ObIJ35H6IaBj9Kd3F7Bho1lhOuZEEMHrjSMT+Udosgqw5T8LpFCXn9IFIhSqTnntVR+nm5h7hN7k4OqP@vger.kernel.org
X-Gm-Message-State: AB4q+uE+jtb3DiExy4wfMlA/LpsFynWvcI9bHgNcLByK3hCeLX8n1mSN
	IIijUXgMM/ihQhT48RAnhEWdo4XvgVAJy9jsUTEmTlcUr/DVN4GoqFL2oKg6/bzZtaHi9Bq8BM6
	Of6AVy+APdyuiTB4Er2c0+cvAvE88yHDSWbiL3uo=
X-Gm-Gg: AZFdTZfrOb3MWATZBCS0kTHCHfTYKQT7n1QuRvuZDun64Gakb1qnsOha9S3yYjJBHAA
	OHMramLXWr9GKYfrQ+SHBcKnaaq1bjccNV8dIKMShQJtaFvDQRMO3ip+4NPwARitwMOCyE5YSvG
	WLRrtnVUQwzxGLZdEBzXcfCpEebBfsC0IT1x1FJJLIq2p7pt5w339RheYCDuGxZXt3sBfjAx00X
	n2uTcVpG1ERXNInv1nhtkCIisaUBLCAAcYt5qHJtRLLLb8NojPBaSpuOBp7p1p1gKn9wx8yXE1F
	IRUe5bex6UAeYqFjI4NDNrPPwmU0uVzZUHmvVMwYuEDMg/ggkp0IGVvFkOvwpAv2115YRIbTtXY
	QN6+TYNaso56TKj2j9OPaGNUy1SfqG0ZP17lFWRXtpBVeKpcjljWYLcqPyMMadsPfb2g2ekHZe/
	tWCqAJQkypuap2JCOica1s8plp0ktKcdqVJAeudKYxYnGmKlayIiEzLk2tzIlQPIGGWojNNfKCW
	bB1q/dq
X-Received: by 2002:a05:651c:b10:b0:3af:f7a4:d26 with SMTP id
 38308e7fff4ca-3ba05285e3emr898461fa.3.1797377456449; Tue, 15 Dec 2026
 15:30:56 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208023702.3995197-1-christophm30@gmail.com> <f68e62b8-a563-468c-905a-09fe5fa0cd7c@gmx.de>
In-Reply-To: <f68e62b8-a563-468c-905a-09fe5fa0cd7c@gmx.de>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 00:30:44 +0100
X-Gm-Features: Aa3M54rTU3Xno_k-n8uVOIJLtWGvNjBnUA7lvZwHY_4wjh1PNGbAjauw2AjnGUE
Message-ID: <CAHB2gtSXVHrjyxgXaeMUePfKmWNpLHR48APOCO9ROC3y3kWUJQ@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: uniwill-laptop: Enable more SLIMBOOK
 Executive features
To: Armin Wolf <W_Armin@gmx.de>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Werner Sembach <wse@tuxedocomputers.com>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:47=E2=80=AFPM Armin Wolf <W_Armin@gmx.de> wrote:
>
> Am 08.12.26 um 03:37 schrieb Christoph M=C3=BCllner:
> > The initial support for the SLIMBOOK Executive (13th Gen Intel) only
> > enabled the battery charge limit. Enable the following features as well=
,
> > which have now been verified on this machine:
> >
> > - CPU temperature and both fans (hwmon): the values match the EC
> >    registers and follow coretemp under load; the machine has two fans
> > - keyboard backlight: white only, three levels (off/dim/bright) cycled
> >    by Fn+F6 with the KB_LED_LEVEL0/2/4 events, so the same settings as =
on
> >    the PHxPxxx devices are used (single color, maximum brightness 2);
> >    sysfs writes, brightness_hw_changed, suspend/resume and the UPower /
> >    GNOME idle dimming work
> > - super key lock: toggled by Fn+F2, sysfs and the hotkey stay in sync,
> >    the state is restored on resume
> > - AC auto boot: with the option enabled the machine powers on when the
> >    DC adapter is plugged in, with the option disabled it does not; the
> >    setting is retained while powered off
> > - USB power share: with the option enabled before power off, the left
> >    USB-C port charges a phone while the machine is off and the USB-A
> >    ports supply a small amount of power (the phone reports a charging
> >    problem); the right USB-C port supplies no power. With the option
> >    disabled, no port supplies power. The EC clears the setting when the
> >    machine is powered on again.
> >
> > Fn lock (no such key on this keyboard), touchpad toggle (no touchpad
> > toggle gesture), USB-C power priority (0x07CC has a different layout on
> > this EC: it reports the power source) and the charging profiles (the
> > BIOS uses the charge limit register) are not enabled. The machine has
> > no lightbar and no discrete GPU.
>
> Hi,
>
> this patch looks fine to me, but i am a bit surprised that your device
> does not support FN lock. Does Fn + ESC work?

  No, it doesn't. I logged the AT keyboard, the Uniwill WMI events and the
  EC registers while pressing the keys:

  - Fn+Esc does not toggle anything: there is no Fn lock event (0xB8), and
    the Fn lock status bit (0x074E bit 4) stays 0. It never changed in any
    of my EC dumps either.
  - The F-keys are primary on this keyboard (F1-F12 without Fn, the media
    functions with Fn), and I found no key or combination that swaps them.
  - The only key with a lock icon is Fn+F2, and that is the super key lock:
    it sends the SUPER_KEY_ENABLE/DISABLE events (0x41/0x40) and toggles
    0x0768 bit 0. That one is enabled by the patch.

  Thanks,
  Christoph

>
> Thanks,
> Armin Wolf
>
> > Tested on BIOS N.1.10GRU10 (04/29/2025), EC firmware 1.26.
> >
> > Signed-off-by: Christoph M=C3=BCllner <christophm30@gmail.com>
> > ---
> >   drivers/platform/x86/uniwill/uniwill-acpi.c | 11 ++++++++++-
> >   1 file changed, 10 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/plat=
form/x86/uniwill/uniwill-acpi.c
> > index 6403621ae899..c250794fb902 100644
> > --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
> > +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
> > @@ -3150,7 +3150,16 @@ static struct uniwill_device_descriptor x4sp4nal=
_descriptor __initdata =3D {
> >   };
> >
> >   static struct uniwill_device_descriptor slimbook_executive_rpl_descri=
ptor __initdata =3D {
> > -     .features =3D UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT,
> > +     .features =3D UNIWILL_FEATURE_SUPER_KEY |
> > +                 UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT |
> > +                 UNIWILL_FEATURE_CPU_TEMP |
> > +                 UNIWILL_FEATURE_PRIMARY_FAN |
> > +                 UNIWILL_FEATURE_SECONDARY_FAN |
> > +                 UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
> > +                 UNIWILL_FEATURE_AC_AUTO_BOOT |
> > +                 UNIWILL_FEATURE_USB_POWERSHARE,
> > +     .kbd_led_single_color =3D true,
> > +     .kbd_led_max_brightness =3D 2,
> >   };
> >
> >   static const struct dmi_system_id uniwill_dmi_table[] __initconst =3D=
 {
>
