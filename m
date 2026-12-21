Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891135;
	b=enqar/dEPCbixnAU3b5ZWvQZRwPIRA5YQJGww6q9ziB2jDuYaPhdQkfP5x+fhRjR8BJY
	 gqXXYLutg7HDhJwl3C7GX89gFvn3KfhY4wkAd0xooOZaIs7BybhrOwHjXqmmErsmJspzK
	 KGC4ADGkt44AFJa4Ivx6TaZKC2L7kdCq3XWXUdNbCOjBleJfR235MD9Lb03vWGkRZw11v
	 a1SUu/Skm9tRiV7UByMsBZK2yy1JByUujDosSNs4rUaCRCheU9pon4/bQjvn5KSrZ1Tvw
	 yyAIO7Q0TlMSJvTJZ3iXonrkwhuUEGFFIVx1xVY4bf5oUGVYxxKNzbYrkSZ9IdQQMaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K2cIZu8L99MXK6ElWorYfxX/QdNhMphhap0Je5Wdz1I=;
	b=UDlUN5OhyXCVlEiHLml+9SYmjCVHuWajbDvCqdu3fpOk9WkLQH7HxwtlCJqOdM3Yie26
	 oZt/+Co4q14gPqQkdnLvf32+v3hINugjrjkjtxWdbaD57SVQjQeTMW4Sb0apCjEakX3AG
	 r4kJuHEvnIdlwawxUVxwbnDpA6tG7d3NObQgBOtSIewZkJzKIAcLjpsGvlzCA9ZQLf84R
	 nmUp5QDCzcIDCzuoJLtHvgH4XlQJeo7yPNggdtCufDMEPTzZf77VhhpgOuE1SarwrT0D8
	 DREBqKX+iPh7yyXtt5leT/jkOZRj/qup1pKW6sCHWRUsbsgX1PKiKpEWvV2P7Fs6Y1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PJbF/Yux";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C45D606A333
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 22:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C45D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJbF/Yux
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1aefd1bf74aso159200c88.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 14:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891134; x=1798495934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K2cIZu8L99MXK6ElWorYfxX/QdNhMphhap0Je5Wdz1I=;
        b=PJbF/YuxErJVDkQXu0KQni3Fb6mK0HvbnIQXT3Q509gUYG55DigKkvFsxQIzt4jm8g
         L5Q9rSpmnHKy1s8aNayO4JAXdr+PSjZJgfd7aGyVwiNG5mcHjXHLY8pCCWrmO/HU3HSv
         JV4BDBFeLXDFggru2UGL8vh1DGFWmQfmFpQD2MLHdlgXvPo3c1bFL/lqWyZ8B4fDEcyU
         NxT9jauP8QmaESR9Uo8PHlw2ESKoJ3yNsiYdWPafmHca+AaBjcshpLTsI9kzztHXvn6h
         Pi/S7Br9WQ05cF9RRRshfQxrjZtc7F03m+C+WnCKc2P6uYb2zYCMu1JeaFkb1/HpxQv5
         8a6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891134; x=1798495934;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K2cIZu8L99MXK6ElWorYfxX/QdNhMphhap0Je5Wdz1I=;
        b=1F4Z5JGAWkaK/sPTmmqFfI8HacYncZfL8unRquYKBD9QPokJd6+iGwRAl1O39q8Ry1
         ZqmsaG2Wk5NsEt9ZS8UUFfdDPrKJ6Iyh4Id3NkjdcgXMy5IsFcK4Vl8mt8ce/hx4kt74
         /HOmwF6pRG7PNDdWz9Tr2ER55Td+xs6uNevKhL2bK5L0HXxELR50rA0d5XOz0VSFINpn
         2Z4OodkqciKVvYMV9qghlITpwHEu1i/xzGsPhaxHKwTOFJGdU7YNzLLQ2TvwBXJOsswv
         /FIHS8Wa26Qpb3UVlTGEQtdTEyoNqzlaEJcg12/IU8vJmmFHzlwjT84QBDXyZBE2E6PA
         t+Dg==
X-Forwarded-Encrypted: i=1; AL+hErHBXFHlVgS4uYyGPtPjJwGc3DrkX5sFJEj3qXis1BXgssPWmBQMD+nEclPYgt+iUL3t1QDcfMYdJ0sf3jeuZ2MwXVr4@vger.kernel.org
X-Gm-Message-State: AB4q+uFTcPJZC7m0Rd8258qDVDeNbo9TzaSF/vKkxvRul8vu8LVijAy9
	8Y7omCLoZP/E0bY8MJ9P/AX7ggrKGTpka6mTLdALOidV4ayczMTAmJdP
X-Gm-Gg: AZFdTZet2sZYZ7KnUf9APjampZ6oIVkcNNsMkFGYf7nX1u4YgUG4ErehtkOrauNzZ+L
	1IxpD1I09JkhRJs8uxrap0sgRoW3kQ15+EuUSWPk/o5yHj9PTHMLaLavf2HtqYnizL6W1yISUZS
	LCyaSt7/4qvT3VgbRKxBHl3c3LYA/eXEOxwZQTx++RA9fa58xtmJvlS8zfDyjA9eRD6jjBvjmXW
	ZXyLwRi1dcHsxFj76JqddxCCF6JE8xFjoJkHnQih0/bjHSWSh9qKdlnsV+eRXi6a9jOYXzpJJIc
	iIbZU8b/cjGReq6o5hHyK8MQMP1N9AZ7le14IvdLiqwKmTJfJ7QU96IAsimdGNN7VVEGq6yKWMb
	Tj6LUYXjIxb8otCZQ3cRfJN14+uJyI9Hz9IoDLbwr5olVIF4uF2PDCSKS2YzI09swcMsVJcWdCB
	PIg2Jmk5eLuQ12DQITi4moxvWeWOoK5toeutYS0mJzLHvi3J4GEEI8ymAnqCniGy+mlkcGCZQwv
	9AQmMsSE7rgS3akYqu1+1Ro6s70ExA5QYE2yLnN71qgsv8n7Vu5q2eyBG8kKkf8t9bWTf/DuVK9
	n6xCDtFE6wkjRZCXPMH0HyeiWJrYAdZI/vq17A+mVXtf/RS+khQyuqaxthgYnjNW3ixr3+e8QGX
	Br9UPAZvvrXGsVIp4FvOSwYBKzZ1kDzqA3EI3Wm9vA82ltBKhFsYaX1KyC8zDzxykPHNrgW+RrO
	FIl9Q=
X-Received: by 2002:a05:7022:b14e:20b0:1c5:8625:9f81 with SMTP id a92af1059eb24-1c8ae99b3f1mr1266395c88.1.1797891134160;
        Mon, 21 Dec 2026 14:12:14 -0800 (PST)
Received: from lenovo (r186-50-68-169.dialup.adsl.anteldata.net.uy. [186.50.68.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm26351677c88.12.2026.12.21.14.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:12:13 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p Gen 2
Date: Mon, 21 Dec 2026 19:10:37 -0300
Message-ID: <cover.1797890969.git.ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797215076.git.ldominguezvega@gmail.com>
References: <cover.1797215076.git.ldominguezvega@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lenovo ThinkBook 16p Gen 2 (AMD) keeps its fan and battery charge
control state in Bitland EC RAM that ACPI does not expose. This series
adds a platform driver that sets the battery charge thresholds and
creates an auxiliary device for the fans (patch 1), and a hwmon driver
that binds to it to report fan speed and duty and to switch each fan
between the EC fan curve and full speed (patch 2).

Both drivers bind only to the BIOS and EC firmware release whose EC
firmware was analysed (GXCN50WW, the final release). They share inline
EC RAM access helpers from <linux/platform_data/x86/bitland-ec.h> and no
state: each fan access is a single ec_transaction(), and only the
battery code uses the EC command mailbox, under its own lock.

Changes in v5:
- hwmon: drop <linux/mod_devicetable.h>, <linux/auxiliary_bus.h> already
  provides struct auxiliary_device_id (Uwe Kleine-König)
- platform/x86: drop the duplicated module-name paragraph from the
  BITLAND_EC Kconfig help (Sashiko review of v4)
- Add Guenter's Acked-by to the hwmon patch

Changes in v4:
- Split the hwmon support out of the platform driver into an auxiliary
  device driver in drivers/hwmon/ (Sashiko review of v1 to v3, hwmon
  subsystem policy); the platform driver now only sets the charge
  thresholds and creates the auxiliary device
- Move the EC RAM access helpers to a shared header
- Probe check now reads only the RPM high bytes, so a reading the EC is
  updating cannot fail it
- Add Documentation/hwmon/bitland-ec-hwmon.rst; linux-hwmon added to
  MAINTAINERS for the new files

Changes in v3:
- Reject an out-of-range end threshold read back from the EC before
  deriving a new start threshold from it (Sashiko review of v2)

Changes in v2:
- Clear the mailbox status byte before each command and verify the limit
  flags as well as the thresholds after setting a limit (Sashiko)
- Only clear a user limit, and verify the clear; writing only the start
  threshold without an active limit no longer touches the EC (Sashiko)
- Clamp the end threshold to 50 before deriving the start threshold, so
  end=49 gives 45/50 instead of 44/50 (Sashiko)
- Block pwm_enable writes from shutdown onwards under the hwmon lock, so
  a racing write cannot leave a fan at full speed across a reboot (Sashiko)
- Move the Makefile entry out of the WMI drivers section (Sashiko)

v4: https://lore.kernel.org/all/cover.1797215076.git.ldominguezvega@gmail.com/
v3: https://lore.kernel.org/all/20261213145730.1770845-1-ldominguezvega@gmail.com/
v2: https://lore.kernel.org/all/20261213142924.1736593-1-ldominguezvega@gmail.com/
v1: https://lore.kernel.org/all/20261213014233.901273-1-ldominguezvega@gmail.com/

Luis Felipe Domínguez Vega (2):
  platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2
  hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2

 .../admin-guide/laptops/bitland-ec.rst        |  54 +++
 Documentation/admin-guide/laptops/index.rst   |   1 +
 Documentation/hwmon/bitland-ec-hwmon.rst      |  45 ++
 Documentation/hwmon/index.rst                 |   1 +
 MAINTAINERS                                   |  11 +
 drivers/hwmon/Kconfig                         |  12 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/bitland-ec-hwmon.c              | 280 ++++++++++++
 drivers/platform/x86/Kconfig                  |  15 +
 drivers/platform/x86/Makefile                 |   3 +
 drivers/platform/x86/bitland-ec.c             | 427 ++++++++++++++++++
 include/linux/platform_data/x86/bitland-ec.h  |  42 ++
 12 files changed, 892 insertions(+)
 create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
 create mode 100644 Documentation/hwmon/bitland-ec-hwmon.rst
 create mode 100644 drivers/hwmon/bitland-ec-hwmon.c
 create mode 100644 drivers/platform/x86/bitland-ec.c
 create mode 100644 include/linux/platform_data/x86/bitland-ec.h

-- 
2.56.1

