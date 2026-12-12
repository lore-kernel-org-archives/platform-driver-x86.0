Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098940;
	b=5UToSGUh+xagqq6lb5Opm6fSWgZEA7fdi4POZiRjuMicxBYh93DxF5kMO8gD09447JLd
	 WnDzoJACIkfYX6+fWHZsPTCHdTR05gyIuTRGv9242j9OhwBn+GlcJbrdg5rfIzaObm1TP
	 CHjz46gV/qozNLu6DpHyX8NwOfBjkq5wCOCaFy0FJXFlliSEBDqnS44rxf2K39ku0GJoc
	 POt+2dVe4GO6yW1pzwX0vP+i3IozHSAGDL9QwiEb5M2jzwUaMSUc/4S9n3sIVGgw6ORb1
	 tebD+0mvwrr2wIx1nkX0Cmy1s3wzWs/b3RTVPnmJReC6uWFIqBQ1sMARECJYgdkRT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098940;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r9EA29xyUJoIRRpXuwHP5WcT+lyUdHOvGf3sy3RBoaQ=;
	b=bKqWwAWgK96CHqU7T3LcLgvmhU7zt2LV41C/nL5ab4BvBgQC8nfM7a45QqvPb8GtB0k0
	 o2w9q9GvtegcU5DP2FH99p1l6EAVNjcFbt7J3xQBf6rfbHHQlxXVg/EGJmKzHn1YIPHJX
	 6APyfJ/yhIwghGm6YH9lDd7Eky2UlL+wYrCTmGFyOuXV+3qouA73APaCl6wfboZxcYeY7
	 hK+22YCLz4U0PWvVjzgCv9veIweZ2VscCqxeF/b/BY8iMn+fHn32i1YmxAyhxb2Bo+9Wq
	 0BK1DS7iZgXvdp/DP5qGmzF0d32yzl0KFkjxGd1CgrHpj/V2sL5Y/wz4dFa8bsqezzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b="qmdd6/hC";
	arc=none smtp.remote-ip=51.250.124.97
Received: from forward101a.mail.yandex.net (forward101a.mail.yandex.net [51.250.124.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5280606A31A;
	Sat, 12 Dec 2026 18:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5280606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=qmdd6/hC
Received: from mail-nwsmtp-smtp-production-main-13 (mail-nwsmtp-smtp-production-main-13.yp-c.yandex.net)
	by forward101a.mail.yandex.net (postfix) with ESMTPS id 93EA680D98;
	Sat, 12 Dec 2026 21:08:49 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-13 with ESMTPSA id h8aKVrcZoW20-ntYjkBC0;
	Sat, 12 Dec 2026 21:08:48 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797098929; bh=r9EA29xyUJoIRRpXuwHP5WcT+lyUdHOvGf3sy3RBoaQ=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=qmdd6/hCQ6Iw47rxoS/0U6xz2+MUwVzXHrCBJagabtDcqHm8WZ2aucsRhP+NBzWv/
	 vVIwBfpIRBOXzOFz4oiivG4yKAZmbtW+9/wRxj4jJkUdIypxwYToGW4ccBLdcwHlGq
	 S9e0PEymk21Xj0D18xSVNYA7BUZLXcKlmM/5tc/g=
Authentication-Results: mail-nwsmtp-smtp-production-main-13; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v7 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Sat, 12 Dec 2026 21:08:39 +0300
Message-ID: <20261212180843.352993-1-denis@mfthesun.ru>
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

Changes in v7:
- Set LED_CORE_SUSPENDRESUME and let LED core manage the complete
  suspend/resume sequence, including deferred brightness work and timers.
- Remove the driver-owned PM state and raw EC mode replay. The AUTO/ALS
  interface is outside this upstream series.
- Do not touch led_access or the cached kbd_cdev.brightness from the WMI
  notification handler; emit only the hardware-change notification.

Changes in v6:
- Use the public led_classdev_suspend() and led_classdev_resume() helpers
  instead of direct workqueue access.
- Preserve the raw EC mode through the LED brightness callback.

Changes in v5:
- Add DRA-XX to Documentation/hwmon/honor-fmi.rst.
- Add Nikita Dubrovskih, the honor-fmi maintainer, to Cc.
- Replace the malformed standalone Webmail messages with a complete series
  sent using git send-email.

Changes in v4:
- Move GFNS fan support to the existing drivers/hwmon/honor-fmi.c and
  preserve the honor_fmi chip name, avoiding a competing hwmon ABI.

The platform_profile patch remains separate from this series in favor of
Fuwei Xie's v5 implementation, which has been tested on DRA-XX.

The v7 series has been compile-tested against pdx86/for-next and tested on
DRA-XX: basic brightness and timeout operations, queued brightness writes
before suspend, and restoring both HIGH and OFF across suspend/resume.

Link: https://lore.kernel.org/all/20261212170447.339840-1-denis@mfthesun.ru/

Denis Yakovlev (4):
  platform/x86: huawei-wmi: add touchpad toggle keys
  platform/x86: huawei-wmi: add keyboard backlight LED and timeout
  platform/x86: huawei-wmi: add refresh rate toggle key
  hwmon: honor-fmi: add DRA-XX fan support

 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 Documentation/hwmon/honor-fmi.rst             |   3 +-
 drivers/hwmon/Kconfig                         |   4 +-
 drivers/hwmon/honor-fmi.c                     |  10 +-
 drivers/platform/x86/huawei-wmi.c             | 284 +++++++++++++++++-
 5 files changed, 300 insertions(+), 13 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0

