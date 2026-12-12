Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062436;
	b=LKcOc9gQzWWubdVDYTNI3uZRGmptaa7bql5+6BsMT7fWQkRwAzabsbssLHkFvdxkAg3P
	 t8+4zt6rmFziAggxt3ALjFS17KSQGYYYssng4Eg23EzdfiZyii72xaJvYpsZkaaznUCIw
	 aFSg2woSEB7p4//dJwPg5ZqX6V82EC9aCfXm37R54UdvVii/2z1xx2c0b74McHOhS2lzM
	 C4lkYoW4+s0ocqR7aq+ePaPD8FGxmZ5lxIEETCVzqLHbwE4Ug0SZHBQZnlmS5oEMOGsEM
	 hVL6WBZ99t4rs2xBrL+7pWd8vB1Ev8153n911XtHCGyPAOGjB+rbXKjs5z6xC5PfOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062436;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=J9TUkbtuA0EMyOII+XAIaHkdgv3hmGOAPS4RImJdCpQ=;
	b=eh1KKKomy73JxA/jpqp0U6xLVC4x9PjrXWD2M1ookv+HbizTL+D2KG9hhaYyvfhhugYp
	 Fcq+KXtsXRUbxt+2zFLTPvMcZxhKv5TtpJEO2ndx4HX69QB+Vg+FSxmx+pjLsWcmU4XUM
	 PadTRNlcRTvKZ5VPBXnOEXOMXPPsL1zlVT4sVqA8jJIX3spmsA5ZW/n92mRZTDNOavfAj
	 amSoOs49uLoFo+lB9dadIjYWYJuvDFxhtpq20itTZttpv/i8t6YyRUsHIfcqs6Bl6zTKo
	 scxLERr5ONUE3L4QrNc85sCsoE13xL3wjSs5u5560sssgOGcySVcA/KH/9DEUtwze7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=qoiAqkAf;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16685606A32C
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 08:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16685606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=qoiAqkAf
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 11F8CFC314;
	Sat, 12 Dec 2026 08:00:26 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hcnrWYDQ6Bl0; Sat, 12 Dec 2026 08:00:23 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net DBD97FC324
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797062423;
	bh=J9TUkbtuA0EMyOII+XAIaHkdgv3hmGOAPS4RImJdCpQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qoiAqkAfSFshSEGI1BLw5mruz3ejfwaGjrbfWa5dgLvemTD7dR1hgFdkiAf1OGV+n
	 VLPup2o4lqh5GFH86R+h9K5gBbgZ6EUPAJSa8ntC20kJBNUTAC7V7myT7hh5Y8su7o
	 8FaBzuIXPg9YxFABLUSn3q37mIjdelMkgRfR/eOGxbY+43GE1IEbSrnxAYTxs3qqSH
	 /nmv1fFRPFCr2k8iiuW79fQN2FOzL18jTME2afTHKnCy25HeuCk0+dUiPqBaxFosjp
	 69hS3bfnKdtt1ZpXRHRaWaLYqeGQT/vrNbr76hrltjIWzHVITL4gSIJUscjMiyuR0f
	 vmCw0JS9UpWzA==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v4 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Sat, 12 Dec 2026 11:00:17 +0300
Message-ID: <20261212080021.182584-1-mfthesun@vivaldi.net>
In-Reply-To: <20261211223404.113450-1-mfthesun@vivaldi.net>
References: <20261211223404.113450-1-mfthesun@vivaldi.net>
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
WMI/ACPI features in huawei-wmi and honor-fmi:

1. Map EC touchpad toggle events (0x283 / 0x2a3) to KEY_TOUCHPAD_ON
   and KEY_TOUCHPAD_OFF.
2. Register the platform::kbd_backlight LED class device (\GKBM/\SKBM)
   with hardware-change notifications (0x2b1-0x2b4), suspend/resume
   handling, and the stop_timeout sysfs attribute (\GKBT/\SKBT) with
   ABI documentation.
3. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
4. Add DRA-XX to the existing drivers/hwmon/honor-fmi.c driver, using
   the direct ACPI \GFNS interface shared with FMI-XX.

Changes in v4:
- Use a driver-owned kbd_lock and kbd_suspended flag instead of touching
  LED core suspend internals. Deferred brightness updates are flushed
  after resume so they are reconciled with the restored raw EC mode.
- Place GFNS fan support in the existing drivers/hwmon/honor-fmi.c and
  preserve the honor_fmi chip name, avoiding a competing hwmon ABI.

The platform_profile patch remains separate from this series in favor of
Fuwei Xie's v5 implementation, which has been tested on DRA-XX.

The v1 and v2 series were tested on HONOR MagicBook Pro 16 (2024, DRA-XX).
The v4 series has been compile-tested against pdx86/for-next.

Denis Yakovlev (4):
  platform/x86: huawei-wmi: add touchpad toggle keys
  platform/x86: huawei-wmi: add keyboard backlight LED and timeout
  platform/x86: huawei-wmi: add refresh rate toggle key
  hwmon: honor-fmi: add DRA-XX fan support

 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 drivers/hwmon/Kconfig                         |   4 +-
 drivers/hwmon/honor-fmi.c                     |  10 +-
 drivers/platform/x86/huawei-wmi.c             | 344 +++++++++++++++++-
 4 files changed, 358 insertions(+), 12 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0

