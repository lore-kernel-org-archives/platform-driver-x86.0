Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095099;
	b=JGgb+GCIhf1UffSba7KgXQHuj5MXSN9JS611c7JQuj5u+3JivKa4xCFI163XWzpjYoND
	 bqIZUARU1KMoUZflKYEViOeNNhMWUu8CiOdIKEjVb7Hei6C6Pv3gB4IrwnbgpqdLTv7ft
	 6kwfbxk3qcykygigH8/dWK7VS7o5fJU9092dYMfsloWHq4zz2WQeNAOelyACr45bCz/Xv
	 diwxsTHcCfBSzdupgtimJkkh4m30DxMJ+uDBA6ivZXY1+KsCmWclC38FX0WeURdTYTiHM
	 fEPfmYh2YBP9whvY5euaGro4TrRInnhZAA7jpTtVS+wF4pvoSF3FUsxr1AZYac2BEqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095099;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bI0oq3tGNPhYLTXboLQLOpB2hRnihmEmgh5IZvEqSSc=;
	b=GRxidP0LaGVpKp/slnchF6K8yuI426K2p0IgRAsmD07TaFhVHAoL6UvNoOjBhy63xSVJ
	 V88DiAKZIuYfL5CIew0xgEVGWLVShv7lyiyZGa+oR8U1Dyenv0AwuTHzWqWBp8BTh9R7k
	 zB5x/F0kp7NEvtHHOeh+YwEfATtwzWw6OppMJcC1KviYmEbkOVVnw9wVzk3YUw+eRcpwk
	 2N5KBkbJA66kOM4uEnL51l+GzbXpFQ7zFTyMQ/OudF1Cxma8hiCMIufVukE7Oh2/18FhA
	 4CQ3kw0HsXEE6ZGftYdBvSCpQijvt0efDt+K6gWTxGUryw4g/3RaRbJ5zxQnUaCIAfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=REOnAbtZ;
	arc=none smtp.remote-ip=51.250.60.162
Received: from forward102d.mail.yandex.net (forward102d.mail.yandex.net [51.250.60.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95AD606A31A;
	Sat, 12 Dec 2026 17:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=REOnAbtZ
Received: from mail-nwsmtp-smtp-production-main-83 (mail-nwsmtp-smtp-production-main-83.yp-c.yandex.net)
	by forward102d.mail.yandex.net (postfix) with ESMTPS id 1E75DC0075;
	Sat, 12 Dec 2026 20:04:53 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-83 with ESMTPSA id m4ZxHffYwuQ0-fOQH5Yq5;
	Sat, 12 Dec 2026 20:04:52 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797095092; bh=bI0oq3tGNPhYLTXboLQLOpB2hRnihmEmgh5IZvEqSSc=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=REOnAbtZePe5zNmtcGW87ZH8xjQJJGjMXlB49Un2YwO+OHWCnzC18qv5kocc7iZH8
	 fCRzpO+YIcLCWFpc2pIPzKPCJwZ+ifvjVlij+dsiTgjignthL1mDHZdCUmr0i5qqBc
	 Itc9ev1ylHU9fdZD4I9S9SKVj3CURKogouQUS/Wc=
Authentication-Results: mail-nwsmtp-smtp-production-main-83; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v6 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Sat, 12 Dec 2026 20:04:43 +0300
Message-ID: <20261212170447.339840-1-denis@mfthesun.ru>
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

From: Denis Yakovlev <mfthesun@vivaldi.net>

This series adds support for the HONOR MagicBook Pro 16 (2024, DRA-XX)
WMI/ACPI features in huawei-wmi and honor-fmi:

1. Map EC touchpad toggle events (0x283 / 0x2a3) to KEY_TOUCHPAD_ON
   and KEY_TOUCHPAD_OFF.
2. Register the platform::kbd_backlight LED class device (\GKBM/\SKBM)
   with hardware-change notifications (0x2b1-0x2b4) and the stop_timeout
   sysfs attribute (\GKBT/\SKBT) with ABI documentation.
3. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
4. Add DRA-XX to the existing drivers/hwmon/honor-fmi.c driver, using
   the direct ACPI \GFNS interface shared with FMI-XX.

Changes in v6:
- Use the public led_classdev_suspend() and led_classdev_resume() helpers
  instead of custom LED suspend gating and direct workqueue access.
- Snapshot the raw EC mode in the LED-off callback after earlier queued
  brightness updates, and restore it through the LED resume callback so
  modes not represented by LED brightness, such as AUTO, are preserved.

Changes in v5:
- Add DRA-XX to Documentation/hwmon/honor-fmi.rst.
- Add Nikita Dubrovskih, the honor-fmi maintainer, to Cc.
- The standalone messages sent via Vivaldi Webmail after the v4 SMTP
  rate limit are a transport error. They are not suitable for b4 or
  git am and should be disregarded. Please use this complete v5 series.

Changes in v4:
- Use a driver-owned kbd_lock and kbd_suspended flag instead of touching
  LED core suspend internals. Deferred brightness updates are flushed
  after resume so they are reconciled with the restored raw EC mode.
- Place GFNS fan support in the existing drivers/hwmon/honor-fmi.c and
  preserve the honor_fmi chip name, avoiding a competing hwmon ABI.

The platform_profile patch remains separate from this series in favor of
Fuwei Xie's v5 implementation, which has been tested on DRA-XX.

The v1 and v2 series were tested on HONOR MagicBook Pro 16 (2024, DRA-XX).
The v6 LED changes were tested on the same laptop: basic brightness and
timeout operations, queued brightness writes before suspend, and restoring
both HIGH and the raw AUTO EC mode across suspend/resume.

Link: https://lore.kernel.org/all/20261212152542.309865-1-denis@mfthesun.ru/

Denis Yakovlev (4):
  platform/x86: huawei-wmi: add touchpad toggle keys
  platform/x86: huawei-wmi: add keyboard backlight LED and timeout
  platform/x86: huawei-wmi: add refresh rate toggle key
  hwmon: honor-fmi: add DRA-XX fan support

 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 Documentation/hwmon/honor-fmi.rst             |   3 +-
 drivers/hwmon/Kconfig                         |   4 +-
 drivers/hwmon/honor-fmi.c                     |  10 +-
 drivers/platform/x86/huawei-wmi.c             | 342 +++++++++++++++++-
 5 files changed, 358 insertions(+), 13 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0

