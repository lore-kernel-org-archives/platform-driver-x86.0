Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399984;
	b=uoZ1Q0vY4Ok4uY9QubbBxHCI7MbpOOSUpeEKxjwDww+wSjCi265VyTLrA15yA7HwwvK3
	 X8o+9sWvZNkHI8luhfDc+/6gxF4Xc7h8wHrqmXvga2s4VGZVmJIykEGGSMdZiqk2styIp
	 MrtermquEH8l4LNFVZwfwNnOoGULi2pHkg3Z97moXEzEsWgB6t3mELWfeubhH/EJU8bKw
	 2xrqnNZnCyqpofRdcO+xSxL7vnXM0v0W4bvxyKW+QfbUp6q0H9lW/Q7IjnSDqTfI0o+3N
	 fJTfi0csiaslcNNAhR+1htHoNtXF1WuVAKR4Gt8JtbyW3l67FgMH5txy48m3xtuZG6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399984;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9wgAZoLNKYnJpjud+/5UYr3mAgLBjVNUwnppiH/qqVw=;
	b=kHIX6s3Cua9tIH7ZAvKKp+Fq1FOJttn6W3j6GVj1HOSEFNOZbJ7UXiB+ftSygRxLLQok
	 dt8l2ckxeJwAfRY90idanVPu2ov6U8qUsCfIfSTZ7BKiymPHgF26oF78sTqwCeMbbbp8U
	 0+Cmp6ToSs2bpN+GuAH/A7qI+yMpIx4JbrhEMCWrqavKOESeFn8185R1Fajac/OULD1OC
	 1EJJSHxBbXHBQgDKLnb9kphQR+LppYW2H1PBuxWY3BNvwr9elcjl1uIG0xFW9PQGNy+OC
	 7RQJdo9TAfjXV8uW1QNjZ73UEckeGUgfqRKaYo+MzJxg4/4uvpMRB6zNDG4qxEA5jCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b="XI/68IhY";
	arc=none smtp.remote-ip=93.77.172.86
Received: from forward501e.mail.yandex.net (forward501e.mail.yandex.net [93.77.172.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9CA606A31F;
	Wed, 16 Dec 2026 05:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F9CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=XI/68IhY
Received: from mail-nwsmtp-smtp-production-main-26 (mail-nwsmtp-smtp-production-main-26.yp-c.yandex.net)
	by forward501e.mail.yandex.net (postfix) with ESMTPS id 23237C00ED;
	Wed, 16 Dec 2026 08:46:22 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-26 with ESMTPSA id JkRSe7OX0a60-A5zor2lj;
	Wed, 16 Dec 2026 08:46:21 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797399981; bh=9wgAZoLNKYnJpjud+/5UYr3mAgLBjVNUwnppiH/qqVw=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=XI/68IhYXNJvaxT5vznikFfAVaHFbFuTpfp/F/ffdBRSefB9GtLl/HvbzMyUHkmiP
	 K2T3mAA1yrvTu9mpXK//UDzsWf2DnKXL20ViJNktUuXjonXiKHcl+qttghQdFXgFhn
	 V90h+xFK7h7Mi600Mr81srzQQXtt2o4D9ZXsOTQc=
Authentication-Results: mail-nwsmtp-smtp-production-main-26; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v9 5/5] hwmon: honor-fmi: add DRA-XX fan support
Date: Wed, 16 Dec 2026 08:30:53 +0300
Message-ID: <20261216053053.22756-6-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216053053.22756-1-denis@mfthesun.ru>
References: <20261216053053.22756-1-denis@mfthesun.ru>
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

The HONOR MagicBook Pro 16 (DRA-XX) provides the same direct ACPI \GFNS
interface as the FMI-XX. Fan index is passed in byte 2 and RPM is returned
as a little-endian 16-bit value.

Extend the existing honor-fmi driver and its DMI table instead of adding
a second hwmon implementation to drivers/platform/x86/huawei-wmi.c. This
keeps fan monitoring in drivers/hwmon/ and preserves the honor_fmi chip
name without introducing a competing userspace ABI.

Tested on HONOR MagicBook Pro 16 DRA-XX (fan1_input and fan2_input).

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
Acked-by: Guenter Roeck <linux@roeck-us.net>
---
 Documentation/hwmon/honor-fmi.rst |  3 ++-
 drivers/hwmon/Kconfig             |  4 ++--
 drivers/hwmon/honor-fmi.c         | 10 ++++++++--
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/Documentation/hwmon/honor-fmi.rst b/Documentation/hwmon/honor-fmi.rst
index a42a1dd53..ca4f5b355 100644
--- a/Documentation/hwmon/honor-fmi.rst
+++ b/Documentation/hwmon/honor-fmi.rst
@@ -6,13 +6,14 @@ Kernel driver honor-fmi
 Supported systems:
 
   * HONOR FMI-XX
+  * HONOR DRA-XX
 
 Author: Nikita Dubrovskih <testname142@gmail.com>
 
 Description
 -----------
 
-The driver provides read-only monitoring of the fan speed on the HONOR FMI-XX.
+The driver provides read-only monitoring of the fan speed on the HONOR FMI-XX and DRA-XX.
 The system firmware implements a ``GFNS`` ACPI method which returns the speed
 of one of two firmware fan channels in RPM. Embedded Controller access and
 serialization are handled by the firmware method.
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
@@ -29,6 +29,12 @@ static const struct dmi_system_id honor_fmi_dmi_table[] = {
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

