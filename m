Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797713649;
	b=ZooZ1/AQRz1XAHG+i42PgAgrbCrdo/pSSq0HIT/1nSRRngZc1EIsgvRUY+YZN0mR5TFq
	 BIgCOlq4s7H52gW442tDmyTsKjadhu/Mg+0U9XmnP61w7E/fTkkcBp2iOU5wFh3cNIuhW
	 D/QfKmoA/j98lqAPzFOojfZVM9yft2xsEaUJYdtKr4EyT8UZTE04w7PfzRKYJZIxcuMu7
	 onr80d/fp4gTg4RL83gkFO3IWkFa5wsKx+3mUzZfd+znEjLa3x88ahAq7RuQ1d4uM9Isj
	 qDQlZE6LVOFzR0cFsc4d0y2RvI5K/nEQ3/XI5v7jWCoUf5I46Y/teR1FkbOMAHjzLaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=J39NgjFZxChTw8wke23BCJHG8q9x8++SkSw7d2X/MUE=;
	b=xWdOeKuLfx1D6fM+axk44eZDdJJKdkzrUyisRXWgSU4TV45Mwt3yfht5GR5gU8SuH7T2
	 mmOn4D5oekUxho5n4qDCFxF6YHgrGOm3rmV06OJcMNm0oE9+vehZSe76LdITOFmeg3KLw
	 jv2GhZ2L7dDlDUL1Hjyb6nN1oMEcV3uFRog+tluRkb3ySvgOUbzHNvp4GK2iPS9GF+v5F
	 Io9naPC8I3F+XFMxKVNyjKLxiBY63IdcJH0QB3NzQkaua54LsfDMv3yFFHbjPnlfqftEi
	 FLbfix6IcNUq0A4SySVk7yzymWjkUn4jQCdwETqcxmcVeOBBnrrOPk6s/S8LGsFWcOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="S/jhw2oG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F094C606A32F;
	Sat, 19 Dec 2026 20:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F094C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=S/jhw2oG
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.4.pengutronix.de [10.17.1.19])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0F09A205BD2;
	Sat, 19 Dec 2026 21:54:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797713646;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J39NgjFZxChTw8wke23BCJHG8q9x8++SkSw7d2X/MUE=;
	b=S/jhw2oGAwoRbxLxib1CWm9ngmOogV6nuMlXAj+DANUjrzkcIm00wRTrKWx/CzXH4C5Vs2
	dtKeSk40dHOJ4YnLTdLtjewDwmeoNhftCGggpTY3HX1KLphfwSZlx5w8FDgkhBOpazZQP5
	66WIzjenM7QCX2w7CjTM7nI0JtK6+a+oVgE8a9xt+1MoHgrR2mLSYhCO+DTOfCy31FPWJH
	XZp0T8rj9wDjZfKo8nUKwXOUEucZLCRUMFodvHtkf56JIywfuJcOesqywEnTWiRAbKm5DO
	mpjqm3MWVc8cNhln46fdzFbfwCCjiCy9LwYU3/DWqxXmACwLs52NsE+3jW0SRg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797713646; a=rsa-sha256;
	cv=none;
	b=Fbi4iLbDPYjRD0RLoZDmKwbRAEoMcpiYF2A7iKhr58S1OXxsKcEzY8z5um80RDcSQpzw7w
	6XAgOaVSAs1oZHoXT2hvLYbw/vbFdl/AlVO8PMgqluiRUhPkBjOCzaM7Ifr9zYyK5Q8uM3
	eH6Ht0itFeNqyDPehDGfuLHoYxx4+vhEsui2QZVvWoU6wxhsTbySMVorcY/UKOJBfFle1h
	60r4RPkxuUwGJ55RBS8SUdZyGC3PXYjbm3krV5/G4PJPK5EhKAjRCfkTNTpLJ2I9H/GJTN
	nNLqJGPDR7ZCpyhWKV762ghOkGOvoN+t0MoDV/RdN/s9ZN2tQw6wgHr2wVXjKw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=s.kerkmann@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797713646;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J39NgjFZxChTw8wke23BCJHG8q9x8++SkSw7d2X/MUE=;
	b=WrU3loUp6ogSi6NRX3cgV5A2Ti6/5U4MOApSCUWiM+nO0k4yXD3fvEFSyNYqNpi76Vxn30
	mzkAfA8au/3vgye0jJXM8k9tM57a4WeMJvYoJakXrvUsJr+ah840cFZRNX3MYJXgfFE2/b
	0NcGmvn1WKUoqyJG06VeFs8qMZKydStKzDHCjAEufl8/ShSYSUE3zq1rxVCXvBtBHHQJwC
	cRY6ovMgJSgTmTucZtmQzZ6uKCydvt208G+m/j5re+9gvr2DBLcBbJ2UYeQnFazZLTdYhI
	LK9FqDtRAiZbxjHPUH6WdmyoDoSqL4MDhDAuox6bxQkHCy+/YIsPzzad219bnQ==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id E139E742666;
	Sat, 19 Dec 2026 21:54:05 +0100 (CET)
From: Stefan Kerkmann <s.kerkmann@pengutronix.de>
Date: Sat, 19 Dec 2026 21:53:47 +0100
Subject: [PATCH 1/2] platform/x86: it5570_ami_wmi: add support for power
 profiles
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
Message-Id: <20261219-v7-4-topic-it5570-v1-1-0a70e8a9b234@pengutronix.de>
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

This driver adds platform profile support for ITE IT5570 embedded
controllers on a subset of boards that expose the functionality via
their exposed WMI interface.

As the EC memory register layout and WMI interface is defined by the EC
firmware and BIOS implementation it is not a universal driver. The
_ami_wmi suffix was chosen to reflect the access pattern and the fact
that all boards use a AMI-based BIOS firmware.

The driver has been developed and tested on a GMKTec NucBox K12, the
additional board support was added after scraping and inspecting the
ACPI and DMI tables of the official BIOS update files.

Tested on: GMKTec NucBox K12, kernel 7.4-rc4

Signed-off-by: Stefan Kerkmann <s.kerkmann@pengutronix.de>
---
 Documentation/wmi/devices/it5570_ami_wmi.rst |  70 ++++++
 MAINTAINERS                                  |   8 +
 drivers/platform/x86/Kconfig                 |  19 ++
 drivers/platform/x86/Makefile                |   3 +
 drivers/platform/x86/it5570_ami_wmi.c        | 315 +++++++++++++++++++++++++++
 5 files changed, 415 insertions(+)

diff --git a/Documentation/wmi/devices/it5570_ami_wmi.rst b/Documentation/wmi/devices/it5570_ami_wmi.rst
new file mode 100644
index 0000000000000..89a9ee4b327c9
--- /dev/null
+++ b/Documentation/wmi/devices/it5570_ami_wmi.rst
@@ -0,0 +1,70 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+=====================================================
+ITE IT5570 AMI WMI power mode driver (it5570_ami_wmi)
+=====================================================
+
+Introduction
+============
+
+The ``it5570_ami_wmi`` driver allows control of the platform power modes on
+systems using the ITE IT5570 embedded controller. The power modes are exposed by
+an ACPI WMI interface implemented in the AMI BIOS. The following boards are
+currently supported:
+
+- GMKTec NucBox EVO-T1
+- GMKTec NucBox EVO-X2
+- GMKTec EVO-X2S
+- GMKTec NucBox K8
+- GMKTec NucBox K9
+- GMKTec NucBox K12
+- GMKTec NucBox K15
+- GMKTec M6 Ultra
+- Bosgame BeyondMax Series
+- FEVM FAEX9
+- Six United AXB35-02
+- CORSAIR AI WORKSTATION 300
+
+WMI interface description
+=========================
+
+The WMI interface description can be decoded from the embedded binary MOF (bmof)
+data using the `bmfdec <https://github.com/pali/bmfdec>`_ utility:
+
+::
+
+  [WMI, Dynamic, Provider("WmiProv"), Locale("MS\\0x409"),
+   Description("Ip3PowerSwitch"), guid("{99D89064-8D50-42BB-BEA9-155B2E5D0FCD}")]
+  class PowerSwitchInterface {
+    [key, read] string InstanceName;
+    [read] boolean Active;
+
+    [WmiMethodId(1), Implemented, read, write, Description("Set Power Mode")]
+    void SetPowerMode([in] uint8 PowerMode, [out] uint8 ResultStatus);
+
+    [WmiMethodId(2), Implemented, read, write, Description("Get Power Mode")]
+    void GetPowerMode([out] uint8 CurrentPowerMode);
+  };
+
+The interface is a plain ACPI method block, so all commands are issued through
+the ``WMAA`` method. Its three arguments are the instance index, the method ID
+above and an input buffer. The buffer bytes map onto the ``[in]`` parameters of
+the matching MOF method.
+
+Power modes
+-----------
+
+=========  ========================
+Value      Platform profile
+=========  ========================
+0          balanced
+1          performance
+2          quiet (silent)
+=========  ========================
+
+Platform profile
+================
+
+The driver registers a platform profile device. See
+:doc:`/userspace-api/sysfs-platform_profile` for the interface. The WMI power
+modes are mapped to the ``quiet``, ``balanced`` and ``performance`` profiles.
diff --git a/MAINTAINERS b/MAINTAINERS
index 108f16c465a42..0b91109251b47 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14267,6 +14267,14 @@ S:	Maintained
 F:	Documentation/filesystems/isofs.rst
 F:	fs/isofs/
 
+IT5570 AMI WMI DRIVER
+M:	Stefan Kerkmann <s.kerkmann@pengutronix.de>
+R:	kernel@pengutronix.de
+L:	platform-driver-x86@vger.kernel.org
+S:	Maintained
+F:	Documentation/wmi/devices/it5570_ami_wmi.rst
+F:	drivers/platform/x86/it5570_ami_wmi.c
+
 IT87 HARDWARE MONITORING DRIVER
 M:	Jean Delvare <jdelvare@suse.com>
 L:	linux-hwmon@vger.kernel.org
diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 9ce384e0475ea..802d8bef0c237 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -1006,6 +1006,25 @@ config INTEL_SCU_IPC_UTIL
 	  low level access for debug work and updating the firmware. Say
 	  N unless you will be doing this on an Intel MID platform.
 
+config IT5570_AMI_WMI
+	tristate "ITE IT5570 AMI WMI Driver"
+	depends on ACPI_WMI
+	depends on DMI
+	select ACPI_PLATFORM_PROFILE
+	help
+	  This driver provides platform support for power profile
+	  switching through the AMI Aptio WMI interface on boards using
+	  the ITE IT5570 embedded controller.
+
+	  Supported boards are the GMKTec NucBox EVO-T1, NucBox EVO-X2,
+	  EVO-X2S, NucBox K8, NucBox K9, NucBox K12, NucBox K15 and
+	  M6 Ultra, as well as the Six United AXB35-02 and its rebrands
+	  Bosgame BeyondMax Series, FEVM FAEX9 and CORSAIR AI WORKSTATION
+	  300.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called it5570_ami_wmi.
+
 source "drivers/platform/x86/siemens/Kconfig"
 
 config SILICOM_PLATFORM
diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefile
index 229057234d00a..2bc8224297b8b 100644
--- a/drivers/platform/x86/Makefile
+++ b/drivers/platform/x86/Makefile
@@ -55,6 +55,9 @@ obj-$(CONFIG_FUJITSU_TABLET)	+= fujitsu-tablet.o
 # GPD
 obj-$(CONFIG_GPD_POCKET_FAN)	+= gpd-pocket-fan.o
 
+# ITE IT5570
+obj-$(CONFIG_IT5570_AMI_WMI)	+= it5570_ami_wmi.o
+
 # Hewlett Packard
 obj-$(CONFIG_X86_PLATFORM_DRIVERS_HP)	+= hp/
 
diff --git a/drivers/platform/x86/it5570_ami_wmi.c b/drivers/platform/x86/it5570_ami_wmi.c
new file mode 100644
index 0000000000000..68572ca45740f
--- /dev/null
+++ b/drivers/platform/x86/it5570_ami_wmi.c
@@ -0,0 +1,315 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * ITE IT5570 AMI WMI driver
+ *
+ * Currently supports power profile switching.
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
+ * - GMKTec NucBox K8
+ * - GMKTec NucBox K9
+ * - Six United AXB35-02
+ *
+ * Copyright (C) 2026 Stefan Kerkmann <s.kerkmann@pengutronix.de>.
+ */
+
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/dmi.h>
+#include <linux/err.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/platform_profile.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/wmi.h>
+
+#define IT5570_AMI_WMI_GUID "99D89064-8D50-42BB-BEA9-155B2E5D0FCD"
+#define DRV_NAME "it5570_ami_wmi"
+
+/*
+ * WmiMethodId values derived from the DSDT ACPI table
+ */
+enum it5570_ami_wmi_method {
+	IT5570_AMI_CMD_SET_POWER_MODE = 0x01,
+	IT5570_AMI_CMD_GET_POWER_MODE = 0x02,
+};
+
+/* SetPowerMode / GetPowerMode values (WMAA Arg2) */
+enum it5570_ami_power_mode {
+	IT5570_AMI_POWER_MODE_BALANCED = 0,
+	IT5570_AMI_POWER_MODE_PERFORMANCE = 1,
+	IT5570_AMI_POWER_MODE_SILENT = 2,
+};
+
+struct it5570_ami_data {
+	struct wmi_device *wdev;
+};
+
+struct it5570_ami_wmi_request {
+	u8 command;
+	u8 payload[2];
+} __packed;
+
+struct it5570_ami_wmi_response {
+	u8 payload;
+};
+
+static bool it5570_ami_cmd_return_is_error(enum it5570_ami_wmi_method method,
+					   u32 return_code)
+{
+	switch (method) {
+	case IT5570_AMI_CMD_SET_POWER_MODE:
+	case IT5570_AMI_CMD_GET_POWER_MODE:
+		return return_code == 0xff;
+	}
+
+	return true;
+}
+
+static int it5570_ami_call(struct it5570_ami_data *data,
+			   const struct it5570_ami_wmi_request *request,
+			   struct it5570_ami_wmi_response *response)
+{
+	struct wmi_buffer in = { .length = sizeof(request->payload),
+				 .data = (void *)&request->payload };
+	struct wmi_buffer out_buf = {};
+	int ret;
+
+	ret = wmidev_invoke_method(data->wdev, 0, request->command, &in,
+				   &out_buf, sizeof(u8));
+	if (ret)
+		return ret;
+
+	u8 *result __free(kfree) = out_buf.data;
+
+	if (it5570_ami_cmd_return_is_error(request->command, result[0]))
+		return -EIO;
+
+	if (response)
+		response->payload = result[0];
+
+	return 0;
+}
+
+static int it5570_ami_profile_get(struct device *dev,
+				  enum platform_profile_option *profile)
+{
+	struct it5570_ami_data *data = dev_get_drvdata(dev);
+	struct it5570_ami_wmi_request request = {
+		.command = IT5570_AMI_CMD_GET_POWER_MODE,
+	};
+	struct it5570_ami_wmi_response response;
+	int ret;
+
+	ret = it5570_ami_call(data, &request, &response);
+	if (ret)
+		return ret;
+
+	switch (response.payload) {
+	case IT5570_AMI_POWER_MODE_SILENT:
+		*profile = PLATFORM_PROFILE_QUIET;
+		break;
+	case IT5570_AMI_POWER_MODE_BALANCED:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		break;
+	case IT5570_AMI_POWER_MODE_PERFORMANCE:
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		break;
+	default:
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int it5570_ami_profile_set(struct device *dev,
+				  enum platform_profile_option profile)
+{
+	struct it5570_ami_data *data = dev_get_drvdata(dev);
+	struct it5570_ami_wmi_request request = {
+		.command = IT5570_AMI_CMD_SET_POWER_MODE,
+	};
+	int ret;
+
+	switch (profile) {
+	case PLATFORM_PROFILE_QUIET:
+		request.payload[0] = IT5570_AMI_POWER_MODE_SILENT;
+		break;
+	case PLATFORM_PROFILE_BALANCED:
+		request.payload[0] = IT5570_AMI_POWER_MODE_BALANCED;
+		break;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		request.payload[0] = IT5570_AMI_POWER_MODE_PERFORMANCE;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	ret = it5570_ami_call(data, &request, NULL);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+static int it5570_ami_profile_probe(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_QUIET, choices);
+	set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	return 0;
+}
+
+static const struct platform_profile_ops it5570_ami_profile_ops = {
+	.probe = it5570_ami_profile_probe,
+	.profile_get = it5570_ami_profile_get,
+	.profile_set = it5570_ami_profile_set,
+};
+
+static const struct dmi_system_id it5570_ami_ids[] = {
+	{
+		/* GMKTec NucBox EVO-T1 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox_EVO-T1"),
+		},
+	},
+	{
+		/* GMKTec NucBox EVO-X2 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox_EVO-X2"),
+		},
+	},
+	{
+		/* GMKTec EVO-X2S */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "EVO-X2"),
+		},
+	},
+	{
+		/* GMKTec NucBox K8 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox K8"),
+		},
+	},
+	{
+		/* GMKTec NucBox K9 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox K9"),
+		},
+	},
+	{
+		/* GMKTec NucBox K12 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "K12"),
+		},
+	},
+	{
+		/* GMKTec NucBox K15 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NucBox_K15"),
+		},
+	},
+	{
+		/* GMKTec M6 Ultra */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "GMKtec"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "M6 Ultra"),
+		},
+	},
+	{
+		/* Bosgame BeyondMax Series */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Bosgame"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "BeyondMax Series"),
+		},
+	},
+	{
+		/* Bosgame BeyondMax Series (alternate vendor string) */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "BOSGAME LIMITED"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "BeyondMax Series"),
+		},
+	},
+	{
+		/* FEVM FAEX9 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "FEVM"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FAEX9"),
+		},
+	},
+	{
+		/* Six United AXB35-02 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Six United Intelligent Tech. CO.,Ltd."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "AXB35-02"),
+		},
+	},
+	{
+		/* CORSAIR AI WORKSTATION 300 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "CORSAIR"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CORSAIR AI WORKSTATION 300"),
+		},
+	},
+	{ }
+};
+
+static int it5570_ami_wmi_probe(struct wmi_device *wdev, const void *context)
+{
+	struct it5570_ami_data *drv_data;
+	struct device *pp_dev;
+
+	if (!dmi_check_system(it5570_ami_ids)) {
+		dev_warn(&wdev->dev, "unknown board");
+		return -ENODEV;
+	}
+
+	drv_data = devm_kzalloc_obj(&wdev->dev, *drv_data);
+	if (!drv_data)
+		return -ENOMEM;
+
+	drv_data->wdev = wdev;
+
+	pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
+						&it5570_ami_profile_ops);
+	return PTR_ERR_OR_ZERO(pp_dev);
+}
+
+static const struct wmi_device_id it5570_ami_wmi_ids[] = {
+	{ .guid_string = IT5570_AMI_WMI_GUID, NULL },
+	{}
+};
+MODULE_DEVICE_TABLE(wmi, it5570_ami_wmi_ids);
+
+static struct wmi_driver it5570_ami_wmi_driver = {
+	.driver = {
+		.name = DRV_NAME,
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.id_table = it5570_ami_wmi_ids,
+	.no_singleton = true,
+	.probe = it5570_ami_wmi_probe,
+};
+module_wmi_driver(it5570_ami_wmi_driver);
+
+MODULE_AUTHOR("Stefan Kerkmann");
+MODULE_DESCRIPTION("ITE IT5570 AMI WMI power mode interface");
+MODULE_LICENSE("GPL");

-- 
2.47.3

