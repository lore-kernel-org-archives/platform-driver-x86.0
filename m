Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020823;
	b=WM21a0Ixy5TOxgQMMSd0c3vYBAEewtBv2C4m9CoJ3c1n7VFD2C2JxYYjwovvZuJBjPBx
	 qJM3m6UeP+MhWFs3CPpr1M9f7d7Wmmw8ZYsGjILkREyF0unaolIrawIdgB0ZTcXmKNB5O
	 4TnH/9eagUWvj6uZMgk+o/L4yXMrRzih2FOCyLCDh8iUeOnJrQ7NH/vwsheYfE4k6Xcwa
	 eb2xqgIriKmMt7fpknsW6quacCJHMkn5DubgjTOCNkfku2tmjzJN/dyy0BGV3PejhMBjU
	 e2e6Z6d1+b5LRueXU5EmYaw3zkCZRMQq4Dg5dvlYRfRcQo3mLZ2DBCQCh7zOpYjMEpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020823;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=hNajNZ0OTizZ01VNyOHUIKbKj5nKBYoPgh075qpe1UU=;
	b=yiltsdkqWKLDmWUihY4pLZu9j5BnVAwRBfCGZxewZbt6ucG149d/5NzxEfPSgIDKQ66M
	 9iW1X54By+CigNqARB39dkRBMdSNnkjOEDNFeCORqH+wLA01MgOp6cYISWEu0lPcQ7Rfd
	 JWTj/OWHrHVEMygRNMw3wbqsDBSxjKxeYm/Qd+XoK8W5Vg4645bMTZhAz+NeiwG3XCez/
	 ltgrIXF3FfVigwycjKNsvxdhKHn+8/wtCCz8CHphNFz1kyKCzyZHYZdVSM5RdkIfzP4yc
	 +gD4/518CNE9H0HGvtLDKy43H2vj/TQKjSY1g9LBmaXhZVGCAsA/kzU6xslEvWV32Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=SsD9wXiV;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DF4606A327
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 20:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0DF4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=SsD9wXiV
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 6E245FCC45;
	Fri, 11 Dec 2026 20:26:53 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uI_Eixz8YVsD; Fri, 11 Dec 2026 20:26:51 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 94A2EFC29B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797020811;
	bh=hNajNZ0OTizZ01VNyOHUIKbKj5nKBYoPgh075qpe1UU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SsD9wXiVhTp2eqmYbjiAbrkM7bS3XkhaI10PS6rQFgHcxGLVnJRZcXt8jMM4XYr3q
	 d6mjU6fUxaSgjj7WmISWyIQBCYeN+ODRbUtm+9y6GYFAGUchjIX1W5Mi7LNzcZyfAm
	 5DPpgy8Cjf2HWtCKmB1BW336zD8VXd/KwTNssWHkIHF9ZlaMUTGRQu+q/OjT7aiOCj
	 zeAjWCjvK14yILZ71aq7riZSnSIucoVCj+joRGkk1bpeE8pbdPyU6habcsyM2mcpmv
	 LD2jsyuiulLShyQ63hva1+euUlaqRYq65xfHRp7BN4LzVaT/PfIQEtr3IKeDTnprNT
	 8X9NEFyhiOuqw==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v2 4/5] platform/x86: huawei-wmi: add hwmon fan speed sensors
Date: Fri, 11 Dec 2026 23:14:34 +0300
Message-ID: <20261211201436.79072-5-mfthesun@vivaldi.net>
In-Reply-To: <20261211201436.79072-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261211201436.79072-1-mfthesun@vivaldi.net>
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

Fan reads use HWMI_METHOD_GUID and are serialized with other WMI calls
by wmi_lock. Restrict probing to DRA-XX to avoid conflicting with
honor-fmi on FMI-XX. The driver can later be moved to honor-fmi or an
auxiliary driver if maintainers prefer.

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/Kconfig      |   1 +
 drivers/platform/x86/huawei-wmi.c | 115 ++++++++++++++++++++++++++++++
 2 files changed, 116 insertions(+)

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
index fd96f5b06..02f2ecb0f 100644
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
@@ -66,6 +68,7 @@ struct huawei_wmi_debug {
 struct huawei_wmi {
 	bool battery_available;
 	bool fn_lock_available;
+	unsigned int fan_mask;
 
 	struct huawei_wmi_debug debug;
 	struct led_classdev cdev;
@@ -164,6 +167,17 @@ static const struct dmi_system_id huawei_quirks[] = {
 	{  }
 };
 
+static const struct dmi_system_id huawei_wmi_hwmon_dmi_table[] = {
+	{
+		.ident = "HONOR MagicBook Pro 16 (DRA-XX)",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "DRA-XX"),
+		},
+	},
+	{  }
+};
+
 /* Utils */
 
 static int huawei_wmi_call(struct huawei_wmi *huawei,
@@ -1136,6 +1150,106 @@ static void huawei_wmi_input_exit(struct device *dev, const char *guid)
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
+	const struct huawei_wmi *huawei = drvdata;
+
+	if (type == hwmon_fan && attr == hwmon_fan_input &&
+	    channel < 2 && (huawei->fan_mask & BIT(channel)))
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
+	long val;
+	int channel;
+
+	huawei_wmi->fan_mask = 0;
+
+	if (!IS_REACHABLE(CONFIG_HWMON))
+		return;
+
+	if (!acpi_has_method(NULL, "\\GFNS"))
+		return;
+
+	if (!dmi_check_system(huawei_wmi_hwmon_dmi_table))
+		return;
+
+	for (channel = 0; channel < 2; channel++) {
+		if (!huawei_wmi_fan_read_rpm(channel, &val))
+			huawei_wmi->fan_mask |= BIT(channel);
+	}
+
+	if (!huawei_wmi->fan_mask)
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
@@ -1159,6 +1273,7 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		huawei_wmi_kbd_led_setup(&pdev->dev);
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
+		huawei_wmi_hwmon_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
 	}
 
-- 
2.53.0

