Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891138;
	b=douZtvqPOtN2zif0oGZnFiLZTsfVfwxZCqv1fZtr/EsR3C8pbqQ9HGYkFPX5HDFctttw
	 ZZ4nXMSCkQljVDwj4ZOhxDsLNeuNomN8WAfxtrWtc22gL7sJC8K2KGDYIT+fQu9iNeNkL
	 GUAyGvA6lgdm5lX7tJLV3mN6JhfjmI+sgk8iLoUttzYcnw8uQ4PLYwa33FGykMY4kSVKa
	 u9X/ncCQMbUKPMEMGhrbFNk1nCRRFrm6utA6uplHaIeA9UemQAeAx8Ugmn5IcTX1jkjSr
	 UL+Fnq2zPk0EnmrQoZAAqaUhXmPv4uAea+Y524QbHXtejlYc3bW/y7a0kXzNSvQEedg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=I4FQl63VCRnQ/6egHCkp47O5GZsRy5zlVtujNJRTkz8=;
	b=xh4o18s46Wu1MgmSwDo2iwZuETGHeVipqFVJlfXXbDr2T2OovG+bLltzTvReYemrdhmB
	 i8vClXJtoIvQwYb9YUp9vIPRPztRp3FdRoJNoWD6rOeT5UW4Zpm/awC04GoM0CdfCxFwm
	 GiSRdhZsAAPzIch1NDeakb2IcErcG9txxVmrn1ZQf7i1XrHJHitIh/yOsPM59Hn6DoTWT
	 Z/DB5qlhN3ctJ4el+WeBKu0Tfv45UrO4e4op1IkrGNrdLbwmp16op39RcQpnSkw60GZRo
	 QboPzBB6UzznOwAPJ1eqBnM80BjsDxeioA1UE8J4Ml0uSf34twUFXY10hhqM3jOAbxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUcIydHy;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADCF606A68A
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 22:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADCF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUcIydHy
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so153024c88.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 14:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891137; x=1798495937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I4FQl63VCRnQ/6egHCkp47O5GZsRy5zlVtujNJRTkz8=;
        b=jUcIydHylMObVYaEsHEPX03zFYlYgwMARJYppy/K6xBuFLlUZdglK0i3CT7or9m/7b
         2bCud3bCJ4Q8hybn7lV9cpVvmbjownbLXxzbNZuYWVg2fR2OuPVzwro0g55sV28imenX
         plnjYruq+GsevQYpZVDigHIUeysYX1NczbZukrNdUNUwy6e5PCGLv91It76Fn+OmZ63s
         DXaX9qHMOqFsNqaTuMJax/c4MVrwoeQb5kdTW1csuGmEran2iBUSAt/ijlYmU7HQSEe5
         p7Mxxp1q0VZkEo/F7civrAe53MM/dihkgMQ9UnKLpcVApCJbHhAnGjeGdcTr/R5QX45O
         L87A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891137; x=1798495937;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4FQl63VCRnQ/6egHCkp47O5GZsRy5zlVtujNJRTkz8=;
        b=KVdY2ubfzqSxnoY1ttaYEmCpyXNVHA/y99uGgHDSxml/VFUqpdIC7kSjHHe7JQ0+y+
         SeAA0B65vLr0vqMui7ZmUcmIH1sOgUE9ghtccFXntTYOAJs8y6McWsrDmxwd8K20bx9L
         ELlLsxDpskaGmm8WH5LlKl3EZDfcji4i98dSda+zWJnohAebWcJGuPrndpEKrZa4D0LV
         1PmmdX0kLDf9D11Uw7LEebOT/wkZdB+a6x6rdp8/uxTpsRge7k7TN8OOPUiLjsps4LHJ
         /H2EqjzU5KvCKGWx3tFSCh4uXPLfckasbEETBkDd4BN7vvPI+HQh2UHzKg7Zj8YPXLHv
         vhJQ==
X-Forwarded-Encrypted: i=1; AL+hErGqlOl/cyDn7foTOUNxDO0ob8C6oDu2+tiYlD0HH4GlHHq8BQ5zHwk1IEYk4AY1jFW0Nk11f3lG//0njTxcf/zArrzS@vger.kernel.org
X-Gm-Message-State: AB4q+uHGD8wwU+BC1e4xXCXqbf+CNx4Ljdt3F8/yj91/81LiXZBMXzq5
	ew9raH+cOxWrCqCW3BCwnDGzgHDwI+PJR3M01JJM2RFxDiU+QO6J9Pca
X-Gm-Gg: AZFdTZcOLhUsOQJ7Ao2u+jpJG+TCMSHPr8Gmq/TnRdjUxN3JQzYSIx7BHJ/rpz2CaOP
	s8Da6o4zFCKh51OnsAi/vwpW79rXMbCGVmxC4O8Gri+LlRREmzzpW1YYLWEha+8S4UAIiWmCICL
	KqHdAAOFkR/RJ0nnMry96yT2O7cUU449WK1khz/X9naBipQJmd4hnwCtSs24AjMGVAvj1CjmRB1
	hBU3DgwSPv1Fkn9z3NAhjFOuvAUXTbSIpYNXh2XQWSCY7SeCSJkIBz3vhDzdronLoWzgQMOkkgz
	lFakVjsb+2AuUvZldHRfiX+/dXMeS4oAm3LG9h/kufo8ecnc2BHo6N7qSK3wbi3Sj7CZ+Dlmfm8
	rdbhhWbhS8iP+sVtvI7AttWJmKdJV4LoGV4FeiLjH+ez/zSP1IQ0o6Fg4KpfAizaQGZdAalXSx/
	WPg8QHfmvMCIy8wrkEmwvwxSybM7kNYE4HEhq5nBFZFFYIh4kycsGtb6rD2nmprijRXQLSF3/pw
	Y+3f6IJ2+7XR9ohimgFRCofMeRWKDW4dEh8d/Xk+mNVJLNeNi/xDbrVUBtmCMfkpVPPNre1+Hxr
	I/OS6EJ19nddUrgRGrChO5qqL0iqEeEM/f+HdApIi37J8qtPkMdetxQX8VDVKhEyUZIC2mB/5jn
	Jw7uj3aqiJ607wmW3m4shP3QiFYZ2zq2oP/nkxaw2xF9OoZYWzpmoHE7M3TNZjiVbRJ7qGXHobw
	Yu68c=
X-Received: by 2002:a05:701a:cc0c:10b0:1c4:6b9b:82fc with SMTP id a92af1059eb24-1c46b9b8842mr5033367c88.32.1797891137033;
        Mon, 21 Dec 2026 14:12:17 -0800 (PST)
Received: from lenovo (r186-50-68-169.dialup.adsl.anteldata.net.uy. [186.50.68.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm26351677c88.12.2026.12.21.14.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:12:16 -0800 (PST)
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
Subject: [PATCH v5 1/2] platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2
Date: Mon, 21 Dec 2026 19:10:38 -0300
Message-ID: <342f8ee044f9d48604e47749e4d79a9ac41d23eb.1797890969.git.ldominguezvega@gmail.com>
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

The Lenovo ThinkBook 16p Gen 2 (AMD) uses an ITE embedded controller
running Bitland firmware. Its fan and battery charge control state lives
in EC RAM outside the ACPI EC address space: ACPI only exposes a fixed
60/55 conservation mode (through ideapad-laptop) and the platform
profile, with no fan speed reporting and no way to choose a charge
limit.

The EC firmware implements two vendor commands on the ACPI EC ports
that read (0x92) and write (0x93) a byte of EC RAM. Add inline helpers
for them, built on ec_transaction(), in a header shared with the hwmon
driver for the fans, and use them to provide:

 - the power supply charge_control_{start,end}_threshold properties on
   the ACPI battery, through the EC command mailbox (group 0x10;
   sub-command 0x0D sets a limit, 0x0F clears it), which the firmware
   also uses for its own charge limit presets. Values are rounded into
   what the EC supports (end 50-100, start 40 to end - 5, the gap the
   firmware presets use); end 100 removes the limit. A limit set this
   way takes precedence over the conservation mode while it is set, and
   stays in the EC after the driver is unloaded. The driver clears the
   mailbox status byte before each command and confirms the result by
   reading back the stored thresholds and the limit flags.
 - an auxiliary device, bitland_ec.fan, for the fans. The hwmon driver
   in the next patch binds to it.

No ACPI table accesses the mailbox: AML reaches EC RAM only through the
0xFE00D400 and 0xFE00DA00 memory windows (EC RAM 0x8400 and 0x8A00
onwards), while the mailbox is at 0x8150-0x8154. SMM code was not
analysed. The fan driver does not use the mailbox: each of its EC
accesses is a single ec_transaction(), which the ACPI EC driver
serializes, so the two drivers share no state.

The EC RAM addresses and the mailbox protocol were found by static
analysis of the EC firmware contained in Lenovo's BIOS update GXCN50WW
(the final BIOS release for this machine) and checked on hardware. The
driver binds only to that BIOS and EC firmware release, and at probe
checks read-only that the EC answers and reports plausible fan state.

Tested on a ThinkBook 16p G2 ACH (20YM) with BIOS GXCN50WW: an 80/75
limit starts charging from 60% and stops at 80%; threshold writes round
into range, out-of-range values are rejected, and end 100 clears the
limit, after which conservation mode applies its 60/55 again; the
auxiliary device is created at probe and removed on unload. Built with
W=1 and checked with sparse and checkpatch --strict.

Tool use: the EC firmware analysis (radare2 disassembly of the 8051 EC
image, cross-checked against the DSDT), the driver and this changelog
were produced by an AI coding assistant, Claude Opus 5.5 through Claude
Code, working interactively with the submitter, who directed the work,
ran every hardware test above, reviewed the code and is responsible for
it. The patch was then reviewed for correctness and for security by
Claude Fable 5.2; its findings (a swallowed EC error in the mailbox
poll, an unverified mailbox status, an unlocked threshold read-modify-
write, threshold ABI range handling, the EC firmware release match and
the probe check) are addressed, as are the valid findings of the
Sashiko AI reviews of v1 to v4, including moving the hwmon support to
drivers/hwmon/.

Signed-off-by: Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>
---
 .../admin-guide/laptops/bitland-ec.rst        |  54 +++
 Documentation/admin-guide/laptops/index.rst   |   1 +
 MAINTAINERS                                   |   8 +
 drivers/platform/x86/Kconfig                  |  15 +
 drivers/platform/x86/Makefile                 |   3 +
 drivers/platform/x86/bitland-ec.c             | 427 ++++++++++++++++++
 include/linux/platform_data/x86/bitland-ec.h  |  42 ++
 7 files changed, 550 insertions(+)
 create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
 create mode 100644 drivers/platform/x86/bitland-ec.c
 create mode 100644 include/linux/platform_data/x86/bitland-ec.h

diff --git a/Documentation/admin-guide/laptops/bitland-ec.rst b/Documentation/admin-guide/laptops/bitland-ec.rst
new file mode 100644
index 0000000000..868b7ab30d
--- /dev/null
+++ b/Documentation/admin-guide/laptops/bitland-ec.rst
@@ -0,0 +1,54 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Bitland embedded controller on the Lenovo ThinkBook 16p Gen 2
+=============================================================
+
+The Lenovo ThinkBook 16p Gen 2 (AMD, "ThinkBook 16p G2 ACH") uses an
+embedded controller running Bitland firmware. Its fan and charge control
+state lives outside the ACPI EC address space, so neither ACPI nor the
+``ideapad-laptop`` driver exposes it. The ``bitland-ec`` driver reaches it
+through two vendor EC commands that read and write the controller's RAM.
+
+Module loading
+--------------
+
+The driver loads automatically through a DMI table. It only binds to BIOS
+version GXCN50WW (EC firmware release 1.50), the final BIOS release for
+this machine, whose EC firmware was analysed. The EC firmware ships inside
+the BIOS update and other BIOS versions were not analysed. At load the
+driver also checks, read-only, that the EC answers and reports plausible
+fan state, and refuses to bind otherwise.
+
+Fans
+----
+
+The driver creates an auxiliary device for the two fans. The
+``bitland-ec-hwmon`` driver binds to it and registers a hwmon device named
+``bitland_ec`` that reports fan speed and duty and switches each fan
+between the EC fan curve and full speed; see
+Documentation/hwmon/bitland-ec-hwmon.rst.
+
+Battery charge limit
+--------------------
+
+The driver adds the standard ``charge_control_start_threshold`` and
+``charge_control_end_threshold`` attributes to the ACPI battery. The EC
+stops charging at the end threshold and resumes below the start
+threshold. Both attributes accept 0-100 and round into what the EC
+supports: the end threshold to 50-100, the start threshold to 40 up to
+end - 5. Writing only the end threshold keeps the current start threshold
+when that leaves a 5 point gap, otherwise it sets start to end - 5. When
+raising both, write the end threshold first.
+
+Writing 100 to the end threshold removes the limit. Without an active
+limit the attributes read 0 and 100, and writing only the start threshold
+changes nothing.
+
+A limit set here takes precedence over the conservation mode exposed by
+``ideapad-laptop`` (the ``Long_Life`` charge type, a fixed 60/55 limit):
+while it is set, conservation mode neither overrides nor clears it. After
+removing the limit, conservation mode applies again if it is enabled, and
+the attributes then show its 60/55 limit.
+
+The limit stays in the EC when the driver is unloaded. The EC may lose it
+when it loses power completely, so userspace should set it at every boot.
diff --git a/Documentation/admin-guide/laptops/index.rst b/Documentation/admin-guide/laptops/index.rst
index c0b911d05c..e6324db71a 100644
--- a/Documentation/admin-guide/laptops/index.rst
+++ b/Documentation/admin-guide/laptops/index.rst
@@ -9,6 +9,7 @@ Laptop Drivers
 
    alienware-wmi
    asus-laptop
+   bitland-ec
    disk-shock-protection
    lg-laptop
    samsung-galaxybook
diff --git a/MAINTAINERS b/MAINTAINERS
index ba7650cb86..b0692b9214 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4781,6 +4781,14 @@ S:	Odd Fixes
 F:	Documentation/block/bfq-iosched.rst
 F:	block/bfq-*
 
+BITLAND EC DRIVER
+M:	Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>
+L:	platform-driver-x86@vger.kernel.org
+S:	Maintained
+F:	Documentation/admin-guide/laptops/bitland-ec.rst
+F:	drivers/platform/x86/bitland-ec.c
+F:	include/linux/platform_data/x86/bitland-ec.h
+
 BITMAP API
 M:	Yury Norov <yury.norov@gmail.com>
 R:	Rasmus Villemoes <linux@rasmusvillemoes.dk>
diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 78e39cafea..15673fa64a 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -129,6 +129,21 @@ config BITLAND_MIFS_WMI
 	  To compile this driver as a module, choose M here: the module will
           be called bitland-mifs-wmi.
 
+config BITLAND_EC
+	tristate "Bitland EC driver for Lenovo ThinkBook 16p Gen 2"
+	depends on DMI
+	depends on ACPI_EC
+	depends on ACPI_BATTERY
+	select AUXILIARY_BUS
+	help
+	  This driver supports the Bitland embedded controller of the
+	  Lenovo ThinkBook 16p Gen 2 (AMD). It sets the battery charge
+	  thresholds via the power supply class. Fan monitoring and
+	  control are provided by SENSORS_BITLAND_EC.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called bitland-ec.
+
 config ACERHDF
 	tristate "Acer Aspire One temperature and fan driver"
 	depends on ACPI_EC && THERMAL
diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefile
index 405e487a45..4ebbf581fe 100644
--- a/drivers/platform/x86/Makefile
+++ b/drivers/platform/x86/Makefile
@@ -31,6 +31,9 @@ obj-$(CONFIG_APPLE_GMUX)	+= apple-gmux.o
 # Ayaneo
 obj-$(CONFIG_AYANEO_EC)		+= ayaneo-ec.o
 
+# Bitland
+obj-$(CONFIG_BITLAND_EC)		+= bitland-ec.o
+
 # Cisco/Meraki
 obj-$(CONFIG_MERAKI_MX100)	+= meraki-mx100.o
 
diff --git a/drivers/platform/x86/bitland-ec.c b/drivers/platform/x86/bitland-ec.c
new file mode 100644
index 0000000000..e2bf061eef
--- /dev/null
+++ b/drivers/platform/x86/bitland-ec.c
@@ -0,0 +1,427 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Bitland embedded controller driver for the Lenovo ThinkBook 16p Gen 2
+ *
+ * The embedded controller (ITE, Bitland firmware) keeps its fan and charge
+ * control state in internal RAM outside the ACPI EC address space, reached
+ * through two vendor EC commands (see <linux/platform_data/x86/bitland-ec.h>).
+ * This driver sets the battery charge thresholds and creates an auxiliary
+ * device for the fans, handled by the bitland-ec-hwmon driver.
+ *
+ * Battery charge thresholds go through a command mailbox polled by the EC
+ * main loop: group 0x8150, sub-command 0x8151, status 0x8152 (0x55 = done),
+ * arguments 0x8153-0x8154. Group 0x10 sub-command 0x0D stores stop/start
+ * percentages at 0x83A9/0x83AB and sets the "limit active" (0x83C0 bit 3)
+ * and "user limit" (bit 6) flags; sub-command 0x0F clears the flags. While
+ * the user limit flag is set, the fixed 60/55 Lenovo conservation mode does
+ * not override it. No ACPI table accesses the mailbox: AML reaches EC RAM
+ * only through the 0xFE00D400 and 0xFE00DA00 memory windows (EC RAM 0x8400
+ * and 0x8A00 onwards). The fan driver does not use the mailbox.
+ *
+ * The addresses were found by static analysis of the EC firmware contained
+ * in Lenovo's BIOS update GXCN50WW, the last release for this machine, and
+ * verified on hardware. The driver only binds to that BIOS version.
+ */
+
+#include <acpi/battery.h>
+#include <linux/acpi.h>
+#include <linux/array_size.h>
+#include <linux/auxiliary_bus.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/dmi.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/iopoll.h>
+#include <linux/lockdep.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_data/x86/bitland-ec.h>
+#include <linux/platform_device.h>
+#include <linux/power_supply.h>
+#include <linux/types.h>
+
+#define BITLAND_EC_PWM_CYCLE		0x1841
+#define BITLAND_EC_FAN1_RPM_HI		0x8830
+#define BITLAND_EC_FAN2_RPM_HI		0x8832
+#define BITLAND_EC_RPM_HI_MAX		0x0F	/* the firmware clamps at 4000 RPM */
+
+#define BITLAND_EC_MB_GROUP		0x8150
+#define BITLAND_EC_MB_SUB		0x8151
+#define BITLAND_EC_MB_STATUS		0x8152
+#define BITLAND_EC_MB_ARG0		0x8153
+#define BITLAND_EC_MB_ARG1		0x8154
+#define BITLAND_EC_MB_GROUP_BATTERY	0x10
+#define BITLAND_EC_MB_SUB_SET_LIMIT	0x0D
+#define BITLAND_EC_MB_SUB_CLEAR_LIMIT	0x0F
+#define BITLAND_EC_MB_STATUS_OK		0x55
+#define BITLAND_EC_MB_POLL_US		20000
+#define BITLAND_EC_MB_TIMEOUT_US	2000000
+
+#define BITLAND_EC_LIMIT_FLAGS		0x83C0
+#define BITLAND_EC_LIMIT_ACTIVE		BIT(3)
+#define BITLAND_EC_LIMIT_USER		BIT(6)
+#define BITLAND_EC_LIMIT_STOP		0x83A9
+#define BITLAND_EC_LIMIT_START		0x83AB
+
+#define BITLAND_EC_CHARGE_END_MIN	50
+#define BITLAND_EC_CHARGE_START_MIN	40
+#define BITLAND_EC_CHARGE_HYSTERESIS	5	/* as in the firmware's own presets */
+
+struct bitland_ec {
+	struct device *dev;
+	struct mutex mb_lock;	/* serializes the EC command mailbox */
+	struct acpi_battery_hook hook;
+};
+
+/* Run one EC mailbox command. Caller holds mb_lock. */
+static int bitland_ec_mb_command(struct bitland_ec *ec, u8 sub, u8 arg0, u8 arg1)
+{
+	int ret, err;
+	u8 val;
+
+	lockdep_assert_held(&ec->mb_lock);
+
+	ret = bitland_ec_read(BITLAND_EC_MB_GROUP, &val);
+	if (ret)
+		return ret;
+	if (val)
+		return -EBUSY;
+
+	/* The EC sets the status on completion; clear any earlier result. */
+	ret = bitland_ec_write(BITLAND_EC_MB_STATUS, 0);
+	if (ret)
+		return ret;
+	ret = bitland_ec_write(BITLAND_EC_MB_SUB, sub);
+	if (ret)
+		return ret;
+	ret = bitland_ec_write(BITLAND_EC_MB_ARG0, arg0);
+	if (ret)
+		return ret;
+	ret = bitland_ec_write(BITLAND_EC_MB_ARG1, arg1);
+	if (ret)
+		return ret;
+	/* Written last: the EC acts on a non-zero group. */
+	ret = bitland_ec_write(BITLAND_EC_MB_GROUP, BITLAND_EC_MB_GROUP_BATTERY);
+	if (ret)
+		return ret;
+
+	err = read_poll_timeout(bitland_ec_read, ret, ret || !val,
+				BITLAND_EC_MB_POLL_US, BITLAND_EC_MB_TIMEOUT_US,
+				true, BITLAND_EC_MB_GROUP, &val);
+	if (ret)
+		return ret;
+	if (err) {
+		dev_warn(ec->dev, "EC mailbox command %#x timed out\n", sub);
+		return err;
+	}
+
+	ret = bitland_ec_read(BITLAND_EC_MB_STATUS, &val);
+	if (ret)
+		return ret;
+
+	return val == BITLAND_EC_MB_STATUS_OK ? 0 : -EIO;
+}
+
+/* Without an active limit the battery charges to 100%, reported as 0/100. */
+static int bitland_ec_get_charge_limit(u8 *flags, int *start, int *end)
+{
+	u8 stop, resume;
+	int ret;
+
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_FLAGS, flags);
+	if (ret)
+		return ret;
+	if (!(*flags & BITLAND_EC_LIMIT_ACTIVE)) {
+		*start = 0;
+		*end = 100;
+		return 0;
+	}
+
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_START, &resume);
+	if (ret)
+		return ret;
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_STOP, &stop);
+	if (ret)
+		return ret;
+
+	*start = resume;
+	*end = stop;
+	return 0;
+}
+
+/* Caller holds mb_lock and passes a validated pair. */
+static int bitland_ec_set_charge_limit(struct bitland_ec *ec, int start, int end)
+{
+	const u8 want = BITLAND_EC_LIMIT_ACTIVE | BITLAND_EC_LIMIT_USER;
+	u8 flags, stop, resume;
+	int ret;
+
+	ret = bitland_ec_mb_command(ec, BITLAND_EC_MB_SUB_SET_LIMIT, end, start);
+	if (ret)
+		return ret;
+
+	/* Confirm the EC stored the pair and enabled the limit. */
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_FLAGS, &flags);
+	if (ret)
+		return ret;
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_STOP, &stop);
+	if (ret)
+		return ret;
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_START, &resume);
+	if (ret)
+		return ret;
+
+	if ((flags & want) != want || stop != end || resume != start)
+		return -EIO;
+
+	return 0;
+}
+
+/*
+ * Caller holds mb_lock. Only a user limit is cleared; conservation mode,
+ * when enabled, re-applies its own limit afterwards.
+ */
+static int bitland_ec_clear_charge_limit(struct bitland_ec *ec, u8 flags)
+{
+	int ret;
+
+	if (!(flags & BITLAND_EC_LIMIT_USER))
+		return 0;
+
+	ret = bitland_ec_mb_command(ec, BITLAND_EC_MB_SUB_CLEAR_LIMIT, 0, 0);
+	if (ret)
+		return ret;
+
+	ret = bitland_ec_read(BITLAND_EC_LIMIT_FLAGS, &flags);
+	if (ret)
+		return ret;
+
+	return flags & BITLAND_EC_LIMIT_USER ? -EIO : 0;
+}
+
+static const enum power_supply_property bitland_ec_battery_props[] = {
+	POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD,
+	POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD,
+};
+
+static int bitland_ec_battery_get(struct power_supply *psy,
+				  const struct power_supply_ext *ext,
+				  void *data, enum power_supply_property psp,
+				  union power_supply_propval *val)
+{
+	struct bitland_ec *ec = data;
+	int start, end, ret;
+	u8 flags;
+
+	guard(mutex)(&ec->mb_lock);
+
+	ret = bitland_ec_get_charge_limit(&flags, &start, &end);
+	if (ret)
+		return ret;
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD:
+		val->intval = start;
+		return 0;
+	case POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD:
+		val->intval = end;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+/*
+ * The EC takes both thresholds at once, so the other one is kept. Values are
+ * rounded into what the EC supports: end 50-100, start 40 to end - 5. End 100
+ * removes the limit; while no limit is active, start alone changes nothing.
+ */
+static int bitland_ec_battery_set(struct power_supply *psy,
+				  const struct power_supply_ext *ext,
+				  void *data, enum power_supply_property psp,
+				  const union power_supply_propval *val)
+{
+	struct bitland_ec *ec = data;
+	int start, end, ret;
+	u8 flags;
+
+	if (val->intval < 0 || val->intval > 100)
+		return -EINVAL;
+
+	guard(mutex)(&ec->mb_lock);
+
+	ret = bitland_ec_get_charge_limit(&flags, &start, &end);
+	if (ret)
+		return ret;
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD:
+		if (end == 100)
+			return 0;	/* no active limit: nothing to adjust */
+		/* end was read back from the EC: do not build on a bad value. */
+		if (end < BITLAND_EC_CHARGE_END_MIN || end > 99)
+			return -EIO;
+		start = val->intval;
+		break;
+	case POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD:
+		if (val->intval == 100)
+			return bitland_ec_clear_charge_limit(ec, flags);
+		end = max(val->intval, BITLAND_EC_CHARGE_END_MIN);
+		if (!start || start > end - BITLAND_EC_CHARGE_HYSTERESIS)
+			start = end - BITLAND_EC_CHARGE_HYSTERESIS;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	start = clamp(start, BITLAND_EC_CHARGE_START_MIN,
+		      end - BITLAND_EC_CHARGE_HYSTERESIS);
+
+	return bitland_ec_set_charge_limit(ec, start, end);
+}
+
+static int bitland_ec_battery_writeable(struct power_supply *psy,
+					const struct power_supply_ext *ext,
+					void *data, enum power_supply_property psp)
+{
+	return true;
+}
+
+static const struct power_supply_ext bitland_ec_battery_ext = {
+	.name = "bitland_ec",
+	.properties = bitland_ec_battery_props,
+	.num_properties = ARRAY_SIZE(bitland_ec_battery_props),
+	.get_property = bitland_ec_battery_get,
+	.set_property = bitland_ec_battery_set,
+	.property_is_writeable = bitland_ec_battery_writeable,
+};
+
+static int bitland_ec_battery_add(struct power_supply *battery,
+				  struct acpi_battery_hook *hook)
+{
+	struct bitland_ec *ec = container_of(hook, struct bitland_ec, hook);
+
+	return power_supply_register_extension(battery, &bitland_ec_battery_ext,
+					       ec->dev, ec);
+}
+
+static int bitland_ec_battery_remove(struct power_supply *battery,
+				     struct acpi_battery_hook *hook)
+{
+	power_supply_unregister_extension(battery, &bitland_ec_battery_ext);
+	return 0;
+}
+
+/*
+ * Read-only check that the EC answers and its fan state looks as expected.
+ * Only the RPM high bytes are checked, so a reading the EC is updating cannot
+ * fail it.
+ */
+static int __init bitland_ec_check(void)
+{
+	static const u16 rpm_hi[] = { BITLAND_EC_FAN1_RPM_HI, BITLAND_EC_FAN2_RPM_HI };
+	unsigned int i;
+	u8 val;
+	int ret;
+
+	ret = bitland_ec_read(BITLAND_EC_PWM_CYCLE, &val);
+	if (ret)
+		return ret;
+	if (!val)
+		return -ENODEV;
+
+	for (i = 0; i < ARRAY_SIZE(rpm_hi); i++) {
+		ret = bitland_ec_read(rpm_hi[i], &val);
+		if (ret)
+			return ret;
+		if (val > BITLAND_EC_RPM_HI_MAX)
+			return -ENODEV;
+	}
+
+	return 0;
+}
+
+static int __init bitland_ec_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct auxiliary_device *adev;
+	struct bitland_ec *ec;
+	int ret;
+
+	ret = bitland_ec_check();
+	if (ret)
+		return dev_err_probe(dev, ret, "unexpected EC state\n");
+
+	ec = devm_kzalloc_obj(dev, *ec);
+	if (!ec)
+		return -ENOMEM;
+
+	ec->dev = dev;
+	ret = devm_mutex_init(dev, &ec->mb_lock);
+	if (ret)
+		return ret;
+
+	adev = devm_auxiliary_device_create(dev, BITLAND_EC_AUX_FAN, NULL);
+	if (!adev)
+		return dev_err_probe(dev, -ENODEV, "failed to create fan device\n");
+
+	ec->hook.name = "bitland_ec";
+	ec->hook.add_battery = bitland_ec_battery_add;
+	ec->hook.remove_battery = bitland_ec_battery_remove;
+
+	return devm_battery_hook_register(dev, &ec->hook);
+}
+
+/*
+ * Only the firmware whose EC was analysed; GXCN50WW is the final release.
+ * The EC firmware ships inside the BIOS update and SMBIOS reports its
+ * release separately.
+ */
+static const struct dmi_system_id bitland_ec_dmi_table[] __initconst = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_FAMILY, "ThinkBook 16p G2 ACH"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "GXCN50WW"),
+			DMI_EXACT_MATCH(DMI_EC_FIRMWARE_RELEASE, "1.50"),
+		},
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(dmi, bitland_ec_dmi_table);
+
+static struct platform_driver bitland_ec_driver = {
+	.driver = {
+		.name = "bitland_ec",
+	},
+};
+
+static struct platform_device *bitland_ec_pdev;
+
+static int __init bitland_ec_init(void)
+{
+	if (!dmi_check_system(bitland_ec_dmi_table))
+		return -ENODEV;
+
+	bitland_ec_pdev = platform_create_bundle(&bitland_ec_driver, bitland_ec_probe,
+						 NULL, 0, NULL, 0);
+
+	return PTR_ERR_OR_ZERO(bitland_ec_pdev);
+}
+module_init(bitland_ec_init);
+
+static void __exit bitland_ec_exit(void)
+{
+	platform_device_unregister(bitland_ec_pdev);
+	platform_driver_unregister(&bitland_ec_driver);
+}
+module_exit(bitland_ec_exit);
+
+MODULE_AUTHOR("Luis Felipe Domínguez Vega <ldominguezvega@gmail.com>");
+MODULE_DESCRIPTION("Bitland EC driver for the Lenovo ThinkBook 16p Gen 2");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/platform_data/x86/bitland-ec.h b/include/linux/platform_data/x86/bitland-ec.h
new file mode 100644
index 0000000000..c7ca45e94f
--- /dev/null
+++ b/include/linux/platform_data/x86/bitland-ec.h
@@ -0,0 +1,42 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Bitland embedded controller RAM access, shared by the bitland-ec platform
+ * driver and its hwmon auxiliary driver.
+ *
+ * The EC's ports 0x62/0x66 command handler implements two vendor commands
+ * that reach its internal RAM outside the ACPI EC address space:
+ *
+ *   0x92 hi lo       -> returns the EC RAM byte at hi:lo
+ *   0x93 hi lo data  -> writes data to EC RAM hi:lo
+ *
+ * Each access is a single ec_transaction(), which the ACPI EC driver
+ * serializes; multi-step sequences need their own locking.
+ */
+
+#ifndef __PLATFORM_DATA_X86_BITLAND_EC_H
+#define __PLATFORM_DATA_X86_BITLAND_EC_H
+
+#include <linux/acpi.h>
+#include <linux/types.h>
+
+#define BITLAND_EC_CMD_RAM_READ		0x92
+#define BITLAND_EC_CMD_RAM_WRITE	0x93
+
+/* Auxiliary device created by bitland-ec for its fans: "bitland_ec.fan" */
+#define BITLAND_EC_AUX_FAN		"fan"
+
+static inline int bitland_ec_read(u16 addr, u8 *val)
+{
+	const u8 wdata[] = { addr >> 8, addr & 0xff };
+
+	return ec_transaction(BITLAND_EC_CMD_RAM_READ, wdata, sizeof(wdata), val, 1);
+}
+
+static inline int bitland_ec_write(u16 addr, u8 val)
+{
+	const u8 wdata[] = { addr >> 8, addr & 0xff, val };
+
+	return ec_transaction(BITLAND_EC_CMD_RAM_WRITE, wdata, sizeof(wdata), NULL, 0);
+}
+
+#endif /* __PLATFORM_DATA_X86_BITLAND_EC_H */
-- 
2.56.1

