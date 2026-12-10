Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928377;
	b=sfF73kRcQ2S4bIPFhQCTSXmIMoUzmAxsLsFx/ojstk/1fa4X+q+Sem4Vxi+fUpUpxKTh
	 ZY1zjV8qE0SxsGdOpVLK98+D343UcVibmgEO+qKLWBVPfGOSMJCedO1TeZkFBI/erkunm
	 OucYgirCIiXps41O0OotQubn1kzVyABZ9jYWXWqaFnOnjbbVDa6291UkCyhZyWAXtmOmZ
	 hRKNfHP5Idp90iaFSvKT/MDb9sMKdFTTosUzmopgcz3pcIyJb6NkudeoffVphVo0IDWUX
	 OcWkYmzfLJtM3D/OWB4tcPEOUoPFRKdhukuUbn8DyLVqKmlD4icJQfUeRx0tPax/NBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928377;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Transfer-Encoding;
	bh=k08mweGlKNrUWbciNX/KZPAmysM695xN2NeNlxaFSv8=;
	b=QDxYNId2nmP60q9VMCqSGMb1TDc5CoLA/wBEbCqcKMI1E84tRngu4TKKOOQVdc0hzibj
	 4r7nxZ8g7JweJouImMRsvfuOaTnTpJTJEOQg7qskXsBii76U0vcP6ogzf8VoyjTLfJtsN
	 yMAIF4BYmH6gzd1qLbs2hhwOCFd6BsAzco1gj6Ka+e7Q4KPSC58RBLeIXmdufV/RBjiNs
	 9EJPFpNgN1GB7z7E955RzUh43wtV6zJpOhqGplq3iCwh0dhLcsHMVNjdIInGjOT0fiHLD
	 UUOLpHZOsLdEjd2viU1yV9VM2IBY0LRUmr10uv6wV0FMvDcqrXZi8ViXySfKGpeXABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=WvCgUdJV;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3E7606A327
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 18:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3E7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=WvCgUdJV
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id BCE49FC439;
	Thu, 10 Dec 2026 18:46:00 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LhcWCJ6-wenu; Thu, 10 Dec 2026 18:45:58 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net BF37CFCE34
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1796928358;
	bh=k08mweGlKNrUWbciNX/KZPAmysM695xN2NeNlxaFSv8=;
	h=From:To:Cc:Subject:Date:From;
	b=WvCgUdJVixdjVPhLDfYiV7RAZBjQn6nU5dIPU5mtFHvwYSWay4wCN7hOhXORreK+M
	 Ahef90lFq3NnToMcQmsJveW5hEBLzSlDQd5B302NCtEvWaFXVNJtQt3tySWH8Cd0CJ
	 geN1TZZpXCULY92CPpHhDCzKtZZprKWzTofRG26y3XRKG2nKRyc5N0lF8C8qogyl++
	 Haph+nRr24i43BZZqam1+lkok5AWGnKcbb5REMutrs2HS8R4KhtyzWzilxFp8n0cbf
	 0Q3z0Ls2gcxmEIGUtURx+U/HTphpgaM01XuWuDkrn73z1LlwX6AyP1uZbF3IYDfSIv
	 qRaQoEAa4JjDA==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Thu, 10 Dec 2026 21:45:44 +0300
Message-ID: <20261210184549.20798-1-mfthesun@vivaldi.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

This series adds support for the HONOR MagicBook Pro 16 (2024, DRA-XX)
WMI/ACPI features in huawei-wmi:

1. Map EC touchpad toggle events (0x283 / 0x2a3) to KEY_TOUCHPAD_ON
   and KEY_TOUCHPAD_OFF.
2. Register the platform::kbd_backlight LED class device (\GKBM/\SKBM)
   with hardware-change notifications (0x2b1-0x2b4), suspend/resume
   handling, and the stop_timeout sysfs attribute (\GKBT/\SKBT) with
   ABI documentation.
3. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
4. Expose read-only hwmon fan speed sensors (fan1_input, fan2_input)
   via \GFNS (0x0802).
5. Register platform_profile ("huawei-wmi") via \STUB (0x0E04 / 0x0F04)
   and handle Fn+P EC events (0x2a0 / 0x2a1) via platform_profile_notify().

All patches were tested on HONOR MagicBook Pro 16 (2024, DRA-XX) and
compile-tested against pdx86/for-next.

Denis Yakovlev (5):
  platform/x86: huawei-wmi: add touchpad toggle keys
  platform/x86: huawei-wmi: add keyboard backlight LED and timeout
  platform/x86: huawei-wmi: add refresh rate toggle key
  platform/x86: huawei-wmi: add hwmon fan speed sensors
  platform/x86: huawei-wmi: add platform_profile support

 .../testing/sysfs-class-led-driver-huawei-wmi |   8 +
 drivers/platform/x86/Kconfig                  |   2 +
 drivers/platform/x86/huawei-wmi.c             | 386 ++++++++++++++++++
 3 files changed, 396 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0

