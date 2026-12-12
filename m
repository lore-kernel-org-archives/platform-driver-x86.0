Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.174.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095837;
	b=sFRgF2XA4G61ufosTFnIEWmmNlQrDpB9IFrDcBggIE5VLSnJF1KzbXhrw7wB5SznsgYG
	 qP06sULgRWn2lSsn1guoMxhIJ7KP7OoXPTLLrpopZZ0aN42Qw5Qsah2vlyV6o77M4nlLS
	 thZVYvw7gxZcotd7SiEwlVhgl05R/PF4kgIHalJPDorFSgizpdhupneerjPDbLfziAdId
	 jk55gF1qfkEO22tt+ZFPsEN+qcTBFw7YAGO2pJazV2xxEg5ImWzc0yD6Cmgz1eVEqUpZI
	 4uXDh7lelvh0sz6q7xAgePbnoqNOhyBMBpLu84MASefdzATvKVnxHCebm6XS5mO+ysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095837;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=70G847+upNyqVvPYEA//gXWHZghrfrxx85OPzX8cUb4=;
	b=b34yrwUqDASYv/xOoTKYiFg6LL11DmTBc9BF+vJn3e1PJp73xNtdiQ1Mer4pHR5S1i3g
	 U2z4ZPYNREvZ2EZYHhe/q+jQHIRXkZqWc6C7utbyyjgg7AHprHaDJcYc8qk4vqCI5h8yk
	 EJRJigpSBEnKR40a2Q8ksQkxxhZnQAiduwy8hraye/OeOHMsodlLhymNI7P+Wo+5i0JRN
	 3alhC5f7/agO3+xB52fRP76tjqyymU+/35uCwfkP44DjNj0AlY0BcdTQD9PMBdMJ21JkK
	 xwuCcRIyvSBv/ZFuXaQShUcMlw6jC4jS2x3L3hHeiSzcx91HOC97US0YhJdla+VTTCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=c7uuDHfN;
	arc=none smtp.remote-ip=37.230.174.43
Received: from forward503a.mail.yandex.net (forward503a.mail.yandex.net [37.230.174.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D16606A31A;
	Sat, 12 Dec 2026 17:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=c7uuDHfN
Received: from mail-nwsmtp-smtp-production-main-17 (mail-nwsmtp-smtp-production-main-17.yp-c.yandex.net)
	by forward503a.mail.yandex.net (postfix) with ESMTPS id 97C8A1400C5;
	Sat, 12 Dec 2026 20:17:08 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-17 with ESMTPSA id 4HZbV4cagKo0-BCYWsddn;
	Sat, 12 Dec 2026 20:17:07 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797095828; bh=70G847+upNyqVvPYEA//gXWHZghrfrxx85OPzX8cUb4=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=c7uuDHfNXqG1UQk/TTCrv6ebeItJNecfMBDhSCqTED6iNWFuSANh+u3p0ZFbZNgnF
	 sWoDXGYYQ7x6HUBbpUQLuD0QNcmwkmrplpdvQhx113mTPgNNTbCBL0l1sO89vhZvOA
	 9LwIpa/LLkfopFf2e/4+0Sg2mXcYvjoG2/y8f8vU=
Authentication-Results: mail-nwsmtp-smtp-production-main-17; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v6 4/4] hwmon: honor-fmi: add DRA-XX fan support
Date: Sat, 12 Dec 2026 20:04:47 +0300
Message-ID: <20261212170447.339840-5-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212170447.339840-1-denis@mfthesun.ru>
References: <20261212170447.339840-1-denis@mfthesun.ru>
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

