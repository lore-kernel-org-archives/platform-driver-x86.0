Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798133824;
	b=FjfeiH3UZMwX5m6l3+9srrxs6Rdrvk+6QBIcE6F6STlWSZYHcpgOGdk26MKBCJEJ/5Yp
	 6+uIoLzadYPbOJ2QdBS7rmO+AXcgsXsh/4CbpD6vUrMPlHWArvgFBDrQI8xAlPkgevWrZ
	 jVuAPhVLBsuZ9H1nGO3lR3rJPb8slAatzhV641ESPcW/26BF+dL0jRGrJ1H3kdLNLMge/
	 A3Bo6/Wc8XHRnvy8hztDhPNR66fv3pbGo9TLEarSsUZwNGO8haQ7xKU5HuzY5YF1ncoz4
	 bhcSvykPRIon2fhIwInbhgGTua1nPpMDLNrlHwd2gBCMJmdctQWJA4/LgQBDQf8EQkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
	b=k9f695Ax2m/mqkuQzLWNbBuyV0MWyHgiIErMWv7iXH0q0yQxCfTAb/9cO7qo0fZVHw9g
	 0Lk8s2rwW9dlt3Vrl4IlaycBPUG55JPie2lrNUE2A5QvDBl2MUUB2HXWd3UNTkTc5i/RG
	 13kjfGOkqYoAKM2dsyBIEPLzZZT1ZEZQxdL2SDBWBzU5VwF8e42OB/sY3C6jsTu9cc4Kd
	 sQoD7MtBqLRovY9bvqo4NthkG/rlY/jxQ1gzqazvc3JRfv0RxoeUevNj15HJFTZX5NO5O
	 np+kgJxKoaQmQbwQS/4osFDnPDmz2PKaZPc6HX8sVtm8sKVXADf97xLm0KKYHOXCntw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AqCl/ToS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9014D606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 17:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9014D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqCl/ToS
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-6820cdfc8dcso2811564d50.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 09:37:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798133823; cv=none;
        d=google.com; s=arc-20260327;
        b=KqOvUIRfdDfHuo0DvztIEvR9VQwDSHZa+Gdd5J4Jh6+IfS4hPn4XOrbYBJkLrICamC
         juFUSjA/WiW7tFG9MknBea28uCKsXGG0bTY4uwA9S9xZs2Wezr8gQjlzRasZ0yYQ7uom
         hSAxvFFNHwaXwADaLAakofcuSPRUoAtG4ofeMkRjZbnFXT3Pe4/gipiOmOxeUie19vCn
         wvoQN6FgYL93NDIwYirz7c2tJ8SqyNZhYBFO9RCtvsbn69BBaT335k+Vh94d3917H++j
         rkb0xMyJhCxzUKDhzbQeToZ/1XOMyMA39mqs8C2njlzetOnJyGI40zgGDV50ZehzzxjY
         wZ1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        fh=RLzD2bVECNf631h1zOOgWRl356FDNyKtvXrUxMiX23Y=;
        b=Xv1k3ppm7g8NCJbFeTG3KVTwKSzgdLW6Pcdei9HGsWMzHztia0l4qfFbShkfi8e7E3
         qXBAoSy0SrtxY9Xh9MBsNfSkVe6R8si/yzl9kQj12VHA4SB8nozpeSYKNocziXy09Oaa
         d8RJrRpljPhhQvAGbkgSmRLwR48g8M9KhKiAalXoWSq5nEKqSJDbSZ+N9rrcZIWXV0Fp
         T60Uk6ZlDF08MwqgcbB+ahrwJlWnR/bCt6GMFw5lnga0p2J8P3Pe9wexbFldNYISMq6/
         yYPWa6hauhX6YBLLR415sQw4ZHo6jZxS4kT+pBF0dmRhlw3YAncoHebJH0XwBmQhirfa
         dXLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133823; x=1798738623; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        b=AqCl/ToS7RTBzYmUs3OWZaBUC8QSLBsZUMxbpx1MhTzvkzRWMb/RqMHNRSK98r+TUD
         3sVcStiUhSFw6Mxkd5Gf77PgGYD292YGZvw4ibbB53wEco5ZEW633pRj6LSWeYmSR9Y6
         Sh+bTNbYNFZC6TEscVNIXvriiG1o68cQ1NvMQyUxebIuj5NLisBh/D2IaK5b+//7grmh
         nVw4gzms5B/tEB4vd+e/DLDuNJN2KR4HkO1Z7WrAU52YkQlZKQ/PSZT7J+LwOoGV1zbB
         JznMSDUJnMWutmsCUuKWiRY2tS3CHTIVXcGA43EGNWK4OFmyWwpGyXbmnONWh0toZDol
         BdGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133823; x=1798738623;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        b=Gqi8r8jI4DwOSKCzsprmmK69+UxVQSULo7MmnGysiSNQdsAxptjYR29IFST0Vi/XQv
         kcyA+dPGOn8Iu9YyTgX9ub/wGvupWhnpvZRMoxgt2qybF+HUj/cGutNGMbHsJW2NOMz/
         q3iQtKUv1QL87P66RU7fFUFktcBhy2B8BdT2qT9/pY9ZEwyr67rmymjvHTBEfK/+hc5a
         lBY6zeM99VEPGVsuXFvWAtbYAIbLLTr47EX8XwJfJESEgV2zIxkMiYTyfZ8DVXolmrFP
         wmbwfLJCN//dfaB5MNfdY+PWPxPTkv30ft8sbyAXdAnzLTy/JYGi5n/APLdI1ibNHN4i
         OwaA==
X-Forwarded-Encrypted: i=1; AL+hErGNRmUQvoUIatUnCONyh3FwyfrI8pF4v4WxvArQeMhH1v2hxuTqh8Sl3hT1tT9dfX7jQ6/IHJunOZsOCw3V2X060nkX@vger.kernel.org
X-Gm-Message-State: AB4q+uF1SskSBzntFLA4LW2DHt/06ieAE/UMT97TiLIXeh5lNvSSumBZ
	UQk3vQvbKrNfTcWQg4EUXa5B4DpsZnwvbv/v8UEbQbVDw3Fme2kFvILPWspVaamA+K/Hi/g3u5O
	2GYzmSab57VJhdWhKwU4UNpZbmWQFiBY=
X-Gm-Gg: AZFdTZcChv1RWUehJR9hDCgnQdZLO9sTjupFIZSOEL/bGkaG2C1C1J2BWspfOjM27WF
	mnsSHnfW6F3gbOIeYMsK+0gWRs56fp6AslRViEtHTJ61ku5r9w4d2TfTQ3JgO012rnwbqEs0gkJ
	zdxud6ispnVwPAxNw14L1Cn7cdFwmn0WQBICIh/XWmqvQ3wf0CRYyw4hWfnVvOvN2eCJUmlqfX+
	QJ5jbDjcdMnoqNb+F6yM75sYfAWyXgXuL38CVvEEMxsX+7cWeFOaltUlznDIx7JCtAmQQF8j7Kb
	9IZxbYEiFkjgfzRbtJ2/C2oPMUrtSx92+RlbAUeds8eml4yidTnm+gryRh1esO0ZOBSd1VXRMWJ
	PoSQthKiKMX/kOxfxbln6JYXjjo3xfBzP+t9tgX6KdCP5gSnV2g9RYylAbgyjmXCuygyIw7TJgQ
	JeiT7AfM2LKHU5D1iH5G2YvlBz2OmVciLTM0uFkuE7Coz88b+m3A==
X-Received: by 2002:a05:690e:4104:b0:67d:b8a9:2574 with SMTP id
 956f58d0204a3-6820eb1e9d3mr3276503d50.20.1798133822702; Thu, 24 Dec 2026
 09:37:02 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
 <20261224000739.19686-1-punnaysharma805@gmail.com> <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
In-Reply-To: <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 24 Dec 2026 23:06:51 +0530
X-Gm-Features: Aa3M54pwIv0ecOypEBa8n6kX1ZOz-XpdJSDFmSdsw30q3Uh70WW12W-E3l-LoAM
Message-ID: <CANw-i3k2Zor7YM81JYo-XiczKx6unjhM47BU5FiugmCtQJhCrA@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full speed
 via pwm1_enable
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Rong Zhang <i@rong.moe>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Armin Wolf <W_Armin@gmx.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Antheas Kapenekakis <lkml@antheas.dev>, Aditya Dash <mradityadash@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vladyslav,

On Thu, 2026-12-24 at 01:30 +0100, Vladyslav Karpenko wrote:
> May I add your Tested-by to v3, noting that Fan Test Data was ignored
> for the test?

Please leave it out for now. I will add the tag myself after I have
tested v3.

> I will wait a day or two for feedback on the warning and CMFT, test the
> warning on the 82XW, and send v3.

I recommend not rushing v3 as contributors/maintainers are not active due to
the holidays, so I'd wait until January when everybody is active again.

> Yes, I will send you the LZCN45WW DSDT and SSDT tables off-list,
> without the MSDM table.

I got them, thank you ;)

Thanks,
Punnay
