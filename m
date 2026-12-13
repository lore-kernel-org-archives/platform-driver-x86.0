Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797183128;
	b=j6ZuB1/DBGP6bnh9camTnJLeYZdJDZaj1MrcoCnNBpiVLNKcDsieYVg5YgXuhfeMOxgB
	 qv1RxA3aVR/sPV4+3X8ZEZxlj6L8T/fTBKHkNYtMNRlajez80rtxJQmR80JiWAqxQRQMW
	 Mnw7j1iXh4GdkFThDNhgESbZKch03eQhZrsAtPcYLKQJhI5HL37LduTOOkPgdqk8mb+FC
	 Gf86j3HXbxE1RBjIU6iPH9h//tEyp6uvC+tdHJb1EJbHLtVzvsY+dinp5x1fPAvIHhTV1
	 IB2+cFpsEPUYMongtiT10+ujFnfD3R+j9fAAcD6DNIKJuc3D4qDZAvcePaiDMJcpYvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183128;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gSefI4PYMMn4c6Hyv/QAhNROyzw4dyyBU0NBoNmhwAw=;
	b=qntYG/4GvmgQUm6OD9FDKIbchh+XtHU2OH9ouuyK1eCIAb2Dp1tXFh8nrWmsBmfMBxJL
	 Abab9QPCkvT7HcYVApRsM2IM6U8INtmwGX/ze9hENNX0sufjUCuX/deazwjP3N44efWTP
	 BwkpnDZvpYP8sBMpTmaWC2DUrao46RT2TcoBWkSaHv8aOilvaVb4QcOpZgGfT+BJQh7yz
	 MVwJ0hMWnRA9dqBxpmtQWkREYFfZSQsuQmKZeGEpX3daFzLVz0pH2KDUmJUO2Zi2Deqbf
	 m0GE/Dx5qTn0sSW2THXNoXtojwBBZrVNctp/yy4RMyqDA+1IDtbETbGjASJzGl1JeJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8Mc8f0f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0B4606A33A;
	Sun, 13 Dec 2026 17:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8Mc8f0f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797183128;
	b=th7/wi8mKOyhGYc8MSBpRUmOctCy7+x/vpV+2rj1ySw5/esq7La6V24ijL9K+eTW9dmv
	 DhF3zdGcLv0SWDeiX0xgflnoFISrhHk/p6W4OR3kNpnZSl2PmuZbh+5g+icmd7dQiNYpG
	 o9f9NIfwcxsXEEWhig8ORNFAGJrvV3XoFIaha7PuwOm2U7/kDhJ6AQLMpO1RR9QRvqfTp
	 tCmM7Kc9Br7kk/r5JFr8tjsRnhZNi8QkSNlmm4uypGifG5ggCQMTE1TFe+tyRh3z9ypHE
	 gbns35vekMyMvYXp/C9s7qW6U2ymz0H6ylFIrXscMv4oYnTH9bSgXPO6+nwmKfjRKIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797183128;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gSefI4PYMMn4c6Hyv/QAhNROyzw4dyyBU0NBoNmhwAw=;
	b=zfla72o672tq/mgU+3ncoap3CWdZ1f30cdIHxnkp2VqWYK0bOrNE2mghyiMtUI4nNwx1
	 4L58FXUVuxWfWvkZlpKBp9qAeZCvSE6C7QbCT3Q+eOQnAdkmUEBqnVbnL+AhWCqaXv7DW
	 3v060cdbVuZNwd1DA38lh9eAEBUcK73rZboHwdUyt/JZaHFkNdUR8nlADkYtTU8Qf5Wmz
	 hdTuJ2XtIJvjZj2lVmsP0chtEeiBwweeQ6zBSfoQDHzVTW9jRqF9w8Q5DlcgN57hXAS/d
	 IB+k583ryJZennMq1Vw2br+ErSh0kyvA25u5UdiMI1/QjVMzAYpp32jef0ShCrO8Wnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D7D001F01565;
	Sun, 13 Dec 2026 17:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183128;
	bh=gSefI4PYMMn4c6Hyv/QAhNROyzw4dyyBU0NBoNmhwAw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z8Mc8f0fg2ZJVlDgnDzJZ5UyymnfMCayQZ3zDddrWThTUwkfiFeCzjtvwQkk6mkDs
	 ujfi56KVo4znBT6OnKPQOxSG/1gnP/yQhFIpWHYsRWXrZ5w3bfnzqzO6R6Yx2aH+B/
	 3KqFcNEf2qehTaKK+KKqHjHcnqGfLivf9kxtkWJFDLvS5jlZEthR7GutTHXOl74uDG
	 xMd+b8uLFIoqyajnwReLajdIBrcEnZjsJLzDxBuXPZHkoPtxQpE65b+IMF3QuMQ2op
	 OTHBOMG9/DIEhk580GcGK1toCdBsOfPpoNZVbcCZXrZriT6aZRJ/EyU+bPvCQ26qZt
	 sFbbUSXp5kaow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62387535FC;
	Sun, 13 Dec 2026 17:32:07 +0000 (UTC)
From: Miqi Zhang via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 01:31:56 +0800
Subject: [PATCH v2 2/4] platform/x86: bitland-mifs-wmi: Skip echoed hwmon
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
Message-Id: <20261214-huaqin-hqwi-tm2127-v2-2-54b6dd89a830@gmail.com>
References: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
In-Reply-To: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
To: Mingyou Chen <qby140326@gmail.com>, 
 Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 Miqi Zhang <tsubakui39@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797183126; l=3727;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=PLwx+qEV1NSGkbZtup9aucPQXIO2sP73m2mZvJjX130=;
 b=lzVXBZSx7ZTKQMhhQpyGh+cjU9hTa9YSKc9YSwyESdXGW7N2MbpBugcvN3+oyLQDzahiF1Wiq
 buZPmBIirKOCzNMkTIEG5GXd8I2cLxNaRRbOI7ycStZ9FbAOCxe07ET
X-Developer-Key: i=tsubakui39@gmail.com; a=ed25519;
 pk=7zM5m4NvzHr0rwn6qxLwkStlbQSHVjPH3QS34kFPSQ4=
X-Endpoint-Received: by B4 Relay for tsubakui39@gmail.com/20261212 with
 auth_id=1857
X-Original-From: Miqi Zhang <tsubakui39@gmail.com>
Reply-To: tsubakui39@gmail.com
Content-Transfer-Encoding: 7bit

From: Miqi Zhang <tsubakui39@gmail.com>

Some firmware exposing the Bitland MIFS control GUID (such as the TIMI
A29R / TM2127) echoes GET requests for WMI_FN_FAN_SPEEDS (0x0d00) and
WMI_FN_CPU_THERMOMETER (0x1600) back unchanged, leaving all hwmon
attributes returning -EIO.

Check both functions during probe with bitland_mifs_query_echoed(),
expose only supported sensor types in laptop_hwmon_is_visible(), and
skip registering the hwmon device when neither is supported. Guard
hwmon_notify_event() when fan sensors are absent.

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
Signed-off-by: Miqi Zhang <tsubakui39@gmail.com>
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


