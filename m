Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218647;
	b=ugCy22NDlQi9uEpRBXqgYidPDwtbVld88JFemg0edxBc8HXwsCLLP4iQ5YqQcBoKvw8G
	 1GzMSFDY9Cn1jH/mnemmzBeTDuwNooSW8s4NdCeC7E3R/gemFh7jZDCsG6oDPBceavIGx
	 ZilIoGuyaORZHU4DiQVqC6CUG+2HYvX1bqUsgJRiWq00737brMT58QUGDLazqj1Z1fDkS
	 es/OtN05kV/PJhRLF6IO1/YoTFmyYnQGbdnNx0DR0GNsV3/A1wuU60K4jm/c8lujBEjiM
	 xEDcxrBJFrmn7NHH4lZ73Gr+AhU/rG6eH7brrVm5EHo3K140YgWwkVVIUJ6uXuVTWBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BwbEahRQc+s+bTkEQOjLveepJD/42JbKOt4RxDmKghw=;
	b=LMgkyCxvPA9XhKYvU4t2O8swyVQOswpXGkcxAY1/Ec6mpHFHJgnNgXK+XuLvrq8JSq8L
	 Z11oQdNZexuFpXFFAFfdU5/+c1m9JBehWbOhvoOdASWHcJO5fGNCSoYAToQW/Rn/L4PTg
	 tv/T3i+mUy8PxuaeXsXDZFCFU1mnJj2wE9cloWOQlBn+1pMZCyelh00PuCHDujWYICF6l
	 EFG7zSbmnX7WMYmBp+cVW+8CKtKPXFPXbc8qhOevTy4o4+oH4qoou2ZUdKPhXOFjfbUTn
	 pN4a1kwOCsChNEzo7mcuIjJO9EZ5ilYUs7GMuLVa52u0y6YI1x1G/TFVZEWyLGqnGLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgNwLk6w;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F89606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 03:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgNwLk6w
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so1898396b3a.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 19:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218646; x=1797823446; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BwbEahRQc+s+bTkEQOjLveepJD/42JbKOt4RxDmKghw=;
        b=WgNwLk6we45Wu5xmGYTvtnfA77NDOLFSo2GsOiYdr43JbY8nlYPjVAKUUqSpE1lLBw
         xs0zMQxEiXF+iOzLuf1Ryvpv+0QrGffszx+Kbffi0/LLOyLNCt3hExDXrsXNIOhvRvqE
         OwqViWhPTdt2YfIZxFUWRYAoSZ6ARhV9YpP53yS1XCwtohyI/3sfX1XuaOLeVw+tai+j
         WzgW/Y8NeCnCNFmjn1JfYMmCK53wogF/pcgK7PAar0tKqMhoC0nFvr/Uyg7eRXdpjVey
         zLPu5bLz9sILXNupUb08qGns2FhGq1+Vftd+QjssIrGFFuyqPCoDKlQ4siI+zksuYOru
         Su3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218646; x=1797823446;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwbEahRQc+s+bTkEQOjLveepJD/42JbKOt4RxDmKghw=;
        b=bA/Zm+nVt8pUXT3/7eyOgN6cFVWsOo1rZ4MnM1he9A/Hj1VFsnBwGUKrDmVjGY1OtE
         e4x7WVNcxwNJObfkad44fDqxJ5ubE2Wj90DlV9KWY+cigO7FGPkIejtbRdnEfHj6vf4H
         8fxYs2eoP8qdoo6PKio3TFjgmjU9ujqSukCrQNxG95YtEDeg5mx/Wghn8CWd6hKQYSDP
         EF2uhZeGS4nBS+KFFn/DnQAqsjxpnLlcUIbXD3Yloh57oE8pTgYkVs8jobSdLwSD+FTI
         Iruv8asZRHKyLZKtRlUsR8EB8bA6noah+xfrzDVRZ3FyIjHzapQ7AeNUMkzQfy2hutwa
         hk0w==
X-Forwarded-Encrypted: i=1; AL+hErEbcOg1lfGWLrwF4hs3PDhlc0QSSvBn3f7ke6N6rw+mjuz2y4YYwZ10wyfZusefUw0vx3PwYlJrB9JqSXV1B/SaJ89a@vger.kernel.org
X-Gm-Message-State: AB4q+uGhrtRpFLSDzs2DLmbzHxJBbPOhG8fBYA1eZfJB2AkkIWSeTG7v
	pAsyO4hngXU01SKffFSZ5P9YzuSrXmC3kQj2eKWislx4lpoCLnOAfP1Q
X-Gm-Gg: AZFdTZes9iyh0GB/BfmOA2rNnaMB14AccVqU7QQXMuk0KwiVslaJrrC3D+TXjMFTCA3
	ZROoIYYMbUN0WEhN4k7nmT9cU/wUXLS7Z3MN30Gu7qs4jFgGaZTZ7Dm55Dr+GwMeQIn2kIw4CO4
	7JRXY8KPelgoDI3mKI2UeufcuM/6gHV25W92ijCKnLtAQZa2bIpMe0XyoUurG6Lv/Pyri4zXQcQ
	udvh6afB1euPBRyyLToo4EZt4TwY6y/dJ/9LCKp790zbE5kKHDlmYoWqxurysdEnLQOzm62KYl4
	tC0TgYOqTXuap1YgxdVHeorVwm9Y/aBzNJf/uPQiLyCKm089OQS8xbN9m8MWuwQJMAbbfX8kd4I
	S8YvT/VntPJIzj3k2eyjJ9TTlijdQ+GE+IzjBfc8pVChf1Kv8p/c2JAiJQuNlTiMlnt7rSoUkgQ
	llE/Gorc9N03+K6jesdT6hVDAXs3p5NU/a5DjKnJKYMszHEsyiwZpMUaWFoZF3wx2Eul/dp2iIp
	rJKn32jP67V/JiSRnI9V3zJPLfKEEhgIvLueFKPF/2VMqjozXCpto/alvVaGbzpw4T32cCObAUc
	2Asf/b3aG4qA1ZNe81Qpp0E=
X-Received: by 2002:a17:90b:2f4e:b0:3b8:b73b:7334 with SMTP id 98e67ed59e1d1-3b8ea02f40amr3577237a91.62.1797218645970;
        Sun, 13 Dec 2026 19:24:05 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm14649101a91.8.2026.12.13.19.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:24:05 -0800 (PST)
Date: Mon, 14 Dec 2026 11:24:01 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: wu qianyou <qianywu@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, chris@miget.com
Subject: Re: [PATCH 0/3] platform/x86: bitland-mifs-wmi: Add MIFS v2 support
 for Xiaomi TM2424
Message-ID: <ax9g7Y7OJJJP1lK_@qby-laptop>
References: <CAFJmquDEKu8rNBiNt59qtNOKTVLNVLxFmVep1Bz5Ky28pWn_7Q@mail.gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFJmquDEKu8rNBiNt59qtNOKTVLNVLxFmVep1Bz5Ky28pWn_7Q@mail.gmail.com>

On 26/12/13 10:45AM, wu qianyou wrote:
> On the Xiaomi Book Pro 14 2026 (board TM2424, BIOS XMAPT4B0P0A0A), the
> Bitland MIFS (MiInterface) WMI interface uses MIFS v2 firmware semantics:
> several MIFS v1 functions (GPU mode, fan speeds, RGB keyboard backlight,
> max fan switch, CPU temperature) are unimplemented (0xE000 /
> -EOPNOTSUPP), while function 0x1000 sub-command 0x02 manages battery
> charging end thresholds and 0x0A00 sub-command 0x05 controls the
> microphone mute LED.
> 
> This 3-patch series adds full MIFS v2 support on top of pdx86/for-next
> without altering legacy models:
> 
> 1. Quirk-gate unsupported MIFS v1 sysfs attributes, hwmon, and keyboard
>    backlight registration under tm2424_quirks (and hide control sysfs
>    attributes on the event WMI device), while marking CapsLock events as
>    KE_IGNORE and letting WMI_EVENT_KBD_BRIGHTNESS reach the keymap.
> 2. Add native battery charge_control_end_threshold support (40%..100%)
>    via devm_battery_hook_register() and power_supply_register_extension(),
>    plus depends on ACPI_BATTERY in Kconfig.
> 3. Add native "platform::micmute" LED support with default_trigger set to
>    "audio-micmute", suppressing the synthetic 0x21 echo emitted ~150 ms
>    after WMAA updates.
> 
> Tested on Xiaomi Book Pro 14 2026 (TM2424): verified clean sysfs/hwmon/led
> exposure, 40%-100% battery charge limit reads/writes, and ALSA ctl-led
> audio-micmute trigger toggling without echo oscillation.
> 
> Qianyou Wu (3):
>   platform/x86: bitland-mifs-wmi: Quirk-gate unsupported MIFS v1
>     features
>   platform/x86: bitland-mifs-wmi: Support battery charge end threshold
>   platform/x86: bitland-mifs-wmi: Support mic-mute LED on MIFS v2
> 
>  drivers/platform/x86/Kconfig            |   1 +
>  drivers/platform/x86/bitland-mifs-wmi.c | 357 ++++++++++++++++++++++--
>  2 files changed, 330 insertions(+), 28 deletions(-)
> 
> -- 
> 2.56.1
I haven't received the patches, could you send them again?
