Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797161466;
	b=Ec+DNbRNVRj3AwyYi8XCQ+tPbMi79D45DdJqvz5Xkea7PqHMcxKSWprpahw/wqPEcM2Z
	 u+cC04CFO8iNF63vEUMaMnsdJXwpBVKuxVqcnczb3Y5HFCe5SXTFRqGBbxlIzCW5TKyBE
	 d6ZY7cYzN6NcPyRE7KDR4tuKVZ754tF4XvyCkyGHI18uQt1Rt9sTtxE5hrZvpVfUS3V9h
	 bB7rvFIUHABNqA0v2GjxZO6ZPHWDJ5VM7KnqMNpESINQtPCCqkQr2wlEw89Dqn1IZ1pwY
	 1E+eo5mPcipen/S56LzVsMWIl0l/u90mG8OlxagUX9X63CEDaVp/Rw8Nh8957GCkM2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161466;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nK3F4pAcBykuiijTMax2K+SRW6DiiFM7RZ5z3m/KAw0=;
	b=NZEny904jc7zissv1pKS3QpeG0yJ2P2CUor/0wKNZkZ1veOvT8N/2xggxCfpI1K3zxd0
	 9BRenKbpoEPH/a2/MaIYNZx2etZlzL1uskPiJ7aHxAomhPQXElAr/47/pjJwlkccR5QgF
	 9YIrgAus32OB1+Cc4VUN+SDiBYx6N1+QJxJn7k6RRBPfgwpjut3xeV2sM4g6ht8BKxyv6
	 iuBKxMFVMaS76734lM9DX5LAGXVL6xzkiXHoyYMSKMgSJKUDXOMAdvuo5Z5qHXn9OsoU4
	 2yQas6KoRfk/KJfrci8BeMpctEjGcPlyvJ/8tHrub9Tgmig28KJsyH4tS14KpoiZcJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6kgZNEi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967FA606A330;
	Sun, 13 Dec 2026 11:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6kgZNEi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797161466;
	b=00t/jHit4xxSy/ZLwnXoi5oabQ8ca9aIAgl81UCQhy31p5MXyOxD43oOHYunm8leNJP3
	 okr1eBSxkY4xLOYF/tZT1A+6PdtGbaFsxssY3vh2gw5XltBGZnVWZ8ri7LKUOy3GH8eIA
	 9GImfhNTgI0uLqXqYkuezgW7otsJgJ6Uj77QObG9+GQLJmtLOiCKJYpytRvFislwt67DZ
	 HsCuodhJGzuqV8Md+mG3NzrPPb6bT8Q3lv+36VLEhGjtNIMZH7jBxbFqNC7XXpF0VtT7N
	 45OFYthxbUd27jC/MlzqO+NrAwc2ZawvWGCUgDWr6z93lugKc/pMIchj+HHlXsachpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797161466;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nK3F4pAcBykuiijTMax2K+SRW6DiiFM7RZ5z3m/KAw0=;
	b=WBclj/oLSJt29ZItYtLfXIoojtE/0R8pWir9KbmFt4kQqS6QcnKvKnLmWT/jUKf0ivui
	 OuNs6uL6JL1HBQT1o6CLDlc8pbNmlubIgVcnEAaF4Qf8Xe+4Sq7POYevOWlvP6zqj1UTj
	 9xNzX48F7Vg5pRtKtR/OSYYyiiQyTe4SmrNcvV63EM0SUqdTM8WGw2szuQ9H6+CwgQvtL
	 3X9709D2BS5k6hmMtNZWntbdkPIOPWBSNvwj0JJdig9BaWBvuc2fK0FHHa6IKoPljxFfU
	 YOSfu9CWkQqLHHjZN8d08iveFiANYa5kabVlxo1dAgrPVUM1su/OIO2fdF4+enMtjCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1E6B1F01563;
	Sun, 13 Dec 2026 11:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161466;
	bh=nK3F4pAcBykuiijTMax2K+SRW6DiiFM7RZ5z3m/KAw0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D6kgZNEiAUjkL04hFwvDPhlcZLcMyZ4R0FJtUKtB6AyTkuxwUXnPtvWl8W380Alds
	 cdRbJcNRq0PbKEBmAesKlJW09cgJZTfuwoYcbvYVGfB7Zjr2wTrKii53AWv3kkH1CH
	 kOvy4oXRizJB84fmc/tNo8qV71+9d3EeVoqMa9Xx1YL55kEdUpIXknB1qViUB6j2Ov
	 7qJEkzJFcJ5Nd1/1QlVdwSMEkj4Qc3VjbtskG5l7Z+fuSGzw9jg03W5ciU2qSMQIRY
	 +mqEDU24Zz5n4NNt7UCrAFKdxHT4QEQ9gNt15c5pLIFIi0+/ndpvnR7AON9vRQhzt6
	 8HUucwqiKBIfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E87553462;
	Sun, 13 Dec 2026 11:31:05 +0000 (UTC)
From: tsubaki39 via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 19:30:38 +0800
Subject: [PATCH 2/4] platform/x86: bitland-mifs-wmi: Skip echoed hwmon
 queries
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
Message-Id: <20261213-huaqin-hqwi-tm2127-v1-2-1b315d8dd4db@gmail.com>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
In-Reply-To: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
To: Mingyou Chen <qby140326@gmail.com>, 
 Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, tsubaki39 <tsubakui39@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797161464; l=3598;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=VWTbbpaGgF6lKD794VpO+q5h31JpsBEXvIjkmMhUcCI=;
 b=eTnXHL8KvUiROdusQ1mMxKZt5FFgLjnjXvYbD3znKxvOhLUK4YL8rtcqyAVhb4spPFGq9Pn9k
 Wr5fR1dp0eRBvnUvsyPu94h+UdGwcFRvLG2TDY59mil3lV9qgQd7IaZ
X-Developer-Key: i=tsubakui39@gmail.com; a=ed25519;
 pk=7zM5m4NvzHr0rwn6qxLwkStlbQSHVjPH3QS34kFPSQ4=
X-Endpoint-Received: by B4 Relay for tsubakui39@gmail.com/20261212 with
 auth_id=1857
X-Original-From: tsubaki39 <tsubakui39@gmail.com>
Reply-To: tsubakui39@gmail.com
Content-Transfer-Encoding: 7bit

From: tsubaki39 <tsubakui39@gmail.com>

The same firmware also echoes GET requests for WMI_FN_FAN_SPEEDS
(0x0d00) and WMI_FN_CPU_THERMOMETER (0x1600), leaving all hwmon
attributes returning -EIO.

Check both functions during probe with bitland_mifs_query_echoed(),
only expose supported sensor types in laptop_hwmon_is_visible(), and
skip registering the hwmon device when neither is supported. Guard
hwmon_notify_event() when fan sensors are absent.

Signed-off-by: tsubaki39 <tsubakui39@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 46 +++++++++++++++++++++++++++------
 1 file changed, 38 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index a7d79925741..4aa05b8b45b 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -306,6 +306,8 @@ struct bitland_mifs_wmi_data {
 	const struct bitland_mifs_quirks *quirks;
 	enum platform_profile_option saved_profile;
 	bool profile_saved;
+	bool has_fans;
+	bool has_temp;
 };
 
 static int bitland_mifs_wmi_invoke(struct bitland_mifs_wmi_data *data,
@@ -630,6 +632,21 @@ static const char *const fan_labels[] = {
 	"SYS", /* 2 */
 };
 
+static umode_t laptop_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_types type,
+				       u32 attr, int channel)
+{
+	const struct bitland_mifs_wmi_data *data = drvdata;
+
+	switch (type) {
+	case hwmon_temp:
+		return data->has_temp ? 0444 : 0;
+	case hwmon_fan:
+		return data->has_fans ? 0444 : 0;
+	default:
+		return 0;
+	}
+}
+
 static int laptop_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			     u32 attr, int channel, long *val)
 {
@@ -693,7 +710,7 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
 };
 
 static const struct hwmon_ops laptop_hwmon_ops = {
-	.visible = 0444,
+	.is_visible = laptop_hwmon_is_visible,
 	.read = laptop_hwmon_read,
 	.read_string = laptop_hwmon_read_string,
 };
@@ -703,6 +720,20 @@ static const struct hwmon_chip_info laptop_chip_info = {
 	.info = laptop_hwmon_info,
 };
 
+static int bitland_mifs_register_hwmon(struct bitland_mifs_wmi_data *data)
+{
+	struct device *dev = &data->wdev->dev;
+
+	data->has_fans = !bitland_mifs_query_echoed(data, WMI_FN_FAN_SPEEDS);
+	data->has_temp = !bitland_mifs_query_echoed(data, WMI_FN_CPU_THERMOMETER);
+	if (!data->has_fans && !data->has_temp)
+		return 0;
+
+	data->hwmon_dev = devm_hwmon_device_register_with_info(dev, "bitland_mifs", data,
+							       &laptop_chip_info, NULL);
+	return PTR_ERR_OR_ZERO(data->hwmon_dev);
+}
+
 static int laptop_kbd_led_set(struct led_classdev *led_cdev,
 			      enum led_brightness value)
 {
@@ -965,6 +996,9 @@ static int bitland_notifier_callback(struct notifier_block *nb,
 		platform_profile_cycle();
 		return NOTIFY_OK;
 	case BITLAND_NOTIFY_HWMON:
+		if (!data_ctx->has_fans)
+			return NOTIFY_DONE;
+
 		fan_info = data;
 
 		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
@@ -1057,13 +1091,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 		return ret;
 
 	/* Register hwmon */
-	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
-								   "bitland_mifs",
-								   drv_data,
-								   &laptop_chip_info,
-								   NULL);
-	if (IS_ERR(drv_data->hwmon_dev))
-		return PTR_ERR(drv_data->hwmon_dev);
+	ret = bitland_mifs_register_hwmon(drv_data);
+	if (ret)
+		return ret;
 
 	/* Register keyboard LED */
 	drv_data->kbd_led.max_brightness = 3;

-- 
2.56.1


