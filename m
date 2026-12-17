Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513399;
	b=BFL2LXGiIKfJxnstnD4k7KOm4bH37Ws6x07K/KhuaUxE8RmiD2Q0RyUuOCtyIi+TFKDy
	 hDyfFizkVWiyMmq391teKkpq+/U2T2nF0KPEMki4leqCOuU83Kg2X5l6kWiXzcnbzm05a
	 emJAKIu4Fdurd+6IvU+1CHcIImF7Y+D+e5asEmmOTt09Bbn6UEsDb/MSOWNZQnheXYCUW
	 CHg/9uDVTqaopYf2rgh1FuWjm/5k9u0SyI68oDe3eBh2qjvEeeY4WUMb3TuIn7PGakQy+
	 xK/OoKn1gSfUci0htLAfLDe37neku9gu5mLHqWr9JevvzFP8lE5dNSnkZOK3QU1VKHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y8neeU2NyFZ8REvba0/Xv+z1P6Syz8UeTRkPCbnx29k=;
	b=ZkBZtmMjqP7fdJ1TyyFTy26NdrLwUsDe+ApgiCQY3pvjrLGNfNG13Hq8ukNDEFntfFIi
	 97Vl5n3bxF5ALZ2Dqi2PbdInEPO44vSR+6ZxqZqT3uQCZfKssDlSnJGgbFY0oVtehLCsk
	 SRUVjCI3MYbINkfhQxnDjh9yaFGoSrNbbigsM5aealArLHkhiCWweBwqsSeM+qbQW+NYy
	 GnPLieq8Rp9S0Xiha2z2qEM025x0vt/WDhf5UGR6Gk4WTWtS6B86jRcr+6mkXIAe3F6Nk
	 APNA6C3ycJNEfLb9fCLypbyiQ3dra0RO8nE4L9ATiWv3tAVjCKOJJMmEM8eSgPSi7EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diA1NqmM;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0D9606A31D
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 13:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diA1NqmM
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso1191351eec.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 05:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513398; x=1798118198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y8neeU2NyFZ8REvba0/Xv+z1P6Syz8UeTRkPCbnx29k=;
        b=diA1NqmMu0oaoeOwWscEy73XlbHnTZuH3So0b0wiSUGHPZTysRaB+IzZDuMRUXvCWr
         +RKtRv2EUuDf4F9MJic59oU8Oah3cAuLXS1A603tT+Kfju5d4h0IJNMVHDdX9q0zH6EX
         GcdX/+zj6NStygAw9/H4S6vE/BQoR8cXXgXf0NynDvEx4sAArLPQDKIp7JtwHvtCZyJS
         Yhq9zGq7Y3/Qx1+Q4g+SOp1npkXBQpTB+ZthZWYgk2UWrQxgmwqZ93FTDzhsli+ZpOCZ
         BjNaRg2eJWk5lg/p+0ncLjQUjTOoHNNmTbERDLtjlhkOx8qFRteKWv7xGptxiFN/IHq0
         oXwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513398; x=1798118198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y8neeU2NyFZ8REvba0/Xv+z1P6Syz8UeTRkPCbnx29k=;
        b=xN2+pDqXa0LZDdlgEwgD6t90rww1WsLnduYIpz0fuS4rIHSPaybLDHJ8/DeHT3ZTeZ
         oRJ5WEy/moIor+z0/BpLgwzcSMNXAxkclJlM3g+raYHwTpl1UzYJzOR0dp90bCpOysAZ
         uZ1vn8EGtX+Nolzi7riK5dXg9B6iRv6X0yUrNPkH7nKzzwWJMQLAx6HNAPxvbHoxhs4k
         osgzNCmv6HOgIv/Dcyrg2wFy5NhdLQcd595SeoIIqQmi5p5JgI5+abSc1lmPg53MfA8n
         fNYus0sbC8h8XOKIT5ZGHU8a4msgyVjioFwHCzhKmWV5aGORsjxbK9p7ouBZJx6AXvEi
         i/6A==
X-Forwarded-Encrypted: i=1; AL+hErEQr19em4+WxSad9fh6EBvjxr+ZcDd07bYv2p3zFoxyQePV5/9DKUdvq793VT9SUqalZB2Gqa4aeN3dhZRgsA0x6lq8@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Cs5oNTeKp1JlfbmOPnd6PozP1s2Jye12B3ZUE3yILiutfZkF
	DIbi8WKalwzWSFeW/iUD8WlvOzv5NOarrZ5LiLrwyzeYpxzHUdWNdmmgh8VmT+oFxaE=
X-Gm-Gg: AZFdTZcWIfV3dlrEiJixuUfhW8Z2L4B25P41BtHFNk+Qdi9iMgnDV7zyBWIDfAi3wi3
	Vu49T7qszSd1J/vnOkv7AOsBbuW7K6on90lRq9IjLug+KXuSdAeg2uaFDXBrklyGgaDjYp5ZSCN
	u/XglTtSR3D5g8QZ5uPwck5UU1Ku3SVic6LlLm96a9pT5CJN7LsNsbOlkcgpdw3iX979+tmNcwL
	IKjooNrPPOQ+NZXyDr7qpsOak5o5RjLxfGSiT1X3w8dAYQh1pbFVUg9pds77khuhaVThYqw3AwF
	UYNU7KJ8pjFOE/cuUfPsWR0/a2KFLHvLaGd5JDlDCR9UjZCVyKQ/6hvMiRpKF3m8LZ8b5BCtPdy
	ZP4aJ1xCZWE963ridWpd9BxhAj+oisK6qaPaoKey1JRh75B2FDaWY+/QS3cmp/FN7MiKws4pUD+
	c/Nw2X1WBYGoqq4Rsgw1MQT0LtwXdUM9eIo2zMWXsthTIVEG3cCmtrex2WrAmTIDzuG7ftxBu/N
	IA0uehQJfFit0d070CG9o+Jy+UNnJj/VOF6iWc2mCxrFRfr20Yuu4L75tmxVXYzUoSA6HLjzGd5
	Zx2kg23UhADh9sG6srGgj/4SVWy7cWOUOy4Y0LiKLLk2SQFqMaF7fHyyIGl8DWx9DnFN0lCynjJ
	mPg==
X-Received: by 2002:a05:7300:cb82:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38a7220ae22mr2254740eec.3.1797513397563;
        Thu, 17 Dec 2026 05:16:37 -0800 (PST)
Received: from arch (2607-8700-5500-81e7-0000-0000-0000-0002.16clouds.com. [2607:8700:5500:81e7::2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm21285818eec.1.2026.12.17.05.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:16:37 -0800 (PST)
From: Zheng Shuyang <yhshzh0@gmail.com>
To: Fuwei Xie <12313607@mail.sustech.edu.cn>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Cian Ruane <cian.ruane1@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Fritz?= <rf@colorcube.de>
Subject: Re: [PATCH v6 0/6] platform/x86: huawei-wmi: Expose native firmware power profiles
Date: Thu, 17 Dec 2026 21:16:32 +0800
Message-ID: <20261217131632.88526-1-yhshzh0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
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

Hi Fuwei,

I tested v6 on an HONOR MagicBook Pro 14 (FMB-P, Core Ultra 5 225H,
BIOS 1.16) running Linux 7.3.8. I built huawei-wmi.c out-of-tree from
pdx86/review-ilpo-next at bc1e05a16227 with v6 patches 1-6 applied; it
built cleanly with W=1 and produced no warnings or errors in dmesg.

Debugfs flat output and honor-fmbp-perf v0.1.4:
/sys/kernel/debug/huawei-wmi/call outputs a flat 260-byte list, for
example:
  0x0e04 (GTUB): {0x00,0x00,0x00,0x00,0x00,0x01,...} / {...,0x00,0x00,...}
  0x1103 (GBTT): {0x00,0x00,0x00,0x00,0x00,0x46,0x5a,...}
  0x1603 (GBCM): {0x00,0x00,0x00,0x00,0x00,0x02,0x00,0x46,0x5a,...}
honor-fmbp-perf v0.1.4 parses this output without any errors in journald.

AC profile switching and power-profiles-daemon:
platform_profile_choices reports "balanced performance" under the
huawei-wmi handler. Direct sysfs writes for balanced, performance, and
repeated writes of either mode all succeed and update GTUB and Intel
DPTF odvp1/odvp2 as expected. Switching from either honor-perf or
powerprofilesctl keeps platform_profile, GTUB, and ODVP in sync without
any feedback loop.

Battery-only behavior at 89% charge:
Repeated writes of "balanced" succeed. Writing "performance" does not
return -EBUSY on FMB-P because STUB returns status 0 and GTUB briefly
reads 1 right after the write. Within ~20 ms, the EC reverts GTUB to 0
and emits a mode event; the driver catches it and syncs both
platform_profile and power-profiles-daemon back to "balanced".

Physical Fn+P and s2idle:
Pressing physical Fn+P on battery and on AC works without logging
unknown 0x02a0, 0x02a1, or 0x02bb keys in dmesg. Across an s2idle
suspend/resume cycle on AC starting in "performance" with honor-perf
stopped, FMB-P preserves GTUB=0x01 and odvp1/odvp2, and both
platform_profile and power-profiles-daemon stay on "performance". An
s2idle cycle starting in "balanced" with honor-perf running also stayed
in sync on "balanced".

Existing sysfs attributes:
charge_control_thresholds, BAT0 charge_control_start/end_threshold, and
fn_lock_state all read back their current values cleanly: 70 90 and 1.
I only checked reads for the charge thresholds in this pass.

Gemini assisted with the test scripts and drafting this report; all
tests were run and verified on hardware.

Tested-by: Zheng Shuyang <yhshzh0@gmail.com>
