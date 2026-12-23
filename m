Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798069229;
	b=H3AOpqxuiDQeGS5XraHexCtbA0mrI7aQ/j1a0CtMiL1/UJwdiJCrmylnWUkxu8jgAOEo
	 ec972ZPBzwXiGS+6gJ/L8Xu0M8W0zLYXF9rAaRCS0++wNuVEZcPaUKYoQP/H/1ZjKVgnh
	 zQ/rJFz9XD27+UsYd1Os3o/J7eAIKsPkr9F5JQ3QVUpC7LHnKCNOMAkj/ukWmpt8yof+V
	 gUx6/5Bu0MCT7XLaEctc5y35lcIDRi0HgYfLEIqDA0wuNmrSYMp3HowoJBXzeiOo5C3B4
	 2A7/jiKTqnV1q3LxCUg4ibJ2HnUU7XcsiaGBIQmWxuay/yD3BMX3W94cgob1voq94oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0ousLhioog0u9p4XYf2lomx+icfNxmlYnySpM2OUfeI=;
	b=Al5QIh6CtXkxc4JKu7vULHMNDgGCdxIoTECJK64fNx5dGeLWcpQInIg53+9JOQmy+oy9
	 5Kk/RG9hq4XvBDUVNJfqKUpxnofjDo0Bf5tqs+ak9ZvnCEHDxi3Na5jA+3larzbqlFRcH
	 JBqYeF0GJSYrFCvTQRMGQCMOWIR2BKtchO9z5x9I3w6iEgwy2snAJwQyrafnH7qcj1WAx
	 j9ytptb1Yb/6DVYxLFY/m5R3lee1tE7HJEMDbpuJmJ+dnWphAPcrD3/I8CZzMJ05Rgrl0
	 kTTH06jpNJ7Zsmfd/iW1vmPek240V5LJyE81oc4T1RKTmr0J50nrXaji/o4zSC81JBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w80/a+P/";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA87D606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 23:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA87D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w80/a+P/
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f06b3122d6so1676035f8f.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 15:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798069227; x=1798674027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ousLhioog0u9p4XYf2lomx+icfNxmlYnySpM2OUfeI=;
        b=w80/a+P/czuziTyrS3D/dbgXznjrbgwlrHqkbVVnBl1oRaWQaDzCB4vPNsmb3yXVhU
         5ngLSJ/TowP0B0R7XzbH58dJ22b+u/2t6tG2kxpKZuA00+JEngfrthAGeFzpsYralxim
         g9KBLLYOYaawad4pl33RxaLPSsaM6aCWf1Ao0F/kAgTC2In3YWTh2HXfWKeagMmPE6KJ
         mDPGBWd5rSXTvL2kZK8LHJ+Y5pnF+amK2wiMZA+GGvBa96p8D2qIHi1TSXRBdsmb8iYH
         OVio+rmKbqyMR9CyU0jlhlDQwpsfjfgt/WKF/kSiW5hH8jTyi/AvqxXvdoZEdswyfW48
         +JWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798069227; x=1798674027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ousLhioog0u9p4XYf2lomx+icfNxmlYnySpM2OUfeI=;
        b=NzAUnNmoKFFV22GV0QYzMpNSIewbayA1C1agIkLxwpSmH8E6QiJZkBYLJikYAWIKxa
         9cfTg/ypYq0xd7oL+FR8pNFInhFMAXpnMAH+Gd5Kj6r7KDsCgGeh4Ws+QYHg841KJ8cM
         xyNB1QH1QcZHDC7O9KcVpuF2ksuY7hNQHIqEO47ydr0Ke2fzHUYR2yknHwWWZFIRujEe
         HkImnZmO4cBYv66yYor738Hr+WWQC6UobnFDgpKi58TaSPZh440Cgm/mumwAFm9oQO7a
         5NgxuE6rHDjDgGUaRHMR3BK3PotaRJlvgGT/HSn1Cp2l12Y+AkGCjy/B+v02YitNFmfd
         kFZg==
X-Forwarded-Encrypted: i=1; AL+hErHqJQU1Lx34lxOKThm7FXOWkXCAr0SRJlYHrHVAX9RsiQgD13MECvqfAC/95IzRLQ1cF0bimtytZ/+A0MWj8wji7uLw@vger.kernel.org
X-Gm-Message-State: AB4q+uGD/x+ljVD9vltjo8jnqMMLQbXKTLvDJXu6rayEgU1L6dn/hXMg
	2613VXn/yMEvQADyDT13mYCIhbroBaA58pm3MXXjswLbb3Z+BLKZtXk8
X-Gm-Gg: AZFdTZe9Hn8fRl+juWqUTVCo4OY2FOi9fF+QGKdP8IaLivYHtdjmwEkNp4ZUgEW40cM
	jzOibJpggCDx/+mkG0Q1AJNoNJvF3MJP5gHVYYPpGnlZCWhkRKIYx5nb8J08m+1PI/kSnZUVG4y
	LGIZBvq7oL+y0NtIHuQr34iv/CIO3sRtRpLe9Bwa+Bikuarme1suFcWxwSougu0CAigXUnpBSOh
	uQ50zpR4aWtUSwV5tE8QCzpY4Zt6JcgQ5UFWKarF/6wEOTY0crFWM5RIXSbjoxU6oN/z+ZVapUN
	xUCuRy9RF/KbCtyvkRhvLmygMoWc1VcGS//v4LKhAEvWO3qZAK9bKzRHc30Zq+7vQxr0flMFNlf
	bJWwF0bxKRiWYlPGMDgkIIuTpzbV9sJ5la2FNwOy8QtYDx1HIEsYZy5bUW5UQgswBJcvk4tgvxH
	Gm+4TVMhBFeEZJVGKexJGgkiADVXneu9zblwbSNB+KLowCoMddci5urw/9+1t3Ys/O4/ouwErO8
	H5JqgwiXbRtRF48ztMxKcRELPBeyW//VnskWSPKCW6OOdsHrkPFQ8A9skkpQ8EyxW44tUH72J1n
	a69UGbKUETlF8B5XGZ+hppNNX+HOWbEVcFHqeds4gcnI+klvoX0mYEbvQpHNCDKU66geN1dvUeA
	miAX2jkq5rSJtLxiSSd6DsZfHpJirQxEKCH0WkBAv3CAz6Bmww29psyCNshwsnyy19DrAynd0nl
	6w9Q0iKg4=
X-Received: by 2002:a5d:5d0b:0:b0:4ef:f2ca:9793 with SMTP id ffacd0b85a97d-4effe8bf85amr12609978f8f.14.1798069226794;
        Wed, 23 Dec 2026 15:40:26 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm8895829f8f.45.2026.12.23.15.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:40:25 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Punnay Sharma <punnaysharma805@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Jia Ston <ston.jia@outlook.com>
Cc: Aditya Dash <mradityadash@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Thu, 24 Dec 2026 00:40:24 +0100
Message-ID: <20261223234024.1422864-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223232141.16172-1-punnaysharma805@gmail.com>
References: <7ee1925cf39b966316d5703a90533280dceb92ad.camel@rong.moe> <20261223232141.16172-1-punnaysharma805@gmail.com>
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

Hi Punnay,

On Thu, 2026-12-24 at 04:51 +0530, Punnay Sharma wrote:
> - 16 of the 32 dumps with Fan Method have no Fan Test Data, but
>   Capability Data 00 says that the speed can be set. On a write, the
>   firmware does nothing (3 dumps), writes it to the EC field that the
>   current speed is read from (7), or writes only the low byte of the
>   RPM (6, 3rd point in [1]). So I'd show fanX_min and fanX_max for these
>   fans, but no fanX_target and no pwmX.

That makes sense for the 82XW, where the all-mode Fan Table Data range
is 0-5300 RPM for both fans.

One thing to watch when populating those limits: with Rong's v2 and the
Full Speed patch applied, lwmi_om_hwmon_add() treats any fan with valid
min_rpm/max_rpm and LWMI_SUPP_SET as tunable. If the Fan Table Data
range is stored directly in min_rpm/max_rpm, the fan skips the read-only
probe that clears LWMI_SUPP_SET, sets has_tunable, and disables the
global Full Speed pwm1_enable even if fanX_target and pwmX are hidden in
is_visible(). Keeping reporting limits separate from manual-control
constraints (or gating tunability on Fan Test Data / module parameters)
avoids that.

> As you agreed after Vladyslav's test, I'll keep -EBUSY for the auto
> points. My laptop stops following the curve too (see below). And in
> extreme mode, Fan_Get_Table returns a fixed table on 25 of the 32 dumps,
> not the stored one.
>
> Ston and Vladyslav, is this OK for you too?

Yes, -EBUSY outside custom is fine with me. On my 82XW (LZCN45WW), a
table written in another mode is ignored by the fans but still returned
by Fan_Get_Table.

> So pwmX_auto_pointY_* would show the curve that is stored, even if the
> fans don't follow it, and a read-only driver can't see the difference.
> I'd say so in the documentation. Is that a good idea?

Agreed. I saw the same after switching custom -> balanced -> custom.

Leaving pwmX_enable = 3 for the write support series sounds right to me
as well.

Thanks for testing the Full Speed patch (and Rong's v2). I have a local
v3 of Full Speed with Rong's style fix and small documentation
clarifications (smoke-tested on the 82XW); I can send it over if useful
for your series. When you fold the patch in, please keep the AI
assistance note from below the "---" line.

Happy to test your series on the 82XW whenever it is ready.

Note: AI assistants helped review the driver code, run the v3 smoke
test, and draft this reply; I reviewed the results and the reply before
sending.

Thanks,
Vladyslav
