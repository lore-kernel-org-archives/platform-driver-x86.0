Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405155;
	b=1zY2a38QdAFOFxpXXKfclKhf040T9xtbDjYltlWPOufJckzjuK1CjJGn8lVNfsdk605u
	 zauPadmHEDAh70m0tlev5H8c1MLk1HjftrUw/RE5eX9mwWbscX/uocC278O5H70DRA/jL
	 yilC2iYjJit83VW1ajH1oeWShTAhR7eZuKT46yhp13/5TpSVpS+qeUmEC9YEYzW2X/VbR
	 OExAejqzIlZHg8nH3G9jv/SZaaDO7LSYp2BUdD+HPuSY4JW0Ui5m4lkCOcjyGrUingJN4
	 yNoaE0U9g6FbIhgKUxgsEfz3ZCq2jvlX4YLiYsaNm2WKmJswPaH9JWTOW2vD4zw8q5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MudRE7yHdJ2yFH92m++YwQi08IXvgWG2s4hEEqHxaHU=;
	b=PmnGzWDDNlqS3b+eWTeM/I7oz4SfyWmH3ZBUnAyjNTmThe2jDrOLQHx7Skhc7T8RZ0kV
	 g9zXMljfgK7ML9ucCqiLriLvYp39f2JEng9jT1MLOewmWj9QJKoKqJPsQ9SwkjuimfMNI
	 S/PZVkDoyJNeNMH++qnX0YZXFNrhI9CFTXDSQ77SZvbJvfGwQ8DmIqWKUSCVFFezgPmpy
	 Fmy1xS7gGEa1ifoEs7bgZ+RXXHKQC1X04rYzcoa6GGGD2roW9Xxha720JXs5Ol+oT2JGp
	 7GgxHkC3ckVg8htEBVqkhwkuHUuMA9oYMbabFpRv9ZLECnheZqzbmr0vp90ZeikCkgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djLrigoS;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A77606A325
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 20:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A77606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djLrigoS
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so3223008f8f.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 12:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798405153; x=1799009953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MudRE7yHdJ2yFH92m++YwQi08IXvgWG2s4hEEqHxaHU=;
        b=djLrigoSwDxwYdsRTgv8zh8edSal6nRJTjs/uH5QmnxyNKxgCNlSG5egCYJt7mY6eg
         H0N2/AnxrH+71ljA3TG/+M7rcdmjWp3LV/XrfmPLRnPdLv5YP+qc6Qsfgfn2FmuIw7H3
         t2ovmBHf3FCF4AxX6xKKaexfFZv1F8w2cdSgLdO+HbjhwD7QVMNYKVbjJy85j8XnSSkR
         GTwidQAwrkf4C/8uYVpoxUnfLH9t61oyAwTBl1clfKFiygr3a7S9JhOO3Tzpnpv/Zp6q
         eQegU7ldsTNbkNB6ayAWwts/N+juUJmhf7rNDrx/txQlFLOpPIytro2Ro00wVv8Zx0jl
         EE2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405153; x=1799009953;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MudRE7yHdJ2yFH92m++YwQi08IXvgWG2s4hEEqHxaHU=;
        b=wJJ8D+zuXDlFImmbaMR60K7gS5TurWQ7B5ZMIuWkYIKU7UR1hkKlmlO1hGpbT8YJ8R
         0tFdY7cAQf4RL0gZjRnIn/IwVnGBnSs2B/Met8oD3ba7fRfMqCmsns1Sd8cMCLQLrRFX
         mQ9Vt9EITLTv455VT2IG/cqCHLc+CVYvEhjNjfG8hnFaS29QCDT0JmY4Na80pYSKUwOC
         D1E/jsD64F/szsH06Ak4SjBouDeR4lyHKYcJkMLojtD255t935RakuSfhd7xe6yS2JcG
         zsbqP93LLOIRyKsbSAIyuJnqtki7w8mYMKIW042LG56Mx3MrQ42FpaKyUtM3UiBv6nCB
         TW0Q==
X-Forwarded-Encrypted: i=1; AL+hErF/A02xQCw259lBlNq4A58qjg+7MfSzTvXoOtob1wbQid1EeoIEhAsGvzOMbcyS2ukhK2CFgsyKCelyXEk2AniD+t7C@vger.kernel.org
X-Gm-Message-State: AB4q+uHJLtGijD0UZWJ13xlHlsEDo6gwNFQqhlkxk6kRYhuVGa2w4rx0
	JGH2zPLgiMr00EvQm+UxPi+Smk45lAiJtJTcozjVSvKZgnwnFttuk0Xa
X-Gm-Gg: AZFdTZfDc9kv2me58dpJM31pWpwOg+F0RnfrH4ZT7Ct1YBmI3jvaUiyEhHXwk5eUUBn
	fdXGlvacjow2j1MmVSKw+T+6YADwBmd04eHrbPWkVMGHwJD+KINeUNN+NUwVxuQEu5uqgLerMZP
	I/RuCRjI+340Zt1m//Rk10PWuJy5ExOGBoCTAjZunvO/0SfdZA3+Q6kDdv19I8E9QywQc99yM5s
	R5BdosotV9JJuG/DAcyVyl7Mo90882Lp4GR7VbUx6Yy5BgSJPUHpEb3mtnzLHXxc9gB/V+AKRu4
	8sFkj3RlFB/suZsF6vt8820/72C7vafQZICC4Z7g7f3h3XkbAdDq2yajaNSPn9dWQsKydH/bPnq
	qPbidATWTZWXZciUWzsy/quUOZS6LJtBNvSBYdp/Ta260MmLT7vboN69v8/Z9DHr6mPw/dB9l9K
	1arAdqZaHC61Eppz5dWmVP7UR124XzQV7gJNIiPOedS7ddnMjqj3zPPpukLETuBIHUys9OoEYfO
	EBy+uvVnJuqyxn8j/atOanIGT5qUmhFB6Y2PUHAwZVJFGXiMPz/9+7NRaFD5v54I16Z1EAA6+vC
	94iJYJUGi6sF0ifwN4zzAaqFK01GOrVb6ikPKZfPzZvzCbu3C2VqMYvtB4raYQps/l8cwya/0Lp
	aeTzfjQ==
X-Received: by 2002:a05:6000:26cd:b0:4f1:4e8c:495b with SMTP id ffacd0b85a97d-4f14e8c4b20mr16772563f8f.14.1798405153232;
        Sun, 27 Dec 2026 12:59:13 -0800 (PST)
Received: from ?IPV6:2606:4700:110:818f:16d5:f46f:e7b5:5e2a? ([2a09:bac5:58b5:2682::3d6:69])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm51857584f8f.21.2026.12.27.12.59.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 12:59:13 -0800 (PST)
Message-ID: <5756ea09-3924-4473-b662-aae745e13aa9@gmail.com>
Date: Sun, 27 Dec 2026 23:59:06 +0300
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] platform/x86: asus-nb-wmi: Ignore spurious 0xe5 events on
 GU605MY
To: Denis Benato <denis.benato@linux.dev>,
 Evgeny Volferts <eugene.wolferz@gmail.com>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D . Jones" <luke@ljones.dev>
Cc: Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261015163029.107250-1-eugene.wolferz@gmail.com>
 <d27c2b12-8968-4eec-b925-d5345ba1821e@linux.dev>
Content-Language: en-US
From: Bartu Alev <bartualev@gmail.com>
In-Reply-To: <d27c2b12-8968-4eec-b925-d5345ba1821e@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 10/20/26 1:12 AM, Denis Benato wrote:
> 
> Hi Evgeny,
> 
> Thank you for your work!
> 
> I am thinking that a quirk with e5 in the name is a bit overly specific...
> 
> That code has never been handled and is just the EC repeating some settings.
> 
> I am thinking that perhaps the best thing to do is just create a case 0xE5 that
> simply does the ignore with no quirks check and a nice comment outlining
> why it is done.
> 
> I don't see asus repurposing that for something else honestly so it should
> be future-proof enough and will potentially avoid this to other models as
> well.
> 
> On the other end it would be cool to know what that really is telling us...

Hi Denis, Ilpo, Evgeny, and Seyed,

0xE5 is the Battery Health Charging notification trigger. It is backed
by DSTS(0x00120057) (ASUS_WMI_DEVID_RSOC).

Two conditions trigger 0xE5 on FA507NV:

  1. Long-term AC / 100% charge reminder:
     After long periods on AC, the EC repeats 0xE5 every ~10 EC ticks.
     It stops when AC is unplugged or 0x00120057 is read/written.
     Linux never reads 0x00120057 after boot, so the loop continues.

  2. One-time 24h full-charge expiry:
     A single 0xE5 fires when 24h full charge ends and the limit
     returns.

When 0xE5 arrives, DSTS(0x00120057) reports these bits:

  Status bits (live on 0xE5):
    - Bit 9  (0x00000200): Long-term 100% AC reminder active.
      If the limit is 100 (and >= 30 days since setup), Windows
      shows a full-charge warning prompt.
    - Bit 11 (0x00000800): 24h DeferredLimit active.
      On 1 -> 0 while the limit is not 100, Windows syncs the limit
      and shows a "one-time full charge finished" prompt.
    - Bit 13 (0x00002000): Smart Charging prompt flag (models where the
      top byte of DSTS(0x00120057) is > 4; inactive on FA507NV).

  Capability / state bits (boot DSTS(0x00120057)):
    - Bit 16 (0x00010000): Battery Health Charging supported
    - Bit 19 (0x00080000): Long-term full-charge prompt supported
    - Bit 20 (0x00100000): Forced 80% prompt/timer supported
    - Bit 23 (0x00800000): 24h DeferredLimit supported (started via
                           DEVS(0x00120057, 0x80), or 0x180 with Smart
                           Charging active)
    - Bit 24 (0x01000000): Newer DeferredLimit version flag
    - Bit 25 (0x02000000): Current charge limit readable in bits [7:0]
                           (60..100)
    - Top byte > 4:        Smart Charging supported

On FA507NV, DSTS(0x00120057) returns 0x00890200 when bit 9 is active
(bits 23 | 19 | 16 | 9). Bit 25 is 0, so [7:0] is unused here.
Reading DSTS(0x00120057) clears bit 9 without changing the limit.
DEVS(0x00120057, 100) also clears it on Windows.

I came across these findings while trying to figure out the charge
limit; I hope they help clear some things up.

Best regards,
Bartu Alev

> 
> If you don't come up with an answer I would defer to Ilpo whether preferring
> reducing quirks or keeping the symmetry within that key_filter function.
> 
> I am fine either way.
> 
> Best regards,
> Denis Benato
