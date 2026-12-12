Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102376;
	b=NSIGnAw/PtEWVh91pmLBohtKqn8CGSJgxsq174QEnP3yXsYILV3po6Y9fFwsRFhbCl7V
	 ijnMmTLkrsiF60/9v2YEwIvQ2p1pFI6w2f8x5f7JDxqDTUD+1w6q4UAe5p2qGXOmPUm0A
	 F4VncUJWE3/MCjvaeswvbnlvtmPOD7EZJH3o8llEw7ApklOGn1FjpS92NdPjCcQEf0kOS
	 yhIjYLfH28kuGq+JC+IfVJPuBGkRttX+ZpCOOF0mgp3JE7dQOKy/WL611pw5FBDiZCw05
	 vwBbwazrifRJsD66edi5Ur+wpDAyd4ePO0xCUhfIeHdXGWOSsAxg7yVrwaBgSjMF4BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102376;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0dH76Wf0bWSmQNLBH234yv3xKkGDmMYogOQRyhk3iIk=;
	b=GZTr6e8RzkvJXZyGArTz5WHg2O0xanhNODGqxgl+b52ZJZqLjBuicPw2xYByd3Ziy62g
	 EakLSSScCEM8FKH7JAhmLH/bAH2Sat3MKL9U3Jsp70/0gJfskcX15r5Z2kFVa7JMJsfVn
	 6wRyYzbvT3w9nXokIgfPoHWaSYMQDWqDw6t9obaOFWbyws3ihN3HFGUjY0Ee41x7i/ZF2
	 /YLP2ux0m/KRRtOUflx73MbrkCHTan+QqcvJn/chJNy+jpK+Ojh5zvtEfYgcj+sZUS4/c
	 KecUx5GA1FPTzuNRaEmsWXcdmrS/zT1lxlouvgSuNyVSD+N3uiCIv28BUAUbP21Rq7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=fAbC76xI;
	arc=none smtp.remote-ip=51.250.60.161
Received: from forward101d.mail.yandex.net (forward101d.mail.yandex.net [51.250.60.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01AA606A31A;
	Sat, 12 Dec 2026 19:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=fAbC76xI
Received: from mail-nwsmtp-smtp-production-main-78 (mail-nwsmtp-smtp-production-main-78.yp-c.yandex.net)
	by forward101d.mail.yandex.net (postfix) with ESMTPS id 97E6CC00DF;
	Sat, 12 Dec 2026 22:06:03 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-78 with ESMTPSA id 06bikZcXwiE0-6VzYwo4d;
	Sat, 12 Dec 2026 22:06:02 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797102363; bh=0dH76Wf0bWSmQNLBH234yv3xKkGDmMYogOQRyhk3iIk=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=fAbC76xIxn0661FKU1jyTZk2N9Awjc5nb9eFABf9ETcZbPewds8Pj5zyFHrApRp/s
	 e5ZaNpM8h+VCE79KM/UJk8+Qi9Nd2UPNc6ecZEDn0COATshsJ+uu7bSvt6Zydrb05D
	 PLd8E1nSja6qv3ycKfZeZ5RQBGcVPu/KvzVoTx5w=
Authentication-Results: mail-nwsmtp-smtp-production-main-78; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v8 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Sat, 12 Dec 2026 22:05:56 +0300
Message-ID: <20261212190600.370177-1-denis@mfthesun.ru>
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

Changes in v8:
- Drop LED_CORE_SUSPENDRESUME and leave the keyboard EC state untouched
  during suspend/resume. Testing showed that the firmware itself preserves
  HIGH, OFF and the raw AUTO mode across s2idle.
- Update the patch 2 commit message accordingly: no driver PM callbacks
  or raw mode replay remain.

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

The v8 series has been compile-tested against pdx86/for-next and tested on
DRA-XX: basic brightness and timeout operations, queued brightness writes
before suspend, and preserving HIGH, OFF and raw AUTO across suspend/resume.

Link: https://lore.kernel.org/all/20261212180843.352993-1-denis@mfthesun.ru/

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

