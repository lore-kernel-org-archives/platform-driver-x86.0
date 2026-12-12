Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089161;
	b=ls44yJcfHROojRCgymRVEnqS5Yk4GiY/zUcsYMkQDKh8NsGCMVOSj8dCOvALeopuRzDk
	 6l1JnxKm0mp+vwRIPRMXRvIaDKcg3U9TY7gRISPCnuWD9lK3phLqQ1jLUj0CuE/SlAI8U
	 cPjrf8pAN6TQsEJpLLAA3LwF2bCaKXywnQ8EWRw6wXtCjFVBJtNRQbKuz1Ba7GGGmo7PL
	 2WLrZ7VhN7Z2K2+KEpTTqg/E6YZBidCZuYWBbOTvfN5Tyu9Zk3cCp4OsFUNZSttcZburR
	 vjuh1/eS1Hkfy9U9l75nD84OyupFNnZ1MdoinsK0LpdwDuGB0J8xSt3Xq0FAsrmFttA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089161;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fmzgwcKxbGB7aPY0/yqf6rRDUS/CymaJI85qevjfSoQ=;
	b=wcNAuU+YL0n7a8WK63YsSoX5vWNjd+ARPm2WZzyQdgAj9KcbyC6W1EF65osmf7LNWcd5
	 3jn24a9QKv851JozLb7McIbOnXemjP/5xAinXHMqrhxHJKOugDA0vC8BbU5UKRCX3gkip
	 5Lao4BrxkTS3Q4dJRVD9qBhpNOd9lJ+54BdzuvS9Zg7fovk6xPAAksi+ZyyQS34Vk6KcT
	 NueCeV3En+C3RejaXHpPt71DjGIHmE+Le85v+9+K92foRwT2FWSW+7FzHDOLWBHygCAxd
	 Z2Tl+jKKh2DOOOJxFolNsJHCZ3WN/v0F9yzDqEhE03f6urbO0y0GV9w0jW1vzcY10og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=ZGFCwHoE;
	arc=none smtp.remote-ip=31.44.14.19
Received: from forward503d.mail.yandex.net (forward503d.mail.yandex.net [31.44.14.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBA1606A31A;
	Sat, 12 Dec 2026 15:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=ZGFCwHoE
Received: from mail-nwsmtp-smtp-production-main-66 (unknown)
	by forward503d.mail.yandex.net (postfix) with ESMTPS id A0D1110003B;
	Sat, 12 Dec 2026 18:25:48 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-66 with ESMTPSA id hPXnYwZXweA0-jyXQuHIX;
	Sat, 12 Dec 2026 18:25:47 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797089147; bh=fmzgwcKxbGB7aPY0/yqf6rRDUS/CymaJI85qevjfSoQ=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=ZGFCwHoEC/l55PxTUYDnCjnfaHpPf/o4lul5aACfn86YR4vp6PiZpJEDRnlw+Wjgc
	 snL7r82VwWD0+kbK8JUtSciTQ5NbSyrdbmY/11A2BIxWcLPM8QM6z9258Sch2wW8R9
	 1qMT5n/acOLykIz/dmDbSGRw2cy53EE+Y+NQAUH4=
Authentication-Results: mail-nwsmtp-smtp-production-main-66; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v5 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Sat, 12 Dec 2026 18:25:38 +0300
Message-ID: <20261212152542.309865-1-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212080021.182584-1-mfthesun@vivaldi.net>
References: <20261212080021.182584-1-mfthesun@vivaldi.net>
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
   with hardware-change notifications (0x2b1-0x2b4), suspend/resume
   handling, and the stop_timeout sysfs attribute (\GKBT/\SKBT) with
   ABI documentation.
3. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
4. Add DRA-XX to the existing drivers/hwmon/honor-fmi.c driver, using
   the direct ACPI \GFNS interface shared with FMI-XX.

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
The v5 series has been compile-tested against pdx86/for-next.

Denis Yakovlev (4):
  platform/x86: huawei-wmi: add touchpad toggle keys
  platform/x86: huawei-wmi: add keyboard backlight LED and timeout
  platform/x86: huawei-wmi: add refresh rate toggle key
  hwmon: honor-fmi: add DRA-XX fan support

 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 Documentation/hwmon/honor-fmi.rst             |   3 +-
 drivers/hwmon/Kconfig                         |   4 +-
 drivers/hwmon/honor-fmi.c                     |  10 +-
 drivers/platform/x86/huawei-wmi.c             | 344 +++++++++++++++++-
 5 files changed, 360 insertions(+), 13 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0

