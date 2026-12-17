Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528716;
	b=JelJNS2S8KirIdRJbBODtz8teisG8M7HhUPyIEIvzQb0FOrdwpnJubgdL6BUTuC+DI5W
	 J4kJMcbwGkkqcuzY2H3VKDD/pZchtYWcNzH43lcfVJOGQaD/286O/C7L+Te5MXAUonXsO
	 dxocxyx81X5D/dpC1VJPTNcpRoOErD0BUjb0+6Ri8ixOsK+sLHfjObOtBeipakocT2KaY
	 xxFY1lHIYw0i1Z2EdvhOPTXWQ1vtqT9W+9px/9tPgLFbzb/OwTvqoejmrvwl2d0uLR7du
	 WN5sLMwYTmHzHYSz1X/jfypjdpDerpBCtrQ3BrPcZffnybKzg6FuDT0KHyP10NlT+LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8XjmU5Om6BcZH5Hk4RzQDc1Cj+YG01EZO6QrOCdKME=;
	b=YkzKSCV51VNAcCSNbPz1Q3ga/Kfd4+ncoi8eJHYTHjpE5qFPE1yPallvrREXZiXzpOz4
	 c/EKuIJNGVoB4lPoQmoG/SSTD0PA3gSLqRKVEyhnz+8kqRbN1Wx6VDymrYznN6n/ptucf
	 5/i0c8OuRfMD+FILh+wbJebYfYYTEKMnnDGAlrfGoOCn8o3f7Zb6mgF9XsojbvUgpaTQD
	 icQ0aMlji5p3HURzo+GPsCcsNO3AnfcsILNNptxydpEJ0FkUHfsD5ak59YvAiTM3fdiE/
	 QAuZmUf0NZ7SNYJbIgme3gKX0O/WPqPCiRHWVcgbvsZmszSnnyOS6Ak/1wQG15PmQfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgqveNuW;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20702606A695
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 17:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20702606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgqveNuW
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e09aa5264so656826f8f.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 09:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528714; x=1798133514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8XjmU5Om6BcZH5Hk4RzQDc1Cj+YG01EZO6QrOCdKME=;
        b=rgqveNuWEqxQRwT/s0v9+VQ89A6/3+XTVurEJcUC/aeLDSxODfdcNJw7iE12LcXoyf
         iSOfI7yehUC6NhYd7DskLHtOmgXpyPzFTTEviXipw+moPZ0Udg1BoY2nKlGqhXakhA/2
         8wkW9hkJKO4Vky9KnkTcQKJF85n+xu90NRg7qMO3deDH4KW2eWtRkEvVtipZvxdsEmuw
         FCnrJGuUY5u4/keLxi3+8yqCX5y6bWreViO+u8H1+VFXL85NZEG+jQKVcF3hVMBWPEuF
         fIpnLzv7CRPd1+LaLEUd2JzJvQnaIIo0t/NQIrYWIX6LGnlBDuIAMX451sbHpJrdjxkI
         I+Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528714; x=1798133514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8XjmU5Om6BcZH5Hk4RzQDc1Cj+YG01EZO6QrOCdKME=;
        b=vlc/6hT6sCbvdkjUnNP2Pvbd3HmG5rXurXfBqAaqQuaYlgr3wkmTrVy+FjOxOqo2AZ
         xYl1BkGKbAbtUIEh3SuITPB7EM0J/n/wwp/ODWUrsZ2TMtM6a7f5zrjYIrjxzJdBGksp
         EmRll5ZTeFsjSfA9jwsjVL/dTZjHwgLkgIJkP3+XkHBXbjGOCysRhwB9Fo6ipTt339HK
         gh1qvUPLZJfcYEMF5eLj41GU7T41WaE7cnuOpVfEROaR1o4qxuceb39gs/2RS7inury1
         oi9KLuWK4NaqO64UBixHX8RIpFM4104dvKYf232JF6xTCTqAg9BiBKgtAxkB6q7F7g/Y
         z8sg==
X-Forwarded-Encrypted: i=1; AL+hErHfsZUmiSK3+fkXI2IVUA4+XGv5RtZwhn2RbhAM0wdQAi6RS6eLysiJfx3qQLxRYjlfN0SXx36UKN6nBijWGOLTN6Pg@vger.kernel.org
X-Gm-Message-State: AB4q+uEiAZZzQBq89rpfOAmCtPJ5LD7QAEB/tXBs/4vQAUhRL3bQh6hv
	T/Gn/m1cWExibr/2sn1/JJt/dNamSsGM0jcQmf1FrSnQVSuESupkzLgs
X-Gm-Gg: AZFdTZdkVpP8s8/SABfjfReXMHzDIsrKXArCeRc1k04s0Lpebgj2RjcHW5v20K4VXEB
	vK/kQ48q0j3syaPvtdI4TPl1yWkgEUGnF//nFkFogGAvZwLNMi9L9VZql5SIcYKfxWJI0cqM6ky
	Zv9b090WbmCM+VLZdrHTbj/agxW0t8u1qIrAaR1J0VfW/3zVLfr3Q/dtMblhY7ovtx9ciSEElHa
	O320YtxHk+hcgCv6hT7nZhK7KFUuUspVczX/mgu+kZVvFoIbw3/EDhvmMM07VyjgUWp6VE5cgrC
	Ns4vOvzln5QXNb6FCl+qyekFbKkm+m6YGE0ImUumMp6HRNTxI+Fha3VpOHlFF/45vYSBF4b++7a
	TMiJeXH0sg5ecmStm8fXvsgFVMDWIL7/S6PcWq9bknRTr5KVr0lzHZeY53kLt+8DxieDPWo6ljt
	1bch38b6DjgyKnbN0HLZ4GOXEaY9hk2o/kLdUaAwgntlCqRMRpU1b0IbqznjEwWlmVJJo+qgJzX
	2HVAYwFG1SOfXKZQU2XEdTbOuOBe5g7FqkHtxKr5X8YX4lbNNWTbmDO7IKE9mClZr2XNZr4sCGL
	2yZMn1ztqkGcfWDTc3yRRT/4yAk5AOUcIeiuoPJbiKjQerJBARY0FQ7hzlWv1c+TG6Hy9LnuXSR
	pg+ymRZA5Z455I3OREo6G3MhkmI4WRJxiDG0lkvTX02FwL49qcUb6l71yDTsIcMM=
X-Received: by 2002:a05:6000:45ca:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4ec1e70a006mr3584009f8f.15.1797528714052;
        Thu, 17 Dec 2026 09:31:54 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm13927914f8f.41.2026.12.17.09.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:31:53 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Punnay Sharma <punnaysharma805@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Antheas Kapenekakis <lkml@antheas.dev>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
Date: Thu, 17 Dec 2026 18:31:52 +0100
Message-ID: <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179752762327.969794.12324754289861664185.b4-review@b4>
References: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com> <179752762327.969794.12324754289861664185.b4-review@b4>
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

Hi Rong,

On Fri, Dec 18, 2026 at 01:13:43AM +0800, Rong Zhang wrote:
> The timing is not very good. We are close to the v7.4 final release. I
> don't want to introduce more non-trivial changes this late.
>
> Meanwhile, Punnay Sharma is also working on adding support for Fan
> Method, i.e., custom fan curves. I'd suggest you coordinate with them
> and add Fan Fullspeed + Fan Method support in the same series.

Makes sense, I will hold off on v2 until the next cycle.

> > and pwm1_enable works with lenovo-wmi-gamezone unloaded.
>
> What if the device boots with balanced mode selected?

Then writing 0 still succeeds and reads back 0, but the fans stay on the
automatic curve: on 82XW the EC acts on the switch only in custom on AC,
and without lenovo-wmi-gamezone there is no platform_profile path to
select custom. In my unloaded test, custom was already active before
unloading the module, so it only showed that the HWMON path itself does
not depend on gamezone.

> I suppose the limitation only exists on some devices, i.e., not all. I
> don't want to introduce more DMI quirk tables, so it's acceptable as
> long as the behavior is documented.

Good, I will document the behavior without naming the specific model,
and drop the first .rst hunk once your v2 is out.

> Why two flags? You can multiplex the same one at probe-time and at
> run-time. Let's call the unified one "expose_fullspeed".

Will do, and I will fold in the switch-statement integration, inlined
fullspeed set calls, and the comment on the valid == 0 check.

Punnay, my LOQ 16IRH8 exposes both Fan Method and Fan Table Data WMI
devices (without Fan Test Data), so I can test your series on it as
well. Once Rong's v2 is out, I can rebase the reworked Full Speed patch
and send it for you to carry in your series, or post it on top of yours,
whichever you prefer.

Thanks,
Vladyslav
