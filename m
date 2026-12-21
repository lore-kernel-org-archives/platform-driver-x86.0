Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857114;
	b=H4kn0SZFUQfZJeCkGt95mvK132iAn9Nb6rNJu8Ee1ON+HULEGEw25Sx5O/bcqnXb+3e/
	 04AUcy5s16s8Rkrc+Agpiajn9E1YwvL77A0/TpEtP2oR55mlNt+Yh5dmyWudUufLMWjD+
	 hehKrJV0JS7o+YFLIwcUB+xsPPtV+Eb3pY+nb/FO6N3oyulMnGjEsv8cfxEr5JJs/XOjV
	 RF4rcq590RJJDU8CiV5DltRxArTwkFZIF2HE1TX8OKOiJXxkHk7ZBa15NCq1ncdgbdnZ/
	 tMrJSe200pO+KN1k+bVShEomuFpmBFO0wd/VmvOX895v+kpFI3A29WPVoWO4Agwx97Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857114;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=jMCXYTJh8myxvTmGOn8DdGQTP7APdFSAJ+elp2BwHEY=;
	b=YG8k8dTMuDwywFxfhJQo346A2EjX0ca0l8x+7U7f/JbbQBNW3qBSLYwfHs2Zy6BLzl+A
	 EgFAUI5YtH64ltSx1Iho6Omdik92xa9/oE6uCMrZWHOuZyG/e/yLXPT+fbcQL7/DkD9CT
	 G26frmvf6bTR32b/0AsZXd8DclawwXWJYvKrNL5upQqUassgHmFVOaMn+gmiEAeA5dniF
	 aTwTVmj3/vFfmumoy5Rtr6CdBp/gAgy0StMqsZPtUlwoEm7oCcucjU0gmZ9pqJ0r8wG3n
	 gGjGJhBOb/61bnHT53gs7tCKLN19SydfJky2PECjxb+QFBRW83KqT1fnA20EqxSoCiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=tzfS14JV;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7E8606A31A;
	Mon, 21 Dec 2026 12:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=tzfS14JV
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id 4B0992FC0049;
	Mon, 21 Dec 2026 13:45:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1797857105;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=jMCXYTJh8myxvTmGOn8DdGQTP7APdFSAJ+elp2BwHEY=;
	b=tzfS14JVmj9PNwQik06oYaMEkpUZYJ3DaMwMm0NC5aKiOGZW3oeNmD3AIc8S5J3bEmmCNo
	xRbw5eyewWWuLwjHEWm2tGwsTYvHcGjsvBDQGXU7otbUZFWdt6xg6PO/PzoYdw6JLfIRcU
	GHgV/BHAe/c7UqkJYXfq9waTBkzSilA=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Date: Mon, 21 Dec 2026 13:44:41 +0100
Subject: [PATCH v5] platform/x86/tuxedo: Implement TUXEDO TUXI ACPI TFAN
 via hwmon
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-b4-tuxi-v5-1-ae4acc714825@tuxedocomputers.com>
X-B4-Tracking: v=1; b=H4sIADgfKWsC/z2NwQ7CIAxAf2XpWQwgOONp/2F2cKy4mjgWYGRm2
 b8LM3rra15fVwjoCQNcqxU8Jgrkxgz6UIEZ7uMDGfWZQXJ5FlJw1ikW54UY76wWtRFa1xyyPXm
 0tOylW/vlMHdPNLGcF2OgEJ1/76+SKt6vqv/VpJhgp15euFQcrTJNXmPvjHtNc0QfjnmCdtu2D
 6YlyVK6AAAA
X-Change-ID: 20261210-b4-tuxi-0bf517c15570
To: Werner Sembach <wse@tuxedocomputers.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Aaron Erhardt <aer@tuxedocomputers.com>
Cc: linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.16.0

The TUXEDO Sirius 16 Gen1 & Gen2 have the custom TUXEDO Interface (TUXI)
ACPI interface which currently consists of the TFAN device. This has
ACPI functions to control the built-in fans and monitor fan speeds and
CPU and GPU temperature.

This driver implements this TFAN device via the hwmon subsystem with an
added temperature check that ensures a minimum fanspeed at certain
temperatures. This allows userspace controlled, but hardware safe,
custom fan curves.

Co-developed-by: Werner Sembach <wse@tuxedocomputers.com>
Signed-off-by: Werner Sembach <wse@tuxedocomputers.com>
Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
---
Since we might expand the driver to use wmi to support older devices
with the less capable TUXI interface, I suggest it's better to put it in
the tuxedo platform driver directory.

v5:
- Replace custom lock with hwmon_lock (Sashiko)
- Remove potential races during device removal (Sashiko)
- Avoid potential overflows (Sashiko)
- Add shutdown handler (Sashiko)
- Improved error handling and reporting (Sashiko)

v4:
- Use platform_driver instead of acpi_driver
- Rework safeguard and HWMON interface
- Simplify ACPI handling
- Added locking
- Fix several style nits

v3:
- Coding style fixes
- Add cover letter

v2:
- Coding style fixes
- Different safeguard values
---
 Documentation/hwmon/index.rst                 |   1 +
 Documentation/hwmon/tuxedo_nbxx_acpi_tuxi.rst |  30 +
 MAINTAINERS                                   |   1 +
 drivers/platform/x86/tuxedo/Kconfig           |   1 +
 drivers/platform/x86/tuxedo/Makefile          |   1 +
 drivers/platform/x86/tuxedo/nbxx/Kconfig      |  15 +
 drivers/platform/x86/tuxedo/nbxx/Makefile     |   4 +
 drivers/platform/x86/tuxedo/nbxx/acpi_tuxi.c  | 789 ++++++++++++++++++++++++++
 8 files changed, 842 insertions(+)

diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index 199ca79621e9..2d3846fd9822 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -283,6 +283,7 @@ Hardware Monitoring Kernel Drivers
    tps53679
    tps546d24
    tsc1641
+   tuxedo_nbxx_acpi_tuxi
    tvs-mpfs
    twl4030-madc-hwmon
    ucd9000
diff --git a/Documentation/hwmon/tuxedo_nbxx_acpi_tuxi.rst b/Documentation/hwmon/tuxedo_nbxx_acpi_tuxi.rst
new file mode 100644
index 000000000000..1b2f0c418e80
--- /dev/null
+++ b/Documentation/hwmon/tuxedo_nbxx_acpi_tuxi.rst
@@ -0,0 +1,30 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+Kernel driver tuxedo_nbxx_acpi_tuxi
+===================================
+
+Supported laptops:
+ * TUXEDO Sirius Gen1
+ * TUXEDO Sirius Gen2
+
+Authors:
+    - Werner Sembach <wse@tuxedocomputers.com>
+    - Aaron Erhardt <aer@tuxedocomputers.com>
+
+Description:
+------------
+Some TUXEDO laptops have a TUXI ACPI interface for reading temperatures and fan
+speed and changing fan speeds of CPUs, GPUs and other generic devices.
+
+The driver is aware of and reads the following sensors:
+ * Temperature
+ * Fan speed
+
+Deviations from standard interfaces:
+ * Only pwm1_enable is writable while all other pwmN_enable are read-only.
+   Writing to pwm1_enable sets the mode globally because the TUXI interface
+   does not support setting modes individually.
+ * Written fan duty cycles might be overridden by a background worker that
+   makes sure that userspace cannot damage hardware by writing low pwm duty
+   cycles at high temperatures. This periodic safeguard makes sure that a
+   minimal pwm duty cycle is applied for high temperatures.
diff --git a/MAINTAINERS b/MAINTAINERS
index 479a7247f94b..593b7d6bb7eb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28662,6 +28662,7 @@ M:	Werner Sembach <wse@tuxedocomputers.com>
 M:	Aaron Erhardt <aer@tuxedocomputers.com>
 L:	platform-driver-x86@vger.kernel.org
 S:	Supported
+F:	Documentation/hwmon/tuxedo_nbxx_acpi_tuxi.rst
 F:	drivers/platform/x86/tuxedo/
 
 TW5864 VIDEO4LINUX DRIVER
diff --git a/drivers/platform/x86/tuxedo/Kconfig b/drivers/platform/x86/tuxedo/Kconfig
index 80be0947dddc..3d4da9d9628f 100644
--- a/drivers/platform/x86/tuxedo/Kconfig
+++ b/drivers/platform/x86/tuxedo/Kconfig
@@ -6,3 +6,4 @@
 #
 
 source "drivers/platform/x86/tuxedo/nb04/Kconfig"
+source "drivers/platform/x86/tuxedo/nbxx/Kconfig"
diff --git a/drivers/platform/x86/tuxedo/Makefile b/drivers/platform/x86/tuxedo/Makefile
index 0afe0d0f455e..28325096bd20 100644
--- a/drivers/platform/x86/tuxedo/Makefile
+++ b/drivers/platform/x86/tuxedo/Makefile
@@ -6,3 +6,4 @@
 #
 
 obj-y	+= nb04/
+obj-y	+= nbxx/
diff --git a/drivers/platform/x86/tuxedo/nbxx/Kconfig b/drivers/platform/x86/tuxedo/nbxx/Kconfig
new file mode 100644
index 000000000000..4d0c4967674a
--- /dev/null
+++ b/drivers/platform/x86/tuxedo/nbxx/Kconfig
@@ -0,0 +1,15 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# TUXEDO TUXI PLATFORM DRIVERS
+#
+
+config TUXEDO_NBXX_ACPI_TUXI
+	tristate "TUXEDO TUXI ACPI HWMON Driver"
+	depends on ACPI
+	depends on HWMON
+	help
+	  This driver implements the TUXI ACPI interface found on
+	  some TUXEDO notebooks and exposes fan control to
+	  userspace via HWMON.
+
+	  When compiled as a module it will be called tuxedo_nbxx_acpi_tuxi.
diff --git a/drivers/platform/x86/tuxedo/nbxx/Makefile b/drivers/platform/x86/tuxedo/nbxx/Makefile
new file mode 100644
index 000000000000..a56b8c742978
--- /dev/null
+++ b/drivers/platform/x86/tuxedo/nbxx/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+tuxedo_nbxx_acpi_tuxi-y			:= acpi_tuxi.o
+obj-$(CONFIG_TUXEDO_NBXX_ACPI_TUXI)	+= tuxedo_nbxx_acpi_tuxi.o
diff --git a/drivers/platform/x86/tuxedo/nbxx/acpi_tuxi.c b/drivers/platform/x86/tuxedo/nbxx/acpi_tuxi.c
new file mode 100644
index 000000000000..8fed7425513c
--- /dev/null
+++ b/drivers/platform/x86/tuxedo/nbxx/acpi_tuxi.c
@@ -0,0 +1,789 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * This driver implements the ACPI TUXI device found on some TUXEDO notebooks.
+ *
+ * For the most part, the driver simply maps HWMON to the TUXI ACPI interface.
+ * However, there are three caveats:
+ * 1. pwmN_enable can only be set to 1 (manual) or 2 (auto).
+ * 2. pwmN_enable is only writable for pwm1 and changes the value for all
+ *    devices. This is because TUXI only allows dis-/enabling of fan modes
+ *    globally.
+ * 3. A background worker that makes sure that userspace cannot damage hardware
+ *    by writing low pwm duty cycles at high temperatures. This periodic
+ *    safeguard makes sure that a minimal pwm duty cycle is applied for high
+ *    temperatures.
+ *
+ * Copyright (C) 2024-2025 Werner Sembach <wse@tuxedocomputers.com>
+ * Copyright (C) 2026 Aaron Erhardt <aer@tuxedocomputers.com>
+ */
+
+#include <linux/acpi.h>
+#include <linux/array_size.h>
+#include <linux/cleanup.h>
+#include <linux/container_of.h>
+#include <linux/delay.h>
+#include <linux/dev_printk.h>
+#include <linux/device/devres.h>
+#include <linux/devm-helpers.h>
+#include <linux/err.h>
+#include <linux/hwmon.h>
+#include <linux/init.h>
+#include <linux/jiffies.h>
+#include <linux/limits.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/types.h>
+#include <linux/units.h>
+#include <linux/workqueue.h>
+
+#define TUXI_SAFEGUARD_PERIOD		1000	/* 1s */
+#define TUXI_PWM_FAN_ON_MIN_SPEED	0x40	/* ~25% */
+
+/* If this is increased, new lines must be added to tuxi_hwmcinfo below. */
+#define TUXI_MAX_FAN_COUNT		8
+
+#define TUXI_ACPI_RESOURCE_ID		"TUXI0000"
+#define TUXI_TFAN_HANDLE_PATH		"TFAN"
+
+static const struct acpi_device_id tuxi_acpi_device_ids[] = {
+	{ TUXI_ACPI_RESOURCE_ID, 0 },
+	{ },
+};
+MODULE_DEVICE_TABLE(acpi, tuxi_acpi_device_ids);
+
+enum tuxi_tfan_fan_type {
+	TUXI_TFAN_FAN_TYPE_GENERAL	= 0,
+	TUXI_TFAN_FAN_TYPE_CPU		= 1,
+	TUXI_TFAN_FAN_TYPE_GPU		= 2,
+};
+
+#define TUXI_TFAN_FAN_MODE_AUTO		0
+#define TUXI_TFAN_FAN_MODE_MANUAL	1
+
+/*
+ * Set fan speed target
+ *
+ * Set a specific fan speed (needs manual mode)
+ *
+ * Arg0: Fan index
+ * Arg1: Fan speed as a fraction of maximum speed (0-255)
+ */
+#define TUXI_TFAN_METHOD_SET_FAN_SPEED	"SSPD"
+
+/*
+ * Get fan speed target
+ *
+ * Arg0: Fan index
+ * Returns: Current fan speed target a fraction of maximum speed (0-255)
+ */
+#define TUXI_TFAN_METHOD_GET_FAN_SPEED	"GSPD"
+
+/*
+ * Get fans count
+ *
+ * Returns: Number of individually controllable fans
+ */
+#define TUXI_TFAN_METHOD_GET_FAN_COUNT	"GCNT"
+
+/*
+ * Set fans mode
+ *
+ * Arg0: 0 = auto, 1 = manual
+ */
+#define TUXI_TFAN_METHOD_SET_FAN_MODE	"SMOD"
+
+/*
+ * Get fans mode
+ *
+ * Returns: 0 = auto, 1 = manual
+ */
+#define TUXI_TFAN_METHOD_GET_FAN_MODE	"GMOD"
+
+/*
+ * Get fan type/what the fan is pointed at
+ *
+ * Arg0: Fan index
+ * Returns: 0 = general, 1 = CPU, 2 = GPU
+ */
+#define TUXI_TFAN_METHOD_GET_FAN_TYPE	"GTYP"
+
+static const char *const tuxi_fan_type_labels[] = {
+	"general",
+	"cpu",
+	"gpu"
+};
+
+/*
+ * Get fan temperature/temperature of what the fan is pointed at
+ *
+ * Arg0: Fan index
+ * Returns: Temperature sensor value in decikelvin (offset to celsius is 273°C)
+ */
+#define TUXI_TFAN_METHOD_GET_FAN_TEMP	"GTMP"
+
+/*
+ * Get actual fan speed in RPM
+ *
+ * Arg0: Fan index
+ * Returns: Speed sensor value in revolutions per minute
+ */
+#define TUXI_TFAN_METHOD_GET_FAN_RPM	"GRPM"
+
+struct tuxi_drv_data {
+	struct device *dev;
+	acpi_handle tfan_handle;
+	struct device *hwm_dev;			/* Serialize safeguard calls using hwmon_lock */
+	bool teardown_active;			/* Prevent races during teardown */
+	struct delayed_work sg_work;		/* Safeguard work */
+	u8 fan_count;
+	const char *fan_types[TUXI_MAX_FAN_COUNT];
+	bool fan_mode_is_manual;		/* Global TUXI fan state: Auto = 0, Manual = 1 */
+	u8 req_duty[TUXI_MAX_FAN_COUNT];	/* Requested by user */
+	u8 curr_duty[TUXI_MAX_FAN_COUNT];	/* Applied by driver */
+	u8 min_duty[TUXI_MAX_FAN_COUNT];	/* PWM duty limit based on temperature reading */
+};
+
+/* ACPI abstractions */
+
+static int tuxi_eval_int(acpi_handle handle, acpi_string pathname, u64 *params,
+			 u32 param_count, long long *retval)
+{
+	struct acpi_object_list arguments;
+	union acpi_object obj[2];
+	long long data = 0;
+	acpi_status status;
+	int i;
+
+	if (param_count > 2)
+		return -EINVAL;
+
+	for (i = 0; i < param_count; i++) {
+		obj[i].type = ACPI_TYPE_INTEGER;
+		obj[i].integer.value = params[i];
+	}
+
+	arguments.count = param_count;
+	arguments.pointer = obj;
+	status = acpi_evaluate_integer(handle, pathname, &arguments, (unsigned long long *)&data);
+
+	if (ACPI_FAILURE(status))
+		return -EIO;
+
+	/* TUXI uses Ones as error code */
+	if ((s32)data == (s32)-1)
+		return -EIO;
+
+	if (retval)
+		*retval = data;
+
+	return 0;
+}
+
+static int tuxi_eval_get(struct tuxi_drv_data *data, acpi_string method, long long *retval)
+{
+	return tuxi_eval_int(data->tfan_handle, method, NULL, 0, retval);
+}
+
+static int tuxi_eval_get_1(struct tuxi_drv_data *data, acpi_string method, u64 arg,
+			   long long *retval)
+{
+	u64 args[1] = { arg };
+
+	return tuxi_eval_int(data->tfan_handle, method, args, ARRAY_SIZE(args), retval);
+}
+
+static int tuxi_eval_set_1(struct tuxi_drv_data *data, acpi_string method, u64 arg)
+{
+	return tuxi_eval_get_1(data, method, arg, NULL);
+}
+
+static int tuxi_eval_set_2(struct tuxi_drv_data *data, acpi_string method, u64 arg1, u64 arg2)
+{
+	u64 args[2] = { arg1, arg2 };
+
+	return tuxi_eval_int(data->tfan_handle, method, args, ARRAY_SIZE(args), NULL);
+}
+
+/* Hardware safeguard */
+
+struct tuxi_temp_limit {
+	long temp;	/* Temperature in Millicelsius */
+	u8 min_duty;	/* Duty cycle [0-255] */
+};
+
+/*
+ * The thermal limit of any TUXI device is around 100°C,
+ * so ramp up the fan to max when passing 90°C.
+ * This policy is somewhat arbitrary, but necessary to
+ * protect the hardware of existing TUXI devices.
+ */
+static const struct tuxi_temp_limit temp_limits[] = {
+	{ 70000, 0x4d }, /* ~30% */
+	{ 80000, 0x80 }, /* ~50% */
+	{ 90000, 0xff }, /* 100% */
+};
+
+/* This function requires a lock on hwmon_lock. */
+static int tuxi_sg_write_duty(struct tuxi_drv_data *data, int channel, u8 duty, bool force)
+{
+	u8 min_duty, new_duty;
+	int ret;
+
+	/*
+	 * The heat pipe across the VRMs is shared between both fans and
+	 * the VRMs are the most likely to go up in smoke. So it's better
+	 * to apply the minimum fan speed to all fans if either CPU or
+	 * GPU is working hard.
+	 */
+	min_duty = max_array(data->min_duty, data->fan_count);
+	if (min_duty)
+		new_duty = max(min_duty, duty);
+	else if (duty < TUXI_PWM_FAN_ON_MIN_SPEED / 2)
+		new_duty = 0;
+	else if (duty < TUXI_PWM_FAN_ON_MIN_SPEED)
+		new_duty = TUXI_PWM_FAN_ON_MIN_SPEED;
+	else
+		new_duty = duty;
+
+	if (force || new_duty != data->curr_duty[channel]) {
+		ret = tuxi_eval_set_2(data, TUXI_TFAN_METHOD_SET_FAN_SPEED,
+				      channel, new_duty);
+		if (ret)
+			return ret;
+	}
+
+	data->curr_duty[channel] = new_duty;
+	return 0;
+}
+
+/* Match temperature with limits. */
+static u8 tuxi_sg_temp_to_duty(long temp)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(temp_limits); i++)
+		if (temp_limits[i].temp > temp)
+			break;
+
+	if (i)
+		return temp_limits[i - 1].min_duty;
+
+	return 0;
+}
+
+/* This function requires a lock on hwmon_lock. */
+static void tuxi_sg_calc_min_duty(struct tuxi_drv_data *data)
+{
+	u8 new_duty, hold_duty;
+	int i, ret;
+	long temp;
+	long long retval;
+
+	for (i = 0; i < data->fan_count; i++) {
+		ret = tuxi_eval_get_1(data, TUXI_TFAN_METHOD_GET_FAN_TEMP, i, &retval);
+		/*
+		 * If reading the temperature fails, or an invalid value is reported
+		 * (273K > retval || retval > 393K), default to a high value (100°C)
+		 * to be on the safe side.
+		 */
+		if (ret || !in_range(retval, 2730, 1200))
+			temp = 100000;
+		else
+			temp = deci_kelvin_to_millicelsius_with_offset(retval, 273000);
+
+		/* Apply a hysteresis of 2°C. */
+		new_duty = tuxi_sg_temp_to_duty(temp);
+		hold_duty = tuxi_sg_temp_to_duty(temp + 2000);
+		data->min_duty[i] = clamp(data->min_duty[i], new_duty, hold_duty);
+	}
+}
+
+/*
+ * In the unlikely case, IO with the ACPI interface fails, try to fall back to
+ * auto mode so the EC can protect the hardware. Ever reaching this fallback
+ * already is highly unlikely and failing here has never been recorded so far.
+ *
+ * This function requires a lock on hwmon_lock.
+ */
+static void tuxi_sg_bail_to_auto_mode(struct tuxi_drv_data *data)
+{
+	int ret, i;
+
+	dev_warn(data->dev,
+		 "TUXI safeguard is trying to fallback to auto mode\n");
+
+	for (i = 0; i < 3; i++) {
+		ret = tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE,
+				      TUXI_TFAN_FAN_MODE_AUTO);
+		if (!ret) {
+			data->fan_mode_is_manual = TUXI_TFAN_FAN_MODE_AUTO;
+			break;
+		}
+
+		msleep(20);
+	}
+
+	if (ret)
+		dev_alert(data->dev,
+			  "TUXI safeguard fallback to auto mode failed\n");
+}
+
+/*
+ * Make sure the device doesn't overheat due to too low pwm duty cycles.
+ * Periodically query the temperature and apply minimal pwm duty cycles.
+ */
+static void tuxi_sg_periodic_work(struct work_struct *work)
+{
+	struct tuxi_drv_data *data = container_of(work, struct tuxi_drv_data, sg_work.work);
+	unsigned int i, k;
+	int ret;
+
+	guard(hwmon_lock)(data->hwm_dev);
+
+	if (data->teardown_active)
+		return;
+
+	/* Stop background work if not in manual mode. */
+	if (!data->fan_mode_is_manual)
+		return;
+
+	tuxi_sg_calc_min_duty(data);
+
+	for (i = 0; i < data->fan_count; i++) {
+		for (k = 0; k < 3; k++) {
+			/* Reapply requested duty cycle with the new min_duty. */
+			ret = tuxi_sg_write_duty(data, i, data->req_duty[i], false);
+
+			if (!ret)
+				break;
+
+			dev_warn_ratelimited(data->dev,
+					     "Failed to write pwm duty cycle from safeguard\n");
+			msleep(20);
+		}
+
+		/* Writing the new pwm duty failed. Let the EC take over for safety. */
+		if (ret) {
+			dev_crit(data->dev,
+				 "Failed to write pwm duty cycle, falling back to auto mode\n");
+
+			/*
+			 * Don't return here. If bailing worked, the next iteration
+			 * will cancel the work. If not, keep the safeguard alive in
+			 * the hope it will be able to write to the device eventually.
+			 */
+			tuxi_sg_bail_to_auto_mode(data);
+		}
+	}
+
+	schedule_delayed_work(&data->sg_work, msecs_to_jiffies(TUXI_SAFEGUARD_PERIOD));
+}
+
+/* HWMON interface */
+
+static umode_t tuxi_hwm_is_visible(const void *data, enum hwmon_sensor_types type,
+				   u32 attr, int channel)
+{
+	struct tuxi_drv_data const *drv_data = data;
+
+	/* Hide unused channels from sysfs. */
+	if (channel >= drv_data->fan_count)
+		return 0;
+
+	switch (type) {
+	case hwmon_fan:
+		return 0444;
+	case hwmon_pwm:
+		/*
+		 * TUXI only allows setting the fan modes globally.
+		 * Make every channel except the first one read-only.
+		 */
+		if (attr == hwmon_pwm_enable && channel)
+			return 0444;
+
+		return 0644;
+	case hwmon_temp:
+		return 0444;
+	default:
+		break;
+	}
+
+	return 0;
+}
+
+static int tuxi_hwm_read(struct device *dev, enum hwmon_sensor_types type,
+			 u32 attr, int channel, long *val)
+{
+	int ret = 0;
+	long long retval = 0;
+	struct tuxi_drv_data *data = dev_get_drvdata(dev);
+
+	switch (type) {
+	case hwmon_fan:
+		if (attr != hwmon_fan_input)
+			return -EOPNOTSUPP;
+
+		ret = tuxi_eval_get_1(data, TUXI_TFAN_METHOD_GET_FAN_RPM,
+				      channel, &retval);
+		break;
+	case hwmon_temp:
+		if (attr != hwmon_temp_input)
+			return -EOPNOTSUPP;
+
+		ret = tuxi_eval_get_1(data, TUXI_TFAN_METHOD_GET_FAN_TEMP,
+				      channel, &retval);
+
+		/* TUXI uses 273°C as constant for temperature conversions. */
+		retval = deci_kelvin_to_millicelsius_with_offset(retval, 273000);
+		break;
+	case hwmon_pwm:
+		switch (attr) {
+		case hwmon_pwm_enable:
+			retval = data->fan_mode_is_manual ? 1 : 2;
+			break;
+		case hwmon_pwm_input:
+			/*
+			 * Report the requested value. There's no benefit in making
+			 * the safeguard visible to userspace.
+			 */
+			if (data->fan_mode_is_manual)
+				retval = data->req_duty[channel];
+			else
+				ret = tuxi_eval_get_1(data,
+						      TUXI_TFAN_METHOD_GET_FAN_SPEED,
+						      channel, &retval);
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	if (!ret)
+		*val = clamp(retval, 0, LONG_MAX);
+
+	return ret;
+}
+
+static int tuxi_hwm_read_string(struct device *dev, enum hwmon_sensor_types type,
+				u32 attr, int channel, const char **str)
+{
+	const struct tuxi_drv_data *data = dev_get_drvdata(dev);
+
+	if ((type == hwmon_fan && attr == hwmon_fan_label) ||
+	    (type == hwmon_temp && attr == hwmon_temp_label)) {
+		*str = data->fan_types[channel];
+		return 0;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static int tuxi_hwm_write(struct device *dev, enum hwmon_sensor_types type,
+			  u32 attr, int channel, long val)
+{
+	struct tuxi_drv_data *data = dev_get_drvdata(dev);
+	u64 param;
+	int ret = 0, i;
+
+	if (type != hwmon_pwm)
+		return -EOPNOTSUPP;
+
+	if (data->teardown_active)
+		return -EBUSY;
+
+	switch (attr) {
+	case hwmon_pwm_input:
+		if (!in_range(val, 0, U8_MAX + 1))
+			return -EINVAL;
+
+		if (data->fan_mode_is_manual)
+			ret = tuxi_sg_write_duty(data, channel, val, false);
+
+		if (!ret)
+			data->req_duty[channel] = val;
+
+		return ret;
+	case hwmon_pwm_enable:
+		switch (val) {
+		case 1:
+			param = TUXI_TFAN_FAN_MODE_MANUAL;
+			break;
+		case 2:
+			param = TUXI_TFAN_FAN_MODE_AUTO;
+			break;
+		default:
+			return -EINVAL;
+		}
+
+		/* Don't do anything if the value hasn't changed. */
+		if (data->fan_mode_is_manual == param)
+			return 0;
+
+		ret = tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE, param);
+		if (ret)
+			return ret;
+
+		data->fan_mode_is_manual = param;
+
+		if (param == TUXI_TFAN_FAN_MODE_MANUAL) {
+			tuxi_sg_calc_min_duty(data);
+
+			/* Write last requested duty cycle. */
+			for (i = 0; i < data->fan_count; ++i) {
+				ret = tuxi_sg_write_duty(data, i, data->req_duty[i], true);
+				if (ret) {
+					/* Try to reset fan mode. */
+					if (!tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE,
+							     TUXI_TFAN_FAN_MODE_AUTO))
+						data->fan_mode_is_manual = false;
+
+					break;
+				}
+			}
+
+			/* The safeguard disables itself automatically in auto mode. */
+			schedule_delayed_work(&data->sg_work,
+					      msecs_to_jiffies(TUXI_SAFEGUARD_PERIOD));
+		}
+
+		return ret;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static const struct hwmon_ops tuxi_hwmops = {
+	.is_visible = tuxi_hwm_is_visible,
+	.read = tuxi_hwm_read,
+	.read_string = tuxi_hwm_read_string,
+	.write = tuxi_hwm_write
+};
+
+static const struct hwmon_channel_info *const tuxi_hwmcinfo[] = {
+	HWMON_CHANNEL_INFO(fan,
+			   HWMON_F_INPUT | HWMON_F_LABEL,
+			   HWMON_F_INPUT | HWMON_F_LABEL,
+			   HWMON_F_INPUT | HWMON_F_LABEL,
+			   HWMON_F_INPUT | HWMON_F_LABEL,
+			   HWMON_F_INPUT | HWMON_F_LABEL,
+			   HWMON_F_INPUT | HWMON_F_LABEL,
+			   HWMON_F_INPUT | HWMON_F_LABEL,
+			   HWMON_F_INPUT | HWMON_F_LABEL),
+	HWMON_CHANNEL_INFO(pwm,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
+			   HWMON_PWM_INPUT | HWMON_PWM_ENABLE),
+	HWMON_CHANNEL_INFO(temp,
+			   HWMON_T_INPUT | HWMON_T_LABEL,
+			   HWMON_T_INPUT | HWMON_T_LABEL,
+			   HWMON_T_INPUT | HWMON_T_LABEL,
+			   HWMON_T_INPUT | HWMON_T_LABEL,
+			   HWMON_T_INPUT | HWMON_T_LABEL,
+			   HWMON_T_INPUT | HWMON_T_LABEL,
+			   HWMON_T_INPUT | HWMON_T_LABEL,
+			   HWMON_T_INPUT | HWMON_T_LABEL),
+	NULL
+};
+
+static const struct hwmon_chip_info tuxi_hwminfo = {
+	.ops = &tuxi_hwmops,
+	.info = tuxi_hwmcinfo
+};
+
+static void tuxi_start_teardown(void *arg)
+{
+	struct tuxi_drv_data *data = arg;
+	int ret;
+
+	scoped_guard(hwmon_lock, data->hwm_dev) {
+		data->teardown_active = true;
+
+		ret = tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE, TUXI_TFAN_FAN_MODE_AUTO);
+		if (ret)
+			tuxi_sg_bail_to_auto_mode(data);
+		else
+			data->fan_mode_is_manual = false;
+	}
+
+	cancel_delayed_work_sync(&data->sg_work);
+}
+
+static int tuxi_hwmon_init(struct platform_device *pdev)
+{
+	struct tuxi_drv_data *data;
+	int i, ret;
+	long long retval;
+
+	data = platform_get_drvdata(pdev);
+
+	/*
+	 * The first version of TUXI TFAN didn't have the GTMP method
+	 * which is integral to this driver. So probe for existence and
+	 * abort otherwise.
+	 *
+	 * The GSPD method is also missing in that version, but both were
+	 * added in the same version so it doesn't have to be probed separately.
+	 */
+	if (!acpi_has_method(data->tfan_handle, TUXI_TFAN_METHOD_GET_FAN_TEMP))
+		return -ENODEV;
+
+	/* Check fan count. Quit if no or too many fans exist. */
+	ret = tuxi_eval_get(data, TUXI_TFAN_METHOD_GET_FAN_COUNT, &retval);
+	if (ret || retval <= 0 || retval > TUXI_MAX_FAN_COUNT)
+		return -ENODEV;
+
+	data->fan_count = retval;
+
+	/* Default to auto */
+	ret = tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE, TUXI_TFAN_FAN_MODE_AUTO);
+	if (ret)
+		return -ENODEV;
+
+	for (i = 0; i < data->fan_count; ++i) {
+		ret = tuxi_eval_get_1(data, TUXI_TFAN_METHOD_GET_FAN_TYPE, i, &retval);
+		if (ret)
+			return ret;
+		if (!in_range(retval, 0, ARRAY_SIZE(tuxi_fan_type_labels)))
+			return -ENODEV;
+		data->fan_types[i] = tuxi_fan_type_labels[retval];
+	}
+
+	/*
+	 * Take care of serializing the shutdown order. This is particularly
+	 * difficult because of the dependencies during init and shutdown.
+	 * The shutdown order is:
+	 * 1. Set the atomic teardown_active flag and enable auto
+	 *    mode. This will prevent the safeguard and hwmon_writes from
+	 *    writing to the TUXI interface while the shutdown procedure is
+	 *    running.
+	 * 2. Set the device to auto mode.
+	 * 3. Cancel safeguard.
+	 * 4. Remove HWMON device.
+	 *
+	 * The teardown_active flag is needed so that hwmon doesn't re-enable
+	 * manual mode before being removed and for the safeguard to not
+	 * access a removed HWMON device.
+	 * Be careful adjusting this because it's easy to add rare race conditions.
+	 */
+	INIT_DELAYED_WORK(&data->sg_work, tuxi_sg_periodic_work);
+
+	data->hwm_dev = devm_hwmon_device_register_with_info(&pdev->dev, "tuxedo_nbxx_acpi_tuxi",
+							     data, &tuxi_hwminfo, NULL);
+
+	if (IS_ERR(data->hwm_dev))
+		return PTR_ERR(data->hwm_dev);
+
+	return devm_add_action_or_reset(&pdev->dev, tuxi_start_teardown, data);
+}
+
+/* Platform driver */
+
+static int tuxi_platform_probe(struct platform_device *pdev)
+{
+	struct tuxi_drv_data *data;
+	struct acpi_device *acpi;
+	acpi_status status;
+
+	acpi = ACPI_COMPANION(&pdev->dev);
+	if (!acpi)
+		return -ENODEV;
+
+	data = devm_kzalloc(&pdev->dev, sizeof(*data), GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data->dev = &pdev->dev;
+
+	/* Find subdevices. */
+	status = acpi_get_handle(acpi->handle, TUXI_TFAN_HANDLE_PATH,
+				 &data->tfan_handle);
+	if (ACPI_FAILURE(status))
+		return -ENODEV;
+
+	platform_set_drvdata(pdev, data);
+
+	return tuxi_hwmon_init(pdev);
+}
+
+static void tuxi_platform_shutdown(struct platform_device *pdev)
+{
+	struct tuxi_drv_data *data = platform_get_drvdata(pdev);
+
+	tuxi_start_teardown(data);
+}
+
+static int tuxi_suspend(struct device *dev)
+{
+	struct tuxi_drv_data *data = dev_get_drvdata(dev);
+	int ret;
+
+	cancel_delayed_work_sync(&data->sg_work);
+	guard(hwmon_lock)(data->hwm_dev);
+
+	ret = tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE, TUXI_TFAN_FAN_MODE_AUTO);
+	if (ret)
+		tuxi_sg_bail_to_auto_mode(data);
+
+	return 0;
+}
+
+static int tuxi_resume(struct device *dev)
+{
+	struct tuxi_drv_data *data;
+	int ret, i;
+
+	data = dev_get_drvdata(dev);
+	guard(hwmon_lock)(data->hwm_dev);
+
+	/* Restore state. */
+	ret = tuxi_eval_set_1(data, TUXI_TFAN_METHOD_SET_FAN_MODE, data->fan_mode_is_manual);
+
+	if (ret)
+		tuxi_sg_bail_to_auto_mode(data);
+
+	if (data->fan_mode_is_manual) {
+		tuxi_sg_calc_min_duty(data);
+		for (i = 0; i < data->fan_count; i++) {
+			ret = tuxi_sg_write_duty(data, i, data->req_duty[i], true);
+			if (ret) {
+				dev_warn(data->dev, "Failed to restore pwm duty cycles\n");
+				tuxi_sg_bail_to_auto_mode(data);
+				break;
+			}
+		}
+
+		schedule_delayed_work(&data->sg_work, msecs_to_jiffies(TUXI_SAFEGUARD_PERIOD));
+	}
+
+	return ret;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(tuxi_pm_ops, tuxi_suspend, tuxi_resume);
+
+static struct platform_driver tuxi_platform_driver = {
+	.driver = {
+		.name = "tuxedo_nbxx_acpi_tuxi",
+		.acpi_match_table = tuxi_acpi_device_ids,
+		.pm = pm_sleep_ptr(&tuxi_pm_ops),
+	},
+	.probe = tuxi_platform_probe,
+	.shutdown = tuxi_platform_shutdown,
+};
+
+module_platform_driver(tuxi_platform_driver);
+
+MODULE_AUTHOR("Werner Sembach <wse@tuxedocomputers.com>");
+MODULE_AUTHOR("Aaron Erhardt <aer@tuxedocomputers.com>");
+MODULE_DESCRIPTION("Driver for TUXEDO ACPI interface");
+MODULE_LICENSE("GPL");

---
base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
change-id: 20261210-b4-tuxi-0bf517c15570

Best regards,
--  
Aaron Erhardt <aer@tuxedocomputers.com>

