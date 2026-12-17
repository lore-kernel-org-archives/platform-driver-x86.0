Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527284;
	b=IukNTZaqjQ3oN6STZNm707JCsHVnj+ogMKpUcWZefUJzwL2YGbVWrNuBRRlXL60HHOln
	 gcHyeP1pAitcb5pga+lpgf1CEiZxeorGId75beE/sFw4QfsDAXjxrKaSxIrP73yr1UKYx
	 LteNmsuYb68LXVOZyQqLpW10B3ConAhcyMuBxKOWhVrD7TFn+FhCLtlXobYGMysLK1vpo
	 GYBdyEpOq8hA7sAGWcJGK9AWU+hVwxjonyGFiyFUbVlleQxLSbCJP5OLGTAwmnKohHDot
	 Eee34BUqJYP95YRfMa2bObnXP995JwkIUBcLX7CkzNsFTfVBDmbFyJSEjvA7BvCF7nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=g3PFNbYNXIOD9onHjeJuw09kYiFk8a3D/sNcAKxR4Kk=;
	b=gpV21ZaFfKcPZq1iwIyjf44S9xOcDEQTdePxz0cfQjfSae6FzAqEsDiEh+T5isaA69KZ
	 bptQFMxNZkDp7CURiYB/MZVEwbWvbGSp9YwOGxUctGmtUctHlyV/Rkf4LM2yh2xiUEVZj
	 vWB6pJ+tn17Dy4THVchRrRCYwKgK3zvpHjuQ0/wMyATrKMBuwWk8Tp92NQ8CNZuOOWOM/
	 fPmZiMR0iSr48j0DPtpz0FULjJHviBd88KPlVcAXtRwIFtYhMUVcdqoOhcMjUBnj3Vy8j
	 R3FzOCbqdM2Sr9gDERYB5RomuopOYCdyF2SPLO4QJCwLnQISdN/hddz+bFeC6NEt58A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPXYa2Mv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26413606A336
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 17:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26413606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPXYa2Mv
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso914022e87.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 09:08:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527282; cv=none;
        d=google.com; s=arc-20260327;
        b=QVv2sDymQCvL5N7f4yu2W9C9hywVMpb9TtWUPrXlsG0o00gAOpCI9bxhOXoCiQzsPO
         fzojuazrOAvAz8VTid7I7yylI03uoxUhpotGxBThexC5vUcNm1KTg1X+HeFa2OoLNc+I
         K0K1XsFn1ZcUCc3+xOGHBAJlVeK9zpto5wWr4JrlUgg8NSnLGFm9YdgSbq0Txx1LK5Tf
         WpjofgG8uAC5izcWTGRCCmmCD4o+qdhIQ1wO6/rHp/T+Ihj7WIfrmgMxE8YcOTRPM7J2
         M06ynUn1SZUvFsu6KyADHrkQozZn4olsaoAxQ2afIi54EKw+QWn+a2HsH8HlHHIDM2rK
         e/oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g3PFNbYNXIOD9onHjeJuw09kYiFk8a3D/sNcAKxR4Kk=;
        fh=RLGmerI+vmx7/AR/NoL3kPkO7qe6W4LspK1lnrc64E0=;
        b=KRMYSWGlM2Lrg6vQlilbY2eXCbXfPZtvqZu8+0gpNyLP7CZrQEOVw+MBUHbvrEHP4V
         uqejk/p1TLXnTtbCGR91v24PfGidqrpPNMIwJSsnGfu+qBGzxuefa8L/ZuryKt3X3vzy
         sBZiALg/pSFlxbS7xS7xR1Sml6giHozhh+OXS2Hrj8ofdmT7COXvR/3VlHtGtyXuxdlz
         Np3IjgfUFp+Mp2RWFte5GxlxpQfpVjnWqXWkfTT7b7sUOdR5qzgPd64eHI9i1t2ZbmBu
         5G5bWy6YxMFlzxrNcgy2VZGLJ6fhN/jnkupj052ME454GBemIcNC+fy3/M7u7SgZsv/3
         bKSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527282; x=1798132082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3PFNbYNXIOD9onHjeJuw09kYiFk8a3D/sNcAKxR4Kk=;
        b=VPXYa2MvhfV1D4wDJwLzIf4D7j5ZUi0KI6G5ozX3x1jqMVBdCMrD/oiHp5wqxuKfCC
         nG7CpLkCbiM9vR/Rr5//qw/38N6Oiu+ggOpwva/kcR2KOWJIJ0BOz06wzc5pZisIpL0J
         NuWJJ3dXZKWFD9hb0kZpvGoEojI6sUyqi4Ceaf1wlAymHFmoVUeBISMqO2InJZQnKwlJ
         QRfJFZWRxKg3+YgTsVZ+FB+AleiIeejvXKzkC2Zf2fECgbggeFMt/Wv+4h5AdUxrZ1x0
         F3hMzKqojDzxwHzo3Yw9XchIurNHXoqcXVJIK7KlJyYhjyoer8n07Y48yAaU9iwIlonq
         ew9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527282; x=1798132082;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3PFNbYNXIOD9onHjeJuw09kYiFk8a3D/sNcAKxR4Kk=;
        b=howhYFMKIWE0SKN9Dj0OmVP9HE5hp8eWe1oE6wwSaHvfe014lRhXyNdv4zlxxf7gGs
         N7O3HdvOh0Yqn1h4BZ7Vhb22/wOtdebBziksT5d6lPvCI3Fxyj3NgLza80v29agyy4DH
         2T7Id2zZ477ZuPj0IsZFciW8xFfilMKtPgl2dhTobyExF1mPaz8jA31mmlwuttYeY5jh
         wG0qDRjsyCiADNJyY5nQN1nOlbHiNY5f6oS19HdNIIeQKWpZEyz22yl61xpor4YImmpn
         6+cynPh1zNm16Hk8s6EYYjJxC5IUjDdKUFOxxnNF3XQ8yLpsjpPGHKM1wGRC3cI7jncD
         lN8Q==
X-Gm-Message-State: AB4q+uEB3c1XMsyB/cV/Nttm3kQozaAffcVk6u9fA6hKHmH2yLbAjkLZ
	a0xBvZZMFAjubps3pSA4LkTud8sj/dr6xJiGUqwMUujQAoVGLGpTcKNqF2NYwknOFDojH3D/Ltf
	/xqqHy0BMGp/dT8sqW0u6+RrMGmVC9WKxze+pYeQarQ==
X-Gm-Gg: AZFdTZfMIpjMXdSyhwalG6gZPp0nlzP75Vii0k2qj3nYfrREKHp8/Me6Xv1V+LCL1BD
	1Lm9jQfN6bWyRx5ZLA+5WFJ7J5Nbuc57GxS7BHWOAYnO9fp9+FUT2109ODfap3SdvP/XYSx3wx4
	u2bGej9cjCCqH0OqlBQ/PkWuSToX2t9mc2/A6w51AmBu1hxXvucdBYHnISRSiZp7MJBfSq5+V6q
	eQ+gx6xpF+QoEjp8cvFBas7KI/U2yOGwMkOI1FEF7iTOHM1eDE1HMS20g1wWS7g4Qj0g6owXzs3
	I1oiwLmg0tA6/VwONKzgglKE9wwg4ZKrEpkzdHKIHvIU81kGgAJTMNjjG2mULXeDqLYl4FLmOpg
	W+L7+u9dNGOSa6D1rbQ6BY4ILr2SSFG7KBYtwVf4DGWwtd5P3vqbhgq9dqhc=
X-Received: by 2002:a05:6512:3054:b0:5c1:57d3:efd0 with SMTP id
 2adb3069b0e04-5c55af193a3mr622548e87.35.1797527282043; Thu, 17 Dec 2026
 09:08:02 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CADnoEWTfOTmarE_4RtwJYeQ8wr3PsF4JS5hn4hgHQn9DQAWyGQ@mail.gmail.com>
In-Reply-To: <CADnoEWTfOTmarE_4RtwJYeQ8wr3PsF4JS5hn4hgHQn9DQAWyGQ@mail.gmail.com>
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lk=?= <korn3r@gmail.com>
Date: Thu, 17 Dec 2026 20:07:50 +0300
X-Gm-Features: Aa3M54quB6a-serIFRvILP3PdtKsBrao-xm3198IwjezWQXk0FiO3VZlDu1oDsg
Message-ID: <CADnoEWSoQg2prV9PguBJ-z_fpxg=L=L3Xwpy8-8S-4ETWXvPtw@mail.gmail.com>
Subject: Re: ASUS Vivobook pl switching not implemented (needed acpi calls attached)
To: platform-driver-x86@vger.kernel.org, denis.benato@linux.dev, 
	yaseen@ghoul.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello. I was told to cc you.

My laptop supports tdp limit switching on windows. I found how to do
it via custom ACPI call on linux too.
I didnt find how windows does it - according to IRPMon during
platform_profile switching MyAsus sends exactly same commands as linux
does. Yet windows TDP limits are much higher than "default" linux
ones.
To make it work i need userspace daemon (like thermald) and blacklist
intel-rapl (because MSR rapl for some reason sets tdp limits lower
than rapl-mmio, but that whole different story)

This is specifically about tdp switching (commands)
https://github.com/korn3r/x1504vap/blob/main/POWER_ADVANCED.md
Here is ACPI dumps if needed
https://github.com/korn3r/x1504vap/tree/main/ACPI_DUMP
FW dump if needed https://github.com/korn3r/x1504vap/tree/main/FW_DUMP
ACPI map i tried to build with ChatGPT free plan
https://github.com/korn3r/x1504vap/tree/main/ACPI_MAP (there are also
some pages related to firmware reverse engineering and windows drivers
reverse engineering)


On Mon, 7 Dec 2026 at 12:01, =D0=90=D0=BB=D0=B5=D0=BA=D1=81=D0=B5=D0=B9 <ko=
rn3r@gmail.com> wrote:
>
> Greetings. I have Asus Vivobook X1504VAP. platform_profiles are
> properly switched via asusd, tlp and ppd, but neither of those switch
> power limits.
>
> My findings are follows
> How limit can be changed in firmware
> https://github.com/korn3r/x1504vap/blob/main/POWER_SWITCHING.md
> How its been calculated (advanced version)
> https://github.com/korn3r/x1504vap/blob/main/POWER_ADVANCED.md
>
> First we need to invoke _SB.PC00.TCPU.TDPL ("echo
> '\_SB.PC00.TCPU.TDPL' | sudo tee /proc/acpi/call") to initialize
> mappings
> Then "\_SB.PC00.TCPU.STDP 0" (where 0 is number of desired power limit).
> On given laptop 0 is performance (28w limit), 1 is balanced (15w
> limit) and 2 is quiet (12w limit)
>
> (you can find more details via links i provided)
>
> The problem is: after i manually invoke commands, limits are properly
> switched in firmware, but powercap does not apply new values.
>
> I myself not an expert in all of this - i obviously used LLMs. I just
> want my laptop to fully support linux and ready to do testing if
> needed (i use gentoo, so i can test patches rather easily if you need
> so).
> Also i suspect this power limit switching algorithm is used in quite a
> large number of vivobook laptops.
