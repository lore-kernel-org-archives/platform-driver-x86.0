Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891142;
	b=EAHkcTG4MxBZYoKTaxUvpVxL7xSLDKlOUSATWMZ65NzUMIs210F3/cWxhtmC4DWfCjs4
	 4ADPkHfwiD9T65xB4TU+PFkOp6cYcActuUoPkmiCbtU+QKUsqGarsZJOBRAplmUIXLpIb
	 AULqpIF6FamA3PR4OTJ1Hwf+M5TAlPueew3sMJC4+eQ7sSX7q2nhVQlUXBUJVktJ2Qi95
	 x3xYS85Y2ztFDtPEtGb2XaOEDJYjqagiuMWlWLYXSVU2IYB2TmM9NkCn6sl38JLae5N2c
	 SuI6e+gsk0sAwLUUuVW7z4ZFNrnb5p8mKnT4jf7Cc1bCchYfCvO7nFCj9U0h3jFu8OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lw5FGh1v5GZMB3ywXzbxkwfsdfLa1hQGrKPI4AnoFY0=;
	b=ORrtpd5Yf5x3BXkfFC+GqfrnQ900NpLf/2E/e8vzVJDYPBdEO3NUZbh+I09lCz0E7k7o
	 hnhHWjIpaq/UoeWdeoW9XwmkEOy6zn21U08E+E5eDN+WEqxHh7BphnHAvsdh25tEsc6ie
	 j19cdXzRpOBoM3JNKKRLiflt7PsEed9tdUCohhV+KpduhULlbbL4gnRE5sphsmp9HbyHs
	 Mw1mbuELIh9hpGZ9yITPJsrytAOu1EPc6ME/KpOW4gW4MqIqRNRlsplt4bwKbUpg2Ha3S
	 J678zKxZjrFdgEgLvNxTSnlOMOQOFHbYW7OIbVRrowrERc8LSDzWtEUwfsED23U0kng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A5USSlqb;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51D4606A683
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 22:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51D4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A5USSlqb
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so132492c88.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 14:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891140; x=1798495940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lw5FGh1v5GZMB3ywXzbxkwfsdfLa1hQGrKPI4AnoFY0=;
        b=A5USSlqbx3kmwWWcQq0YDI7SQPTS38hL4nLyrSBpNJrQeZiKGG0KVdzFwWHWyRWKxF
         VRqYavZDZfmKcqcxEZSaXfHYPQ2ViEUR96D7L+QTdQKznmwfRyT4Db1aH1cayL7wcyan
         K7HzmooHF0x+i3oipjHx68whh6mAKKy5sHvcGF5P9iiBPGykDfNp/uuu6ZFmOW5U618K
         Je0fZmI4rua2y/e7YY9DnuGvuYzHDM0/2IBthLg5D0ZddrtNE/2cdqZBFP3FpZOURx9O
         2IBV9isOSnPUphP4bH15Ygr2YVaGp7DMmVUH6zVYGdyvaza0twL4OgSKDW6srniXcGkc
         RCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891140; x=1798495940;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lw5FGh1v5GZMB3ywXzbxkwfsdfLa1hQGrKPI4AnoFY0=;
        b=anNEJOZE6504ole138NM5Ob6T6Aqkzrvs7YZ/BC1zDnh+AlqvHGUNfUW7TJGa5q1BZ
         vDriQ4R8CMc/7/+Not+LyClCOHQt3EN1ft3d5VST/BORMko+d0VuJpCjAVQOivT2LuNq
         QjjoPbvfFKmaz6+0b5uhyhitoVFvV3jypE6XSIymyDiIqMfmmm5qcTpf3/zaUosZql5U
         T1yjDLqbLfenfgnlzJ1BPGlLqUr4IpAKPIfUtoqThNZ15nmqqqkQEdl2dygyU/K/EUog
         r0UCSdVPPTDJvxc4mVlAsGHdnSOgplJJ6cHxwWUXO7vhKyz/7cbxe5haFiLmbBuBA54m
         x5Tg==
X-Forwarded-Encrypted: i=1; AL+hErEVtkYUKDsiSDkONXuzk02JDDwSQj8eOC+X52NJiNw7Dif8jq6rmnLlVW4Vh7dCqWGM9tRANZHgSpMUGFdcoviAotYF@vger.kernel.org
X-Gm-Message-State: AB4q+uHc7h9DCMSbm9lOMy/DWGjcE5RbpaETZUA8WmdQD2BVMNg/Qtgc
	hOvEYaK/2X1eCswUIdUo+zozY7aW1OHXMXGVk8URnmneGGbk9295Wsbm
X-Gm-Gg: AZFdTZePgzjLsWp6Wg4jRNnP+fDeVtqIzTzk0Ib+R9EU6Hcec1Bb0gj3gDMhMnfQHxh
	zHdP7aVNjX1bLGkPbY7KNM+7ZV52tF3BKxHTk8zc8obqyiywTbTYl/9/FzW5ALVUNgp5MULs73B
	wixnFqmWJAUWC/r2sdiTjNQYj/Siz99MpLmm5DYHPCLUChtvRmuC/Xf//2UIBdr2ke6O1k1t+7h
	W9EOCTVjtaFnb3ttmLJxd3US7xdabxFAt50ywAi2uhtJea/TioHVIkWpriRKd5kf8Ks/bdfN/Dj
	1UDA77HTPmMe2byfDe6ncgPikfn+lCu3f+55aI0Hxq7JmDR5bZGPl3sBEHEUig3EdTSgPW/UjeV
	52am5ro0uq43wgg6NmfCF3eYe1nt4g44nhP5AZK7cDj6fLHybXwu294tSS4JCzzPHQfsjKBBjAY
	CWsMNIX/OuskqXcjZkBiRLiTdJOj3Tx8svFyik041q+2e1Ra9sjSs/briyzc9SOfMqN2N+bvJyS
	dp3aq2kwIYS2i0KcmcVIgV+K7nDGMtzkFS+4wYUoU1IvHmzNUCOKTrH1Fnbq4s7Ia7FOZyf/IH2
	vMpyGHgHErLDUmVuvr9HwJoinz8gpJRRtPxEMAKNoeF0w8iALSVh5XfUYW0bwsm6KgcHlWxARVw
	Fz/xJ++9UMi9WMzv1KyRgiXkXhZ8Ayc4kz/UbRhCIGQKHlfQrYYSL9a62/w==
X-Received: by 2002:a05:701a:cbd9:20b0:1b5:43d8:b82a with SMTP id a92af1059eb24-1c14e409e40mr8334924c88.9.1797891139779;
        Mon, 21 Dec 2026 14:12:19 -0800 (PST)
Received: from lenovo (r186-50-68-169.dialup.adsl.anteldata.net.uy. [186.50.68.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm26351677c88.12.2026.12.21.14.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:12:19 -0800 (PST)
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
Subject: [PATCH v5 2/2] hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2
Date: Mon, 21 Dec 2026 19:10:39 -0300
Message-ID: <7bc26d4b15636f618d273a0e50b1b52b216af8cd.1797890969.git.ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797890969.git.ldominguezvega@gmail.com>
References: <cover.1797215076.git.ldominguezvega@gmail.com> <cover.1797890969.git.ldominguezvega@gmail.com>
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

Add a hwmon driver for the two fans of the Bitland embedded controller
on the Lenovo ThinkBook 16p Gen 2 (AMD). It binds to the bitland_ec.fan
auxiliary device that the bitland-ec platform driver creates only on the
BIOS and EC firmware release whose EC firmware was analysed, and uses
the EC RAM helpers from <linux/platform_data/x86/bitland-ec.h>:

 - fan[1-2]_input reports the fan speed in RPM (EC RAM 0x8830/0x8832,
   big-endian, clamped at 4000 by the firmware). The EC updates the two
   bytes separately, so the reading is retried until the high byte is
   stable.
 - pwm[1-2] reports the current duty (0x1805/0x1804) scaled by the PWM
   cycle (0x1841) to 0-255.
 - pwm[1-2]_enable switches each fan between the EC fan curve (2) and
   full speed (0) through the duty overrides at 0x883E/0x883F. A lower
   manual duty is deliberately not offered: once an override is set,
   the EC firmware has no thermal fallback and only sleep or power-off
   clears it. Suspend, shutdown and unbinding return both fans to the
   EC curve; from shutdown onwards further writes are refused under the
   hwmon lock, so a racing write cannot leave a fan at full speed across
   a reboot.

Tested on a ThinkBook 16p G2 ACH (20YM) with BIOS GXCN50WW: switching a
fan to full speed raises its duty to 255 and its reading to the
firmware's 4000 RPM cap, and switching back returns it to the EC curve;
values other than 0 and 2 are rejected; unloading this driver, or the
platform driver while this one is bound, returns a fan at full speed to
the EC curve, and the driver rebinds when the platform driver is loaded
again. The suspend and shutdown fan reset was not tested on hardware.
Built with W=1 and checked with sparse and checkpatch --strict.

Tool use: this driver and changelog were produced by an AI coding
assistant, Claude Opus 5.5 through Claude Code, working interactively
with the submitter, who directed the work, ran every hardware test
above, reviewed the code and is responsible for it. Its code was moved
out of the platform driver of earlier versions, which Claude Fable 5.2
reviewed for correctness and security (its findings on suspend and
shutdown handling are addressed here).

Acked-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>
---
 Documentation/hwmon/bitland-ec-hwmon.rst |  45 ++++
 Documentation/hwmon/index.rst            |   1 +
 MAINTAINERS                              |   3 +
 drivers/hwmon/Kconfig                    |  12 +
 drivers/hwmon/Makefile                   |   1 +
 drivers/hwmon/bitland-ec-hwmon.c         | 280 +++++++++++++++++++++++
 6 files changed, 342 insertions(+)
 create mode 100644 Documentation/hwmon/bitland-ec-hwmon.rst
 create mode 100644 drivers/hwmon/bitland-ec-hwmon.c

diff --git a/Documentation/hwmon/bitland-ec-hwmon.rst b/Documentation/hwmon/bitland-ec-hwmon.rst
new file mode 100644
index 0000000000..0088702335
--- /dev/null
+++ b/Documentation/hwmon/bitland-ec-hwmon.rst
@@ -0,0 +1,45 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Kernel driver bitland-ec-hwmon
+==============================
+
+Supported systems:
+
+  * Lenovo ThinkBook 16p Gen 2 (AMD, "ThinkBook 16p G2 ACH") with BIOS
+    GXCN50WW (EC firmware release 1.50)
+
+Author: Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>
+
+Description
+-----------
+
+This driver reports the two fans of the Bitland embedded controller found
+on the Lenovo ThinkBook 16p Gen 2, and can switch each fan between the EC
+fan curve and full speed. It binds to the auxiliary device created by the
+``bitland-ec`` platform driver, which only creates it on the BIOS and EC
+firmware release listed above; see
+Documentation/admin-guide/laptops/bitland-ec.rst.
+
+The fan state lives in EC RAM outside the ACPI EC address space and is read
+and written through vendor EC commands. The EC firmware has no thermal
+fallback once a manual duty override is set, so the driver only offers full
+speed or the EC curve, never a lower manual duty.
+
+Sysfs entries
+-------------
+
+The hwmon device is named ``bitland_ec``.
+
+======================= ==== ================================================
+fan[1-2]_input          RO   Fan speed in RPM. The EC firmware clamps the
+                             reading at 4000 RPM, so any higher speed reads
+                             as 4000.
+pwm[1-2]                RO   Current PWM duty, 0-255.
+pwm[1-2]_enable         RW   ``2``: the EC fan curve drives the fan
+                             (default). ``0``: full speed. No other value is
+                             accepted.
+======================= ==== ================================================
+
+After switching back to ``2`` the EC lowers the duty one step at a time,
+which takes about 40 seconds. Suspend, shutdown and unloading the driver
+return both fans to the EC curve; set ``0`` again after resume if needed.
diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index 199ca79621..11fe0ee8d8 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -55,6 +55,7 @@ Hardware Monitoring Kernel Drivers
    axiado-tsadc
    bcm54140
    bel-pfe
+   bitland-ec-hwmon
    bpa-rs600
    cgbc-hwmon
    chipcap2
diff --git a/MAINTAINERS b/MAINTAINERS
index b0692b9214..92d718bc93 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4784,8 +4784,11 @@ F:	block/bfq-*
 BITLAND EC DRIVER
 M:	Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
+L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	Documentation/admin-guide/laptops/bitland-ec.rst
+F:	Documentation/hwmon/bitland-ec-hwmon.rst
+F:	drivers/hwmon/bitland-ec-hwmon.c
 F:	drivers/platform/x86/bitland-ec.c
 F:	include/linux/platform_data/x86/bitland-ec.h
 
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 18c682e1a4..def84ea4ae 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2866,6 +2866,18 @@ config SENSORS_ASUS_EC
 	  This driver can also be built as a module. If so, the module
 	  will be called asus_ec_sensors.
 
+config SENSORS_BITLAND_EC
+	tristate "Bitland EC fans on the Lenovo ThinkBook 16p Gen 2"
+	depends on BITLAND_EC
+	help
+	  If you say yes here you get fan speed and PWM duty monitoring,
+	  and switching each fan between full speed and the EC fan curve,
+	  for the Bitland embedded controller of the Lenovo ThinkBook 16p
+	  Gen 2 (AMD).
+
+	  This driver can also be built as a module. If so, the module
+	  will be called bitland-ec-hwmon.
+
 config SENSORS_HONOR_FMI
 	tristate "HONOR FMI-XX fan monitor"
 	depends on X86 && ACPI
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index d4c345ed72..6fb8ea28c0 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -11,6 +11,7 @@ obj-$(CONFIG_SENSORS_ACPI_POWER) += acpi_power_meter.o
 obj-$(CONFIG_SENSORS_ATK0110)	+= asus_atk0110.o
 obj-$(CONFIG_SENSORS_ASUS_EC)	+= asus-ec-sensors.o
 obj-$(CONFIG_SENSORS_ASUS_WMI)	+= asus_wmi_sensors.o
+obj-$(CONFIG_SENSORS_BITLAND_EC)	+= bitland-ec-hwmon.o
 obj-$(CONFIG_SENSORS_HONOR_FMI)	+= honor-fmi.o
 obj-$(CONFIG_SENSORS_HP_WMI)	+= hp-wmi-sensors.o
 
diff --git a/drivers/hwmon/bitland-ec-hwmon.c b/drivers/hwmon/bitland-ec-hwmon.c
new file mode 100644
index 0000000000..6fb0e35d4c
--- /dev/null
+++ b/drivers/hwmon/bitland-ec-hwmon.c
@@ -0,0 +1,280 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Fan monitoring and full-speed control for the Bitland embedded controller
+ * of the Lenovo ThinkBook 16p Gen 2
+ *
+ * Binds to the auxiliary device created by the bitland-ec platform driver,
+ * which only creates it on the machine and EC firmware analysed.
+ *
+ * EC RAM:
+ *   0x8830-31 / 0x8832-33  fan 1 / fan 2 speed in RPM, big-endian. The
+ *                          firmware clamps the reading at 4000.
+ *   0x883E / 0x883F        fan 1 / fan 2 duty override. 0 selects the EC
+ *                          fan curve; any other value makes the EC drive
+ *                          the PWM at min(value, cycle).
+ *   0x1805 / 0x1804        fan 1 / fan 2 PWM duty, 0x1841 PWM cycle.
+ *
+ * Only full speed (0xFF) or the EC curve (0x00) is ever written to the
+ * overrides. A lower manual duty is deliberately not supported: once an
+ * override is set the EC firmware has no thermal fallback, and only sleep
+ * or power-off clears it.
+ */
+
+#include <linux/array_size.h>
+#include <linux/auxiliary_bus.h>
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/hwmon.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/platform_data/x86/bitland-ec.h>
+#include <linux/pm.h>
+#include <linux/types.h>
+
+#define BITLAND_EC_FAN_OVERRIDE_FULL	0xFF
+#define BITLAND_EC_FAN_OVERRIDE_AUTO	0x00
+#define BITLAND_EC_PWM_ENABLE_FULL	0
+#define BITLAND_EC_PWM_ENABLE_AUTO	2
+#define BITLAND_EC_PWM_CYCLE		0x1841
+
+static const u16 bitland_ec_fan_rpm[] = { 0x8830, 0x8832 };
+static const u16 bitland_ec_fan_override[] = { 0x883E, 0x883F };
+static const u16 bitland_ec_fan_duty[] = { 0x1805, 0x1804 };
+
+struct bitland_ec_hwmon {
+	struct device *hwmon;
+	bool shutdown;		/* set under the hwmon lock; no more fan writes */
+};
+
+static int bitland_ec_set_fan_override(int channel, u8 val)
+{
+	u16 addr = bitland_ec_fan_override[channel];
+	u8 back;
+	int ret;
+
+	ret = bitland_ec_write(addr, val);
+	if (ret)
+		return ret;
+
+	ret = bitland_ec_read(addr, &back);
+	if (ret)
+		return ret;
+
+	return back == val ? 0 : -EIO;
+}
+
+/* The EC updates the two bytes separately; re-read until the high byte is stable. */
+static int bitland_ec_read_rpm(int channel, long *val)
+{
+	u16 addr = bitland_ec_fan_rpm[channel];
+	unsigned int tries = 3;
+	u8 hi, lo, hi2;
+	int ret;
+
+	do {
+		ret = bitland_ec_read(addr, &hi);
+		if (ret)
+			return ret;
+		ret = bitland_ec_read(addr + 1, &lo);
+		if (ret)
+			return ret;
+		ret = bitland_ec_read(addr, &hi2);
+		if (ret)
+			return ret;
+	} while (hi != hi2 && --tries);
+
+	if (hi != hi2)
+		return -EIO;
+
+	*val = (hi2 << 8) | lo;
+	return 0;
+}
+
+/* Current PWM duty scaled to the hwmon 0-255 range. */
+static int bitland_ec_read_pwm(int channel, long *val)
+{
+	u8 duty, cycle;
+	int ret;
+
+	ret = bitland_ec_read(bitland_ec_fan_duty[channel], &duty);
+	if (ret)
+		return ret;
+	ret = bitland_ec_read(BITLAND_EC_PWM_CYCLE, &cycle);
+	if (ret)
+		return ret;
+
+	*val = cycle ? min(255, duty * 255 / cycle) : 0;
+	return 0;
+}
+
+static umode_t bitland_ec_hwmon_is_visible(const void *drvdata,
+					   enum hwmon_sensor_types type,
+					   u32 attr, int channel)
+{
+	switch (type) {
+	case hwmon_fan:
+		return attr == hwmon_fan_input ? 0444 : 0;
+	case hwmon_pwm:
+		if (attr == hwmon_pwm_input)
+			return 0444;
+		if (attr == hwmon_pwm_enable)
+			return 0644;
+		return 0;
+	default:
+		return 0;
+	}
+}
+
+static int bitland_ec_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
+				 u32 attr, int channel, long *val)
+{
+	u8 override;
+	int ret;
+
+	switch (type) {
+	case hwmon_fan:
+		if (attr == hwmon_fan_input)
+			return bitland_ec_read_rpm(channel, val);
+		break;
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_input:
+			return bitland_ec_read_pwm(channel, val);
+		case hwmon_pwm_enable:
+			/* Report the EC state: resume clears the override. */
+			ret = bitland_ec_read(bitland_ec_fan_override[channel], &override);
+			if (ret)
+				return ret;
+			*val = override ? BITLAND_EC_PWM_ENABLE_FULL : BITLAND_EC_PWM_ENABLE_AUTO;
+			return 0;
+		default:
+			break;
+		}
+		break;
+	default:
+		break;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static int bitland_ec_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
+				  u32 attr, int channel, long val)
+{
+	struct bitland_ec_hwmon *data = dev_get_drvdata(dev);
+
+	if (type != hwmon_pwm || attr != hwmon_pwm_enable)
+		return -EOPNOTSUPP;
+
+	/* The hwmon core holds the hwmon lock, which shutdown also takes. */
+	if (data->shutdown)
+		return -ESHUTDOWN;
+
+	switch (val) {
+	case BITLAND_EC_PWM_ENABLE_FULL:
+		return bitland_ec_set_fan_override(channel, BITLAND_EC_FAN_OVERRIDE_FULL);
+	case BITLAND_EC_PWM_ENABLE_AUTO:
+		return bitland_ec_set_fan_override(channel, BITLAND_EC_FAN_OVERRIDE_AUTO);
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct hwmon_ops bitland_ec_hwmon_ops = {
+	.is_visible = bitland_ec_hwmon_is_visible,
+	.read = bitland_ec_hwmon_read,
+	.write = bitland_ec_hwmon_write,
+};
+
+static const struct hwmon_channel_info *const bitland_ec_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT, HWMON_F_INPUT),
+	HWMON_CHANNEL_INFO(pwm,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE),
+	NULL
+};
+
+static const struct hwmon_chip_info bitland_ec_chip_info = {
+	.ops = &bitland_ec_hwmon_ops,
+	.info = bitland_ec_hwmon_info,
+};
+
+static void bitland_ec_fans_auto(struct device *dev)
+{
+	unsigned int ch;
+
+	for (ch = 0; ch < ARRAY_SIZE(bitland_ec_fan_override); ch++)
+		if (bitland_ec_set_fan_override(ch, BITLAND_EC_FAN_OVERRIDE_AUTO))
+			dev_warn(dev, "fan %u left at full speed\n", ch + 1);
+}
+
+static void bitland_ec_fans_auto_action(void *dev)
+{
+	bitland_ec_fans_auto(dev);
+}
+
+static int bitland_ec_hwmon_probe(struct auxiliary_device *auxdev,
+				  const struct auxiliary_device_id *id)
+{
+	struct device *dev = &auxdev->dev;
+	struct bitland_ec_hwmon *data;
+	int ret;
+
+	data = devm_kzalloc_obj(dev, *data);
+	if (!data)
+		return -ENOMEM;
+
+	/* Registered first so it runs after the hwmon device is gone. */
+	ret = devm_add_action_or_reset(dev, bitland_ec_fans_auto_action, dev);
+	if (ret)
+		return ret;
+
+	data->hwmon = devm_hwmon_device_register_with_info(dev, "bitland_ec", data,
+							   &bitland_ec_chip_info, NULL);
+	if (IS_ERR(data->hwmon))
+		return PTR_ERR(data->hwmon);
+
+	auxiliary_set_drvdata(auxdev, data);
+	return 0;
+}
+
+/* The firmware clears the overrides on S3; do it for every sleep state. */
+static int bitland_ec_hwmon_suspend(struct device *dev)
+{
+	bitland_ec_fans_auto(dev);
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(bitland_ec_hwmon_pm_ops, bitland_ec_hwmon_suspend, NULL);
+
+/* Block further fan writes, then restore the EC curve, under the hwmon lock. */
+static void bitland_ec_hwmon_shutdown(struct auxiliary_device *auxdev)
+{
+	struct bitland_ec_hwmon *data = auxiliary_get_drvdata(auxdev);
+
+	guard(hwmon_lock)(data->hwmon);
+	data->shutdown = true;
+	bitland_ec_fans_auto(&auxdev->dev);
+}
+
+static const struct auxiliary_device_id bitland_ec_hwmon_id_table[] = {
+	{ .name = "bitland_ec." BITLAND_EC_AUX_FAN },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, bitland_ec_hwmon_id_table);
+
+static struct auxiliary_driver bitland_ec_hwmon_driver = {
+	.driver = {
+		.pm = pm_sleep_ptr(&bitland_ec_hwmon_pm_ops),
+	},
+	.probe = bitland_ec_hwmon_probe,
+	.shutdown = bitland_ec_hwmon_shutdown,
+	.id_table = bitland_ec_hwmon_id_table,
+};
+module_auxiliary_driver(bitland_ec_hwmon_driver);
+
+MODULE_AUTHOR("Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>");
+MODULE_DESCRIPTION("Bitland EC fan driver for the Lenovo ThinkBook 16p Gen 2");
+MODULE_LICENSE("GPL");
-- 
2.56.1

