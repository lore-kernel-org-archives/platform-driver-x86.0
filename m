Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798032315;
	b=rBHZcmDWu+5Breu+42OmoRJEiS8SLBzqKLqCPmRUDTX91Glbnp9lAkR0lFH/SCuMX4AM
	 m01vSE2e9Bx3L4jbN2Y1jAmcEsRGSsw5RSDJGVcrKzueV3PSLV7ku+NFEc0gWyXKFpcHm
	 dslLaZVZhWnHebezK/CcEUSTk9Rl3pE44JenTEfm8kr1NLi6hpxzhaoANCza4L3CQkHin
	 6aaQKWiCOpFLdUBtbkgiP7rsSMTfbyd1PF0zQM3P9r5zUPUSnCWfIRaxF6+LXaqx96F0n
	 HS4AapkxymudKoqXG4MGQveFhYNrVPt6xSyFb2dTV6fjgAZ7e/YUkaFAUzTqe+K0QcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nZRvHQWb22NbyyiHebDG7y+hJVgXOIIxkYk1FFoGAWY=;
	b=WUDRaiUQlSxgGBw8HgIXQprfbHptjXnLugQ843RjmyYZXGQF2XCCAMTGOFa8nMV3qo6k
	 E0OwQKe1jeVZgR/WCyafInfEUnW7QmMIVrFn6HXFaKL9b3p2306aFpr3cHFeOODAYypwG
	 AgwbkyBkv6Nrd+HIkoWgsfLvGoQKdI04jrBTTLeLIYzLQJW7Nzr4pGXtgnFsMgpl1x/ua
	 X3aqY4zg88XUA2qM3sWhv4fams4lgkOunC0oVwxH/N6ZDk12oRMCyGK5h2Y7b3oRHrVLL
	 nihn2PCY1WNLmz0fD4PL1vWyBM47QQeguMFymUxvQhccCCv+GOtNr4njAAWavsi8Ifg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzpayuJM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323BF606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 13:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzpayuJM
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c5c2755cafso698600e87.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 05:25:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032313; cv=none;
        d=google.com; s=arc-20260327;
        b=DXpKpSmimcGI/uvhhuIvrkbWZRE9793a5yOYQw/6HrrS6xkfWRiAFgeyszdMweHuwG
         ep1tR9sl42aQW40w5Bl0Ob6o4V3TiErvx0OMc6X50pmKQMOQV0i99ro6OHMtxH/6J6xx
         KGodGRbI1h7BrR9ziQi1Pu0OPtKYY9orNPNTN+oQ7z9pXaMz2qHuTl9AY1iavWvbLgOQ
         +PrEkOIyKhF6T+U5Y20H1ek2aKxU5vr4wRzd0++art008sh3sU86Z/NEKyst20kuU+yV
         Mk4Ui2QNQxbuQkYygMo9Mctc2Ck5hQEHsKMX0vtvvip2lBdJire2W/oeOO1W1MgkS9lD
         imfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nZRvHQWb22NbyyiHebDG7y+hJVgXOIIxkYk1FFoGAWY=;
        fh=B+XDQHbYwQmSWbkWlE5KWqNqYp9GquQhIikOfPW9tvg=;
        b=J94gq7mFrL9v22oqGk9yHdV1f414fDe47zzk9nN1r+uGuVzAMnfjcvc6MqKrpcDFic
         NDwuzOq+e7uyC6D3Oxg0LvjPHwzF+vXqrPAc9sTQssQPSIhAaibJWerUPB6TlmiEnDTQ
         044tjY8vglSOaKR8NugkRwQSftGN1rm9yDPwm6D2R8Xx1OSULugn4e6OM6NAbkbD3y55
         BSwYzoxsYFGUo3hhnWi65RZFoU5HRTbD7VAx1LyQT2j2uJgh3Jfz0i0MHiPkpAR5Ygtc
         xem4aD9Ic5xOUilCgg1pjGjS7lITx34Y1byrtRjFeBH8b0+urv/rQ6/P3c0TqYwcCMPs
         CBMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032313; x=1798637113; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZRvHQWb22NbyyiHebDG7y+hJVgXOIIxkYk1FFoGAWY=;
        b=rzpayuJMtlplg/NRwWuygLRstFoQozEzS8G4yqeM15AWm/YPLjna8NfuwsZxqNT8C1
         sNFQ4+RsgYwMdCaqnNr7Z+iTBOYnHjUBah+Ck8Zww3wAUlGJJetDHgIJB/tgDw9lHTpd
         ipi39r4HWNtqDPG2sqX1eYeW70vbYslMPdwkQgfNsX2iT+T08hfw0JWYfpClv6UO9vW0
         4PIAdfAHvmfpwK1/aczaOutvCSu1m3Lo8HLyRW0H1MLFQAO9R1cBm07DvoTpIudCiV//
         47Su6lW1xedUVtptqB9FKTWjYq+v+PrvmsNNKrvbHLZero3oH7QM55Iuq2OtmNPG2vkN
         9ANA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032313; x=1798637113;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZRvHQWb22NbyyiHebDG7y+hJVgXOIIxkYk1FFoGAWY=;
        b=0jg3cj/hRvL27qjWzXVv+N97/rh87kEdNOGKnis7gPxCmMaYbY8IIUnLNwVE5PyQrA
         QqWgHYzqpgsPQzhq6BkhH9l0nwBaGNnML+8Fv8dg+ng8NYY8kiSsxiOssdGfUvhKIP9+
         kz45AnsmPQ/s5bP5JLfMsDiaGFKx9K3FLURoJ2yUUYzaX2CA/+Wb6NUDQxRs2ZL9oXRj
         tmH5Dgki+gghfJJf5yULVB5ljJNTw9L5k1pDoWBQ04u8gA5EA2uz6dHoIAZTX6rZ1r+L
         NaOrnCpam226xmsLV8vG6a14K41/YpeIE+CaY5FfVXBpW49Rr+40VAQsXiv72AA8HZdd
         o0Sw==
X-Forwarded-Encrypted: i=1; AL+hErGUQiDbyPTa0n+OaGYLy+NnimHDfjt4duUzW52VALl3pcXhvbKcTbGU1Kq73JGlSmZT+4yJpKo+ygZ0yoe2tdFL2KHQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGBj2jigaEyIosabCeYBMlzksP2AvGiyborLwfzFXAvoQd/FELV
	6J0YMXhylvFWnI5mEhP1dVe+FKHFOequoNGXj5ro792ZCcpNz58im8xhhajcMm9lQiMDd2BILYv
	eECQDtysgzyD/t1fB+GdhcMdacfl0SjM=
X-Gm-Gg: AZFdTZetlYNkqg6es9oVgkFMJ3oYXs2QuoOIM4t1lELl+t35a3n2EASage23oA/XxHp
	OfqjAJx9A6xd+j07KNnzypQaDtKf7XUx+EBAICV2YLMw1S6nd/Ur4VK0wvfvdXxLm/NS4rA6pWB
	Cz2vbsCITbc3w7FfcJnCVK6hEBQCH1os8y+ao3IDnDxR+/1nyYRfASFmvQ5XdOvhOf1KGrCVjS1
	G0jrUp4bXMNQk061K89CIObasTW1iHrtWKeug5cqvdFSvwUzNo0DRB4ogOSlXA6za3dmydTX3Ds
	Hkl/aR5NYzAX0Ag5RYZQkwo+ZCVQJU7JYopZ/iLldZQid5giQZudOuX09MlG3N2Qb8n9nBZFTLy
	UWfQo8T+o8UMA3CgAukHktX+0IQzVdcX/9a8Uh3niKObCIVtOBdYisV/ByUgd0/ETbdVmmh3m/V
	wGgjQUvnCYsmrOX+ufYR/GNRXU6SfO/zB5coMIP5r1e3OfuBuACVV3+YtT4E4TgLkgCOyUMmHtI
	1Qi75dQVA9bWQHbezlCf5C2HMvXEZs=
X-Received: by 2002:a05:6512:33cd:b0:5c5:9fcc:ac65 with SMTP id
 2adb3069b0e04-5c59fccaddamr1247923e87.43.1798032313111; Wed, 23 Dec 2026
 05:25:13 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+yWORssgh4=FtPU1jVyEG8C1_-ZBxP3JXOv__=be+BzSXpzUw@mail.gmail.com>
In-Reply-To: <CA+yWORssgh4=FtPU1jVyEG8C1_-ZBxP3JXOv__=be+BzSXpzUw@mail.gmail.com>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Thu, 24 Dec 2026 07:18:12 +0900
X-Gm-Features: Aa3M54reHaabX2w9smAJckSrwFrgLBNVAv3UbayrJ8blbe_0v9PMvngZ9URk48g
Message-ID: <CABxCQKsC7QXTdAFBwkzOOEnYzRsULYQUmeuUGTRV-P9DyAJ5mA@mail.gmail.com>
Subject: Re: ThinkPad X12 Detachable Gen 1 (17ef:60fe) folio keyboard
 backlight via HID 0xC4 & non-functional tpacpi::kbd_backlight
To: =?UTF-8?Q?Mat=C4=9Bj_Duchaj?= <matyduchaj@gmail.com>
Cc: linux-input@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
	jikos@kernel.org, bentiss@kernel.org, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com, mpearson-lenovo@squebb.ca, cchen50@lenovo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mat=C4=9Bj,

Thanks for the report and the detailed logs, they helped a lot.

> Every host Output Report 0x09 write also triggers an immediate
> 03 10 00 18 echo from the firmware.

I checked this on my X13 and X12 Gen 2 folios and see the same thing
on both, so it's not only the X12 Gen 1. The X13 patch is already in
mainline, doesn't handle this.
I'll send a fix later, plus small patches to enable the X12 Gen 1 and
Gen 2, and Cc you on them.

I don't have an X12 Gen 1 here, so it would be great if you could test
them on yours.

> thinkpad_acpi also needs a DMI quirk for "ThinkPad X12 Detachable Gen 1"

Agreed. The X12 Gen 2 has the same problem, so I'm preparing a patch
with a small tpacpi_quirk table for it.
Would you like to send the x12 gen 1 patch on top of mine, or should I
include it and credit you?

One question: your script waits 80 ms before reading 0xC4 after
Fn+Space. Did you see the old value without it?

Regards,

Vishnu

On Tue, Dec 22, 2026 at 11:56=E2=80=AFPM Mat=C4=9Bj Duchaj <matyduchaj@gmai=
l.com> wrote:
>
> Hi all,
>
> I recently filed Kernel Bugzilla #222426 [1] regarding keyboard backlight
> control on the Lenovo ThinkPad X12 Detachable Gen 1 (20UWS07K00, BIOS
> R1GET65W 1.40, EC R1GHT40W) with its detachable USB HID folio keyboard
> (17ef:60fe, Darfon Thinkpad X12 Detachable Gen 1 Folio case -1).
>
> While checking the archives, I noticed Vishnu Sankar's patch
> "[PATCH] HID: lenovo: Add keyboard backlight support for the X13
> detachable folio" (Oct 2026), which uses vendor report 0xC4 with max
> level 2 and suppresses duplicate KEY_KBDILLUMTOGGLE on Fn+Space.
>
> I verified on real X12 Detachable Gen 1 hardware (kernel 7.0.0-44-generic=
)
> that the exact same HID protocol works on 0003:17EF:60FE.0003 (input1):
>   - Feature Report 0xC4 (2 bytes via HIDIOCGFEATURE) reads [0xC4, level]
>     where level is 0=3Doff, 1=3Dlow, 2=3Dhigh (HIDIOCSFEATURE times out).
>   - Output Report 0x09 [0x09, 0xC4, level] sets the physical backlight.
>   - Fn+Space toggles the backlight directly in firmware and emits
>     03 10 00 18 (TP_X12_RAW_HOTKEY_FN_SPACE). Every host Output Report
>     0x09 write also triggers an immediate 03 10 00 18 echo from the
>     firmware.
>
> One important difference compared to the X13 Detachable: on the ThinkPad
> X12 Detachable Gen 1, ACPI MLCG still reports keyboard backlight support,
> so thinkpad_acpi registers a non-functional
> /sys/class/leds/tpacpi::kbd_backlight.
> Because upowerd picks the first kbd_backlight LED, thinkpad_acpi also
> needs a DMI quirk for "ThinkPad X12 Detachable Gen 1" to skip kbdlight
> so userspace binds to the hid-lenovo LED instead.
>
> For reference, I put together a working userspace hidraw bridge and an
> RFC 2-patch draft against torvalds/linux (0c2bc7e77f8a) here [2].
> I'm happy to test any updated hid-lenovo / thinkpad_acpi patches on this
> X12 Detachable Gen 1 hardware.
>
> [1] https://bugzilla.kernel.org/show_bug.cgi?id=3D222426
> [2] https://github.com/MatyEjsr/thinkpad-x12-kbd-backlight
>
> Best regards,
> Mat=C4=9Bj Duchaj



--=20

Regards,

      Vishnu Sankar
