Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285484;
	b=cEAPudqyChkckLLi41EFYnXQ4fWqVEGOyyKqjIJvRu68YpTpjfW6Sm6CRAaqjLu5echn
	 2gM/DFMgZDwZkNfV+u3AcjbNniuGNbL0JqrQpxUhm9R2DyBPe2TgAZ8NwzCKorxWMpPj/
	 W3objD7xqny1mndd6WEKwxAexTyam4TmbzLpdhR6bB72sEV0I6kXl2yrxYgysva9zNjlY
	 cl/+xMkh4I7c9Q9awIroukKWZZ5GsX3dzYxMOCgA/TP1oaAJXMSHbg1BXq7m4vZ4sg7J7
	 QjZRrxrUOjtgc6TkC08ZkvL5mvAYr/G+SU8g8MhaiVVXbTIReFo+CYq6JIQ+HPdXjGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
	b=Tw53KxRriL9JT/7cV6hPkm/7+EcMfuMH7e64Qw3hvM89/7avpYKG8p1hblsQE/xFrYuh
	 p6F68kUNCAF8qP3H5vLNPZmqGje/eToCr3ycuOwl0ugelvb1cqF41yg4AqDQpvLyY3dep
	 fHPmr3tcutB8cTGCqVX2qF0gUTuisDUZYe26vgtVEYpaBo2//086Ci0rXZ1lXLAyb83BH
	 xr/IRkZ+JKapFGpedNN2/Nt5R/sriePwpksJ7kG/TcG89ENfMyEVeGRjJ2PabZQSlDu/k
	 xWOieGHUb/hw2tu15zoIfeOU17PF8rjL6gO+4FmW3ZjB3R/VBGmLLqzeABsxthDQs8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDiXr2wG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50E0606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 11:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDiXr2wG
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-58640fc199eso1559193b6e.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 03:44:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798285482; cv=none;
        d=google.com; s=arc-20260327;
        b=JXYXajGjoAp2MPCIdmqfaLU7sKZtsQLQBmp3YSj8weRQbGu2m8Se0l5EamSFHY+8UG
         /yfFkrQDxTtJ17A7n7Nl02QAwAkIQIZdpiP+j7AivQxb1T5seFtiWB/WR34fujQ97+HZ
         gmEmb3BU2mANTfckZGNVsc2zrbCnyTlwtyGl+xiguwF3uqQ0F4tK41JylebZ8sY5z+n9
         gsUqIA5s/R20kg1IhGSYGUnI/AbYH9fjANGLLDam7qClhD/mzUPKXpMpkLYUS+158ldZ
         a/eWt1Uq993eazi02BkUj5MexR7hqtT6LLRzsxGRTddam+7wsHNAlal08rRNjJ4wUqti
         1DIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
        fh=dESKRO3B9KwmH2g3sVkWB9V85kkb1H6+HY8x6N6oEKg=;
        b=bqaDuKaaLS3/g/9OG4F4Zt1nPEs0WasGuCU9ED4Svy6YoAcs1xZakeoqb4PxWGRXBq
         OpObcgY9ERp+i0UgINvDriT+eRj8lcbdq7Y5bf8U5k+ounHcaQKWreNxHl0JRKqDeXju
         k1oD1loeUMwfzfZWiuP9ClDGphFvCHUggrx80jZi41NqAdMFZQoVT11GhlYHN5IRXywy
         HS7pwyyYyWloH/CY7eiqWRyW/bHMzhhW/P+X+tEQmE8uEpP6M/IxYZnyDhNCzLSpzXDj
         BRZ/MOGpzd1tkFybG+pncOAupFA+Gwecy+v4tyw+YmBNjo5RT61p4RpAeb5ltJ82Usth
         i9WA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798285482; x=1798890282; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
        b=UDiXr2wGEq1ElqqEO++JJVEOgJGR/jK5OQU+H96MgdgxnsInXksjq3OpVAl/bHWP9r
         SHfcKBCA/U4lMQAD5FPLl0kdll5ibvII+fIBgm1SfwIeIRjMlCJldFoCTskvMfUXp3ik
         Ubd+rcXehKb6fZorubfBubBp24+LZ71nNGZQ1GrCmFKKFb+WPy7RYDEEkavqK0gpoZv1
         M8sv0guKNHMmd87k1bu38Z/6hvQXfQehk3yWBYSFb3UdSmXFLK+p2WLpcNDY3/eFz2zZ
         Y004q4lG/4bbVniQsPIOSbG1yDWivCP26id/PiIBS0NkRio9QMUvL5Uxhb0kR7FGqTns
         zQiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285482; x=1798890282;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
        b=2CtfJAv8EJP91L2y9wF8XznGFNq0JeN+XGsb1E6D8dzkSA+xIUx/nL4Ug9SC/0YFw4
         aY93itOKyzY37jCKWvArskNQbgZzjOMm7Du53OCWCxvnTK5PXfTu9gG2A2mMbUdIz8jz
         WgfOY48NH08J2mauvY7kYNYdw3VP98w71uC6L/+T8RogFo95iAvgxRpnMWz19StxU1eV
         a3BK7RTPPU6fnFBMvK2Z8UnEx1qwZfmGLbRZwuTeUjLwORUvH3UOWiiJdUdBV8HXS5/Y
         k1+LckUc1UP8dvhljW7esBExjFlbWjTGjWeyUrdM40cwiBpt9m1ANGmgy0xxZHrDC5kH
         Szeg==
X-Forwarded-Encrypted: i=1; AL+hErGgOF640ZM0WlyIQjDP7vuNRrMdFvkcc24I39fbVVgmUMnGAnsNXl8DWL8LV2YeypW5daslf7SozZgsFJkyzzHWhiPi@vger.kernel.org
X-Gm-Message-State: AB4q+uHrCqVm8a/4KmbaC/gMyt0jZiuCwxgjzFPVyANNYDoBJq2hdfX9
	v8Nrl0dRegoxQ6WkdHwXt6LgFpFbnN2WjlEbyNWdnN1dqrCQqvKdFUUBRfif4P5bj0NZUMQv4kQ
	C+p7Xy1fwELR7dgRC8OK992AcIJkVw746U66v
X-Gm-Gg: AZFdTZdGgBNCijotn1+SW/mK2JBk7UUrjz53+lYUi2WPnR+fDUiDrtMvCtaptBS4yBL
	7FCG1qc7w9XPp5Z9F45yChEGgo2a8TFppeFAJ49hO4yflqnBgzTdON3bmU/HU3yhU0sMmG9eX+g
	kTTnUpQR/8wjuRCi3fwCyENLupmMW2X7mKbv4WuGgUFcatRwde8um7HalEZVyq7Bj92XYtpKHky
	cuCur9vZT6LM4E6V3dVlMUw1OfzaqFQjfy8nzpoKbPdm5+KeG0mcvoIyF/e75nX2bK0zJtBe4EL
	MWhSHVfBrgxX25fFXYte6wEYQN7Vp+K84PrMLe0CSkm7mLmGGe6ue1mEbynw7bJZKdelqVlTIu/
	BWzz8ac5v1+7QDDbC39tAJjCoJEKqNDYMxp9WGbHtYnC8Ctr4n0CCu20y
X-Received: by 2002:a05:6808:3c4d:b0:586:e203:66b8 with SMTP id
 5614622812f47-5899d9d1d90mr11674586b6e.37.1798285482531; Sat, 26 Dec 2026
 03:44:42 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?SmVzw7pzIFJvZHLDrWd1ZXogR29uesOhbGV6LUN1YWRyb3M=?= <jesus.rguezglezcuadros@gmail.com>
Date: Sat, 26 Dec 2026 12:44:31 +0100
X-Gm-Features: Aa3M54rxFCry0mi_mEUtuIMHgD7PFjEuQmOMq-Ackl0RDDaKqN5HR9LGYyaHQUo
Message-ID: <CALLhKK=PUxo4ByfM4f+C2HHdcP2qJLKZsiDPzjx0kRPSTjpGmg@mail.gmail.com>
Subject: [REGRESSION] platform/x86: lg-laptop: KEY_UNKNOWN on Caps Lock LED
 changes since native ACPI events
To: W_Armin@gmx.de, matan@svgalib.org
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Since Linux 7.3, lg-laptop reports KEY_UNKNOWN each time the Caps Lock LED
changes on LG gram laptops, which makes the LED flicker and end up off.

The firmware sends an event when the keyboard lock LEDs change. The driver
has no keymap entry for it, so userspace gets a stray KEY_UNKNOWN press
from "LG WMI hotkeys". On Hyprland this starts a loop: the compositor
switches to that "keyboard", whose Caps Lock is off, and clears the LED
again. Caps Lock stays active, but the LED says it is off. On another LG
gram the same events also break Korean input while Caps Lock is on [1].

This looks like the same root cause as the Super key problem fixed by
9e60bf3fb734 ("platform/x86: lg-laptop: Fix input of super key"). That fix
does not cover these scancodes, and mainline as of a79543c10b20 has no
entry for them.

Hardware: LG gram 14Z90P-G.AA89B (2021), BIOS T2ZF0360, x86_64
Distribution: Omarchy (Arch Linux based)
Kernel: 7.3.10-6-omarchy, gcc 16.2.1
Driver: also reproduced with lg-laptop.c from mainline a79543c10b20,
built as a module for that kernel

How to reproduce:

1. Run evtest on the "LG WMI hotkeys" device.
2. Press Caps Lock twice.

Result with the mainline driver (only the scancode and key press lines,
Num Lock was on):

Caps Lock on:
type 4 (EV_MSC), code 4 (MSC_SCAN), value d000006
type 1 (EV_KEY), code 240 (KEY_UNKNOWN), value 1

Caps Lock off:
type 4 (EV_MSC), code 4 (MSC_SCAN), value d000002
type 1 (EV_KEY), code 240 (KEY_UNKNOWN), value 1

Expected: no key event, because no hotkey was pressed.

The owner of an LG gram 14ZD90R (BIOS R0ZH0330) sees the same two
scancodes. According to the ACPI tables of that machine, the event is
0xd000000 plus a 3-bit LED state, so 0xd000000 to 0xd000007 are possible
[1]. Only 0xd000002 and 0xd000006 have been seen so far.

Why I think it is a regression: up to 7.2, wmi_notify() reported an event
only if the keymap had a KE_KEY entry for it, so unknown codes were
dropped. Since ad873d634095 ("platform/x86: lg-laptop: Add support for
native ACPI events") the driver calls sparse_keymap_report_event(), which
sends KEY_UNKNOWN for unknown codes. This comes from reading the code. I
have not bisected it or tested 7.2 on this machine.

Possible fix: ignore the eight codes in wmi_keymap, like the Super key
codes:

/* Lock LEDs changed, low 3 bits are the new LED state */
{ KE_IGNORE, 0xd000000, { KEY_UNKNOWN }},
... same for 0xd000001 to 0xd000007

I tested this on top of the same mainline driver: Caps Lock no longer
produces any event on "LG WMI hotkeys", and the touchpad toggle key still
sends KEY_F21.

Limits of this report: only the driver was from mainline. The kernel is a
distribution kernel, not a vanilla one, and it was tainted by the
VirtualBox modules.

I can test patches on this laptop and send dmesg or the kernel config if
they help.

I used an AI assistant (Claude Opus 5.6 in Claude Code) to analyse the
driver, prepare the possible fix and write this report. I recorded the
evtest output myself with real key presses.

[1] https://www.google.com/url?q=https://github.com/omacom/omarchy/issues/22824&source=gmail&ust=1798371771759000&sa=E

#regzbot introduced: ad873d634095

Thanks,
Jesus Rodriguez (GitHub: 5d0tal1gat0r)
