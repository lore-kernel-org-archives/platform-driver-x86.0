Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069776;
	b=0JXzeCzi4BDNzUZBlQIhoD2dm+JlwV+fJT15wMG+vRpGjkJlNeJxw5bahqOduUowH5wq
	 cfPCypwe+ykbVp4n28iILgMj1qXzcVxHuRLf/DwUtWGAXLN3yTkvHobXymHF9lYunwGaH
	 ibROXnwBnlyBJS41doerms/1vWHR2fTj5afoxEds7CTsYv/wPuGrkZmwTk8fg+Gy7E9Vi
	 qHOsiU1Oyy0Zeppa4xG2YzFBK3tK68mVWAD9okRIamiS7g9NhJh4Be8QtD8NjuYGhwjna
	 i09m3lBaM0wq0vi5QmTGiqAuc1jfLS6VqKblIp4Gnomzqw79BQEQOXtrDX80ATyvWOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069776;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding;
	bh=7PteEjYmbkStWDXAE0RkEEzR8QWHA4RlAKH1qAGjEtY=;
	b=46rQCCXxgBOIgvqWbgNHkBkIv5WGxURkJ9Vvh9Wvwg9n0qukXV8Uig3ipj1hxleYDGru
	 39dehuhwlh/AxiKCsRVG0N6gFzUueua4TEUkizjNq2lWeNiIvHOiKaKYDR4xmgEmhFEh2
	 YaNc4M+kEWiUetdJCTXirJbUfy0oATnmOAkpUCMtr8oTD/CinkYqZIc5Bz0keRJdNvigB
	 uOiJH2xk7V5RzsrGzHaeVPvIq+6usLIRWqY8LH6/iCJQz5Eex7Q0sqhcdAf4jJM5ZMkgT
	 ZCMtnhcUruKQN2nlbVDS+uUji3jp6ilv6L1pXIdmxL/8sOCWR1TTP1Th/NycHYSQBPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=ssf5tEm4;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE0E606A31D
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 10:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=ssf5tEm4
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id A17D1FCE20;
	Sat, 12 Dec 2026 10:02:46 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8qX1-gsW0CgF; Sat, 12 Dec 2026 10:02:44 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 6F8ECFCE1D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797069764;
	bh=7PteEjYmbkStWDXAE0RkEEzR8QWHA4RlAKH1qAGjEtY=;
	h=Date:From:To:Cc:Subject:From;
	b=ssf5tEm4xqCzsnYr9tsNgu9dexbf6WEKSz1BCrrYi53m57/8H6SK78lhro8rpqVma
	 6iVlF3uNpFm6BAqWf54hYrR7fqywcoVmy3hFgRLFlpGYEqUldV5h6vYHKVLYIVtLP0
	 8XlwxVOW6przZo5xQaZnNnaa6vLCwsCMph6BhT/nRx6EGRLZn4u3kC9YRqG1SvdOhD
	 OwUrAB66TxqUWJdlhrQ30lEZXBh6ISL7rWC4JHLatUFE0ibj3Z4gMMhrHNCZcGya4R
	 o8IWVV799mMvaeNrLhxAD6RVPmpcdGrxdSgwIntFH6MxpNioFE8to4zwLJgtByyS/6
	 z44Xm+0VJ6dfQ==
Date: Sat, 12 Dec 2026 10:02:44 +0000
From: =?UTF-8?Q?=D0=94=D0=B5=D0=BD=D0=B8=D1=81_=D0=AF=D0=BA=D0=BE=D0=B2?=
 =?UTF-8?Q?=D0=BB=D0=B5=D0=B2?= <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>, Guenter Roeck
 <linux@roeck-us.net>, =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>,
 Fuwei Xie <12313607@mail.sustech.edu.cn>,
 platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] hwmon: honor-fmi: add DRA-XX fan support
Message-ID: <0cf34113373c343b2e68164997230b5e@vivaldi.net>
X-Sender: mfthesun@vivaldi.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

 From f9362d9a32252544e13d125f6ac2288f454fbb94 Mon Sep 17 00:00:00 2001
 From: Denis Yakovlev <mfthesun@vivaldi.net>
Date: Thu, 10 Dec 2026 09:21:46 +0300
Subject: [PATCH v4 4/4] hwmon: honor-fmi: add DRA-XX fan support

The HONOR MagicBook Pro 16 (DRA-XX) provides the same direct ACPI \GFNS
interface as the FMI-XX. Fan index is passed in byte 2 and RPM is 
returned
as a little-endian 16-bit value.

Extend the existing honor-fmi driver and its DMI table instead of adding
a second hwmon implementation to drivers/platform/x86/huawei-wmi.c. This
keeps fan monitoring in drivers/hwmon/ and preserves the honor_fmi chip
name without introducing a competing userspace ABI.

Tested on HONOR MagicBook Pro 16 DRA-XX (fan1_input and fan2_input).

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
  drivers/hwmon/Kconfig     |  4 ++--
  drivers/hwmon/honor-fmi.c | 10 ++++++++--
  2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 18c682e1a..f437673a5 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2867,11 +2867,11 @@ config SENSORS_ASUS_EC
  	  will be called asus_ec_sensors.

  config SENSORS_HONOR_FMI
-	tristate "HONOR FMI-XX fan monitor"
+	tristate "HONOR FMI-XX/DRA-XX fan monitor"
  	depends on X86 && ACPI
  	help
  	  If you say yes here, you get support for fan speed monitoring on
-	  the HONOR FMI-XX laptop through its firmware ACPI method.
+	  HONOR FMI-XX and DRA-XX laptops through the firmware ACPI method.

  	  This driver can also be built as a module. If so, the module
  	  will be called honor-fmi.
diff --git a/drivers/hwmon/honor-fmi.c b/drivers/hwmon/honor-fmi.c
index c43a736b9..0f596cb18 100644
--- a/drivers/hwmon/honor-fmi.c
+++ b/drivers/hwmon/honor-fmi.c
@@ -1,6 +1,6 @@
  // SPDX-License-Identifier: GPL-2.0-only
  /*
- * Read-only fan monitoring for the HONOR FMI-XX.
+ * Read-only fan monitoring for the HONOR FMI-XX and DRA-XX.
   *
   * The firmware-provided \GFNS ACPI method accepts a three-byte buffer.
   * Byte 2 selects fan 0 or 1. It returns a status byte followed by a
@@ -29,6 +29,12 @@ static const struct dmi_system_id 
honor_fmi_dmi_table[] = {
  			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FMI-XX"),
  		},
  	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "DRA-XX"),
+		},
+	},
  	{}
  };
  MODULE_DEVICE_TABLE(dmi, honor_fmi_dmi_table);
@@ -174,5 +180,5 @@ module_init(honor_fmi_init);
  module_exit(honor_fmi_exit);

  MODULE_AUTHOR("Nikita Dubrovskih <testname142@gmail.com>");
-MODULE_DESCRIPTION("HONOR FMI-XX fan speed monitor");
+MODULE_DESCRIPTION("HONOR FMI-XX/DRA-XX fan speed monitor");
  MODULE_LICENSE("GPL");
-- 
2.53.0

