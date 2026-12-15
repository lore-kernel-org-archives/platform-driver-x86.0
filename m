Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302379;
	b=BjkkZ3wHGrNMOX7UrQY6yioeNP4O57g+Pi3sr8GA2Li6oAuOq+GuKFvRbxEuCOza9HTn
	 fb6y/O9fKjHsiEeX3z5KeqDOuy3vwOnmuy04is5EZy5mkVFk/2+xcF5OygCNcyv4NmuM5
	 vBvoivNh6IoIfqhZLEZebKbeFaEFf3tJsJdrIbfNY12r99Y/hJD6gQi3T4Vv6N1ALqb9A
	 tn2RmyGwEywn9K3bIRtdymSi+pMxyE9sXFnum2W1aksSoXNRDghQ4FZdR0H4fFzAwGlc1
	 +KEYDCTPQ2ijGUxlWqI8ShlnDMg5aPiOVtFRHn8OmXvO3/KzbK07z/kvb0DGG7aloYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302379;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qmVIHuIEsWlxM2ZZhGhHbIxB9wfZJeveVhliMwXR02E=;
	b=aWZhZ/6zri5X8n7tE+lp63aumczEMRgCQMWWyWs0d1DVvUeuFVnC1Eece0dmSBCK1xHO
	 by+5DOtewS7VVvEX9Ynb78TjUEdum0Ib04fBPf80qtJX/SzElHHJ5bgSFIMWhe2qfmd0W
	 pYL+GIpwFWq7UpRUoSPs/ggm9Mj8FQ5U3Rvkfe7pM1yUNGv+vWabbJAicfM29divyTEul
	 E5g7V2uY8qlmuiRVYwEoc0EYzlXS2Sd4fTiQeq5auGqlc9kQVQZwJSegdX0rY7trQeLb4
	 EV02jwfd84DOy+R8Rpt1DEZIvlyX9DFWdPkjDNewKTWXYtSqnWcrf9DBtU3MsnB45vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsXfpx3p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3269606A32E;
	Tue, 15 Dec 2026 02:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsXfpx3p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797302379;
	b=Wbjq0c8KDGjmLQmJfUEe4SW5ckOtOr8nkwrBCUSKRyFi1DAfR6UljRz6OLex3S18bEnb
	 EDCUEl6+/YavyLDxbclino9vwMHsbBK0EBLRTjJMkPz0aUkPXc5W6lp67R+HFEQ6ofaBG
	 QIdmYyzgyXZ7NvH//kMleB1eUVee58cZFM8n7eZYd9N7+L1WJI+SFqFvj5QxbxeT510P+
	 2oUW+W52D4S83mYKQolWVcOHarD3VpRBq0y5betNHi/QXIRRcDA7whIevazmMZwkCPaAJ
	 e6xeaU1Li15AYgIRkWL5O/Ch9YpxMnpyCgV1qEmz2n9ODaGMFCRPdUTqNYdjal4rJgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797302379;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qmVIHuIEsWlxM2ZZhGhHbIxB9wfZJeveVhliMwXR02E=;
	b=y0q/hV/lF2Vs6Lf/InjD1J07iSmK3iITxKjdxIF9SNn1gfLMS6ddw+GUMlfmk3F54GLN
	 EOOImSpk2ukrjTrpEfk1jcjXCScbab240TsWNUnWXLrsUNrAmRGKP+OAv376PPwwnJhJG
	 UqnyeDRLhSd5Rg4fQof5+B9ppI2WXV3aejK2PaVm9C8N6NSs+V36zDdrDhxE6ZiVNcLZP
	 OhsaLsCZGJ18pxLIKG6gJWrOfN9u6nFAx/s03mbUhcXM61t/Ed/4j9S/ce4nB+fAHlMT2
	 TvK/Yu6t80lmSHwr/+zZGRX72cb/eZJ7+SrZmCzET8cLIhhB+oChjBRejgCUICPJQjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E18411F01566;
	Tue, 15 Dec 2026 02:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302379;
	bh=qmVIHuIEsWlxM2ZZhGhHbIxB9wfZJeveVhliMwXR02E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LsXfpx3p13lUDYyMv8XIOgY/aRTJml2pmpQFAmRblrezYjZZxpABOyVmDctihbYMO
	 uqZfMcbhKw+AF+4iycm9NE8tNWveccHjX8RudSnMMRNHM7yzikLvUCsvPy7jeDFkUo
	 3K6boHsYuRC4MnW0w5khVHlNjgU2Q3sQ4em3TVeOowLLOe5v+KRuo2WcvZRqbGPICD
	 GVxHosIo5H1DTIZoFGOw98bEIPy3B8l0qB7hlCEiYDASEzC0tw8YHhEa+zgL5QBUeg
	 zN25bsAkabBuqQC9SL555HEh1WZSDPoOiVEyQRnbDzPGD0EJo7zx9n58EaIf63oVwM
	 aPeH7kRCWdCzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CEBB53F2E;
	Tue, 15 Dec 2026 02:39:38 +0000 (UTC)
From: Miqi Zhang via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 10:37:51 +0800
Subject: [PATCH v3 2/4] platform/x86: bitland-mifs-wmi: Skip echoed hwmon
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
Message-Id: <20261215-huaqin-hqwi-tm2127-v3-2-f24c0525c877@gmail.com>
References: <20261215-huaqin-hqwi-tm2127-v3-0-f24c0525c877@gmail.com>
In-Reply-To: <20261215-huaqin-hqwi-tm2127-v3-0-f24c0525c877@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797302377; l=3727;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=3gCEFXePQ9w0pc1MdR1kChHdQ7mI4KSn6LX1hNWhdQA=;
 b=EE1c1Gple0nZjAeY4Ebs51W6kYaHE91PSOZE6txeEJE78zQX3gfe4w35PNWvoUTiez7JwIiyL
 2BTsPbCejLSDPO/05V6OB583FLa+IoT5IFqxJDyI2L8JEn1rpdf7ZRc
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
index 31c0b11ab42..f032aeb775b 100644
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
@@ -633,6 +635,21 @@ static const char *const fan_labels[] = {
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
@@ -696,7 +713,7 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
 };
 
 static const struct hwmon_ops laptop_hwmon_ops = {
-	.visible = 0444,
+	.is_visible = laptop_hwmon_is_visible,
 	.read = laptop_hwmon_read,
 	.read_string = laptop_hwmon_read_string,
 };
@@ -706,6 +723,20 @@ static const struct hwmon_chip_info laptop_chip_info = {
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
@@ -968,6 +999,9 @@ static int bitland_notifier_callback(struct notifier_block *nb,
 		platform_profile_cycle();
 		return NOTIFY_OK;
 	case BITLAND_NOTIFY_HWMON:
+		if (!data_ctx->has_fans)
+			return NOTIFY_DONE;
+
 		fan_info = data;
 
 		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
@@ -1060,13 +1094,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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


