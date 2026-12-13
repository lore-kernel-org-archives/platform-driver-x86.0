Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797161466;
	b=aVwc2kK/vBaUiWdHJm1K+wD98P0E6qdNCSqKDmzDlSPeNvJQwPP+ILvU53T1GlNhTtEx
	 B/dfDU3rNkElvm6YWr+wyNwY6/br0Z5skh6tpVnWno6Sy9yHbUUR/lXcHu8aOs9Syck7S
	 b4c5MPnhWKECiVnUeKjAZUIYPW3CS4H9npMFIxvtykiZZ6fI5DO0k5ObqYIi5r1Mcb8zi
	 ToT/jIhGrRF7dKxeMs/iwX2EpBo5GbjAjbiYywYDzepQxqk92tlSkYrUOzTibyFDea7uc
	 K/U/ye5TpL79GPkTunYnCtvcdISGvp1GPKkOW1CvyAEMTcqm7+bMYkZDbCh7644WhdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161466;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cEF1wb/pEJeELfZzl8pr9dULONamNWkXmldM9jbDRqQ=;
	b=b9JdehOyzA8lBLtZA5aunpDgcxoWPX+ZI8sQB9ZkjzIU0dzufl9fw3ihQpm6L7qStU8b
	 IPcS0KYKMPFP/s/GlErWcPui+/9BbzwX8mONKZU9U8svqNtqz/ojXJ2CxFPikByswzfzc
	 SYcT9IYSaxf3I5RWhk9NszosauVeIAnkvV9yRVCPXK9zWKqM0bLt+H8JcnAV4bzb+fxdO
	 O9TWqovwxU5GlVu8yMDAIRQf1IjeqIuej3FQYakR1ymrp/u7bh4RqC+uUG+UHuwsrgqaz
	 OxRVmo8y+BvVkP/55fA2KItTYsTj8oz6fOwIr+mzAF4j/0hYG4TDCr5qCHsqN0p1KTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WX4dPwdl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74ECF606A327;
	Sun, 13 Dec 2026 11:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WX4dPwdl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797161466;
	b=WI/qavJcFJaPaLUDxgVlHMTiiRjYRgQJ3dSBsal4iic6FBffauvo6eQy5QDf44QwADSj
	 zO0snE3Ed6pGrKNj6AbWFFgnchu9rHEtZwRtUVw/EZl4D7vaxQKRFU/31roFrvL7lUcPt
	 sM9cBaAcgObNkk2K2Gmorw3rU2wxwBlzWptvLci5x/b5/OYszzI03JV2fD+aIUtmn0kKd
	 lbl6qU5d2Avp8t3rcuJLK203pwUI03leq/AOR39VLP7OQOtCbQtDKS1c8cwhG0IxkC1hH
	 pIM2E42a9s9g/wLLHcDI7yboxm9ik/FtHB+1UA0jMGp4Sc/UMwK1bLWFmeOK/gNsd9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797161466;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cEF1wb/pEJeELfZzl8pr9dULONamNWkXmldM9jbDRqQ=;
	b=vqgymnrPDmv6UtiSBIgThVHBdwdBNO/3ZbVLQt9A7FBbmZ3lxzeP1ayuFKCLEaN02HQK
	 d8i2YNNFjd8qHlS7a9mS+7T+rzo6kjXKnlIjlif532VwH6CKsMk4KauHK34XmHnVbrg7M
	 XpfenpE7Ix1MqRFZ5IaO5xpgN4EokLauSKylQ7Mo9PnIzZcEjPiPAFlWG5kQfdk9E9jXy
	 mtGyRjrkpK19kRK3QebtCLf5rfEWlLZOtJhU0DT9YWyWz5k7LTmdcOcIQewtOCP0nSohj
	 Pp2egC8y4XCvF0Og/PHE/vTfy2QD3QYLrvMHsPBC/PyBR8e1zI/5S3DVHNA2iLGl3og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EA121F00936;
	Sun, 13 Dec 2026 11:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161466;
	bh=cEF1wb/pEJeELfZzl8pr9dULONamNWkXmldM9jbDRqQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WX4dPwdlz00jbc4f2svGA5QI/ngZkjIIaMlxGITVnbZea6NnWqlsjiic+a8aXLaqr
	 k4gkHewApSEBqh6oSaoKY6/GY3u7sPzBFBfDjcxIaHNrry7nbvmyglLgTked5jl2L2
	 Ad/XGAASz2fFM6Y4atk3OpR4V80yNT6aeMQ28tHzRmLyabIn/2QHrFVhTie2NOjQRV
	 eq9S5yGUYcONWDDue2IiRAnhV3awi3gEEXH+7mMo0u+X6VZe8UIfNYgQ+ZUNXUz7f+
	 Dz6Cu2KwCsaorbWeInGYBEX6NlU7FHJQMM1GUWw0JdOfP37Gk7pTel/oqO+iFy/1Re
	 OR6xh9kJidkfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B1B453453;
	Sun, 13 Dec 2026 11:31:05 +0000 (UTC)
From: tsubaki39 via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 19:30:37 +0800
Subject: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform profile
 on echoed GET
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
Message-Id: <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797161464; l=6200;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=R9o6HxxgKHnc9Hc/+krIjuqpLSQCbRVQuZnaq73mWjI=;
 b=/sPHqffPSgAlLmNHNH9z2Kcm9hLAWF0QUUkPXgGGTtvlBb/pXA129pPUTRqHSDM9tJBZ2HeVz
 Mzi0amSKX4QAR14sM4dYHXdVPsagQXe1eRb34H95FTF8Hza4XGX9sFF
X-Developer-Key: i=tsubakui39@gmail.com; a=ed25519;
 pk=7zM5m4NvzHr0rwn6qxLwkStlbQSHVjPH3QS34kFPSQ4=
X-Endpoint-Received: by B4 Relay for tsubakui39@gmail.com/20261212 with
 auth_id=1857
X-Original-From: tsubaki39 <tsubakui39@gmail.com>
Reply-To: tsubakui39@gmail.com
Content-Transfer-Encoding: 7bit

From: tsubaki39 <tsubakui39@gmail.com>

On some laptops exposing the Bitland MIFS control GUID, such as the
TIMI A29R (TM2127), GET for WMI_FN_SYSTEM_PER_MODE (0x0800) is not
implemented and WMAA returns the 32-byte request buffer untouched.
Because bitland-mifs-wmi registers a platform_profile handler anyway,
reading the profile returns -EIO and gets in the way of another driver
providing platform profiles.

Factor out bitland_mifs_wmi_invoke() and check at probe time whether
GET 0x0800 is echoed back verbatim. If so, skip registering the
platform_profile device and AC notifier, and guard the profile
notifier callbacks when pp_dev is NULL. Also return NOTIFY_DONE from
bitland_notifier_callback() for events it does not handle.

Signed-off-by: tsubaki39 <tsubakui39@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 102 ++++++++++++++++++++++----------
 1 file changed, 72 insertions(+), 30 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911faad..a7d79925741 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -10,6 +10,7 @@
 #include <linux/acpi.h>
 #include <linux/array_size.h>
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/container_of.h>
 #include <linux/dev_printk.h>
 #include <linux/dmi.h>
@@ -24,10 +25,12 @@
 #include <linux/kernel.h>
 #include <linux/leds.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_profile.h>
 #include <linux/pm.h>
 #include <linux/power_supply.h>
+#include <linux/slab.h>
 #include <linux/stddef.h>
 #include <linux/string.h>
 #include <linux/sysfs.h>
@@ -305,21 +308,28 @@ struct bitland_mifs_wmi_data {
 	bool profile_saved;
 };
 
+static int bitland_mifs_wmi_invoke(struct bitland_mifs_wmi_data *data,
+				   const struct bitland_mifs_input *input,
+				   struct wmi_buffer *out)
+{
+	struct wmi_buffer in_buf = { .length = sizeof(*input), .data = (void *)input };
+
+	guard(mutex)(&data->lock);
+	return wmidev_invoke_method(data->wdev, 0, 1, &in_buf, out,
+				    sizeof(union bitland_mifs_output_buf));
+}
+
 static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
 				 const struct bitland_mifs_input *input,
 				 struct bitland_mifs_output_head_rc *output)
 {
-	struct wmi_buffer in_buf = { .length = sizeof(*input), .data = (void *)input };
-	struct wmi_buffer out_buf = { 0 };
+	struct wmi_buffer out_buf;
 	const u8 *payload_data;
 	__le16 return_code;
 	__le16 function;
 	int ret;
 
-	guard(mutex)(&data->lock);
-
-	ret = wmidev_invoke_method(data->wdev, 0, 1, &in_buf, &out_buf,
-				   sizeof(union bitland_mifs_output_buf));
+	ret = bitland_mifs_wmi_invoke(data, input, &out_buf);
 	if (ret)
 		return ret;
 
@@ -361,6 +371,24 @@ static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
 	return 0;
 }
 
+/* Some firmware leaves the request buffer unchanged for unsupported queries. */
+static bool bitland_mifs_query_echoed(struct bitland_mifs_wmi_data *data,
+				      enum bitland_mifs_function function)
+{
+	struct bitland_mifs_input input = {
+		.operation = cpu_to_le16(WMI_METHOD_GET),
+		.function = cpu_to_le16(function),
+	};
+	struct wmi_buffer out;
+
+	if (bitland_mifs_wmi_invoke(data, &input, &out))
+		return false;
+
+	void *reply __free(kfree) = out.data;
+
+	return out.length == sizeof(input) && !memcmp(reply, &input, sizeof(input));
+}
+
 static int laptop_profile_get(struct device *dev,
 			      enum platform_profile_option *profile)
 {
@@ -923,23 +951,51 @@ static int bitland_notifier_callback(struct notifier_block *nb,
 		brightness = data;
 		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
 							  *brightness);
-		break;
+		return NOTIFY_OK;
 	case BITLAND_NOTIFY_PLATFORM_PROFILE:
+		if (!data_ctx->pp_dev)
+			return NOTIFY_DONE;
+
 		platform_profile_notify(data_ctx->pp_dev);
-		break;
+		return NOTIFY_OK;
 	case BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE:
-		if (data_ctx->pp_dev)
-			platform_profile_cycle();
-		break;
+		if (!data_ctx->pp_dev)
+			return NOTIFY_DONE;
+
+		platform_profile_cycle();
+		return NOTIFY_OK;
 	case BITLAND_NOTIFY_HWMON:
 		fan_info = data;
 
 		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
 				   hwmon_fan_input, fan_info->channel);
-		break;
+		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
+}
+
+static int bitland_mifs_register_profile(struct bitland_mifs_wmi_data *data)
+{
+	struct device *dev = &data->wdev->dev;
+	int ret;
+
+	if (bitland_mifs_query_echoed(data, WMI_FN_SYSTEM_PER_MODE))
+		return 0;
+
+	data->pp_dev = devm_platform_profile_register(dev, DRV_NAME, data, &laptop_profile_ops);
+	if (IS_ERR(data->pp_dev))
+		return PTR_ERR(data->pp_dev);
+
+	if (!bitland_has_battery_entries(data->quirks))
+		return 0;
 
-	return NOTIFY_OK;
+	data->ac_notifier.notifier_call = bitland_ac_notify;
+	ret = register_acpi_notifier(&data->ac_notifier);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, bitland_ac_notifier_unregister, &data->ac_notifier);
 }
 
 static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
@@ -996,23 +1052,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 	}
 
 	/* Register platform profile */
-	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
-							  &laptop_profile_ops);
-	if (IS_ERR(drv_data->pp_dev))
-		return PTR_ERR(drv_data->pp_dev);
-
-	if (bitland_has_battery_entries(drv_data->quirks)) {
-		drv_data->ac_notifier.notifier_call = bitland_ac_notify;
-		ret = register_acpi_notifier(&drv_data->ac_notifier);
-		if (ret)
-			return ret;
-
-		ret = devm_add_action_or_reset(&wdev->dev,
-					       bitland_ac_notifier_unregister,
-					       &drv_data->ac_notifier);
-		if (ret)
-			return ret;
-	}
+	ret = bitland_mifs_register_profile(drv_data);
+	if (ret)
+		return ret;
 
 	/* Register hwmon */
 	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,

-- 
2.56.1


