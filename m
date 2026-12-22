Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911903;
	b=0DsndllBEulHBdCAETjz5I32okK61cu8t7/HQj8vatJl9SdUcpRTb9mmKGSbG/UMsd5P
	 IX3HZgj8fxBs59QkIAhiRkALChIUVStb/1OZSbGZ8URS5JaoJHep/5ULsatLRgDkD7JqF
	 0FZAECOk9R41xeu3hcXtukv5a1CEx719ZpwYuLVRiP9cKBkAMd4RXMNv2kdCFssGZ6tlY
	 3qHng3s6e+M76QQCFm+YkMbUh6V4MRqE0kFIiNyg/dUbiZtAH9FG9jCbUCC4dYKXLBzjJ
	 TiVIA8AbU+I483LBxibYUx0jESuqHriAze7E0Ft2djtaikeW70+KY+AwBv6t0iuIVIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qIgrB96Je1SyM/NquICuVKDmWJcicVQBPXEAB2XgqYI=;
	b=jX4An3MO2ISF+VYyvCCvhfwASP+S0JFY6XuMCQ9nS5UbZ3tWKIM4uFNxlvRV1HnKdV7l
	 P6oNWEdKIttIigjBwOa5bEqlsc4L93HX+YQfFpgIgi6Pwn6O+vrHqvv83R1wF9O2IJBVO
	 QNcoUm7HjuaHzdysCiZvGeTUbx/UkICOhFqBWy2Ulis3nM+gtFAbNmB676KeB4FgZsSZv
	 ncHdPrOGLUvZQAL8Unl49d/3ZhIrvkbPFlIC52L17DX+YJAlq2iqvyjqj+Qv+/iAkX4yV
	 c/vmKkueiwx0lozIfZhWsbZNtB6Q64F68/09ymstvFy7c2OeAENnRN7RLhTKzomlfxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TM+BNdCF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9112606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 03:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9112606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TM+BNdCF
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab8092b33so638627eec.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 19:58:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797911902; cv=none;
        d=google.com; s=arc-20260327;
        b=gaRtPRa/f1EDjJWpkj84cxVzQo0qHsZdD2aYIOnnXWuZyvrYfJGLil6kWBf6SsMfE+
         5yWnxxj2FQcwEmBaPwU/AZrOOsGcvrSodhCLsVw9+SbukFEgpChEWiOWu2XBo/CporPS
         KLYkdC6PbH6laZS4fH5gb+vu4k/mtUza6mPi2lSAsgLyW5pRkUlgQQ0OtANv/gLxjw59
         0w5eJyfWh+cr30SpF7fMBTw6WUvBemtrXMxSOt9elD3vM13aTyYo/HgeS8UN3UlII8ke
         hf7rvgrURqDHdA75ruXO7hj+PS0hAEnZAsXn9qE5YVS7rYeTTv6hDSXkLtUS5zOHtjEz
         paPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qIgrB96Je1SyM/NquICuVKDmWJcicVQBPXEAB2XgqYI=;
        fh=dk0sxrkrKwNJG0AImpO/yND5XI0Z1ecPzB0jIX1J9NQ=;
        b=KestLS1ufnHKTQ8tF9lq3r4FgxySSXVpYb7TIjaRVJ5mAHrin9XlTmwLxGOwhoc/FM
         Yrw6ogpzwbj6EQMy/gcZqOP3LRM/jPiMwOXgQ0FNQWP2qECDf+X3+952YgRPE7UvfC9G
         VpHmFQ0/AltWLh5asRTsGbDWvOG5b36lXaFgXBTViXCiPm/QHt65SSdWsbAn5rB8KwVX
         WaHLuPZ1d90pd2d30s2Cvm5iNoFHDO9PIBpxG63nqvDiYRNqKetfdtxnb5Y9uGU6+u64
         VIbnzYRxffricuQpwh9G71PtE3kTC2C0r346ZdY9Qa2xhxPcoKQmmuFzjwspGrJJcLBh
         k59A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797911902; x=1798516702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qIgrB96Je1SyM/NquICuVKDmWJcicVQBPXEAB2XgqYI=;
        b=TM+BNdCF8mQUU2JKKV0aVjkbWwgsjiYcwAahNmMxrLMCpo67MbsqW3O4i+cjclRQiS
         NlbWyN00Baut+qgNQq5CF54b5iBU/8gNKyOcOId3f/BXHDyXxA/iWhg/4EoQ/PaqwFP1
         kHnCRWkR1ZhOrq6vD83ZQVlVjvgfdUwoZB1Ydxv1KuxBN5+k2qRNSMVRXaAkVSoygB48
         Xss/FqXmyl1b2s3fchNBNK9IOQNfVxVD/VdIu2JJGu/dFC+l/ebmvWKeIf1R+6nZOLJq
         oxtNHNXCfjUCVd+Mrb5aoA/0QJeViFdjpLkicrhgiJeVTTZ3V9nLtb78U0i084iRmqc6
         +hyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797911902; x=1798516702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qIgrB96Je1SyM/NquICuVKDmWJcicVQBPXEAB2XgqYI=;
        b=d4oI0ttrWPlBWLb9VfK/wnGvk3/Mys24ZaclrmHuqN1uHXE4wBrI8irKAZPm2le9pv
         zbAQyHgkkKgXBGkZ8etbHG52rK2QYhmSZIi72ZPrxa7RovE+VryqUP7U+ZFyIr8SvGfJ
         fnIkdLy8nJYA66C8u8i722ZHqTrMpDUEQNTrcmXsUaxDTFxRQZNpEYtescR9p/fZ45UO
         aZA/EfJESgjQSraEktkwxxXA1ppDkj/jdybN22bJBFHQKX3+k56Q5DiqwLhkGcc/vNQc
         aw3rBVPkMyWLQQGzxEOukqIludYrnwLZArrhB5SGlN9UbqEh6KxbRuOzvPvIIAecxepS
         WoeQ==
X-Forwarded-Encrypted: i=1; AL+hErFCUHFpMEwgwMFEUcDr72zXjF92ssJ30rUBIDW6KZXEzlHyXsf61jfiSm4mcY3/KhkCQTWFX+1mBE+JMCsJ3ZurvEQb@vger.kernel.org
X-Gm-Message-State: AB4q+uEW3zxzc52AIy9tHIKi5yPH9wLs+OVCsybMTpCYtocs0s5RPSjO
	BGgj0ap4SGOrPdxKlRr6e0IiCSwUcyYQySlvrdKPzRQja2+9dzor5UxButNIfg+0lDl9Q5Ajqu5
	L9JGKTkist8eEUlDA+dY0JbwIZ9eXhjo=
X-Gm-Gg: AZFdTZdR7K0cQylkA9Y9bOR990gPjzgG0EDAVrluqjpg7MRSUGlv6kykECb0Il0fXsV
	OvyqpxyKfP5NO6V+7DQLRnAyeY/JxI3XwgQUHmyqJbB624BGicTIrUPawWHGSk9xl3UAaWxe133
	4avfa61l/hYbrrjOZNVnKeIQ5NzRotjtjfjbIMi2hstlIhLM3rXA5nu8t/BZ99VHyUBV7xea3ET
	bNxYteJTm5G2hKX7OEeymV+LVFQivwoGHuczZueYIU5+XVT6iyxw6RGhQi/X/ygGi/9pT0lbbXC
	wrEbtjzVh2Zb1u9zwjPxXsCghYu7SRZ9RElnaJ7Bv061fKmC/JwyG2rlaLmtuSQmaZ2g01c4Afw
	/SNt9v22tMI+zc6B/C+xKeqizcItGuNW5RXai3bWAlOGIhhYE97bnYslvNkoenVeFFWg/MreAFR
	KtXgXseZW8SbBdFcoYd4HFRF7AEjvRM8/f01DN3I0hdBKJa6dGVER/1QDxBz4WACbiLA==
X-Received: by 2002:a05:7023:c9cc:20b0:1b5:709f:d57a with SMTP id
 a92af1059eb24-1c9b96cd5d0mr711674c88.31.1797911901973; Mon, 21 Dec 2026
 19:58:21 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208130416.620682-1-islituo@gmail.com> <bd60f9aa-eb27-a3a7-3e59-8d763bca28ab@linux.intel.com>
In-Reply-To: <bd60f9aa-eb27-a3a7-3e59-8d763bca28ab@linux.intel.com>
From: Tuo Li <islituo@gmail.com>
Date: Tue, 22 Dec 2026 11:57:37 +0800
X-Gm-Features: Aa3M54pLr1-19EwL6QqiWwr2QpZcf82UBtga5xxvRDgmP5pDwGRI8iqzreWFxYE
Message-ID: <CADm8TekD0s5XgQpiLCYgb_pL6wm4PTCPneKUAaO=u0uGxT+P3A@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: samsung-laptop: Fix NULL pointer
 dereference in samsung_sabi_exit()
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: corentin.chary@gmail.com, Hans de Goede <hansg@kernel.org>, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ilpo,

Thanks for the review!

On Sat, Dec 19, 2026 at 7:03=E2=80=AFAM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> To fix this, the samsung_sabi_init() function should use sane cleanup
> pattern, that is, cleanup itself properly using an internal rollback path
> when something fails. Do not invoke "full exit" function at all with
> partially initailized state.
>

I'll use an internal rollback path in samsung_sabi_init() as suggested
and send a v2 soon.

Best regards,
Tuo Li
