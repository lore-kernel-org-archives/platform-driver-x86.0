Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072248;
	b=fG38X69eUpUtog/0hSrCpHVoorDuEpo6ofXMK4hrJRjnGenC3P2EL2Ftr2rdDEjyQB6w
	 FddZaCnFSfPBiOwc9ybn97aLFJ+A8B5eVSqhDa2dR15fk8PVyJtLOIWdF5R5bwu6wgqoj
	 NdpW1BARDnlux4LN9TidDYLQfXak4YrdOXrNUPRqPQoS2914RfCfrgiievX1Xg2ngCSjd
	 5b5Zuk0dPU6RrPZrhozzQ332nrbsFmeSlByW6PcufaTLKF6167Wtq9hu1M2wA8HSYcYjq
	 v1tV2deAQNtOiuzPBsdzTnZVHmMxpSFl573nST+jfEcWcY/txZzao0pnLHOsqEwFNkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3prlSS+Ey8KfBdTZrPjhpKoaIz5uFvcg8p+4I+SXBaw=;
	b=r1lzrGHxqBdfPNZaPDmL7XaXaDlYPFdbZAqnyL3Vkvwai+GpWErOaj24YKb9EVU2Fhxl
	 hrdngBwX+KYNQiKd7qPczRgMNLHxc/kr4+Gw0ftFT3Gnm2IplrClfRE+cX028ieJfulcM
	 gA+DDf45hrkW27peRGnlxnRld1QksyYc06v3NklIExQP5q3MQOQM192lzLDFyNGmEpsY6
	 bG7pvkutKut/SHaEwzktS/2hc4mHDD9lx72xs57cuEuraEz2t1rxnCRWSa3Z0HmIPPcmz
	 DJNMYgxhbEl8+DYjuw/hDEo5tzAGpTai5CQbQcZRRwhGhdGyNcA32FUsg+bo5YsZSJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lltDBE0R;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B8F606A334
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 00:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B8F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lltDBE0R
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso22319965e9.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 16:30:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798072246; x=1798677046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3prlSS+Ey8KfBdTZrPjhpKoaIz5uFvcg8p+4I+SXBaw=;
        b=lltDBE0RCdaWUvvVHNHzDs7+eCfik2A3pc9YjaTlWgleHR27nD69RYD/nzwn9icfTC
         fIAI20UqIa20QM/fq90ImIbPmda1I/lP+4vND3v9ZjeqGf1NEv+elOUGvQH8zs0Rx9Fe
         HdT+0DGlF9mjT0WBlQmiBUke8Ly0S7n8FWe8typPZjO48PGl6lobwaMUS1GoQitNbxhL
         PsnUHbGxKojYkIiUXeCpTLtau73Pz7DYGJl5xEEe1Y1YEGyRVi8uB5M0cAsYmpc9MTTb
         7txzTQP2Qib5nyC1WWOZWqxfqLiECbNWdsdw4u/QDT6vIqjPYS2WqbTEA2ea+wns95f0
         nJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072246; x=1798677046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3prlSS+Ey8KfBdTZrPjhpKoaIz5uFvcg8p+4I+SXBaw=;
        b=SqL8pzfNjAbw1EDSlOmRSYP9D65xnML+lyv/ahg6D3xHYvoHEEJXGbrCg9k+yl/g4J
         8Wz8p6MessOSYLV57VMXr9imovc9h6ckSKMBqkQhlE1/mjYJu+7UXuvxHm346jQQ27I2
         yJX8zVsrJDi8Y8mRqHY31sdDH8BAtx5zvBtJ6n4GE4tF4B8AtVlXpZtYMpX4kwgOQK2R
         EW3/suAKP+u4It5aNlN1reeQCk03Mq2Ob09/xdHGBsYU/lLRLGadbOZBUshVW/sKhJRl
         gVAK1uKE0vddLTyV2Fcfdu6KXtdj6k+hq9F94GgTpELKNaPGlTko9g87wYznrPbdb8jA
         Sz4A==
X-Forwarded-Encrypted: i=1; AL+hErGVy6PStGMLLdPCLqGi0dFEk/BS3hll6Vo6kqh8wwpUlgN3HZccEO5fxltd4gdy3mEJ0a2f7gvxIWl212iaFszqNNdY@vger.kernel.org
X-Gm-Message-State: AB4q+uEVEW+7VtFTlD48qsukERgapq66gs0/C/1fg6GvvoljIqhEShtM
	dw7+cpXpJW+rpkfiCvoUyaC8KxWFRzAdCUmTYVMCjZzboBY+S6V7ebf0
X-Gm-Gg: AZFdTZfAqGRu1VjTqtbv+rA0gEGrMVIOmWaADEWZ3QIsLfifAyPb63XXzI8FTJNEpNb
	v05zGLN0rCiK4KafnpEwbsrdN/JYIhIaY52SENyqi8QgOQ5ePw+ryOpY/ACTVmsvlj4VnhI49Zv
	2epJvky7i2VbBwDFcQghUXf02bPHwFhkW+8/R3eTQqB68r9m8aREOdAdGqVGdCKzhAL5GHe+7Ic
	79xAhUsX88tSEhR3alj2UjFjfFJ9qt8w+LyedOG3TcF8R2dJGH618iX0yAk06BpHWiNs3v4qPHQ
	bOpXqJy6nW9Tv8bbWXD7o8Dgbjfe+svM7k0e69evbDZQIwZJgjIBIY/01vX86q3rr78H1s1Z8sC
	N0snEQCB4DbfZGyuNWqOHi0Gx6oMvnyMtmZ4+tZ/FHQ7kstQKjLnq+XR4RW5MYJM5IVtlQshZC1
	7lzsjBCI1wRhlhDPyg/o5YfBi9udoGwiT3zPQnEINRk1vaT19WLD7qv15Ly+r7YuNKdfXZSZD3s
	0ooAMm/Xio+Rn/XSOzFid6YqulINkGFijD9Bg5eWCd8QWO6iIoDgi8eL0vtAANGtN+JIVuUn9nE
	nAnpjUPGt6atlurCkSxRrk8tD1iNeLBcG7irmlqXEPzwsgfCWBWuck4wBf3yvQq6HS3BbTWcMug
	x5cFDUyre6wl1ATja7VISHZH1sA12YP0Jv8hP6pggVjS8R9/hUFavXqHq5zDStk2YRaz9DEBlw6
	Wysgc2qdk=
X-Received: by 2002:a05:600c:c0c6:b0:4bd:d50c:4588 with SMTP id 5b1f17b1804b1-4bdd50c4597mr87964075e9.28.1798072246101;
        Wed, 23 Dec 2026 16:30:46 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm34172706f8f.57.2026.12.23.16.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:30:44 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Rong Zhang <i@rong.moe>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Antheas Kapenekakis <lkml@antheas.dev>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
Date: Thu, 24 Dec 2026 01:30:42 +0100
Message-ID: <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224000739.19686-1-punnaysharma805@gmail.com>
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com> <20261224000739.19686-1-punnaysharma805@gmail.com>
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

On Thu, 2026-12-24 at 05:37 +0530, Punnay Sharma wrote:
> Your own test is a better reason: you wrote 0 in balanced, and it worked
> after switching to custom, without another write. So something like this
> would work:
>
>   Do not gate writes on the thermal mode: the EC retains the switch
>   across profile changes, so a value written in another profile takes
>   effect once custom is active on AC power.

Agreed, I will use that in v3 and drop both old reasons. I will keep it
scoped to the sequence we both tested (0 written in balanced, then a
switch to custom on AC), since I have not tested writing on battery and
then plugging in AC.

> I tested your v2 with Rong's 2 changes on my LOQ 15IRX10, in custom and
> balanced on AC power.

Thanks for confirming the same behavior on your LOQ 15IRX10. May I add
your Tested-by to v3, noting that Fan Test Data was ignored for the
test?

> 1. If a fan is tunable, the switch is hidden without reading it. When it
>    is still on, for example from another tool, pwm1_enable reads 2 and
>    the driver never turns it off. Did you leave this out on purpose? I
>    think a dev_warn() at bind would be enough.

Giving per-channel control precedence and leaving firmware state
untouched were deliberate, as another tool may have enabled the switch.
I had not considered a bind-time warning. Adding a dev_warn() at
registration when per-channel control hides the switch and it reads as
on (without clearing it, and ignoring read failures) makes sense, and I
will update the documentation to note it.

> 2. On the Legion Go S (QCCN17WW), writing 2 also sets an EC bit called
>    CMFT, no matter which thermal mode is active. In the DSDT, only 2
>    other places set it: Fan_Set_Table, and _Q27 when it changes the mode
>    to custom. So maybe the EC starts using the custom table in another
>    mode after that. Derek, do you know what this bit does?

I will leave this one to Derek. For comparison, LZCN45WW has no field
named CMFT in its tables, and its Full Speed setter only writes the
switch bit.

> Could you also upload the DSDT and SSDT tables of your LZCN45WW? I only
> have LZCN32WW, which is older.

Yes, I will send you the LZCN45WW DSDT and SSDT tables off-list,
without the MSDM table.

I will wait a day or two for feedback on the warning and CMFT, test the
warning on the 82XW, and send v3.

Note: AI assistants helped review the code and ACPI tables and draft
this reply; I reviewed it before sending.

Thanks,
Vladyslav
