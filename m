Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586447;
	b=SYlob9Sa+XwSj8wNxxC0UbxtKNVZvwiFw2h0OL8chnDa7Z9kLkC0aXJqLTeFLTCPS0QE
	 iO32duDPnhA1mF8kzGuNwm4APVtqjvNHQzLmJRApGvuq6CnS7fEGhx8as5bTtx5sPRape
	 SfyBHrsIM3cjej8IAcIXb+sWJ8tNAMYoRvq8pqJXVgRPokhg2pjmM60DBPaCK2Z/9Z3xF
	 oPRalWGGT3K64MyTM6VhW4Ej5IyZe9suMjSUE3oOW8eBUmOPoTeUwmIj43M6ShXmb7hAQ
	 Mt8sO+2OAXq1IGXKRDEw9fUP2uZEbJoesrIcDoXqM0dVnaHDx2683xEw6AKwBfxId+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F47rHiitAyYcsTYHJwzToVFpEnZWgeIz+BRSPXAEtRY=;
	b=RmEuP90AN/nIN64/Gkt0h83pDSuxSKlPnCqcf2AJZfqS3VrDUKiRdlm4thFzUcAX4lhk
	 O+WtjtqYIOPvXBP0fyrSNYf7hhUS30j8ZeqTGTJ0GPqOSlqYYTz8R64tiDr4fAfADesUX
	 amdjMUO+VZdnhrZIN8sPNAsDymb+S2JsNAxu640naV/NkivxEra62GhprKYIthMSR/1Xn
	 lWumdgUe2MQyj1c5Xjz09TIFmhJdH3rofb4bUFnj1tgdqHq/V9MARXza7mCrKCf+ya/HM
	 yqSZabtEyFgT9NL5nNm+EV8zzuZnQLMP/zaHvcTTFEVbZSWRmBfADsIO/y3dhXtTj/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPesvFvY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F040606A32E
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 09:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F040606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPesvFvY
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3bca49451cdso7573331fa.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 01:34:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586445; cv=none;
        d=google.com; s=arc-20260327;
        b=lEGQQ6oaiYO3/3xepA4QfB0VLGTfZWDWH6yY+mHZfTsAjqQzciOaqfsBdH9d88nE7I
         EyYJKEkXiytXSltInmiEWFYJ4KS+3pSUdsZyOnolPGU7G4A6S1e8eCEieZzAiJSyCp8w
         NiX/4upBHyniMxaiG/Ik+3h0ebOsqXXI4pzKtOMuI670oAqRZac+f/U4Xhc4d+YUQRKR
         hgP7Jg92Z8cPV4E4T7vl0Bg39Q6AvpFxo3VW8hxNjKONaiNuD1N9FduLjO/EBIcflpG0
         BlGu24J703pCterXDHBrv0/JBXRTjOQzjU1FzOCxsY3fkmWTSwis7znmiAimF+o4O40n
         x6qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F47rHiitAyYcsTYHJwzToVFpEnZWgeIz+BRSPXAEtRY=;
        fh=qPV4FQGQWqbCsWzLYobxoxCObEWzFCXfnl7UKsAeE88=;
        b=q9CJ3XOFigKNOOxNjTsv5l7NyR7P+4IbBXxAJ/AwTHzyEuDZ+y/LBUmUkltUQf3Mn6
         SpKdLg9RTa4K5wQhKyHDpDar4ghsKh2T/tOFaBtLKcZIRL9H6a0UTXlUL6r7mH+85KEY
         8nKFGAv9IkFICcA1Z5LqRJJlpwGO67crs2oTx5KA0GuF9PKnyG1dWbo6D3uKgjbC3uyV
         FZZ6tsZkmXVJdMpybh2zF4Qq5jN1JMr9BVGN/B2aS8bKPEYudkdLXpiEib7R64ncwYrb
         +ODd+Vxo0CXzupqBinRmjy598oIZ8uIjzBA0rnXVINmBWLKswI3M5oqkWnenq0zkzA3U
         ZIPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797586445; x=1798191245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F47rHiitAyYcsTYHJwzToVFpEnZWgeIz+BRSPXAEtRY=;
        b=UPesvFvYsCo4Se6qmltb7phaTKt5r0UejY/e1dIuwGA2RANhynBuxhaz3Csa8FzQnj
         +Hy+zD2+5fJw18zoNG5VJ6VTolkNey1+ZGmsEL/vBLtKnC1YlRfXCgwWxRQEwdHW/oh2
         iLrklWzlXiKxlXeO/Z4BvLlprRES/5AKOSG5amaO9DTLT+MBtJM3TBXm+IsK2AVg4Khx
         RYjv19p0JixTCIkfJ2mzvu6yQHppt6+ZY/JKoxQdANKRghDdh2C8O1gVv5Kurh2Tcqln
         FWqkBTPTzzr1X+h1i3Db7gqFRaufBTjNV+NZBIM9mCev5MEKHTqUMdU/UzbRza71nMo2
         I/TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586445; x=1798191245;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F47rHiitAyYcsTYHJwzToVFpEnZWgeIz+BRSPXAEtRY=;
        b=O0PKKcu7Eb2546P/sCA993ArhbtOHBEB3xduE9PWoHWLacmazAcZSPapOY3Gr2P4vZ
         EcpNtjvuZ/oYkPUWdQEUcRyrc7ZdxufS00TmxuYTRzFmdwcqdZ97CwhNONHjYJNnvq44
         DEOprdrSfEHaRd0wMEh8w2X/eS4FYUOsixe8t0E8jwNE2EHQBJpGYatt8gdlSurz8TuB
         dXMkJGUmSTgWkCyTAhZ/ArvN/nkDJofsKxGekOSb0qSkEhYTuBLT7TQXZlLRNNLTOnMj
         AtfVo3WmBSdSw0g+LGlEauCIn1eLYqdsertViQW3K+z9k4uP6XYqptrJgpZYyZr05R96
         L+3Q==
X-Forwarded-Encrypted: i=1; AL+hErH6od/0g6l4Fzvim54BFAquxVV3mQHrlTYl0k/0NBjT2UMZUjkn0aIRK2wP2+Ow7M1/qWUpE3wsQM2jcLTXYDiN+Ajy@vger.kernel.org
X-Gm-Message-State: AB4q+uFVLl3hWLscVnrkUG4u17n/MPsPj6W4gLkOLdRQQcwjxToYUf7/
	iN3FYT+E4UwSsO7zcpR3iaUgubNWlpfLDxyM9945bbMW1blWeixD150kt3PY0DBsqnznZ+oQPic
	GFfdFaxPdZJ7pU12o2thSV3JkJ7hzRBM=
X-Gm-Gg: AZFdTZcEvA7xe/GmAQYYVvm9D66K5bj5Tv93VhmGSxd0LWKPfy1PmhmBqc8KGuK6DEA
	BWBM7VHfk6yzQ3J6WlKdbB18PAXDECTFVRO2uAQrnJHJMgTeeiSyxVs9ALw9oYb8KFXQRZ1Cc2A
	PahvViN+41hbYHh0pLYK3sg/P7UU1c1sUo1ZmPjOV3fOBCt72hsnknqKNldHs0y97EdKvO8MAz/
	XqAvh6KSsoCfQkBOE50w+4rzt1kP7k6lQPw1EHfkmNPRefz9siKzF+BrzEaE25df0wmt7b5A4vw
	5q4NKbb+ZtCbZlKVfl0HpG+cW1TSqeSgBJBAt1kbHw6fp8e2aln6GjrKQBMbZUfjj2feDDsJJQq
	jHA1gvCHyGkBHa8cFLw43WI/s4ap2yw4WEF/FVI8/kkA1srrsTh21OjnhQ3FHqrb9oEnH+Wpeo5
	709wss34tuMR1XJIJ78gRwsPWrWD3kKafHB7VWUxfkS+9ULtpjg/IShzq1T6NujUs+gf7G5UIQZ
	Xad1cwv
X-Received: by 2002:a05:651c:50d:b0:3ab:4f5e:3edc with SMTP id
 38308e7fff4ca-3bcdeae0a0fmr4064201fa.15.1797586444309; Fri, 18 Dec 2026
 01:34:04 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Fri, 18 Dec 2026 10:33:52 +0100
X-Gm-Features: Aa3M54or-IfHHL9U2BFVRpnIVsoXSbLwqNsofPN71p4-CIautHpSQwK2ebWproo
Message-ID: <CAHB2gtR8C7QhwZZ1Gw2nPOH6ppJ3=Sggbnh5WunyD-dhW-jt=A@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] platform/x86: huawei-wmi: Expose native firmware
 power profiles
To: Fuwei Xie <12313607@mail.sustech.edu.cn>
Cc: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>, 
	Zheng Shuyang <yhshzh0@gmail.com>, Denis Yakovlev <mfthesun@vivaldi.net>, 
	Cian Ruane <cian.ruane1@gmail.com>, =?UTF-8?Q?Ren=C3=A9_Fritz?= <rf@colorcube.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:30=E2=80=AFAM Fuwei Xie <12313607@mail.sustech.ed=
u.cn> wrote:
>
> Hi everyone,
>
> Thanks for the earlier review comments and the FMB-P, DRA-XX and
> CREF-XX test reports.
>
> On supported Huawei and HONOR laptops, users can now select
> balanced or performance through platform_profile. The desktop
> can also show the mode selected with Fn+P. Existing hotkeys and
> sysfs paths still work.
>
> I based v6 on pdx86/review-ilpo-next at bc1e05a16227, one commit
> after for-next (e3a6a03b2eae). This includes Cian's keyboard
> backlight support and Eren's charge mode patch. Eren's later fix
> for the MateBook 16s [1] overlaps with patch 3. I'll rebase once
> it lands. Until then, please test only power profiles on CREF-XX.
> Patches 3 and 4 still have the old charge threshold behavior on
> that model. The profile changes are independent of the fix.
>
> Changes since v5 [2]
>
>   - Patch 1 sets the input device's parent once and cleans up if
>     registration fails.
>   - Fn Lock, battery sysfs and debugfs now have separate patches.
>     Patch 4 explains the HWMI status byte and data offsets. Patch 5
>     moves debugfs to the bound device and keeps the flat byte list
>     from v5. As Ren=C3=A9 noted, honor-fmbp-perf used the older nested
>     format.
>   - The driver reports HUNTER as performance. It checks the current
>     mode with GTUB before skipping a repeated request. This keeps
>     HUNTER active.
>   - On battery, the driver returns -EBUSY if the firmware rejects
>     both attempts to set the mode.
>   - If a read fails after a WMI event or on resume, the driver
>     notifies listeners once and retries on the next read or write.
>     If a write fails, it keeps the last valid mode and any pending
>     notification.
>   - Normal reads use the cache. The driver does not poll. If a mode
>     event is lost, reads can return the old mode until the next mode
>     event, resume or a write that rechecks the mode with GTUB.
>   - As in the current driver, 0x2bb is logged as an unknown key.
>     I don't treat it as a mode event.
>
> Testing
>
> Each patch was built with W=3D1 and tested in QEMU with simulated
> WMI replies. Tests covered the keyboard backlight, both battery
> interfaces, Fn Lock, hotkeys and device rebinding. Patch 6 tests
> also covered delayed events, failed reads, rejected writes,
> multiple readers and device power management.
>
> Ren=C3=A9 tested v5 on FMB-P, Denis on DRA-XX and Christoph on CREF-XX.
> Since the patches have changed, I haven't carried over the v5
> Tested-by tags.
>
> Could you help retest v6?

Hi Fuwei,

I tested v6 on the CREF-XX (BIOS 1.25): huawei-wmi.c from bc1e05a16227
with the six patches, built as a module for 7.4.0-rc5.

On battery:
- Writing balanced while balanced is active succeeds (3 of 3).
- Writing performance returns -EBUSY (3 of 3), and the profile stays
  balanced.
- Fn+P does nothing.

On AC:
- Writing balanced and performance in any order works, also twice in a
  row, with a notification per write.
- Fn+P switches between the two, with a notification each time.
- Unplugging the charger in performance: the profile is balanced within
  0.1 s, with a notification. It stays balanced when the charger is
  plugged in again.
- Suspend in performance: the EC falls back to balanced, and the driver
  notifies and reads balanced after the resume.

The hotkeys, the mic mute LED and fn_lock_state still work. Unbinding and
binding each of the three drivers five times is clean, also with lockdep
and profile writes at the same time. I didn't test the charge
thresholds, as you asked.

Tested-by: Christoph M=C3=BCllner <christophm30@gmail.com> # CREF-XX

Thanks,
Christoph

>
>   - Ren=C3=A9, could you check profile switching and the debugfs helper
>     on FMB-P?
>   - Cian, does the keyboard backlight still work on MACHC-WAX9?
>   - Christoph, with CREF-XX running on battery, could you write
>     balanced when it's already active, then try performance?
>   - Denis, on DRA-XX, does HUNTER stay active if you select
>     performance again?
>   - Eren, could you retest suspend and rapid mode changes on CREM-WXX9?
>   - Zheng, can honor-fmbp-perf read the flat debugfs output on FMB-P?
>
> OpenAI Codex helped with the rebase, code, commit messages, this
> letter and QEMU tests. Patch 6 includes Eren's work and his note
> about using Claude.
>
> [1] https://lore.kernel.org/all/20261217-charge-mode-fix-cref-v1-1-a9f322=
259551@protonmail.com/
> [2] https://lore.kernel.org/all/C155DF63B372E25F+20261201144116.357623-1-=
12313607@mail.sustech.edu.cn/
>
> Thanks,
> Fuwei
>
> Fuwei Xie (6):
>   platform/x86: huawei-wmi: Bind hotkeys and key data on the WMI bus
>   platform/x86: huawei-wmi: Share Fn Lock encodings between ACPI and WMI
>   platform/x86: huawei-wmi: Pass the controller to battery attributes
>   platform/x86: huawei-wmi: Use the bound HWMI device for commands
>   platform/x86: huawei-wmi: Use the bound device for debugfs calls
>   platform/x86: huawei-wmi: Expose native firmware power profiles
>
>  drivers/platform/x86/Kconfig      |   1 +
>  drivers/platform/x86/huawei-wmi.c | 938 +++++++++++++++++++-----------
>  2 files changed, 593 insertions(+), 346 deletions(-)
>
>
> base-commit: bc1e05a16227e9e0dc5bcadc0a47136d9089ee7a
