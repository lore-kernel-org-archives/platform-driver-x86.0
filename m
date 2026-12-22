Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969264;
	b=CHZcaAbbvHvk2ybpz628EcWwTGlNN9Qdhxfz4z/HOGXQTZTxXJn150ViRHWdzR7z/otI
	 WftB6nBlP1sYSQxiUKSac/q1RrOhLdv38J32A8GUJ972JbT/1XDI4k8Qjk1H0LU6JT0Na
	 i9Mczvq5muyjeBQrsLRbjoSQEHwE+cJdanW1x6z1DtWWNqf5Z5NqxL9xLkl1imYeasduq
	 nu111E71KPTP6bblYrruUbNcfRvcgwIg/G3Pi8JNwkMAYy7qwJUrQSWmqFKDTeIa7p8/+
	 vXvhr7RUwIqigSF5qpficc7AFVp93HkNRssW+Kr6FJMk6K2VR8kuEgPIlFXHNO+aVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vfARv3cmXGtbdK03LR9W42abbTLM5pNnwa3TKXQgdOc=;
	b=MQJ9IsbrRPauWkZo7CD28ahoNsfuPPxis3A3buxvrZMqzKCYLCtBfl2ERr5Vj82gscl+
	 75rAonTfShtOZxDT0bhoFA1Wb9B7PTLjHtZ4VlpWVqry6HgL8Tccs6AMKwX99LkdxFzHc
	 QzJVFWUDSyGDILheCYNLTsEGI2TkV/SKS3dL/3ecITHFXeE0cQlR/EPB6PqtXkrROtZjl
	 S4AYTH+UwfuFkPCBK61NEQY3rheGSPQDZF4H4JNxEt5KdEBBVktFHwj6S3Q3DG/8XDJ7/
	 Zh7Og8Y10b79i+rq0mn40nWb+ZGlSZEsRxjUWXpO5BBRwjoED7sREz9b/jggQSwjOIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hxz0Kw4/";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A879606A334
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 19:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A879606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hxz0Kw4/
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so9427285e9.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 11:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969263; x=1798574063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfARv3cmXGtbdK03LR9W42abbTLM5pNnwa3TKXQgdOc=;
        b=Hxz0Kw4/TC2VNO53VcMLsxy5N9P3SL/OA2SbgEb8sgWtT+3cEYVrzIpNzFuzbyTPRA
         pUY+0DpCoC/KsMysPSUvsTY7zZfKMGGJq+yOIuSq+fJCi/nRjkXKoVaLkhdF8kfOpMlQ
         oVtf/RGncw+y+svzXbKz3YEumZ468EEq8aax7LXXpxdO2yR7dRfl2ZY4q0TLjhWAO1h7
         VMKcARyt+SVxwxedtPsaDcYOWCIBcjTnj3MTw+ej5PW2+bekvVPWIVx9TYlySxrLquy9
         7Wpi537AsRzMGrWb46hhyMzr5t90LVROpgAVh+12kk8+AvbPXxa13NN7qOctmvp6Lkhd
         Vdow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969263; x=1798574063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfARv3cmXGtbdK03LR9W42abbTLM5pNnwa3TKXQgdOc=;
        b=TExh5t2cl1KMWrVbREKfAoGGrldb0sgsy6MHfGJLv7sXC9sCJ1r8YzCYVMiUCZN4nm
         Mp6nIeZZ9jBIowCc2YmxQ4yf9S7EMOo2sF4WMNM9vbErXQoMeV8/fQLcyDVi2yW6wOcH
         cP6aXZNLM7ev0wfaxFyrWM38Vmk9hyC1jahZH4wvuRVtIyBIP6Y2Nj4OynQ2svdcMc4D
         d7GPsUpQQiSsy2T2hATyRVfiWffE5UN9DO8ssWZJrw7YOwb7gDaLlI3YsmToOxLbVli5
         XBaDlGZHmLASDrD7zaxbqD1InaJ1fgo9C8HisDAQQAP+lrPLWvfY2PGmuTkg3m7SbLJD
         ZFaQ==
X-Forwarded-Encrypted: i=1; AL+hErHAHkHV5XuOQLx8TPgDPnfUIFuF/4msk6Q9b8JuIFDdXYsGPJA5MJHQsb96kgT7V/ZCTzKlnpQd8oN3h7SIwrscq+D7@vger.kernel.org
X-Gm-Message-State: AB4q+uF8FiKJr/5C8GK16ltBueCTMx5QCu2dSBQg3eJI3746d01cl/5Z
	ZiX7iibXA4Ry+OzcoPCWJc/6+7y8YBkgRt4aHQikAqIAPl1CW7UvE1sL
X-Gm-Gg: AZFdTZfKY1sUfYBby+qN98bYpIThF7MTDqxrnaW2IN6egQkSP4iKUSI2/D4egNeIY7S
	qjkiUV6j0O8lbkkE5/643Kpz6zoELFX9Hq7WZRXevv+i5AnU911RQ1l/po5LXHdQDha4FiKLx4V
	78LYChczZCP1RxcCWk7ROirIz7LUSRNkZk/2rwfpofD44vsSgrTogEsgPuPTKfhP3srgrKdWSmT
	YmJp3OTEJAw1Pe6zo4aVOL8X76e8Ldeo25jysX30T3p/bnAzqrRipnODKd3Q+TB1UmxO8rJ5tNi
	NX7WJEkJOAZ+suLsw2QlCd40/Lm6SVgR0779Ol1E0OU3BzhYhuBuH3tT4pNKAA7dENpfMfSfImI
	S8yB1/1vV0UWuE03V2PVObw/NaszZ0I77cqnZTvyJkiF3jp8oaod8FiiJL45mTcX34NDUMtCjzJ
	euceoZ9H4YAxs565MVNxkkPL7V4PvY8fharGcOGDOKDTrNwIgPbN+7VBvckT/O+O15tKNftwOnb
	SPlyCrp9srv9aQ677ihW2ySHV6R5WK3ReMOi0ekGaET6DacjJLzowpvZ2qtJOC+Wdv6+sOvdV6u
	KKdDURCVDo5R1FuKDSzCLl1Y1kIQ3Rtm1RYbHqC228gtII0BkKgt0U6AkRCdHWhpES/uxDNqc65
	3gef0KuF6FpRP0brY2Fl3XJ6jYdyQBUqRlKmz5je/JGdYBEFzUcAgEyrn8ljqk5xbdFgoo0Qz+g
	JnxEQNuBg=
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr63664795e9.29.1797969262695;
        Tue, 22 Dec 2026 11:54:22 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm143084585e9.13.2026.12.22.11.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:54:22 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>,
	Jia Ston <ston.jia@outlook.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Cc: Aditya Dash <mradityadash@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Tue, 22 Dec 2026 20:54:21 +0100
Message-ID: <20261222195421.637346-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5ebf4df266bdfab20959666ff580d69e8d8fdc6f.camel@rong.moe>
References: <179757393008.187073.10858116710642468145@outlook.com> <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe> <179761362567.524388.7867011146823368110@outlook.com> <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe> <179766483640.696560.5163132851603718041@outlook.com> <ea992220d8861a9b4cb2ea044c8bf73d4951720b.camel@rong.moe> <20261222003038.2765283-1-karpenkovladyslav227@gmail.com> <5ebf4df266bdfab20959666ff580d69e8d8fdc6f.camel@rong.moe>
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

On Wed, 2026-12-23 at 02:41 +0800, Rong Zhang wrote:
> On Tue, 2026-12-22 at 01:30 +0100, Vladyslav Karpenko wrote:
> > - Fan_Set_Table (method 6) accepts mode bytes 0x01, 0x02, 0x03, 0xFF,
> >   and 0xE0 with no bounds check on the level values.
>
> Could you test a custom fan curve in every mode and see if it works?

Tested on my Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) at idle on AC
power (pwm1_enable=2) using test curves that are flat at the low points
(so this checks whether each mode applies the written RPMs at idle, not
temperature breakpoints under load):

- custom (mode 0xFF): works. Writing levels [8, 8, 8, 8, 8, 8, 8, 8,
  9, 10] (3500 RPM at the low points) ramped both fans from 1700/1700
  to 3500/3500 RPM in about 18 s. Writing [6, 6, 6, 6, 6, 6, 8, 9, 10,
  10] (2900 RPM) brought both fans to 2900/2900 RPM in about 9 s.
- low-power (0x01, 3500 RPM target), balanced (0x02, 4500 RPM target),
  performance (0x03, 3500 RPM target), and max-power (0xE0, 4500 RPM
  target), each with [8, 8, 8, 8, 8, 8, 8, 8, 9, 10]: the
  Fan_Set_Table call returned without error in every case, but the fans
  did not react. Both stayed at baseline for at least 25 s (1400/1400
  RPM in low-power and balanced; 1900/1900 RPM in performance and
  max-power).

Mode-switch persistence (unlike Fan Full Speed):
- Switching custom -> balanced released the active 2900 RPM curve (both
  fans dropped to 1400/1400 RPM in about 17 s). Switching back
  balanced -> custom without another write kept both fans at 1400/1400
  RPM for at least 30 s.
- Writing mode 0xFF with [8, 8, 8, 8, 8, 8, 8, 8, 9, 10] while in
  balanced was also ignored (both fans stayed at 1700/1700 RPM for at
  least 25 s) and did not take effect after switching to custom
  (remained 1700/1700 RPM for at least 30 s).
- Calling Fan_Get_Table after switching custom -> balanced -> custom
  still returned [6, 6, 6, 6, 6, 6, 8, 9, 10, 10], and calling it
  after each ignored write returned [8, 8, 8, 8, 8, 8, 8, 8, 9, 10],
  even though the fans were not following those tables.

So your first condition for not enforcing custom mode (the firmware
keeps the custom fan curve after switching modes) does not hold on
this BIOS. The table was still readable, but the fans did not resume
following it within 30 s of switching back to custom.

> > Level 0 gives a
> >   target of 0 RPM in every mode. Level 1 also gives 0 RPM in quiet and
> >   balanced.
>
> I assume this implies that the 10-point RPM ladder describes level 1-10.

Yes. Fan_Set_Table maps level N to entry N (1-based) of the 10-entry
LENOVO_FAN_TABLE_DATA ladder for the mode byte. On hardware I could
only confirm it in custom: level 8 gave entry 8 (3500 RPM) and level
6 gave entry 6 (2900 RPM).

Note: an AI assistant helped write the temporary probe module and test
scripts, run the tests on my machine, and draft this reply; I reviewed
the results and reply before sending.

Thanks,
Vladyslav
