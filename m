Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797713649;
	b=MlkJOoHd84bDPtSCqtygq5N0EVcUqZoIT5501mf/8aIvtyCJ4pM8nixGG4nSFrpZQkDh
	 WiY2tMPBhvDMG2KNmWx36bFwUphwb3KuIRT6K90h0VcODsvBzfxseFSlhWTG6T16IuBkU
	 90JPc8hil/23rt6W01P8bMbwfbTC6iG9sIZvH6LbQ2kaZ9Z49S3cL7RaxU/CTeD4fF9tn
	 7jDbK12uRR1GMVKXoC1ImyMEQc3hQjQtOWtWPXAKthF5gv0UZAWlStdb+NnoZEz/0E3hC
	 uzV0yP0j1t6I51rz0rr2KUBn7RXemmwcOqShXepCG1a8L8rrMvy9Lyek/n8isyFIeqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=U+9E8bGi6jUqOofQbnnbNkcNXrJzWeGGdu6kdRyndWo=;
	b=b54emxb9WlTXlCUv6+dtN9dU4N1C2oRmVSWQOqjGupjwyvlKegLVj2+G8yf0750r53ZO
	 8DCz/gxxn3fSwDj4qslLp0/1yNZSVi1vLqeZEpLzxywIz/1dKKO6J0FLG1g44qAJ0csOx
	 cTwdtRbEzPA0xPEAADx9dETcan5mFh/4rxCPY8nTJpN4M0iBsPfj1MURpyTOyIUI6yJv5
	 +74t16gm2Ec1yc+/y+Igetc9ZlELVSUFLMzut0mUMMoAYxDzu8VuQazhlEXQzwp4HuY6i
	 V1XCGKql7/ViiaX7hPMVUyzfRHdxwAa+BIg0x/rvnevQQ5t2KKwxfvFsLYt1wUPxEQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EbIkA5iG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A06606A332;
	Sat, 19 Dec 2026 20:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A06606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EbIkA5iG
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::54])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 08522205A8A;
	Sat, 19 Dec 2026 21:54:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797713646;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U+9E8bGi6jUqOofQbnnbNkcNXrJzWeGGdu6kdRyndWo=;
	b=EbIkA5iGfoh2ODCC/a/hduLzWA9lbg6FKhmszt9kMwn6bGwOzBGIeSHjlem7NoyIa2ix+e
	+za5finYqpjK4Ql+EU+vyusHlQPcHfpN7WTY//WREUW7PvsqLSoQ631srMnKgylQCKWVM7
	WtgqKZS6pD5x84d2a+4Jd5p6A6hfPT0ka9kmtN7g5NB+Z0hTv3vLxl0i3X2qLtsuU/wejg
	M1g0H4kOMboCEGV/5IVroQBgld1zZgwon5Wd9WUqf+JE/gthHiFJKV9FIFKySN3b9No8iU
	63IFruT3DxPg8YeZloKzRkRLUa9PeHvOG/1yZ651ef4gBQrnfvEhz3r5w0am1Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797713646; a=rsa-sha256;
	cv=none;
	b=Id7sglYUOIc/RFnGwUx7BiXew2nR5zLaHMBLbmZGZzhlpSN6iPQpf+3eKpgcbv+cOzWQBa
	o/D0951aQEgu8p/Iw40wNbmV5m09TjHNPsK8s1K3q21xDXyp2Fn2hbx+WBczV2F7hOwnQJ
	0HPwX8XbwXNr/IZuhx0IL7tv9nBXsmcpwvNJVU1TW/Xmm3i+YSJxDGqGD7cHeB2voVHpGk
	ws0uuKPD5TocFSB6u9aKYwb3gvZFjHRBK2WeAK//vksZAbqX+7ZflR7U3zEXYnr/JPRzXR
	kykjVACHdnmXggtv32yDsrwX7640rV3LbQPzQUFqSf7PxWcV6D5T4+EnNAoF5g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=s.kerkmann@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797713646;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U+9E8bGi6jUqOofQbnnbNkcNXrJzWeGGdu6kdRyndWo=;
	b=NKxdu0BMZRzGVY48CFVKegSQyNybv3WgeqiR7zlnOcHeIlz5rAn9nQwaCymAioBPC+okMh
	vLPaf6JYfWyz1aUysOyvBsw/SRF2rVCpXOrZcBGL2xOhDUciGFMwRB0TSUT5mrjdD8Z3cK
	IjfWyKDFx/vbaFgIXPPNFuMuoA0N9uBlmyQyrSHqVoQUx5u6/37dRr9aEaY4laF4cTzdfn
	OD+j7HxhzbA51jXOIYepICb2ldYEkx8TtcKLsoP+pPsnnaPom3trDIvr6nOm+b/kQZAlRS
	Vu4dxWxtwp4QJHELM8Y3QnJSkUlD+ViN8BBJiN0rC+1aOeGo+Uku44QrqFWBjg==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id E1BF8742C52;
	Sat, 19 Dec 2026 21:54:05 +0100 (CET)
From: Stefan Kerkmann <s.kerkmann@pengutronix.de>
Date: Sat, 19 Dec 2026 21:53:48 +0100
Subject: [PATCH 2/2] hwmon: it5570_ami_ec: add support for ite it5570
 sensors
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-v7-4-topic-it5570-v1-2-0a70e8a9b234@pengutronix.de>
References: <20261219-v7-4-topic-it5570-v1-0-0a70e8a9b234@pengutronix.de>
In-Reply-To: <20261219-v7-4-topic-it5570-v1-0-0a70e8a9b234@pengutronix.de>
To: kernel@pengutronix.de, Armin Wolf <W_Armin@gmx.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 Stefan Kerkmann <s.kerkmann@pengutronix.de>
X-Mailer: b4 0.16.0

This driver supports fan control and temperature sensors of ITE IT5570
embedded controller on a subset of boards that expose the functionality
through their ACPI EC interface.

As the EC memory register layout is defined by the EC firmware and the
BIOS implementation it is not a universal driver. The _ami_ec suffix was
chosen to reflect the access pattern and the fact that all boards use
a AMI-based BIOS firmware.

The register offsets have been derived from the DSDT ACPI table. For the
GMKTec NucBox K12 this was captured from a running machine. For all
other boards the ACPI tables and DMI infos have been scrapped from their
official BIOS update files.

The custom EC fan curve implementation, which is present on a subset of
boards, is not document in any DSDT ACPI tables. The offset have been
derived for the NucBox K12 by dumping the EC memory and correlating the
entries with known values from the BIOS settings screen.

In a best-effort manner the fan curve support was also added for boards
whos BIOS and EC firmware images contained the same access patterns.

The driver is written with a focus on extensibility. Adding new boards
with custom fan, pwm and temperature sensors can be done by adding new
configuration structs and matching them via their DMI info, the matching
hwmon interfaces are dynamically constructed.

Tested on: GMKTec NucBox K12, kernel 7.4-rc4

Signed-off-by: Stefan Kerkmann <s.kerkmann@pengutronix.de>
---
 Documentation/hwmon/index.rst         |    1 +
 Documentation/hwmon/it5570_ami_ec.rst |  119 ++++
 MAINTAINERS                           |    8 +
 drivers/hwmon/Kconfig                 |   15 +
 drivers/hwmon/Makefile                |    1 +
 drivers/hwmon/it5570_ami_ec.c         | 1066 +++++++++++++++++++++++++++++++++
 6 files changed, 1210 insertions(+)

diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index 199ca79621e94..c2707bfeaa8fb 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -111,6 +111,7 @@ Hardware Monitoring Kernel Drivers
    ir36021
    isl28022
    isl68137
+   it5570_ami_ec
    it87
    jc42
    k10temp
diff --git a/Documentation/hwmon/it5570_ami_ec.rst b/Documentation/hwmon/it5570_ami_ec.rst
new file mode 100644
index 0000000000000..87c3355f7ea67
--- /dev/null
+++ b/Documentation/hwmon/it5570_ami_ec.rst
@@ -0,0 +1,119 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+Kernel driver it5570_ami_ec
+===========================
+
+Supported systems:
+
+  * Boards using the ITE IT5570 Embedded Controller with a compatible AMI BIOS
+    implementation
+
+    Prefix: 'it5570_ami_ec'
+
+The driver binds only to the DMI-matched boards listed below. Fan curve control
+is available only on the systems marked with curve support.
+
+  ============================  ============================  ===========================  =========
+  Board                         DMI product                   BIOS version                 Fan curve
+  ============================  ============================  ===========================  =========
+  NucBox EVO-T1                 NucBox_EVO-T1                 2.04                         yes
+  NucBox EVO-X2                 NucBox_EVO-X2                 EVO-X2 1.04 / 1.05           no
+  NucBox EVO-X2                 NucBox_EVO-X2                 EVO-X2 1.09                  no
+  NucBox EVO-X2                 NucBox_EVO-X2                 EVO-X2 1.12 / 1.13           yes
+  EVO-X2S                       EVO-X2                        EVO-X2S 1.13                 yes
+  NucBox K4                     NucBox K4                     110                          no
+  NucBox K5                     NucBox K5                     103                          no
+  NucBox K6                     NucBox K6                     103                          no
+  NucBox K8                     NucBox K8                     NucBox K8 1.07               no
+  NucBox K9                     NucBox K9                     1.22                         no
+  NucBox K12                    K12                           K12 2.07                     yes
+  NucBox K15                    NucBox_K15                    1.04                         yes
+  NucBox M6                     NucBox M6                     103                          no
+  M6 Ultra                      M6 Ultra                      M6 Ultra 1.06                yes
+  Bosgame BeyondMax Series      BeyondMax Series              1.07                         no
+  Bosgame BeyondMax Series      BeyondMax Series              1.09 / 1.10 / 3.12           yes
+  FEVM FAEX9                    FAEX9                         3.03                         no
+  Six United AXB35-02           AXB35-02                      1.06 / 3.04                  no
+  CORSAIR AI WORKSTATION 300    CORSAIR AI WORKSTATION 300    AXB35-02 3.06                no
+  ============================  ============================  ===========================  =========
+
+Author: Stefan Kerkmann <s.kerkmann@pengutronix.de>
+
+Description
+-----------
+
+This driver implements support for the fan and temperature sensors of the
+ITE IT5570 embedded controller as used with a compatible AMI BIOS
+implementation. The EC registers are accessed through the kernel's ACPI
+embedded controller interface.
+
+Support is not vendor-specific: the boards listed above are the currently
+verified set, and any board using the IT5570 with a compatible AMI BIOS and
+the same register layout can be added.
+
+All currently supported boards share the same sensor register layout: two PWM
+channels, two tachometers and four temperature inputs.
+
+The manual fan curve registers which are present on some board implementations
+are not described in the ACPI tables. Their offsets were determined by
+inspecting the EC memory and are only available on boards where they have been
+verified.
+
+Sysfs attributes
+----------------
+
+======================= ===============================================
+``temp[1-4]_input``     Temperatures in millidegrees Celsius
+``temp[1-4]_label``     "CPU", "GPU", "CPAD", "GPAD"
+``fan[1-2]_input``      Fan speeds in RPM
+``fan[1-2]_label``      "CPU", "SYS"
+``pwm[1-2]``            Fan duty cycle, 0..255 (read/write)
+``pwm[1-2]_enable``     Fan control mode (see below)
+======================= ===============================================
+
+Fan speed control
+-----------------
+
+The EC internally uses a 0..100 duty range. The driver converts to and
+from the standard 0..255 PWM range, so readings and writes are rounded to
+the EC's 1% duty resolution.
+
+``pwmN_enable`` accepts the following values:
+
+=== =====================================================================
+0   Full speed: sets the manual duty to the maximum
+1   Manual: the fan runs at the duty held in the duty register
+2   Automatic: the EC firmware controls the fan
+3   Board fan curve (only on systems with curve support, see below)
+=== =====================================================================
+
+Writing ``pwmN`` selects manual duty control and disables the fan curve.
+
+Because the EC has no separate full-speed state, enabling manual mode at maximum
+duty (``pwmN`` = 255) will be reported as ``pwmN_enable`` = 0.
+
+Fan curve
+---------
+
+On systems with curve support the EC provides three temperature trip
+points per fan, mapped to the standard ``pwmN_auto_pointN_temp``/``_pwm``
+ABI:
+
+=============================== =========================================
+``pwmN_auto_point1_temp``       Fan-off threshold, 0..60000 millidegrees
+``pwmN_auto_point1_pwm``        Read-only, always 0
+``pwmN_auto_point2_temp``       Fan-start threshold, 0..65000 millidegrees
+``pwmN_auto_point2_pwm``        Fan-start duty, 0..255
+``pwmN_auto_point3_temp``       Full-speed threshold, 0..110000 millidegrees
+``pwmN_auto_point3_pwm``        Read-only, always 255
+``pwmN_auto_slope``             Raw EC slope register, 0..5
+=============================== =========================================
+
+Below the fan-off threshold the fan stops, at the fan-start threshold it spins
+up to the start duty, and at the full-speed threshold it runs at full speed. The
+slope register shapes the ramp between the trip points, its exact semantics are
+not documented.
+
+The curve is enabled by writing 3 to ``pwmN_enable``. Writing ``pwmN`` or
+selecting any other ``pwmN_enable`` mode disables it. Configure the trip
+points before enabling the curve.
diff --git a/MAINTAINERS b/MAINTAINERS
index 0b91109251b47..e982363c40826 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14267,6 +14267,14 @@ S:	Maintained
 F:	Documentation/filesystems/isofs.rst
 F:	fs/isofs/
 
+IT5570 AMI EC HWMON DRIVER
+M:	Stefan Kerkmann <s.kerkmann@pengutronix.de>
+R:	kernel@pengutronix.de
+L:	linux-hwmon@vger.kernel.org
+S:	Maintained
+F:	Documentation/hwmon/it5570_ami_ec.rst
+F:	drivers/hwmon/it5570_ami_ec.c
+
 IT5570 AMI WMI DRIVER
 M:	Stefan Kerkmann <s.kerkmann@pengutronix.de>
 R:	kernel@pengutronix.de
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 37d8611932f1c..392f2f8e4b8ef 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -943,6 +943,21 @@ config SENSORS_ISL28022
 	  This driver can also be built as a module. If so, the module
 	  will be called isl28022.
 
+config SENSORS_IT5570_AMI_EC
+	tristate "ITE IT5570 AMI EC hwmon driver"
+	depends on ACPI_EC
+	depends on DMI
+	help
+	 If you say yes here you get support for fan control and
+	 temperature sensors of the ITE IT5570 embedded controller
+	 as used with a compatible AMI BIOS implementation. The
+	 driver binds only to DMI-matched boards with a verified
+	 register layout, accessed through the kernel's ACPI
+	 embedded controller interface.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called it5570_ami_ec.
+
 config SENSORS_IT87
 	tristate "ITE IT87xx and compatibles"
 	depends on HAS_IOPORT
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index d4c345ed7261f..673e99f98c97a 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -112,6 +112,7 @@ obj-$(CONFIG_SENSORS_INA238)	+= ina238.o
 obj-$(CONFIG_SENSORS_INA3221)	+= ina3221.o
 obj-$(CONFIG_SENSORS_INTEL_M10_BMC_HWMON) += intel-m10-bmc-hwmon.o
 obj-$(CONFIG_SENSORS_ISL28022)	+= isl28022.o
+obj-$(CONFIG_SENSORS_IT5570_AMI_EC)	+= it5570_ami_ec.o
 obj-$(CONFIG_SENSORS_IT87)	+= it87.o
 obj-$(CONFIG_SENSORS_JC42)	+= jc42.o
 obj-$(CONFIG_SENSORS_K8TEMP)	+= k8temp.o
diff --git a/drivers/hwmon/it5570_ami_ec.c b/drivers/hwmon/it5570_ami_ec.c
new file mode 100644
index 0000000000000..d972e5d8cbdd5
--- /dev/null
+++ b/drivers/hwmon/it5570_ami_ec.c
@@ -0,0 +1,1066 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * IT5570 AMI EC hwmon driver
+ *
+ * Supports fan control and temperature sensors.
+ *
+ * Supported boards:
+ * - Bosgame BeyondMax Series
+ * - CORSAIR AI WORKSTATION 300
+ * - FEVM FAEX9
+ * - GMKTec EVO-X2S
+ * - GMKTec M6 Ultra
+ * - GMKTec NucBox EVO-T1
+ * - GMKTec NucBox EVO-X2
+ * - GMKTec NucBox K12
+ * - GMKTec NucBox K15
+ * - GMKTec NucBox K4
+ * - GMKTec NucBox K5
+ * - GMKTec NucBox K6
+ * - GMKTec NucBox K8
+ * - GMKTec NucBox K9
+ * - GMKTec NucBox M6
+ * - Six United AXB35-02
+ *
+ * Copyright (C) 2026 Stefan Kerkmann <s.kerkmann@pengutronix.de>.
+ */
+
+#include <linux/acpi.h>
+#include <linux/device.h>
+#include <linux/dmi.h>
+#include <linux/err.h>
+#include <linux/hwmon.h>
+#include <linux/kernel.h>
+#include <linux/math.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/sysfs.h>
+#include <linux/types.h>
+#include <linux/units.h>
+
+#define DRV_NAME "it5570_ami_ec"
+
+#define IT5570_AMI_FAN_DUTY_MAX 100
+#define IT5570_AMI_PWM_MAX 255
+/* Setting bit 7 selects manual duty, 0 hands control back to the EC */
+#define IT5570_AMI_DUTY_MANUAL_MODE BIT(7)
+
+/**
+ * struct it5570_ami_temp_regs - Temperature input channel
+ * @label: hwmon label string
+ * @reg: EC register holding the temperature in degrees Celsius
+ */
+struct it5570_ami_temp_regs {
+	const char *label;
+	u8 reg;
+};
+
+enum it5570_ami_curve_field_id {
+	IT5570_AMI_CURVE_ENABLE,
+	IT5570_AMI_CURVE_OFF_TEMP,
+	IT5570_AMI_CURVE_START_TEMP,
+	IT5570_AMI_CURVE_FULL_TEMP,
+	IT5570_AMI_CURVE_START_DUTY,
+	IT5570_AMI_CURVE_SLOPE,
+	IT5570_AMI_CURVE_NUM_FIELDS,
+};
+
+/**
+ * struct it5570_ami_fan_curve_regs - Manual fan curve registers
+ * @reg: EC register offsets, indexed by enum it5570_ami_curve_field_id
+ *
+ * These registers are not described in the ACPI tables; the offsets were
+ * determined by inspecting the EC memory and are board specific.
+ */
+struct it5570_ami_fan_curve_regs {
+	u8 reg[IT5570_AMI_CURVE_NUM_FIELDS];
+};
+
+/**
+ * struct it5570_ami_pwm_regs - PWM output channel
+ * @duty_ctrl: EC duty control register
+ * @curve: optional fan curve, NULL if the channel has none
+ */
+struct it5570_ami_pwm_regs {
+	u8 duty_ctrl;
+	const struct it5570_ami_fan_curve_regs *curve;
+};
+
+/**
+ * struct it5570_ami_tachometer_regs - Tachometer input channel
+ * @label: hwmon label string
+ * @rpm_high: EC register holding the high byte of the RPM
+ * @rpm_low: EC register holding the low byte of the RPM
+ */
+struct it5570_ami_tachometer_regs {
+	const char *label;
+	u8 rpm_high;
+	u8 rpm_low;
+};
+
+/**
+ * struct it5570_ami_board_data - Board register maps
+ * @pwm: PWM channel registers, indexed by hwmon channel
+ * @num_pwm: number of entries in @pwm
+ * @tach: tachometer channel registers, indexed by hwmon channel
+ * @num_tach: number of entries in @tach
+ * @temp: temperature channel registers, indexed by hwmon channel
+ * @num_temp: number of entries in @temp
+ *
+ * The chip provides at most 8 PWM channels, 3 tachometers and 8 ADC inputs.
+ */
+struct it5570_ami_board_data {
+	const struct it5570_ami_pwm_regs *pwm;
+	size_t num_pwm;
+	const struct it5570_ami_tachometer_regs *tach;
+	size_t num_tach;
+	const struct it5570_ami_temp_regs *temp;
+	size_t num_temp;
+};
+
+/* Board-specific register maps */
+
+static const struct it5570_ami_fan_curve_regs pwm_fan_curves[] = {
+	{
+		.reg = {
+			[IT5570_AMI_CURVE_ENABLE] = 0xa0,
+			[IT5570_AMI_CURVE_OFF_TEMP] = 0xa1,
+			[IT5570_AMI_CURVE_START_TEMP] = 0xa2,
+			[IT5570_AMI_CURVE_FULL_TEMP] = 0xa3,
+			[IT5570_AMI_CURVE_START_DUTY] = 0xa4,
+			[IT5570_AMI_CURVE_SLOPE] = 0xa5,
+		},
+	},
+	{
+		.reg = {
+			[IT5570_AMI_CURVE_ENABLE] = 0xa6,
+			[IT5570_AMI_CURVE_OFF_TEMP] = 0xa7,
+			[IT5570_AMI_CURVE_START_TEMP] = 0xa8,
+			[IT5570_AMI_CURVE_FULL_TEMP] = 0xa9,
+			[IT5570_AMI_CURVE_START_DUTY] = 0xaa,
+			[IT5570_AMI_CURVE_SLOPE] = 0xab,
+		},
+	},
+};
+
+/*
+ * IT5570 register layout used by the AMI BIOS implementation. All supported
+ * boards declare the same EC field offsets.
+ */
+static const struct it5570_ami_pwm_regs pwm_default[] = {
+	{ .duty_ctrl = 0x33 },
+	{ .duty_ctrl = 0x34 },
+};
+
+/* PWM channels with a fan curve, for boards with a verified curve map. */
+static const struct it5570_ami_pwm_regs pwm_with_curve[] = {
+	{ .duty_ctrl = 0x33, .curve = &pwm_fan_curves[0] },
+	{ .duty_ctrl = 0x34, .curve = &pwm_fan_curves[1] },
+};
+
+static const struct it5570_ami_tachometer_regs tach_default[] = {
+	{ .label = "CPU", .rpm_high = 0x35, .rpm_low = 0x36 },
+	{ .label = "SYS", .rpm_high = 0x37, .rpm_low = 0x38 },
+};
+
+static const struct it5570_ami_temp_regs temp_default[] = {
+	{ .label = "CPU", .reg = 0x70 },
+	{ .label = "GPU", .reg = 0x71 },
+	{ .label = "CPAD", .reg = 0x72 },
+	{ .label = "GPAD", .reg = 0x73 },
+};
+
+static const struct it5570_ami_board_data it5570_default = {
+	.pwm = pwm_default,
+	.num_pwm = ARRAY_SIZE(pwm_default),
+	.tach = tach_default,
+	.num_tach = ARRAY_SIZE(tach_default),
+	.temp = temp_default,
+	.num_temp = ARRAY_SIZE(temp_default),
+};
+
+static const struct it5570_ami_board_data it5570_with_pwm_curves = {
+	.pwm = pwm_with_curve,
+	.num_pwm = ARRAY_SIZE(pwm_with_curve),
+	.tach = tach_default,
+	.num_tach = ARRAY_SIZE(tach_default),
+	.temp = temp_default,
+	.num_temp = ARRAY_SIZE(temp_default),
+};
+
+static const struct dmi_system_id it5570_ami_dmi[] = {
+	{
+		/* GMKTec NucBox EVO-T1, BIOS 2.04 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox_EVO-T1"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "2.04"),
+		},
+		.driver_data = (void *)&it5570_with_pwm_curves,
+	},
+	{
+		/* GMKTec NucBox EVO-X2, BIOS 1.04 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox_EVO-X2"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "EVO-X2 1.04"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* GMKTec NucBox EVO-X2, BIOS 1.05 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox_EVO-X2"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "EVO-X2 1.05"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* GMKTec NucBox EVO-X2, BIOS 1.09 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox_EVO-X2"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "EVO-X2 1.09"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* GMKTec NucBox EVO-X2, BIOS 1.12 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox_EVO-X2"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "EVO-X2 1.12"),
+		},
+		.driver_data = (void *)&it5570_with_pwm_curves,
+	},
+	{
+		/* GMKTec NucBox EVO-X2, BIOS 1.13 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox_EVO-X2"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "EVO-X2 1.13"),
+		},
+		.driver_data = (void *)&it5570_with_pwm_curves,
+	},
+	{
+		/* GMKTec EVO-X2S, BIOS 1.13 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "EVO-X2"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "EVO-X2S 1.13"),
+		},
+		.driver_data = (void *)&it5570_with_pwm_curves,
+	},
+	{
+		/* GMKTec NucBox K4, BIOS 1.10 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox K4"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "110"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* GMKTec NucBox K5, BIOS 1.03 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox K5"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "103"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* GMKTec NucBox K6, BIOS 1.03 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox K6"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "103"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* GMKTec NucBox K8, BIOS 1.07 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox K8"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "NucBox K8 1.07"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* GMKTec NucBox K9, BIOS 1.22 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox K9"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "1.22"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* GMKTec NucBox K12, BIOS 2.07 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "K12"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "K12 2.07"),
+		},
+		.driver_data = (void *)&it5570_with_pwm_curves,
+	},
+	{
+		/* GMKTec NucBox K15, BIOS 1.04 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox_K15"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "1.04"),
+		},
+		.driver_data = (void *)&it5570_with_pwm_curves,
+	},
+	{
+		/* GMKTec NucBox M6, BIOS 1.03 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox M6"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "103"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* GMKTec M6 Ultra, BIOS 1.06 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "M6 Ultra"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "M6 Ultra 1.06"),
+		},
+		.driver_data = (void *)&it5570_with_pwm_curves,
+	},
+	{
+		/* Bosgame BeyondMax Series, BIOS 1.07 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Bosgame"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "BeyondMax Series"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "1.07"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* Bosgame BeyondMax Series, BIOS 1.09 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "BOSGAME LIMITED"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "BeyondMax Series"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "1.09"),
+		},
+		.driver_data = (void *)&it5570_with_pwm_curves,
+	},
+	{
+		/* Bosgame BeyondMax Series, BIOS 1.10 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "BOSGAME LIMITED"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "BeyondMax Series"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "1.10"),
+		},
+		.driver_data = (void *)&it5570_with_pwm_curves,
+	},
+	{
+		/* Bosgame BeyondMax Series, BIOS 3.12 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "BOSGAME LIMITED"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "BeyondMax Series"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "3.12"),
+		},
+		.driver_data = (void *)&it5570_with_pwm_curves,
+	},
+	{
+		/* FEVM FAEX9, BIOS 3.03 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "FEVM"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FAEX9"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "3.03"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* Six United AXB35-02, BIOS 1.06 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Six United Intelligent Tech. CO.,Ltd."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "AXB35-02"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "1.06"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* Six United AXB35-02, BIOS 3.04 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Six United Intelligent Tech. CO.,Ltd."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "AXB35-02"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "3.04"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{
+		/* CORSAIR AI WORKSTATION 300, BIOS 3.06 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "CORSAIR"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CORSAIR AI WORKSTATION 300"),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "AXB35-02 3.06"),
+		},
+		.driver_data = (void *)&it5570_default,
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(dmi, it5570_ami_dmi);
+
+static const struct it5570_ami_board_data *it5570_ami_board(void)
+{
+	const struct dmi_system_id *dmi = dmi_first_match(it5570_ami_dmi);
+
+	return dmi ? dmi->driver_data : NULL;
+}
+
+/* hwmon pwmN_enable values */
+enum it5570_ami_pwm_mode {
+	PWM_MODE_FULL_SPEED = 0,
+	PWM_MODE_MANUAL = 1,
+	PWM_MODE_AUTO = 2,
+	PWM_MODE_CURVE = 3, /* board fan curve */
+};
+
+/**
+ * struct it5570_ami_data - Driver private data
+ * @board: board register map
+ * @chip: hwmon chip info, built at probe time
+ * @curve_group: fan curve attribute group, built at probe time
+ * @curve_groups: NULL-terminated array of extra hwmon attribute groups
+ */
+struct it5570_ami_data {
+	const struct it5570_ami_board_data *board;
+	struct hwmon_chip_info chip;
+	struct attribute_group curve_group;
+	const struct attribute_group *curve_groups[2];
+};
+
+static int it5570_ami_read_rpm(const struct it5570_ami_tachometer_regs *tach,
+			       long *rpm)
+{
+	u8 hi_before, hi_after, lo;
+	int attempt;
+	int ret;
+
+	for (attempt = 0; attempt < 3; attempt++) {
+		ret = ec_read(tach->rpm_high, &hi_before);
+		if (ret)
+			return ret;
+		ret = ec_read(tach->rpm_low, &lo);
+		if (ret)
+			return ret;
+		ret = ec_read(tach->rpm_high, &hi_after);
+		if (ret)
+			return ret;
+		if (hi_before != hi_after)
+			continue;
+
+		*rpm = (hi_after << 8) | lo;
+		return 0;
+	}
+
+	return -EIO;
+}
+
+static int it5570_ami_read_temp(const struct it5570_ami_temp_regs *temp,
+				long *val)
+{
+	int ret;
+	u8 reg;
+
+	ret = ec_read(temp->reg, &reg);
+	if (ret)
+		return ret;
+
+	*val = reg * MILLIDEGREE_PER_DEGREE;
+	return 0;
+}
+
+static int it5570_ami_read_pwm(const struct it5570_ami_pwm_regs *pwm, long *val)
+{
+	int ret;
+	u8 reg;
+
+	ret = ec_read(pwm->duty_ctrl, &reg);
+	if (ret)
+		return ret;
+
+	reg &= ~IT5570_AMI_DUTY_MANUAL_MODE;
+	if (reg > IT5570_AMI_FAN_DUTY_MAX)
+		reg = IT5570_AMI_FAN_DUTY_MAX;
+
+	*val = DIV_ROUND_CLOSEST(reg * IT5570_AMI_PWM_MAX,
+				 IT5570_AMI_FAN_DUTY_MAX);
+	return 0;
+}
+
+static int it5570_ami_read_pwm_enable(const struct it5570_ami_pwm_regs *pwm,
+				      long *val)
+{
+	const struct it5570_ami_fan_curve_regs *curve = pwm->curve;
+	int ret;
+	u8 reg;
+
+	ret = ec_read(pwm->duty_ctrl, &reg);
+	if (ret)
+		return ret;
+
+	if (reg == (IT5570_AMI_DUTY_MANUAL_MODE | IT5570_AMI_FAN_DUTY_MAX)) {
+		*val = PWM_MODE_FULL_SPEED;
+		return 0;
+	}
+
+	if (reg & IT5570_AMI_DUTY_MANUAL_MODE) {
+		*val = PWM_MODE_MANUAL;
+		return 0;
+	}
+
+	*val = PWM_MODE_AUTO;
+
+	if (curve) {
+		ret = ec_read(curve->reg[IT5570_AMI_CURVE_ENABLE], &reg);
+		if (ret)
+			return ret;
+
+		if (reg) {
+			*val = PWM_MODE_CURVE;
+			return 0;
+		}
+	}
+
+	return 0;
+}
+
+static int it5570_ami_disable_curve(const struct it5570_ami_pwm_regs *pwm)
+{
+	const struct it5570_ami_fan_curve_regs *curve = pwm->curve;
+
+	if (!curve)
+		return 0;
+
+	return ec_write(curve->reg[IT5570_AMI_CURVE_ENABLE], 0);
+}
+
+static int it5570_ami_write_duty(const struct it5570_ami_pwm_regs *pwm, u8 duty)
+{
+	int ret;
+
+	ret = it5570_ami_disable_curve(pwm);
+	if (ret)
+		return ret;
+
+	return ec_write(pwm->duty_ctrl, IT5570_AMI_DUTY_MANUAL_MODE | duty);
+}
+
+static int it5570_ami_write_pwm(const struct it5570_ami_pwm_regs *pwm, long val)
+{
+	u8 duty;
+
+	duty = DIV_ROUND_CLOSEST(val * IT5570_AMI_FAN_DUTY_MAX,
+				 IT5570_AMI_PWM_MAX);
+	return it5570_ami_write_duty(pwm, duty);
+}
+
+static int it5570_ami_write_pwm_enable(const struct it5570_ami_pwm_regs *pwm,
+				       enum it5570_ami_pwm_mode mode)
+{
+	const struct it5570_ami_fan_curve_regs *curve = pwm->curve;
+	int ret;
+	u8 reg;
+
+	if (mode == PWM_MODE_FULL_SPEED)
+		return it5570_ami_write_duty(pwm, IT5570_AMI_FAN_DUTY_MAX);
+
+	ret = ec_read(pwm->duty_ctrl, &reg);
+	if (ret)
+		return ret;
+
+	reg &= ~IT5570_AMI_DUTY_MANUAL_MODE;
+
+	if (mode == PWM_MODE_CURVE) {
+		/*
+		 * The manual duty bit takes precedence over the fan curve, so
+		 * clear it before handing control to the curve.
+		 */
+		ret = ec_write(pwm->duty_ctrl, reg);
+		if (ret)
+			return ret;
+
+		return ec_write(curve->reg[IT5570_AMI_CURVE_ENABLE], 1);
+	}
+
+	ret = it5570_ami_disable_curve(pwm);
+	if (ret)
+		return ret;
+
+	if (mode == PWM_MODE_MANUAL)
+		reg |= IT5570_AMI_DUTY_MANUAL_MODE;
+
+	return ec_write(pwm->duty_ctrl, reg);
+}
+
+static int it5570_ami_hwmon_read(struct device *dev,
+				 enum hwmon_sensor_types type, u32 attr,
+				 int channel, long *val)
+{
+	struct it5570_ami_data *data = dev_get_drvdata(dev);
+	const struct it5570_ami_board_data *board = data->board;
+	const struct it5570_ami_pwm_regs *pwm;
+
+	switch (type) {
+	case hwmon_temp:
+		if (attr != hwmon_temp_input || channel >= board->num_temp)
+			return -EOPNOTSUPP;
+		return it5570_ami_read_temp(&board->temp[channel], val);
+	case hwmon_fan:
+		if (attr != hwmon_fan_input || channel >= board->num_tach)
+			return -EOPNOTSUPP;
+		return it5570_ami_read_rpm(&board->tach[channel], val);
+	case hwmon_pwm:
+		if (channel >= board->num_pwm)
+			return -EOPNOTSUPP;
+
+		pwm = &board->pwm[channel];
+
+		switch (attr) {
+		case hwmon_pwm_input:
+			return it5570_ami_read_pwm(pwm, val);
+		case hwmon_pwm_enable:
+			return it5570_ami_read_pwm_enable(pwm, val);
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int it5570_ami_hwmon_write(struct device *dev,
+				  enum hwmon_sensor_types type, u32 attr,
+				  int channel, long val)
+{
+	struct it5570_ami_data *data = dev_get_drvdata(dev);
+	const struct it5570_ami_board_data *board = data->board;
+	const struct it5570_ami_pwm_regs *pwm;
+
+	if (type != hwmon_pwm || channel >= board->num_pwm)
+		return -EOPNOTSUPP;
+
+	pwm = &board->pwm[channel];
+
+	switch (attr) {
+	case hwmon_pwm_input:
+		if (val < 0 || val > IT5570_AMI_PWM_MAX)
+			return -EINVAL;
+		return it5570_ami_write_pwm(pwm, val);
+	case hwmon_pwm_enable:
+		if (val < PWM_MODE_FULL_SPEED || val > PWM_MODE_CURVE)
+			return -EINVAL;
+		if (val == PWM_MODE_CURVE && !pwm->curve)
+			return -EINVAL;
+		return it5570_ami_write_pwm_enable(pwm, val);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int it5570_ami_hwmon_read_string(struct device *dev,
+					enum hwmon_sensor_types type, u32 attr,
+					int channel, const char **str)
+{
+	struct it5570_ami_data *data = dev_get_drvdata(dev);
+	const struct it5570_ami_board_data *board = data->board;
+
+	switch (type) {
+	case hwmon_temp:
+		if (channel >= board->num_temp)
+			return -EOPNOTSUPP;
+		*str = board->temp[channel].label;
+		return 0;
+	case hwmon_fan:
+		if (channel >= board->num_tach)
+			return -EOPNOTSUPP;
+		*str = board->tach[channel].label;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static umode_t it5570_ami_hwmon_is_visible(const void *drvdata,
+					   enum hwmon_sensor_types type,
+					   u32 attr, int channel)
+{
+	if (type == hwmon_temp || type == hwmon_fan)
+		return 0444;
+	if (type == hwmon_pwm &&
+	    (attr == hwmon_pwm_input || attr == hwmon_pwm_enable))
+		return 0644;
+	return 0;
+}
+
+static const struct hwmon_ops it5570_ami_hwmon_ops = {
+	.is_visible = it5570_ami_hwmon_is_visible,
+	.read = it5570_ami_hwmon_read,
+	.read_string = it5570_ami_hwmon_read_string,
+	.write = it5570_ami_hwmon_write,
+};
+
+/* hwmon channel info */
+
+static int it5570_ami_add_hwmon_type(struct device *dev,
+				     const struct hwmon_channel_info **info,
+				     unsigned int *idx,
+				     enum hwmon_sensor_types type,
+				     unsigned int count, u32 config)
+{
+	struct hwmon_channel_info *channel;
+	unsigned int i;
+	u32 *cfg;
+
+	channel = devm_kzalloc(dev, sizeof(*channel), GFP_KERNEL);
+	cfg = devm_kcalloc(dev, count + 1, sizeof(*cfg), GFP_KERNEL);
+	if (!channel || !cfg)
+		return -ENOMEM;
+
+	for (i = 0; i < count; i++)
+		cfg[i] = config;
+
+	channel->type = type;
+	channel->config = cfg;
+	info[(*idx)++] = channel;
+
+	return 0;
+}
+
+static int it5570_ami_build_hwmon_info(struct device *dev,
+				       struct it5570_ami_data *data)
+{
+	const struct it5570_ami_board_data *board = data->board;
+	const struct hwmon_channel_info **info;
+	const struct {
+		enum hwmon_sensor_types type;
+		unsigned int count;
+		u32 config;
+	} types[] = {
+		{ hwmon_temp, board->num_temp, HWMON_T_INPUT | HWMON_T_LABEL },
+		{ hwmon_fan, board->num_tach, HWMON_F_INPUT | HWMON_F_LABEL },
+		{ hwmon_pwm, board->num_pwm,
+		  HWMON_PWM_INPUT | HWMON_PWM_ENABLE },
+	};
+	unsigned int i, idx = 0;
+	int ret;
+
+	info = devm_kcalloc(dev, ARRAY_SIZE(types) + 1, sizeof(*info),
+			    GFP_KERNEL);
+	if (!info)
+		return -ENOMEM;
+
+	for (i = 0; i < ARRAY_SIZE(types); i++) {
+		if (!types[i].count)
+			continue;
+
+		ret = it5570_ami_add_hwmon_type(dev, info, &idx, types[i].type,
+						types[i].count,
+						types[i].config);
+		if (ret)
+			return ret;
+	}
+
+	data->chip.ops = &it5570_ami_hwmon_ops;
+	data->chip.info = info;
+
+	return 0;
+}
+
+/* Fan curve sysfs attributes */
+
+/**
+ * struct it5570_ami_curve_attr_info - Fan curve sysfs attribute descriptor
+ * @name: attribute name suffix, e.g. "auto_point1_temp"
+ * @field: curve register field, or IT5570_AMI_CURVE_NUM_FIELDS for a
+ *	   register-less attribute that always shows @fixed
+ * @fixed: display value for attributes without a register
+ * @max: maximum accepted value, in display units
+ * @mul: register value -> display value scaling numerator
+ * @div: register value -> display value scaling denominator
+ * @writable: whether the attribute accepts stores
+ */
+struct it5570_ami_curve_attr_info {
+	const char *name;
+	enum it5570_ami_curve_field_id field;
+	u32 fixed;
+	u32 max;
+	u32 mul, div;
+	bool writable;
+};
+
+/*
+ * The EC exposes three temperature trip points: fan off, fan start and full
+ * speed.  Map them to the standard pwmN_auto_pointN_temp/pwm ABI.  The off
+ * and full-speed PWM values are hard-wired to 0 and 255, respectively.
+ */
+static const struct it5570_ami_curve_attr_info it5570_ami_curve_attrs[] = {
+	{
+		.name = "auto_point1_temp",
+		.field = IT5570_AMI_CURVE_OFF_TEMP,
+		.max = 60 * MILLIDEGREE_PER_DEGREE,
+		.mul = MILLIDEGREE_PER_DEGREE,
+		.div = 1,
+		.writable = true,
+	},
+	{
+		.name = "auto_point1_pwm",
+		.field = IT5570_AMI_CURVE_NUM_FIELDS,
+		.fixed = 0,
+	},
+	{
+		.name = "auto_point2_temp",
+		.field = IT5570_AMI_CURVE_START_TEMP,
+		.max = 65 * MILLIDEGREE_PER_DEGREE,
+		.mul = MILLIDEGREE_PER_DEGREE,
+		.div = 1,
+		.writable = true,
+	},
+	{
+		.name = "auto_point2_pwm",
+		.field = IT5570_AMI_CURVE_START_DUTY,
+		.max = IT5570_AMI_PWM_MAX,
+		.mul = IT5570_AMI_PWM_MAX,
+		.div = IT5570_AMI_FAN_DUTY_MAX,
+		.writable = true,
+	},
+	{
+		.name = "auto_point3_temp",
+		.field = IT5570_AMI_CURVE_FULL_TEMP,
+		.max = 110 * MILLIDEGREE_PER_DEGREE,
+		.mul = MILLIDEGREE_PER_DEGREE,
+		.div = 1,
+		.writable = true,
+	},
+	{
+		.name = "auto_point3_pwm",
+		.field = IT5570_AMI_CURVE_NUM_FIELDS,
+		.fixed = IT5570_AMI_PWM_MAX,
+	},
+	{
+		.name = "auto_slope",
+		.field = IT5570_AMI_CURVE_SLOPE,
+		.max = 5,
+		.mul = 1,
+		.div = 1,
+		.writable = true,
+	},
+};
+
+/**
+ * struct it5570_ami_curve_attr - Fan curve sysfs attribute instance
+ * @dev_attr: the sysfs device attribute
+ * @curve: curve registers the attribute operates on
+ * @info: attribute descriptor
+ */
+struct it5570_ami_curve_attr {
+	struct device_attribute dev_attr;
+	const struct it5570_ami_fan_curve_regs *curve;
+	const struct it5570_ami_curve_attr_info *info;
+};
+
+static ssize_t it5570_ami_curve_show(struct device *dev,
+				     struct device_attribute *attr, char *buf)
+{
+	struct it5570_ami_curve_attr *ca =
+		container_of(attr, struct it5570_ami_curve_attr, dev_attr);
+	const struct it5570_ami_curve_attr_info *info = ca->info;
+	int ret;
+	u32 val;
+	u8 reg;
+
+	if (info->field == IT5570_AMI_CURVE_NUM_FIELDS)
+		return sysfs_emit(buf, "%u\n", info->fixed);
+
+	ret = ec_read(ca->curve->reg[info->field], &reg);
+	if (ret)
+		return ret;
+
+	val = DIV_ROUND_CLOSEST(reg * info->mul, info->div);
+	if (val > info->max)
+		val = info->max;
+
+	return sysfs_emit(buf, "%u\n", val);
+}
+
+static ssize_t it5570_ami_curve_store(struct device *dev,
+				      struct device_attribute *attr,
+				      const char *buf, size_t count)
+{
+	struct it5570_ami_curve_attr *ca =
+		container_of(attr, struct it5570_ami_curve_attr, dev_attr);
+	const struct it5570_ami_curve_attr_info *info = ca->info;
+	unsigned int val;
+	int ret;
+	u8 reg;
+
+	if (!info->writable)
+		return -EACCES;
+
+	ret = kstrtouint(buf, 10, &val);
+	if (ret)
+		return ret;
+
+	if (val > info->max)
+		return -EINVAL;
+
+	reg = DIV_ROUND_CLOSEST(val * info->div, info->mul);
+
+	ret = ec_write(ca->curve->reg[info->field], reg);
+	if (ret)
+		return ret;
+
+	return count;
+}
+
+static int it5570_ami_build_curve_group(struct device *dev,
+					struct it5570_ami_data *data)
+{
+	const struct it5570_ami_board_data *board = data->board;
+	unsigned int pwm, i, idx = 0;
+	struct it5570_ami_curve_attr *ca;
+	unsigned int num_attrs = 0;
+	struct attribute **attrs;
+
+	for (pwm = 0; pwm < board->num_pwm; pwm++)
+		if (board->pwm[pwm].curve)
+			num_attrs += ARRAY_SIZE(it5570_ami_curve_attrs);
+
+	if (!num_attrs)
+		return 0;
+
+	ca = devm_kcalloc(dev, num_attrs, sizeof(*ca), GFP_KERNEL);
+	attrs = devm_kcalloc(dev, num_attrs + 1, sizeof(*attrs), GFP_KERNEL);
+	if (!ca || !attrs)
+		return -ENOMEM;
+
+	for (pwm = 0; pwm < board->num_pwm; pwm++) {
+		const struct it5570_ami_fan_curve_regs *curve =
+			board->pwm[pwm].curve;
+
+		if (!curve)
+			continue;
+
+		for (i = 0; i < ARRAY_SIZE(it5570_ami_curve_attrs); i++) {
+			const struct it5570_ami_curve_attr_info *info =
+				&it5570_ami_curve_attrs[i];
+			struct it5570_ami_curve_attr *cur = &ca[idx];
+			const char *name;
+
+			name = devm_kasprintf(dev, GFP_KERNEL, "pwm%u_%s",
+					      pwm + 1, info->name);
+			if (!name)
+				return -ENOMEM;
+
+			cur->curve = curve;
+			cur->info = info;
+			cur->dev_attr.attr.name = name;
+			cur->dev_attr.attr.mode = info->writable ? 0644 : 0444;
+			cur->dev_attr.show = it5570_ami_curve_show;
+			if (info->writable)
+				cur->dev_attr.store = it5570_ami_curve_store;
+			sysfs_attr_init(&cur->dev_attr.attr);
+			attrs[idx++] = &cur->dev_attr.attr;
+		}
+	}
+
+	data->curve_group.attrs = attrs;
+	data->curve_groups[0] = &data->curve_group;
+
+	return 0;
+}
+
+static int it5570_ami_probe(struct platform_device *pdev)
+{
+	const struct it5570_ami_board_data *board = it5570_ami_board();
+	struct device *dev = &pdev->dev;
+	struct it5570_ami_data *data;
+	struct device *hwmon_dev;
+	int ret;
+
+	if (!board)
+		return dev_err_probe(dev, -ENODEV, "unsupported board\n");
+
+	data = devm_kzalloc(dev, sizeof(*data), GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data->board = board;
+
+	ret = it5570_ami_build_hwmon_info(dev, data);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to build hwmon channel info\n");
+
+	ret = it5570_ami_build_curve_group(dev, data);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to build fan curve attributes\n");
+
+	platform_set_drvdata(pdev, data);
+
+	hwmon_dev = devm_hwmon_device_register_with_info(
+		dev, DRV_NAME, data, &data->chip,
+		data->curve_group.attrs ? data->curve_groups : NULL);
+	if (IS_ERR(hwmon_dev))
+		return dev_err_probe(dev, PTR_ERR(hwmon_dev),
+				     "failed to register hwmon device\n");
+
+	return 0;
+}
+
+static struct platform_driver it5570_ami_driver = {
+	.driver = {
+		.name = DRV_NAME,
+	},
+	.probe = it5570_ami_probe,
+};
+
+static struct platform_device *it5570_ami_pdev;
+
+static int __init it5570_ami_init(void)
+{
+	struct platform_device *pdev;
+	int ret;
+
+	if (!it5570_ami_board())
+		return -ENODEV;
+
+	if (!ec_get_handle())
+		return -ENODEV;
+
+	ret = platform_driver_register(&it5570_ami_driver);
+	if (ret)
+		return ret;
+
+	pdev = platform_device_register_simple(DRV_NAME, PLATFORM_DEVID_NONE,
+					       NULL, 0);
+	if (IS_ERR(pdev)) {
+		platform_driver_unregister(&it5570_ami_driver);
+		return PTR_ERR(pdev);
+	}
+	it5570_ami_pdev = pdev;
+
+	return 0;
+}
+
+static void __exit it5570_ami_exit(void)
+{
+	platform_device_unregister(it5570_ami_pdev);
+	platform_driver_unregister(&it5570_ami_driver);
+}
+module_init(it5570_ami_init);
+module_exit(it5570_ami_exit);
+
+MODULE_AUTHOR("Stefan Kerkmann");
+MODULE_DESCRIPTION("ITE IT5570 EC hwmon driver");
+MODULE_LICENSE("GPL");

-- 
2.47.3

