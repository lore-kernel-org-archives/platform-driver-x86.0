Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029193;
	b=j2JWZDG/Ri8goxL841TZSYxWkU0UVaPCaP0KGLWsn1pN3RO0SQBvCC/t/ZByTdKi+gG/
	 KsFdTaB3lWwFeMu0i6GQkL9ZzcRYpJFa2ZfMjpmPIpDYBLTAju+4HH8Ol7UTb42QKGnMg
	 0JPOcXJuS70C0CJ9yn6ZraPV5wTCBwz9kpWih5f9A8nm1wPaSFWy8hytbSxdsiwZdOpKg
	 lAn8Elh/kzOO7q1PSg3fNqTmwpBnHLCJ8PLmDPp2SQ4g3X+LwyYRNICOXZc09S4531Q1k
	 CfSD7Jq/mUDbV1YaaclHfStND1VcOP9lwGmlIotfODS4PMupzKvFheVAboiBY9Bus3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029193;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=TgDeDAKy6vIQ9ozpCpuzXq5mZAPEkJm9hPSKb/6rkbw=;
	b=OAC4xopuheTo87TRiYLMtIhbu5Q5r0t7sSLyvQ0FAZc0e1sr97Cza0zDvcDWPdr3KbUM
	 Z1YeS1yaXYVDwuCb7vjn2yIOCLvKmVcIjUZGu8s+vgJDLz84edxtbTmY1bqXNuqqNIV8B
	 Jxt/M3X+hX4ysqeqKtxNablh9g8k+NOd9UT11d2M5vybRIcYtJtYobxp8xG+2XN70VqHZ
	 3i0WBfrGwp7ptbT7/IalKVCoxLNhP4yp1KfzD5Rgochr8Mu0lnMFOX+5Fj0K8Lwu34gz7
	 xbGkwn/RvgB3yFY7jZiPfOzPjjO+Fncsu6tgtfOykQd76GgOmj+OIxAHMfh4DOX4dqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=Dtb4L87N;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1095606A327
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 22:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1095606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=Dtb4L87N
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 7848CFC22D;
	Fri, 11 Dec 2026 22:46:23 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jos1DmbJ7n_X; Fri, 11 Dec 2026 22:46:21 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 69E54FC222
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797029181;
	bh=TgDeDAKy6vIQ9ozpCpuzXq5mZAPEkJm9hPSKb/6rkbw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Dtb4L87NXrU6FjvxDrXJVmsHbZ8QvBCBop+0GnP51fCKy5+qtz90QZvqQPKjbdOP9
	 JYPAL84ycR9lZxozgvCqVAO59IMdRuySkKJfGVXw51wDXt9iWIdL8OaujhviXd91fl
	 9i/7WXySEdn4MfNAXFi6CrGnHb3s/Lj/I1KsJehIDjP+ErqSnNxwXPAc1R480GyUQX
	 vwP70+n+0c3rci9qGkCW8LWRqDyyMOgsQzJPtefMoSvQmPeFsHdwgjHRnfxHG3n/8V
	 MmEsyLVuJOT9jgBt740InUozbeZaQnveENU0MZolEqsDYN/LU5aUiYzzJb1oykbchc
	 h9ZS3In21wVuA==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v3 4/4] platform/x86: huawei-wmi: add hwmon fan speed sensors
Date: Sat, 12 Dec 2026 01:34:04 +0300
Message-ID: <20261211223404.113450-5-mfthesun@vivaldi.net>
In-Reply-To: <20261211223404.113450-1-mfthesun@vivaldi.net>
References: <20261211201436.79072-1-mfthesun@vivaldi.net>
 <20261211223404.113450-1-mfthesun@vivaldi.net>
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
 drivers/platform/x86/huawei-wmi.c | 117 ++++++++++++++++++++++++++++++
 2 files changed, 118 insertions(+)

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
index 79849c03d..254073562 100644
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
@@ -1136,6 +1150,108 @@ static void huawei_wmi_input_exit(struct device *dev, const char *guid)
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
+	int err;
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
+		err = huawei_wmi_fan_read_rpm(channel, &val);
+		if (!err || err == -EAGAIN)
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
@@ -1159,6 +1275,7 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		huawei_wmi_kbd_led_setup(&pdev->dev);
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
+		huawei_wmi_hwmon_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
 	}
 
-- 
2.53.0

