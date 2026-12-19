Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711342;
	b=qe0WExXDDZJ84Ilgxo9U6fuMA6EwZ92ONrLiGOl7xoSdpM9Huv5yjAvL/XNhrEXj4oZz
	 WGGG2UVlTRx3wyL06cP08NmyCXAPImx9fMJ/Ia83J2zLqp/1cMLJyRB+LAXOMI2E6AkZY
	 Omh+J5Lsyx6zeC7mCy8Te4sXqzTwMWA+8vGBMhvUCAfOtem+ix7F2m7k1SmQE1sazS098
	 1fV6qO03xmwwRNk8DAmzsrfkpU2K4PstLfrpSOSR368M9TL1dClo0fojIRW5LMce59cdp
	 k1NNmmU/Vn9vovv/txz36HJJYN34mQkpT6rPXEEB0t+vvxKPkSN95OrI9RSBJqP9MDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nnz5GdUuEUIOJRqbJfYIrNS3YCgHQDkvRMUlwh8hy6E=;
	b=oQTXeYYwDmgWzvhMX051GnO3EPbtSU2NKni3/SwfgVDsXPvV7XvZpbq8gf6ASMqLORJH
	 lB+huJPOW4DbFUDlfs9Y7zVPd+EPoPNMcJYb/DaNXpGX1D6YFIJQUqvIoTnw2AbMzf9ab
	 gi7Vm9wv7Qa0I2nxGMFJg9e4Kt2WPrtWzDbie0sA92ygYLRrxZ9xW1vzMmFiGFAlrVjIR
	 UzRTwH+1uCt4zYxD9hhkL4Row2MkbGDYA5Sz5ZBa3RvvpMAHe+WV3vafN1luLLFWAKfed
	 p0BHU7WEv27Gn0vNaFKmqigE42chW6mw2Z9drVcxnLIChqzI2R1KRHk9mn42tjcvt9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyZkW1Wj;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94542606A334
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 20:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94542606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyZkW1Wj
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56ac34384bso432969866b.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 12:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797711340; x=1798316140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nnz5GdUuEUIOJRqbJfYIrNS3YCgHQDkvRMUlwh8hy6E=;
        b=dyZkW1WjKoXY3/mgFHm0XTXtSBAufms/+yUXG1ULeFRNpy5RcfEhN0hU3EJOxgbrBK
         eYrblP9cfGUh8dHftZJ30dENTX81UfsMeKRt1p4p6OQhyuMSylayaKmzp486ZAZ8KjJm
         hNA1SmhqNQp3pVPKmxg7tcBKCqpVw8CXQ4GRD7np2QDpE9+5FnE0Y6i5px3XwHGMHeYS
         OfXhH6eh0fi4yU8kpoRVhjjiZCi8+jWpFLq3Ozono016k/LxfgLzV2x9k0k6Q2/Uvp0k
         tsZa/KkMPmukI7BYZBpWHJUZUaGzdI7tOC4r1m/q1QJsA1dFgJJrTpux994+Frnoaeq3
         alBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711340; x=1798316140;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnz5GdUuEUIOJRqbJfYIrNS3YCgHQDkvRMUlwh8hy6E=;
        b=loWGKihhg9u3r5EOOyZeikFJKW1TE1uKtIngbeej4DU/+8ZddF5hJ34TmUeCoJkn9+
         yKD7deRYbB0K95YHPFLX7he1PHs2JwamGO5X+RQIu7M0/Nx/DD520wSf/107zyeDzG0Y
         cYmffNeYdHnxAE3jyekOJ7jkC+SUN7yFqsKh7HYjlDzsN1BkSWaWMkPGGUMQQIPDtHKO
         KX5xVF34kNgaG8J/Ix9mfql1UWvLcLq88dg7fFV7Ayy32gnhvF7knZdM70WxYMi9W896
         /hep7i9OzPAkU6kQ1UNg/7d32sZWis0ru/9ebkj8qWMj8/pUibzKIizmdy+OtNZZCyxv
         8J7g==
X-Forwarded-Encrypted: i=1; AL+hErFpo/i5Vlm/qQR5Q8/tShZ0mfcBdNn3Qogwnbo7gNzEDVgP4q8kYlEc/uEqJANknDiE/vRQRIMCLFqwlLl+C2oFeHcg@vger.kernel.org
X-Gm-Message-State: AB4q+uFtk33Y52snzmaeWT1zJQeIc3N1W3eYMKqQ65O9xGjr5yK7bEwZ
	HBNk0MB1+hF3Kd6+/C0ThXmOMWctx4MjyVyDMbft2faUYT5aD5kTNs6D
X-Gm-Gg: AZFdTZdMKtVFjaksdcuIRoryXKOrfEci5x10ijtGFXRpOYW2A1liYTBWcMqtATDJqAM
	yQfFURQIGQW8NDlEA0BB4H9khIdwOA3fXKTpAqSsCTDeN2SCiu4p/lzTbi0NFAJsIkHvsZF9m0n
	wnNVdEEv+bSZ4NZGQGXWyof046YjPjyVZRwm/9XAJk+DRatjqp7u3SzUewcgr5M5Qe8jEgaFG1t
	/hvI3ZBgE3cp0Wc4a7HKWMWYHA2IMdA3/6Kc5K5H7ZYyjtUaHcnMwDjESLNUMdduPahqiEhBHkm
	FZKr/DW08by3TqgSvUvyBaMd/pwhEQDBW1plSYN+XdJU8JOL4+DIA7+4Ip3A3m4Ftryt9nbdo1H
	L+1uY8a26dYZptLx7UYl3iOhtpSDGXPiqMOFagAHsZODxo9mTpgFzFAXbwTHYYSwsmEt6lt2AZF
	l+VYmQtobaTVQB6dE/sddsGCLAx/P/Hslgoaq9IJYemuxUSzp6YL9dde60rKWRTI/PO+U4uTjRj
	TH4qyILddAMFQIXzfNXYcSOuxF1ssq/LAEIFOJCh9Z4/jruVFKZiSY2CO+X6hSu68YPBWK6YSep
	VAooNQVPWgCPYg9Y/k+dj1gIZBo0IUtlTmYEGsc7zdRifdaI0ClXrkN1x2kQnoP8Ew/6J8KgYtb
	HWUKv3I4NVsV0p+RLazh28LibGyjlZzt3LoDAvJhMQg==
X-Received: by 2002:a17:907:72cb:b0:c59:90be:189d with SMTP id a640c23a62f3a-c599c6e17d9mr128485866b.27.1797711339649;
        Sat, 19 Dec 2026 12:15:39 -0800 (PST)
Received: from lfs508-Zenbook (83-238-211-118.static.ip.netia.com.pl. [83.238.211.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm59596666b.71.2026.12.19.12.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:15:38 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Mario Limonciello <superm1@kernel.org>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Aime?= <frederic.aime@gmail.com>,
	David Dietrich <d.dietrich@vortex2d.net>,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: asus-wmi: support Vivobook full-speed fan via pwm1_enable
Date: Sat, 19 Dec 2026 21:15:32 +0100
Message-ID: <20261219201532.2864245-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <470e6fbf-9488-4c4a-871e-0fbfac0ddbde@ghoul.dev>
References: <20261210-asus-wmi-vivo-fullspeed-v1-1-e637b66da9ee@gmail.com> <7e8b178e-64c7-47ff-b91e-2446bf5b96f9@ghoul.dev> <CAPb8o-Dcx2H8MYaUCytom6d4VCDMbmkX1YXaGKnfFD6zK4AjBQ@mail.gmail.com> <20261218154822.1756868-1-lsobala1@gmail.com> <470e6fbf-9488-4c4a-871e-0fbfac0ddbde@ghoul.dev>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Yaseen,

On Sat, 19 Dec 2026 11:36:06 +0000, Ahmed Yaseen wrote:
> I agree with the max-power approach in this case, and it would cover
> both your devices, assuming UX5406SA also ties power profile to fan
> curve settings the same way. Correct me if I'm wrong on that.

It does. I set mode 3 on the UX5406SA through the asus-nb-wmi
debugfs interface:

  # cd /sys/kernel/debug/asus-nb-wmi
  # echo 0x00110019 > dev_id; echo 3 > ctrl_param; cat devs
  DEVS(0x110019, 0x3) = 0x1

and checked:

- The EC switched to its full-speed fan profile.
- The CPU power limits (MMIO RAPL) changed to PL1 33 W / PL2 37 W.
  In balanced they are 22/37 W.

One difference from Jaroslav's description: on this Intel machine the
firmware does not set the power limits itself. Mode 3 selects an entry
in the BIOS's Intel DTT policy, and on Linux thermald applies it.
Without thermald, only the fans would change.

Also, "full speed" isn't a fixed fan speed. At 43 C the fans
stayed off in mode 3. It is a fan curve with higher RPM targets (9000
and 9500 RPM at the top, against 8000 and 8500 RPM in Performance),
which the EC regulates to.

One more detail from the ASUS service that may matter for max-power.
In my last mail I listed some DSTS(0x00110019) bits as not traced yet.
Bit 24 is relevant: on models that set it, the service
refuses Performance and Full speed on battery, or at or below a charge
threshold (40 % by default), and switches back to Standard when that
happens. That fits the max-power wording about AC power, so on such
models a driver could offer max-power only on AC. None of the six
models mentioned so far sets bit 24, and the UX5406SA allows
Full speed on battery. The other bits are for the Windows UI: the
name of mode 0, the default mode, the Fn+F hint, and separate fan
modes on AC and battery.

I can also read the EC state live on this machine (active fan
profile, fan RPM and duty, CPU power limits), so I can check what a
v2 does beyond sysfs.

As before, an AI coding assistant (Claude Code, Claude Opus 5.5) helped
me with the reverse engineering and with drafting this reply.

Thanks,
Łukasz
