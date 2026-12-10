Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929258;
	b=JIpkcZjOKkxOQnAvT6FEWFKIXGx6hwnn2DfKkHu8rlp5jyt6i3raShzoNKz8pXw4SAup
	 zpHsc7Jmas6rrS21senpTx93amrq+pCwCi5OWewKHg2zYzWyxcQO3nG3DqBkcZAMgP+sF
	 64dTKIb4erwFsa0Ze0WpualigpLSmeR1uTY1MsLJVk5qMe3cnNcnf1C1OJ7xsPCdw6QJq
	 6UPYznhSIPH5DN7HbyYH0UOrWxfTJkg3Aq/kjb+3NDmdBm9oe6h6ePw5UoK/uHG0wRwOq
	 xthlPtw5f/xeU92jlJfUjBzKCAryjuQStC5BkZ+5FcvlXblVwIjBIYr8zqXdLV8ed/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929258;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=PiIXDZJsrflf3R5mJqqr4nk8bwtNg8+c2MmF8o9e/Tk=;
	b=R0KgR4+/466McKCioo7gM4vTxc1Ffg9kmYz85jLKybTFZKoVVuJDFL9g2WNyhke/JB6q
	 tmZzC5UnjJ2E6FGA7Tf9GMsBenFmPJQb/NIRR2ydil1BqaG6AzC+GOnFi/Hp5rnTUClAe
	 81MAzq/P4WGcETu8vYQlknSX/EKBXsjAgzDCN4p9zN1/ZZtUOQbpkPhmfmtn0N7mLeqtQ
	 6oN29QwGAkpE6wZPXkCFENOetO8dheIEv7czUU+XUSa0Tfq5oWm6Vj3HXSVXn/LZ7vS1V
	 GlwrnotrB79WUQ86XTRtmLgCCr541GvutFRgJi4tJsVm1igvvkgnargRPsUYrjG4z+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=CW3pFcZg;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB87606A31D
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 19:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=CW3pFcZg
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id CF8DEFCE37;
	Thu, 10 Dec 2026 19:00:48 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P1tki8DN5H72; Thu, 10 Dec 2026 19:00:46 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net BB7F7FCE11
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1796929246;
	bh=PiIXDZJsrflf3R5mJqqr4nk8bwtNg8+c2MmF8o9e/Tk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CW3pFcZg4AWdmDVDQ3wodOT3JK/3OaMLsQOTebCcXk7yJc0ZdpH+0eP2GW7rElJYC
	 ihOewQeuYfeVG2rkHAyNHgB9Y9pgx+ZpGebrOQqXmYmwBUS7klNhksIemdsJPpzGJC
	 QyeivJfmr+VhyDT/Aq21CXTk18J+QxUevAdWIBaBYI1JACdQxKk5xozAG8pZyqpHb5
	 YPhZwVfAVN481WyZpiwQSkEaY2qC76O1l6huYnoaAXxzO1iXf7N+OLR4Ns6rIErq0+
	 Rd9ka/PyHBrb6cnNZfV3+pvcjEk2X6tQtFOijaDY578NQEQVhjL3Xq2+hggwuqwwbU
	 /KF+y34jfaN8Q==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH 4/5] platform/x86: huawei-wmi: add hwmon fan speed sensors
Date: Thu, 10 Dec 2026 21:57:40 +0300
Message-ID: <20261210185741.22939-2-mfthesun@vivaldi.net>
In-Reply-To: <20261210185741.22939-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261210185741.22939-1-mfthesun@vivaldi.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

On HONOR MagicBook laptops that expose the ACPI \GFNS method (such as
MagicBook Pro 16 DRA-XX), fan speeds in RPM can be read via HWMI command
0x0802 with the fan index in bits [23:16].

Register a read-only hwmon device ("huawei_wmi") with fan1_input and
fan2_input when \GFNS is present. Occasional torn EC reads above
8000 RPM are retried once and otherwise reported as -EAGAIN.

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/Kconfig      |  1 +
 drivers/platform/x86/huawei-wmi.c | 85 +++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 78e39cafe..4e563c4be 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -21,6 +21,7 @@ config HUAWEI_WMI
 	depends on ACPI_BATTERY
 	depends on ACPI_EC
 	depends on ACPI_WMI
+	depends on HWMON || HWMON = n
 	depends on INPUT
 	select INPUT_SPARSEKMAP
 	select LEDS_CLASS
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 48db6e19b..20a3b8d1e 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -10,6 +10,7 @@
 #include <linux/debugfs.h>
 #include <linux/delay.h>
 #include <linux/dmi.h>
+#include <linux/hwmon.h>
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>
 #include <linux/leds.h>
@@ -38,6 +39,7 @@ enum {
 	BATTERY_THRESH_SET		= 0x00001003, /* \SBTT */
 	FN_LOCK_GET			= 0x00000604, /* \GFRS */
 	FN_LOCK_SET			= 0x00000704, /* \SFRS */
+	FAN_SPEED_GET			= 0x00000802, /* \GFNS */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
 	KBDLIGHT_TIMEOUT_SET		= 0x00001106, /* \SKBT */
 	KBDLIGHT_TIMEOUT_GET		= 0x00001206, /* \GKBT */
@@ -1093,6 +1095,88 @@ static void huawei_wmi_input_exit(struct device *dev, const char *guid)
 	wmi_remove_notify_handler(guid);
 }
 
+/* hwmon fan sensors (\GFNS / 0x0802) */
+
+static int huawei_wmi_fan_read_rpm(int channel, long *val)
+{
+	u8 ret[0x100] = { 0 };
+	u64 cmd = FAN_SPEED_GET | ((u64)channel << 16);
+	int err, rpm;
+
+	err = huawei_wmi_cmd(cmd, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	rpm = ret[1] | (ret[2] << 8);
+	if (rpm > 8000) {
+		fsleep(5000);
+		err = huawei_wmi_cmd(cmd, ret, sizeof(ret));
+		if (err)
+			return err;
+
+		rpm = ret[1] | (ret[2] << 8);
+		if (rpm > 8000)
+			return -EAGAIN;
+	}
+
+	*val = rpm;
+	return 0;
+}
+
+static umode_t huawei_wmi_hwmon_is_visible(const void *drvdata,
+					   enum hwmon_sensor_types type,
+					   u32 attr, int channel)
+{
+	if (type == hwmon_fan && attr == hwmon_fan_input)
+		return 0444;
+
+	return 0;
+}
+
+static int huawei_wmi_hwmon_read(struct device *dev,
+				 enum hwmon_sensor_types type,
+				 u32 attr, int channel, long *val)
+{
+	if (type == hwmon_fan && attr == hwmon_fan_input)
+		return huawei_wmi_fan_read_rpm(channel, val);
+
+	return -EOPNOTSUPP;
+}
+
+static const struct hwmon_ops huawei_wmi_hwmon_ops = {
+	.is_visible = huawei_wmi_hwmon_is_visible,
+	.read = huawei_wmi_hwmon_read,
+};
+
+static const struct hwmon_channel_info * const huawei_wmi_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT, HWMON_F_INPUT),
+	NULL
+};
+
+static const struct hwmon_chip_info huawei_wmi_hwmon_chip_info = {
+	.ops = &huawei_wmi_hwmon_ops,
+	.info = huawei_wmi_hwmon_info,
+};
+
+static void huawei_wmi_hwmon_setup(struct device *dev)
+{
+	struct device *hwmon;
+
+	if (!IS_REACHABLE(CONFIG_HWMON))
+		return;
+
+	if (!acpi_has_method(NULL, "\\GFNS"))
+		return;
+
+	hwmon = devm_hwmon_device_register_with_info(dev, "huawei_wmi",
+						     huawei_wmi,
+						     &huawei_wmi_hwmon_chip_info,
+						     NULL);
+	if (IS_ERR(hwmon))
+		dev_warn(dev, "Failed to register hwmon device: %ld\n",
+			 PTR_ERR(hwmon));
+}
+
 /* Huawei driver */
 
 static const struct wmi_device_id huawei_wmi_events_id_table[] = {
@@ -1127,6 +1211,7 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		huawei_wmi_leds_setup(&pdev->dev);
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
+		huawei_wmi_hwmon_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
 	}
 
-- 
2.53.0

