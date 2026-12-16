Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399070;
	b=FhV+86BZzWLu8/5i0kqM4cYMa9LAXKBKQEpbvEg3YDUSbKum+fVnivT1I7EzPBH1UHhU
	 VhNt8MNBbq27kc734FZhvgtHGQp4oP2ImGu7L5oKKvQTKc5gWXhdsgxwfqgst0XodlEkJ
	 LSRSbUEgyU1J0UkM/bANU55jGqZDpJszqDqHKrIdKeQMbKMGyCrUzu6CqsSEYl8fw29o7
	 R2rWdzggKtmx1XXnEh8sjFfQmrj2/E7AM6jD/xJ1KagveicU9aFimubhKvQdCqeaxUG5o
	 HwGMJCQgUngkhGYPwBPM21xNB+L/EYnjbqXTPeEEltoik+LCOzkXFDaisAY/L5yghrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399070;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wI4d9AKqv6ka8a+DZ5Zlo1knHZplCNllnS5NLANi0KE=;
	b=1GXuuH1O1cBWg/sWhvy2pC7Dw8wwEe2rZzgLPsLHlzxN5h9hm3CdmLJGxAIE/vuV+XCr
	 gsIrXFIrxxCwbee+zQzgn/psLFVfaSu/yBYd8BcnEeQg2csCIpbCCJegDbaKb3vHchgcX
	 z0A+cczdDacB32KnOlWeW6DJTfjJFAPq5hCRfAYCF1ZXA57xkiNWfecnHR0wB/G6cvRHN
	 gV3ES647AEpIgmxha8FvhlojtFgLEY3wqDZibAk8mzDYcEhtUwMNgstEmkYLPI3aiHpAo
	 rXocUKShGK5gZ/f05Hwmy44r2i5zxe25GHZRYJguP7JKLkMC72wu6+8sPY5K61apRlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b="iq/ZIWfF";
	arc=none smtp.remote-ip=51.250.124.100
Received: from forward104a.mail.yandex.net (forward104a.mail.yandex.net [51.250.124.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E9A606A31D;
	Wed, 16 Dec 2026 05:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=iq/ZIWfF
Received: from mail-nwsmtp-smtp-production-main-67 (mail-nwsmtp-smtp-production-main-67.yp-c.yandex.net)
	by forward104a.mail.yandex.net (postfix) with ESMTPS id 024D6100490;
	Wed, 16 Dec 2026 08:30:58 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-67 with ESMTPSA id rURVqeNd4Cg0-jd4S4lDC;
	Wed, 16 Dec 2026 08:30:57 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797399057; bh=wI4d9AKqv6ka8a+DZ5Zlo1knHZplCNllnS5NLANi0KE=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=iq/ZIWfF5G7unRjsUl88DujwaV9Lljv9R4ujwNJ6t2sg9vf5WiIcG8Lk/DcBDFpZ2
	 qLMTlWO9DdXV/9+hGGx2aQNcNbjQhP8wCbBQClzdAESXJLct0G/t3kNzTnXoKLHZmW
	 lfxWrgWX2VAR1UO+X4w9XyXe+4Czv8iB9ODpPvFE=
Authentication-Results: mail-nwsmtp-smtp-production-main-67; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v9 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Wed, 16 Dec 2026 08:30:48 +0300
Message-ID: <20261216053053.22756-1-denis@mfthesun.ru>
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

The v9 series has been compile-tested against pdx86/for-next. The timeout
parser passed 20 valid/invalid test cases. The unchanged PM behavior was
previously tested on DRA-XX with HIGH, OFF and raw AUTO across s2idle.

Link: https://lore.kernel.org/all/20261212190600.370177-1-denis@mfthesun.ru/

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
 drivers/platform/x86/huawei-wmi.c             | 277 +++++++++++++++++-
 5 files changed, 293 insertions(+), 13 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0

