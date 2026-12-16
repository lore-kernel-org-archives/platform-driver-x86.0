Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428551;
	b=DhtozYA6t9Pf4wrMcTU7qwPbMFHeevtM0+yFzpSljXganR42GizLn8uKnCzOMTAjmhlJ
	 5sBxXSJ6kdqWHQ1pYHbRrREBcNmsCVpKSLN4ONAqHTmuIBeVJUdYAG49jIhET9suwoTJC
	 Y9VOkGhvbyaw432VuQ3mJEy8VzShwic2Cvk3kApv+s0JhCSAq1GcWXNHk/CMeqNLOckEu
	 ehf7jnN837eFNUhwxfcoRJoTKp6mmF1KeIk/xhyWd54lpteH/plF36naS495MUuTUGpNk
	 76gOsQ6baNisRDl2rnVania41ZzWgfxSYgvl8LXqlfBfKdy5ci1EK1nuztrY7FH7tsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428551;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cz+XhX5pQsdWBZ9qTJKT+AUvsNCWUwrtvWFauAjkxUM=;
	b=vTc0TUB5YH8+NRgjOtU2tE6uteQQwPvIAjFSeCfUrUvPmsUEkbIV4rtjvFdw0ZboZNnG
	 +5D0zOAxSFk9Opz2rLzOvUXt5a05Oz2iW/HIbUo9HswaB18m//gTVK1KWrVvUWleNP6Tq
	 raNqsTzKz6RHbxSYEQDqZRRGWCos6w7p0CpD2Vdc/miFBAsqeRo9zt3L+/ZJHWfqPPDeQ
	 JcnLrJvJfi2wcGznaf4isVXsHxq9Z+3ehflLiDlNvHcVJp2JboPRubA/7q/rJaao5tl0n
	 sYSSu8TShI1+3EmCUeTtqrOlPJGQxxfDtc3lTeGpjkYDbX6yhKYDSBwZyY38Uwg0KUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=OD0OXCtK;
	arc=none smtp.remote-ip=51.250.60.163
Received: from forward103d.mail.yandex.net (forward103d.mail.yandex.net [51.250.60.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9048A606A321;
	Wed, 16 Dec 2026 13:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9048A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=OD0OXCtK
Received: from mail-nwsmtp-smtp-production-main-84 (mail-nwsmtp-smtp-production-main-84.yp-c.yandex.net)
	by forward103d.mail.yandex.net (postfix) with ESMTPS id 2CBDCC0073;
	Wed, 16 Dec 2026 16:42:18 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-84 with ESMTPSA id BgZRFiVXiiE0-Qh0QOGmF;
	Wed, 16 Dec 2026 16:42:17 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797428537; bh=cz+XhX5pQsdWBZ9qTJKT+AUvsNCWUwrtvWFauAjkxUM=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=OD0OXCtK8wuawvsupEOhPTzyyRYn3avpYkudmOIlipoNW6N7J/6c+QtsfXa9aLgsY
	 s8m/2RuYv6AWExKGwZYL5IA2ZUc04voUChAKfcBBEvQVCOTlWPg6DjWewW2QP055qu
	 aNwfPZhFctczr5k5DO53IF1TKcXia6eBD/AxtGzw=
Authentication-Results: mail-nwsmtp-smtp-production-main-84; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v10 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Wed, 16 Dec 2026 16:42:06 +0300
Message-ID: <20261216134211.61142-1-denis@mfthesun.ru>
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

1. Reorder probe and error cleanup without changing existing behavior.
2. Map EC touchpad toggle events (0x283 / 0x2a3) to KEY_TOUCHPAD_ON
   and KEY_TOUCHPAD_OFF.
3. Register the platform::kbd_backlight LED class device (\GKBM/\SKBM)
   with hardware-change notifications (0x2b1-0x2b4) and the stop_timeout
   sysfs attribute (\GKBT/\SKBT) with ABI documentation.
4. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
5. Add DRA-XX to the existing drivers/hwmon/honor-fmi.c driver, using
   the direct ACPI \GFNS interface shared with FMI-XX.

Changes in v10:
- Rebase onto pdx86/for-next (including commit 9568b9489 "platform/x86:
  huawei-wmi: Add keyboard backlight support").
- Reuse HWMI_BUF_SIZE, struct huawei_wmi.kbd_cdev and
  huawei_wmi_kbd_backlight_setup(), keeping the existing \GLIV/\SLIV
  quirk path intact alongside \GKBM/\SKBM probing.
- Cache wmi_has_guid(HWMI_METHOD_GUID) in huawei_wmi_probe() so the
  err_input unwind path stays consistent if acpi-wmi is unbound in
  parallel (Sashiko review).

Changes in v9:
- Split probe/error-cleanup rearrangement into a separate prep patch.
- Name the keyboard event range and the raw value/argument offsets.
- Use get_unaligned_le16()/put_unaligned_le16() for timeout values.
- Replace the custom timeout parser with sscanf(), preserve strict
  trailing-input validation and reject the unreachable day suffix.
- Add the required includes, remove unnecessary initializations and use
  longer brightness variable names.
- Set LED_RETAIN_AT_SHUTDOWN on platform::kbd_backlight so shutdown/unbind
  leaves the EC backlight state untouched.

Changes in v8:
- Drop LED_CORE_SUSPENDRESUME and leave the keyboard EC state untouched
  during suspend/resume. Testing showed that the firmware itself preserves
  HIGH, OFF and the raw AUTO mode across s2idle.

Changes in v7:
- Let LED core manage suspend/resume through LED_CORE_SUSPENDRESUME.
- Do not touch led_access or cached brightness from the WMI notification
  handler.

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

The v10 series has been compile-tested against pdx86/for-next. The timeout
parser passed 20 valid/invalid test cases. The unchanged PM behavior was
previously tested on DRA-XX with HIGH, OFF and raw AUTO across s2idle.

Link: https://lore.kernel.org/all/20261216053053.22756-1-denis@mfthesun.ru/

Denis Yakovlev (5):
  platform/x86: huawei-wmi: reorder probe and error cleanup
  platform/x86: huawei-wmi: add touchpad toggle keys
  platform/x86: huawei-wmi: add keyboard backlight LED and timeout
  platform/x86: huawei-wmi: add refresh rate toggle key
  hwmon: honor-fmi: add DRA-XX fan support

 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 Documentation/hwmon/honor-fmi.rst             |   3 +-
 drivers/hwmon/Kconfig                         |   4 +-
 drivers/hwmon/honor-fmi.c                     |  10 +-
 drivers/platform/x86/huawei-wmi.c             | 291 +++++++++++++++++-
 5 files changed, 300 insertions(+), 20 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0

