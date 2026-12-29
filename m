Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545564;
	b=PrRRbYebXDTxaihR0brvp078FWtptEITmZxCI1TebWd7zWQ/Uq/OJ2Gk6cUbea7GiZ0g
	 636VzyHRlTAq0/ddf/HqM/ns4tCIRbipM1uMF5WTeyaYxIkKEznlFAP4VCnvOXbc/uTrB
	 nk+TXivg62Nu8BXZZBwalyYbUROH3eWBxwbRt86GNm4lSrAp1atyTUFmxh8vPTcsfIiUi
	 olErNHCaoo72R/IOwLD69OaUAIMdNkMNJWDQJbn+GKUOHW0eQyGag+mgvj7heCCsxlNs6
	 ZDxdgK54/u8UG/dQN6xq1lKF56mtkhnNnSsHNlBkAl+bL2Hpp3XZg7lzZndq6XSTrZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wrmhz9oZ52mTun3B5u+/Lng3gbLfD1Ot8KAikhS9jkI=;
	b=0dlslHNHuwYEmmH2g8y2uSFpjo88ulVuhmSXgPwN2GKuKBON+nAIXSnzGo1TdFC+OKAr
	 z+6Z+gCQ306RmyftOnfd8whp+4mdZkYuE6zny68M7sV45h74lsEmqoA+nloDCcDDxVAYV
	 rFvTgBD6Mgj/gHFRJtL6PT38lmlCh44gjNfLwn7zGyrDAWINYvlTv28bTvGOUhnRGYsjT
	 +5lqbi3zhYDiPudoMMoCZwItXmN4A5u+BUvw5WhzwJj6mALEn711h6AEirvoXxf9UyNxq
	 qnKqmtF0dp10Im4hAnwveBss+PtjTL+hUI/enJvFsjYIDu3k0ovNPnONewH597zkZ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w68vUM1/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DFC606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 11:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w68vUM1/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso43704145e9.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 03:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545563; x=1799150363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wrmhz9oZ52mTun3B5u+/Lng3gbLfD1Ot8KAikhS9jkI=;
        b=w68vUM1/1BCuXIFSOCuZx6mTqDoKR7JE1wqfKnUU1X5/yl593h5eax4alzSsHX4gUZ
         2s84XahBcDdQSCrVLlcQ+ymVZFguIYEfxIXnXbN87o/Sm+kVLX2dZLm4ET2HoEcYgvg7
         t+mByJrfmpTIieok7N7HMeqBLRuCBtKVIo2480xoCXtJmlzbSbzN5MI+gKDJGQKThkvj
         lyQ7CLAwzrve/lSC/ByVGFxVDUbEPfed7er6XjLRGVcEFxsnIFMctmt9FqyDU+Xfr5gm
         h0TLoI6lCX9IASmx9+KDjqN7uajiSiUpxi6kGCOnwGgy9a89ml8pu9FHpX31ur7/BuAK
         3okw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545563; x=1799150363;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wrmhz9oZ52mTun3B5u+/Lng3gbLfD1Ot8KAikhS9jkI=;
        b=z5tXoRO+4IDhl7qQn1mjaS1Leu9VsW7RtB5/4d35mOfsvjtTDlhIPX+bnODZLV/4gI
         2ZmuoelCJUZE95j1TL+CYIsVR2edsR9QNfHeLkvYtcOUimFHMXWipkthumHiW5bGT8Iz
         t78ihR0cCTXBQXH1cw3Jd1syUOIzGJdTdTxEJnCSBkQealSeL91Fxh8Mo65GK4DvKBvj
         R5sfJIXUyE4wH2IF43gflRcMn0jIEloZkz1rOI1jwokQnZxh+jcOPD8pAtPr3bj9Byg1
         Q7LgVtr+JDqrbI6N4t1EnDusiYVXt6I5RyxuSICzYgwfBcYyY15Jxv8ihMv9TEddjY8G
         5Neg==
X-Gm-Message-State: AB4q+uECI7VeIED2GgysFAPazdqjSGoQcEsX41hOmE5wj5ZS5Ks5bQGU
	6l2N4dvTbcCbycoMwC6TmOnCoRw/9qznjUjQkmCXzHC8V4TmW0m+cUhK
X-Gm-Gg: AZFdTZeWPkCbRaUiXkZg1aDYx03+Vv8k64s20umNQLnYYXFuxEx4PmymUeAgJmdr87y
	9MPKxGSi6IwhvoHMv+R6dz1THLJlyIjmhURwOByINhT/423eSq8DvW8vMAk2p5G6ON8kmQOZJww
	d/H3Gd8rqkStYF+rqGRMrmsDufWB6hqyqBLBmVha4q2BoJfpZDkZVLMqN2umvz0DNl14IKxKQ+q
	Oz34IlB5F0mkhtluMyQEUVvzg1kmUsLahXOAgRtvT3g7PBSk3AbCRc03iMybx57DvRKdpVe9ZWa
	p2wtYn66TVIfNzQf04/t7odxhiocsR7FSspVjg+O9I+RVSUJqYQALQbJo+wLD+bCz1T/eMr6DnW
	OC0PwRVxYq6SpWDDu6Tf4Wm3AWdT6qJVQad4HCh5VLPU12FjAKi4M5b8WZBqwzDOm8ZhViLn9jD
	qbNz95872PpfmxFILHhsDnZ/emvgFC86kCIjdXIFVZXGD4WzPzowdxTY5LpGrATBQU6VHgXgwMe
	pQvHlqiTonckhII9zV6OOGbMfloSTLesrcFI1FqiQCY/s9lipbuRv8LMvnYarxbHpjO9mnxiHJc
	4uff5oCbxs0rmbnEHuD6svPTLgsZmsaVep0UMvdqsqohqlBSFJ6SUwk6d+AR6XwU/OviGJ1PqKZ
	0Hg7am5H5NrIUQOv1nWU+u7EopaPA2UJdazc=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr351484115e9.11.1798545562790;
        Tue, 29 Dec 2026 03:59:22 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:c32a:b9be:3c1b:5ce4:5220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm63870006f8f.23.2026.12.29.03.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:59:22 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	rafael@kernel.org,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH v8 0/2] ACPI / platform/x86: Add Lenovo Yoga Book X91 haptics support
Date: Tue, 29 Dec 2026 12:58:14 +0100
Message-ID: <20261229115813.791807-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The X91F/L firmware describes two DRV2604 actuators without the
properties needed by drv260x. Following Dmitry and Hans's advice,
leave those addresses for x86-android-tablets and describe both
clients there. On the X91L the firmware power methods are empty.

Please take the two changes together. The first leaves the devices
uninstantiated until the second provides the board information.
The series also needs the separate patch
"platform/x86: x86-android-tablets: Associate GPIO nodes with suppliers".
Without it both consumers remain deferred under fw_devlink on the
X91L and in KVM. There is no dependency on the TS3A227E submission.

Both clients bound to drv260x on an X91L with the prerequisite.
Both reported GO clear, rated code 0x51 and clamp 0x90. After
loading the modules in a controlled order and restarting the Halo
service, the two Shift keys drove their respective actuators after
resume. I also tested registration and removal with synthetic ACPI
devices under KVM. The X91F has only been simulated. This series
does not enable the Android X90.

The exact DMI match excludes any product with an extra suffix from
the whole board entry, including the fuel gauge. I know of no such
shipping variant. A synthetic suffix matched the old board entry
without matching the ACPI quirk and caused an address collision.

Revision history (platform series)

v8: Drop v7 1/3 and the pinctrl preload per Hans. Split the headset
    and haptics submissions. Use a level-low IRQ and declarative
    actuator clients instead of the notifier.
v7: Track GPIO providers by client identity in the notifier.
    https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/
v6: Move actuator quirks out of Input and preload Cherryview pinctrl.
    https://lore.kernel.org/r/20261224213413.404893-1-mauriziocasciano7@gmail.com/
v5: Isolate optional IRQ failures and move haptics to a separate
    Input proposal. Drop live codec and actuator node attachment.
    https://lore.kernel.org/r/20261224015911.1697193-1-mauriziocasciano7@gmail.com/
    https://lore.kernel.org/r/20261224022339.1755098-1-mauriziocasciano7@gmail.com/
v4: Set the switch reference to 2.7 V and insertion delay to 1 s.
    https://lore.kernel.org/r/20261223231945.1332841-1-mauriziocasciano7@gmail.com/
v3: Replace codec GPIO lookups with a software node and reprobe.
    https://lore.kernel.org/r/20260829225729.395270-1-mauriziocasciano7@gmail.com/
v2: Move actuator GPIOs to board data. The revised three-patch set
    dropped the separate GPIO provider change and optional-vbat
    dependency of the first attempt.
    https://lore.kernel.org/r/20260827181627.2427880-1-mauriziocasciano7@gmail.com/
    https://lore.kernel.org/r/cover.platform-v2.1787872237.git.mauriziocasciano7@gmail.com/
v1: Describe haptics, headset detection and codec GPIOs.
    https://lore.kernel.org/r/20260826132233.3342481-1-mauriziocasciano7@gmail.com/

I asked OpenAI Codex to simplify the board changes following review,
verify firmware assumptions and test in KVM and on an X91L. It
helped write the code, tests and descriptions and analyze traces.

With Best Regards,
Maurizio Casciano

Maurizio Casciano (2):
  ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga Book X91
  platform/x86: x86-android-tablets: Add Yoga Book haptics

 drivers/acpi/x86/utils.c                      |  6 +++
 .../platform/x86/x86-android-tablets/dmi.c    | 12 ++++--
 .../platform/x86/x86-android-tablets/lenovo.c | 43 +++++++++++++++++++
 3 files changed, 58 insertions(+), 3 deletions(-)


base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
prerequisite-patch-id: 32f51069965a5c89338bf988d5e5f3cab00377b0
