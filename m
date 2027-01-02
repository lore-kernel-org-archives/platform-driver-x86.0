Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798868450;
	b=HSHSigNUuBZviPKBqo2bW75CUH7H4ZoUtw2sU5OyHbTbsg2khJP+mQG1kWg3kiGOHdU8
	 5zt3pME8tBfwbyPGng2GBU0iYiDNBUjKYDymxwDqt2HF6IIZr9bl6kTsA+VpnPT1cVelL
	 ae8IG1Ie+VrnHwXNIOPmHMQX6zOD+suiNhbO/BBuBWJShHmxYEvH+2sHZFbLnUK9yI0/n
	 3rreemia8bUJ8T7HUszqUXm+rXZQggxvL1Xc92qhmAbm8xZqoVi11CYCLP39aB9XOgqKe
	 4r+SlbilZ/Nbz3YRah1knK22+w8lbMnQSms/YdpG5fAqPC+pc1gJEqhLV/HDZP6tu+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798868450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=HDcxZsJzmyhwNfFZw8ZUMOoHaLicSF+iwOh1hLADmNo=;
	b=AJwWlKNM25MqBUqB7FsXsmb1AjOtcVzzu2vscedF9jzykkFhGv5dhkyNeTeol9AVrysX
	 LyewNv/uW0nlvMODwqo0q+tv36PtJMDctyZpgnV/Mh+fdKel5xaTZPnnEndNgtAxDrUkG
	 ER6UDnMPhOrsae+PhGSwKquoJQ4wBmgW3VguWewJEsrFb3BwWJtR+hPOw+GFLmMMq88ZU
	 BcZfr48w+qLld0t/o4L2EBfxlAURwm6ECemQ1Y+tiN2++1FbhXXDbw1qLrsY3fLdag1/C
	 QXJWMjK5UM2onSSnGrL5UMNMdKjvxpTFHmjK+lHWn04BZUy9LzNIUqVetOeQ/5J2dWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9bmsb0Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A25606A685
	for <platform-driver-x86@vger.kernel.org>; Sat,  2 Jan 2027 05:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A25606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9bmsb0Y
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-52fcd0a00efso1708241fac.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 21:40:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798868449; cv=none;
        d=google.com; s=arc-20260327;
        b=qX+gMiuCzoYgRGB0a52p5h+mNmVqHh5mu5KBgI6WqouNztoxKg3UNCUC1wSadnmeE1
         k3znskncnXAnos9W//pFYHvgz7vTgBjB21CwkhTYSuPMH/sJddiFzNXLWF4ujkK7Q+xU
         97O1xcz2kXfl/5qdgg9FCnXW2/LgDCo+ksT6jMj5DTGsUOBrheXkqw4Pz7PW+bZsapvx
         w9NxGyipmSNB9YWB1iDQF0dFjwNdq811cufxU/lppMwB0KYmauapy41m9E7Tt+xb9RCA
         83VwkaumrJAqSc4oDfsTleZMhQbJiUu4xlVu6haJx/5XRLXJLyjR4oNxW55SAnI5N9rv
         iNoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=HDcxZsJzmyhwNfFZw8ZUMOoHaLicSF+iwOh1hLADmNo=;
        fh=FMTlzCaal3Ym2AOYAPLTxfz88uRnbef4dJMNWmsuZ80=;
        b=on2EWsfdk+60hoJwJV8rGHWs3n6Zas3jgk5navuMd043YDMiztL9gO3VN0jpmJT1zr
         KO9S1j275/66IKjmolxslydcA44zPxn9CXkZd2MqE1zPz+TMzgqqx88Za6q/OnqEInnr
         boEtofP2IvLdhWPVFQS0cQhmUjQVYjP9E4+Cxb799QwA40SUQWLmZO3Ch6c+fPOHZj/Y
         fxbstYqNQv38JZ0rYCj3NbGY5mOMvt7BrNk3Tz0N/ZN/ERlp8nJdCfE2CXShy5DQXdgK
         BQCEhI0qsZ3eyZJ6qmY+EjElRO4/JTu/6Qn9eeycLirajR3gQZ8Nu0jpbbwpQICNNBLH
         jYsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798868449; x=1799473249; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDcxZsJzmyhwNfFZw8ZUMOoHaLicSF+iwOh1hLADmNo=;
        b=T9bmsb0YQ/Dad0EvYXn9+0ZlCrAX/CzfNLxbJ0/Qm1ImV7ZfkJuMG684Ad27lKkSm8
         geCrYaaV31gExV9kzE/FL5JNCkddD1LLxuQDJ6zxa0LbTmgiXMtJSG8SnFFoGHNMdt5j
         wCWE/9fr3yO5lqglUQkrglaZqas/u81SOTHCMmAJWD7C+PrvXwWpL/zXxP3udtGEopIr
         ZhL3qIu+CilcAaJ9GaYEN4Uy1lebClgEBxOT4N+x0vvMqipnApYWbOu2kuYI7buN18hk
         5SUn2+U36ekRvgBjurM50a2770V0NrkmqLGd/BXV98XFWT0223aqDoqW1qZwVrSgDpBw
         3r5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798868449; x=1799473249;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HDcxZsJzmyhwNfFZw8ZUMOoHaLicSF+iwOh1hLADmNo=;
        b=Bl2VMVgYlXfwSaiNONZhmYR3zuI48Ut88A4CvQeFSO+L2UJuzC4nPQwDTmJDdZQEyT
         Yo0dlWut2kdfPlJMNbEP5RMAL3uzAYvzSDOu6JKc07IEfW3EZ2VamUxVa8IxrziVop35
         gYcA6iQHDv4HMSIlI3tsBpmoHWih9/o5cCVrRI188zm8UBdaBOz7qeOxZPVn1jMt8EbC
         alXL3hN6tdUFgjRjfoIps47/rScqgLYAU6PA8gZBAaFSFhlhlRtuD0rXQrwdyR1VBSju
         rzblEBcTX7iqvZyZJ4WT+sm30DfuzwwcVrWHPjOvu5Lln/e8ZfER7AOk1i7li7rNS1I8
         PVDQ==
X-Forwarded-Encrypted: i=1; AL+hErHpz9lnFOb0mbOxQuwQyz3gB1aDcmTD60g6YcCXWwF4X8rLJDtpD9BZ9UeedGwTH12X2vKNND/33qQmjMeapvX0EsTE@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ6LPJvn4ctjfzGfhwNv5oSuCVcqkEz8/jfqRrw+vZNYKh3u1r
	F85pE2Hy9BCkwKRyiv7L9WmwMFZIhRF2y2kiWy8NmAaCtVufloGMTpyRfBefrFVs7o+CmEQkTAV
	JOn+d40kwntLzFMSrQnrcDKo+/dP6N5o=
X-Gm-Gg: AZFdTZfBM3hYZu2nCmENTqfTwlZ3LDarBvdUp5z45C6zBfJrGERgun/Lusbhme1gX4Q
	s3xx6HEMNMH2A7iJh1IUZsjNtntazq0Z3VaZkiSH7povNg8nd91Ki/4hhY3b8zRaPfylh/IOl8v
	fGHojAhYFBjQ/uiQW0zOpNXA41myqFndJa/YXS+xDXEU1YLCLtlWRIduP0oygbdeUQPbpiAql9w
	ERctb2dE8pSgLDLPVswiboNNakoyhSa9Ree8uf0KZPe5SK7f6ZMR5g5qO9wdlWKd8J+ePOCD438
	uodNUmJj6eT0Yo/Vf+4MK9YiiMgrq25fYpekXXFFJKTRWQ4QZk6joFowUnl1eCGYhnW5cZDSzCp
	OWotQ9vm8jporaP8RQAO2QqGJ86FXNKSp44O+aIFFuFO7vspSNl1WTPFgbycVwpWGxMCosBGwZm
	2mWXE=
X-Received: by 2002:a05:6808:c121:b0:588:9171:c763 with SMTP id
 5614622812f47-5899b58ef78mr28435620b6e.9.1798868448764; Fri, 01 Jan 2027
 21:40:48 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 21:40:48 -0800
In-Reply-To: <azgj-Yjsc3sm149i@qby-laptop>
References: <20270101-b4-tm2107-v2-v2-0-61f924defe97@gmail.com>
 <20270101-b4-tm2107-v2-v2-1-61f924defe97@gmail.com> <azgj-Yjsc3sm149i@qby-laptop>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiatao Shen <qq2524715857@gmail.com>
Date: Fri, 1 Jan 2027 21:40:48 -0800
X-Gm-Features: Aa3M54qPPMgxQTxB0BG9I256wVTJNENk6JD3G-DQjl3_tLyGoiYl5YJxlZyeGaU
Message-ID: <CABSrMejkTOmPKmS=0Yoq5Q1V7X6fnT5gwj9+qAk_jSjBoAn4tQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] platform/x86: bitland-mifs-wmi: probe optional WMI
 features before exposing them
To: Mingyou Chen <qby140326@gmail.com>, qq2524715857@gmail.com, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Matias Civadda <matias.civadda2342001@gmail.com>, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Good catch! I didn't even think of that.
> If we can determine whether the probing method is supported across
> all machines by checking its return value, we can remove some of the
> quirk items that are about to be introduced.
> Here's a bitflag based solution btw:
> https://lore.kernel.org/r/179719980520.5549.2292672714148569646.wujie-hpt-v7-2@gmail.com

Makes sense. Looking at Bozhen's v7 series, switching to a
BITLAND_FEATURE_* bitmask is cleaner, and WUJIE15 PRO HPT also shows a
bug in my v2 patch: it supports WMI_FN_FAN_SPEEDS (2 fans) without
fan_boost, so my `has_fan_speeds || probe(WMI_FN_MAX_FAN_SWITCH)`
fallback would falsely expose fan_boost there. Bozhen's per-model
bitland_hwmon_config is also still needed for fan count/labels.

For v3 I'll switch to the BITLAND_FEATURE_* bitmask, probe
WMI_FN_MAX_FAN_SWITCH directly instead of falling back to fan speeds,
and guard BITLAND_NOTIFY_HWMON with BITLAND_FEATURE_FAN_SPEEDS.

Could you check on a fan_boost-capable machine whether WMI_METHOD_GET
(0xFA00) on WMI_FN_MAX_FAN_SWITCH (0x1400) returns 0x8000? If 0x1400 is
write-only on firmware (or if any model returns 0x8000 for an
unimplemented function), we can combine runtime probing with a quirks
bitmask for those cases.
