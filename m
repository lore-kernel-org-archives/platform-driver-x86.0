Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586258;
	b=ldT10SJn7vepXI8a9M8pbG6dfRUQ6vyySJqEsRJJBjc7vuY7yWOmHC2jrMc/4GGcKS4C
	 UlKhnOIutJdb8ANvkwqSBwTQS29qFQmlm8wJwJlL5G91l6b+ywh8RCyJF04Oi86WdPnwS
	 D5dmsjf9LliqcqHfEagBBDllGoZbO/Ez+I2k/BrBzgbv2pFy5z68wdql5862klCqC9Y2b
	 qLVSn8RTaF0vp9vcMABMFAF633kbUkpCNsYaz9kTXCn/eV12zpKULBE0R8ua14cjtw7/s
	 55IqUodRdCQ6HaxS47J8Y3jzsIXWwwAZHtbSYNH/O0yQoXCAKIQ+cdvD1mA6EArs9zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sNPuDK2mQ2/3Uhu2TE6lj4unNOtHZUFAyhqQP//yXdA=;
	b=w/2croW4GN+hMWPi9yVGqJ6nxAZ8lIigGgFl/LEhp399pyFW6gIfCox7JPmyJLOW4foC
	 eDw1hnVfxU7u2TDJZ7BWR7OEy8DHcssNL7CQPgh7A2zz7nO/zo60BsfTZfa2dO3zOD/9Z
	 BrNdFCnsRuCaXtMpeUOxLsdIsVU8aVF+SuJ7kXgzAaoziALZ9yYXIME0+OkXzo8tHTb7W
	 2sLHGRU2+ttqxRErCXXqvEfxJKuAMJAXVH8WFYDI9gD+vP0HjkAJbpf3jRdCxxxA8tCob
	 932sV2iMT8r2lS35v8KhXoAVoYqF/+W3MNtXuR5lDx2cg5iIi28RXFM9igehqcSNKuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQnvQAyY;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1239F606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 23:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1239F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQnvQAyY
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so43697255e9.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 15:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586256; x=1799191056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNPuDK2mQ2/3Uhu2TE6lj4unNOtHZUFAyhqQP//yXdA=;
        b=OQnvQAyYnCO3e6RkAAkdbJ6VetiRzfbhwaqtLBQTmU3py31yoSaJSAXawppRD9JsS6
         vmtSwdA1PeyhPSNj9CUMkKhPKW4pCQ1TcVLevMURXZI0zZuxPNmH+jE4T3FmGLzC7DN1
         GBCrPERYl01QZCSjMQesQvExyywmZe4RRizSVivJ3l+NMON23JQBbMLbSchW1bxGP6NX
         WD+BFFC3g/EuE1QTgpCSv4BVXnburUaOSrZzarb9fkNzSEBwiIYKCf713UZhADXVN2uJ
         XKoHg/sKTv40xyXW9PPqPj4WuUVYm8gRSUQ7l3Hfiw3RiSx3xeW6vXCvW1ivlfpB/vwY
         OU5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586256; x=1799191056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNPuDK2mQ2/3Uhu2TE6lj4unNOtHZUFAyhqQP//yXdA=;
        b=m07OH4/bRQAjIURPIG6IWSxBvDW9xsFroGs3kW5wRXVXma6kXePsj8gDedBu2LHMQ5
         xdrBLt5IMhyzcG1NhDhEKV9juEqaxcFdsNMz2OPrd2dsCjh9qENH2F7o1A2WmtXnAqGl
         Igc8nVc8t5iV5tSAMUArM94uogAhcjBcNQzXQ1V4ZF+Tud4odNDBWFoGO92wiikJowWO
         1r53pk6GmMX9Vta4QrxqePmYFZIEu0YnmoPaRW7taGgVjg4iBrByD/nAVkWcsTm9xmMa
         Q9oW62WJLghtcpe3gaOJZZOoKqs87dQ0G9Y0/6wpvPR7umCV5NTiQOWOldGcqumYc8rb
         H/Rw==
X-Forwarded-Encrypted: i=1; AL+hErFHyZgN7RkJR63W7EIw4aBsFdcK0ACoQAzXLPrJ8QRaS33y61b5/i0SiZOIlMUXiB/fZb2cbNDCR/p33rR0JrKYEpMk@vger.kernel.org
X-Gm-Message-State: AB4q+uHgLa8Q5zeV9YlCY+qlKzcet1bR7JfPACd2piUsaH8l4OboEbkX
	kPMZAnJK4f8lN2RyR0dtZLxheS5kmxYlwdInsvZ5SvyodwjBy6LsPRuY
X-Gm-Gg: AZFdTZcO66YgmU8fI9XDdP1lYPar94kpU5aomAVoW6yPzngefEtjNEyNJlQP6ltfxV+
	hTHYA7rdnqtfUvl5uvAbDR+eynTgeZk7nXPB9sUHNZUBmJzSDA5OT/cNjILIrKgkZySvGRX0bCg
	mLe/yK39aWsBGbqBuO7z8v+KRLqSWyGknZ6AmhSuJwv8ffMaToPJ2uK6o2HOlx7oog0OXTjEjWa
	PNd51sizZTxhpwr7o8/kjcMGo9bF7Ovtd961IMhqZvoWKSNIVGAETyKTQogrt6sOy1Ai6hrfsQ/
	t21CJaFEyzsDMohOQc921Z+nlY3NHGBdnkZmHzXslUk3ROYFwjv9xrZxbYrnXAEqNhUSXbLDAs4
	a/Ubva7xrxZ2KxSNlUbLCu7/+oUQuSxqtOZFZih4GBkwkUEiTbPpx2S6aIRXbmPkA0pH73QrZEQ
	iSOUiI4inPHMo6ipH+t4Lu3RYshnLs4+ajcPPmghJY+Ex+Pk9ku+lIy3xblGUYNruoAm8Ghz9gn
	SpC4izZQzZ0FXWgnZDNh4AsyccyzhiSRYc9DlQHCTrv1ADbwOdBD78j2Ys2f/+m1OLyqNmxKtku
	u4q6yIR6sttJenGDcF71iPxGZphitqI1oFvdjBJxlVpsRspzg8MmNcDeCEryDU5qhL93PLoaqKm
	BAdCHnwZ9C/FB3WOkTuiqrXxNH5NLRDzDTQw=
X-Received: by 2002:a05:600c:1390:b0:4bd:d632:42bc with SMTP id 5b1f17b1804b1-4bdd63245cemr352157535e9.17.1798586256194;
        Tue, 29 Dec 2026 15:17:36 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:3806:90af:2475:93d7:991b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1044406265e9.8.2026.12.29.15.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:17:35 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	rafael@kernel.org
Cc: linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	lenb@kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	andriy.shevchenko@linux.intel.com,
	bartosz.golaszewski@oss.qualcomm.com,
	dakr@kernel.org
Subject: [PATCH v9 0/3] ACPI / platform/x86: Add Lenovo Yoga Book X91 haptics support
Date: Wed, 30 Dec 2026 00:17:29 +0100
Message-ID: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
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

The Yoga Book X91F/L firmware describes two DRV2604 actuators but
omits the properties drv260x needs. The X91L firmware has empty
power methods for both devices.

Patch 1 fixes GPIO supplier resolution for existing GPIO controllers.
Without it, both actuators remain deferred under fw_devlink. It can
be applied independently and is the only patch intended for stable.

Please take patches 2 and 3 together after patch 1. They reserve the
two I2C addresses for x86-android-tablets and describe both actuators
using the existing drv260x driver. The independent TS3A227E patch
is unchanged and is not required.

Changes since v8
- Put the previously separate supplier fix first as requested by
  Rong Zhang. Add his Reviewed-by and Cc stable to that patch.
- Register the actuators in the X91 board callback so an unavailable
  I2C4 or occupied actuator address cannot remove the I2C1 fuel gauge.
- Attach only the GPIO supplier needed by each motor. Reuse the
  existing helper within the module and check the ACPI UID first.
- Serialize actuator registration and removal with controller unbind.

This replaces the standalone supplier patch and the v8 haptics series:
https://lore.kernel.org/r/20261229112119.738412-2-mauriziocasciano7@gmail.com/
https://lore.kernel.org/r/20261229115813.791807-4-mauriziocasciano7@gmail.com/

On an X91L I tested the tablet module with the ACPI change, Cherryview
built in and no TS3A227E board patch. Both actuators bound to drv260x,
with GO clear, rated code 0x51 and clamp 0x90. The gauge remained
available after rebinding both motor drivers and after suspend/resume.
I loaded the drivers in a controlled order and restarted Halo.
Both Shift keys produced tactile feedback after resume.

In KVM I checked 100 load/unload cycles and simulated both X91L and
X91F. With I2C4 absent, the gauge and right motor client stayed
registered. A late left actuator needs a fresh tablet module load.
In 16 KVM cases I removed or preclaimed each of the four GPIO
controllers in turn on both models. The gauge stayed registered
through three load/unload cycles per case. If ACPI renumbers the
controllers, the board skips motors whose supplier UID no longer
matches.
I also held the mock I2C4 controller in its remove callback during
board load and unload, 50 times each per model.

I have no physical X91F results. This does not enable X90 haptics.
The exact match excludes extra product suffixes from the whole board
entry, including the gauge. I know of no such shipping variant.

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

Maurizio Casciano (3):
  platform/x86: x86-android-tablets: Associate GPIO nodes with suppliers
  ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga Book X91
  platform/x86: x86-android-tablets: Add Yoga Book haptics

 drivers/acpi/x86/utils.c                           |   6 +
 drivers/platform/x86/x86-android-tablets/core.c    |  14 +-
 drivers/platform/x86/x86-android-tablets/dmi.c     |  12 +-
 drivers/platform/x86/x86-android-tablets/lenovo.c  | 142 +++++++++++++++++++++
 .../x86/x86-android-tablets/x86-android-tablets.h  |   2 +
 5 files changed, 167 insertions(+), 9 deletions(-)

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
