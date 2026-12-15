Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377707;
	b=E53eEhmzzRHlMUOu0ETDDsbgIv7UHCSOejaQgqdfouGoNMrJ6j8WNnr76+ve7Hug1Awy
	 sHh4G2mal+bpWhb7jt6lEY4MmDa5abxGtUWQ+SKHFEglOWyS2BH+AWChUrwx8Fy9ZM15g
	 CLmAcaaJcPZwW3abzRd80QB0J89jKeTOvSl+Lbq6G7snoAgewt/ZgPP91JLl2E7V1InC/
	 dIgQXx3MI3LPNR3ZQrlGwLwQgrQURJoiQSolmwpR/hpAvKhro20HtSWLOt1XdbKJni1bX
	 o9pS12P1VtfczN+TZ1kRphfpAI3FtGYkMqbHe0xTEnnE+H2rgMiOYLMqlICrNkM9H3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ek+/VSg5BaFAlqPP/Oqg2JwK3tXSQI+3TIFzcd4ii0=;
	b=fsx98tvLGBzeyR/eUCJw4Vzsz/fTlSih3BFVPmgdMDry5+NAHp0yhQbP2bhjJHoOxqJt
	 OItlwyYCT+MXJPPMNqL18f9EFxdTeehZLtSFVJrJvlL7JwUuDX4vCA3+JGJVyrjDpZpOk
	 o/dZdP9yBgWzhw2LFR+j81cb93FokbU356RXZdVgvvEUHqP7iTuEOZBaA6SkRikINgMm5
	 4Is2YiWj1OjmNpK9Rr0SUfcrG/L+5ISrDxDDt4AbbiUsC2D/NbnwPFZ+B2cAHDe9dJuRa
	 avAnkBb2RfwezehrJ+RwVXee5j1/RoGKaax3OJyBUiN2yhdtiDmL03W/vPdfYNi4+Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtEkySEd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A75606A321
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 23:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A75606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtEkySEd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1066863f8f.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 15:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377705; x=1797982505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ek+/VSg5BaFAlqPP/Oqg2JwK3tXSQI+3TIFzcd4ii0=;
        b=KtEkySEdqD8YjDpWU/VbUuIqLqOopbZ9KLgMDso8nApeQl7WTFYAtwKHI8zcilpPmT
         07n7ySSBk1KNHEt+3kO3AAt3rLc5jja3J7xidfqjMl0tGIz7onE+gQIaQxkWDs0ONn5i
         kBxfc3MrvpYWNxQ8XoKjfgbEpFJQwLGg3YGnp58s/ziyj7H5Cs8kv8Igu/ZfdnxhyTSE
         IqCCb6E6PUfzABTHELR0Pb+hTnUOh1IXX8lIv1IlDLy6fW4RlYUBqvjvLPJPq6jxB5Ee
         JCcg3DiEY71SqDyC4Z8ZIGs6DeHM9fvG7Rt2QpGNx/CPY0wSMzKrnXHmrRvAOutUdnZJ
         Ppww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377705; x=1797982505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ek+/VSg5BaFAlqPP/Oqg2JwK3tXSQI+3TIFzcd4ii0=;
        b=OnEySTOIYStQd1D9Y/wO3FgM36zNSIcaSjwwuu57t9F78BlBcrCO67krS0561LsPT/
         nQX3TnyymCPh/a64g5A2z+FlzMTU0ERUv0RZoplOBXiajqEWnd+8fty/OLIbbhzW+mFe
         cCX5jDK2E9cXgKld/MKeMZb4xWniZz8UdhBHFkaYVl92PPmTL74uUBfBzRXYnw1/n0VS
         WvQ26T8ByWhvoSdvZetrZK897un08nOU8KY6fgEKc2530JFpg47XwhVgYYCszJs4DmMs
         jeVtFJ2V3Uz69kcPTJ8YHeRhiaxoJOlcWbJ7TGvM/y3bNJ3mIQ2wNqsGow88lrPcb+5l
         kQKQ==
X-Forwarded-Encrypted: i=1; AL+hErE/I+/DNLEnoQiCUV4jiILlFpsmmDirb/MzRoy0i50+Fg8sXhS7pNXos8C1cMpdL2Z1Le/7198PZC6TRf2//DcBZlBw@vger.kernel.org
X-Gm-Message-State: AB4q+uE2tMHSuZvG6ywVOLkhzN/0taTpqKO18pnzfZ13LUF1Hd9Q4l1J
	dTa9w8jlmHmAiULRvVVm8uGHfmzIBGl899alYW4TnmJgkREUP9dTuYNC
X-Gm-Gg: AZFdTZc37njZDHEgzdLCWsrB0CcsDbZ1+oDrzpjf7VI5J6cyXTkQ4oyB7verEHaxbnQ
	t4utfUOeLDFTWNK4hMPfXGxQ70dSRLg5T7/v6pmn3XjlNahbtk5kPdJ8iYjID4ZVqrm8HZnjLw1
	IuHvfswQIY7fcycr0SuYIZ3SmVmDvydnhidzxJumbbH2zLU9uX3F6c/yREPjQMXHNLBbITaiWgl
	EVWzTpzhupM9j2hS7D7S9j/dDjeQPGa7RgaWO8mK/g6KooYnY0BzX72DLueRUehGhdp5Vpevp83
	HYc5LUirRjfL6Z+h1epoMHIvA6QNVkdljje2qhOujf1/19FX/r7sUw4o2UoaSkU6MasXDO8rTeY
	WTcYSlHdom0ozCUTOy+o4Gtl9QFlJm9enT8s3gS8ZjJHADSGBA6LUawfC6dsPgEaLJuiz5klsVl
	y0kKludk2HFlIo/h3zcWAPFl8ZP+AgrG/VD2P03APAmazU8PHpeosbfJi+wxoSwfWJ5A63bCLzF
	DUca/0SvI0ppQ9SPRa2q2ozQGmgMNVIBH959M7KjAnuXFHF0BXL2fTuOkZY2vLN0hFGW/sFaX1R
	s1Y9PIy19UrZ5sZMjMoymfpwfyXYbbQTOqZnaT/H59Kp60iIDXJ1uhnY+MS+/MbLoMyrzlADJAk
	G+rKQh34z8K3h29W75xq53GCPloOc5SlcDZ1+JQOsPUSHv67G/7KbGwKvhLBbX4pyzWWztS3Y72
	mCbNw39oo=
X-Received: by 2002:a05:6000:2389:b0:4d0:6857:b988 with SMTP id ffacd0b85a97d-4ea5cea8ff4mr1431374f8f.52.1797377705127;
        Tue, 15 Dec 2026 15:35:05 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm1454148f8f.48.2026.12.15.15.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:35:04 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Rong Zhang <i@rong.moe>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Gabriele <rocchiagabriele@proton.me>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add simulated PWM control
Date: Wed, 16 Dec 2026 00:35:02 +0100
Message-ID: <20261215233502.3242820-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b5e68c8d-787e-42eb-963c-057b00c6fabc@app.fastmail.com>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe> <b5e68c8d-787e-42eb-963c-057b00c6fabc@app.fastmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Mark,

On Tue, Dec 15, 2026 at 05:17:52PM -0500, Mark Pearson wrote:
> It looks like you have dev_warn/dev_info in useful places, so if a future
> platform that uses this driver gets added to the Linux program we have
> something to trigger off. Being able to identify the issue during the
> enablement phase would be helpful (I live in optimism). As I don't have
> hardware can you confirm that?

Yes, for the missing LENOVO_FAN_TEST_DATA case. On my Lenovo LOQ 16IRH8
(82XW, BIOS LZCN45WW) with default module parameters, I get these
warnings from patch 4 when the driver binds:

  lenovo_wmi_other DC2A8805-3A8C-41BA-A6F7-092E0089CD3B-25: fan1 tuning disabled due to missing RPM constraint
  lenovo_wmi_other DC2A8805-3A8C-41BA-A6F7-092E0089CD3B-25: fan2 tuning disabled due to missing RPM constraint

I could not trigger the dev_warn/dev_info from patch 2, because this
BIOS has no Fan Test Data at all.

Thanks for the review,
Vladyslav
