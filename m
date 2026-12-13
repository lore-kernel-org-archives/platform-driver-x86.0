Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797183128;
	b=CvO9s2TkfbThSMZThogpV8ff3gkJ5RXhc3RmCLQRIwuAl2aOToHcz3ofclRsTANR/mJk
	 xtQXJw99wtRzRlWXvS3xergpiw/uXKAsggO4/4Hr3TAo62TQIpZ6G6V3Lr40pLUmetjrZ
	 Tv6xF9vnhq9dXbrIrYliiSlA6Aa1l7XHstk/5svcqIlDN4em7Wfeax0Aezpror3Fnhub3
	 ScAQvex5cVilh2AwH+JC9ICN6x29WuwDyz7b+47r2jqUN8QSJ3scwGxcxDkigIMOjtV7I
	 TB+nlWaY+q0T35rY84VuFEl7Z08VlRKM70Xk23W0y4JtC76ZH7bbKkwHGrivSxDfgpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183128;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mImCIEXFbkjjtVQfy7WjYKMssRCIAVi4UXZWbPTE390=;
	b=BqejHsIiMpSmIXi6YKQ0OPKoFWEwZDd0YKxe6NAbNN8MBSK3tUxwGsNv/WKnlfGhOtkP
	 6b48h0AHsqme8m0ogWA098BcVXdMD5espuy4LFIKGCiw52S438bP6BDe92/YSsaCDW+J8
	 /xMPBIOPYM/lNT4KoPB92ken91+YaqM1wAR1JvAH6cv2J6ZBbS2xwYBa9Zy9QTI4jY5+b
	 PilKaglJPjxpyi6yDVsIcz9rOWVl4+HELSkcqaLzdXXr4rhHqvPbEqNJZsRXVxkMlJOG+
	 c4cDaHeyQbkMp5RuGpi9za7LUQqv3It+3wMWXDw5LHzqzNJ77nLUi9pBXpi5IRN5rLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XstxeZpz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F72606A32F;
	Sun, 13 Dec 2026 17:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XstxeZpz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797183128;
	b=sMfL5NzefG8C4SXlxOCtD6xewPDL40Qx+yq4jz6BnkNJC26bnSgshonvT7RXRRKg12Zl
	 U+Osi4bsOQ0DkazpwfLDVjU399SY64Vcg3mjGZEO26nu4lxI2dUVrOxpwKtCpic0JnJPG
	 PcfjMBYtsz89A6ggHkHBNVWjDtlrIZRWMAHx9E1wE8p8wsuAYLnXJsurFJKvX5Ye3jAga
	 IqyFFDuxtxAF9w2zYQdrjs+GitVplWCzYPfDzyi6I0eUpul64qIsjkka4cnaCVCi+tMR8
	 zzZ90FH/8ifpRl6fWgywsjt0refybZy7vky9VRw+16Wew4nGy0ATeHAovDF77NTmANA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797183128;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mImCIEXFbkjjtVQfy7WjYKMssRCIAVi4UXZWbPTE390=;
	b=BN53WvvKy7kpBcBLnsL2K+PsA4nYAbSu/Xeuc4+QktsYhr/cfhkN6Z63WVUHHSPvp1uP
	 jnQbkwTXh2vCumcrAM6pubum5FrzQzQ1a8ZhaYUIPf8Q5S76O/T3LbOMHG9I12AWHjSBw
	 JLCnMTDjUzi/1xdWYCMiWuUT5+jUgBVA39E5G/MnOLlknd5PGMBrVs5bLw1CTewQQOdLO
	 uZ/49TuCXhde1nw42GlvB9tOjU4sxjzNkNpEaoMk5kqyyhFxEYEiE/wsUoWMilYG7iyce
	 +Lj+G7//d7nupDHBgNg68TpzaFjtY6KOhm/HHSJYG+5m+R9VcrUcLCTDfs5jLIvkiAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2A901F01562;
	Sun, 13 Dec 2026 17:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183128;
	bh=mImCIEXFbkjjtVQfy7WjYKMssRCIAVi4UXZWbPTE390=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XstxeZpzQDLLmOfXkP29auptlmwg6J9eJ5z/El1PUUcYU1O0uJtKVs49aOW+JkIeG
	 hrohMcIcXVATBJ8LTg8sIBIYQ8du0f5vFBuHj5sQ6nYoqwZsy1dX9wgiTESlUnO9Xs
	 QbIb8suQxZceUQBY5EWV4v9xfbIY20pz5qYsF8+4pOJphddP0xkeAUXo3dEwFqcGo/
	 L7xNYTgoyntccEM+sWklFsd0CKJnWZMbpVkbQEv2jLWqsDsFlCyHgVglXLUkZnjv0A
	 vmDuQD7O6moQRqR9kAuUBsQ7WlQ9a1Mm7GEqK+uf+0IDj/s0Ev0qanZs+Nd4q6TZ90
	 gY8PtRTchFdeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F903535FA;
	Sun, 13 Dec 2026 17:32:07 +0000 (UTC)
From: Miqi Zhang via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 01:31:55 +0800
Subject: [PATCH v2 1/4] platform/x86: bitland-mifs-wmi: Skip platform
 profile on echoed GET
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
Message-Id: <20261214-huaqin-hqwi-tm2127-v2-1-54b6dd89a830@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797183126; l=6257;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=gk+vuhJOd/LZe9H465JeKhVpVICfiGY4aNDR3YZ0uPo=;
 b=79+VqHSrbRLxOMYTIgS18dO5iVI/8sGHx6qgRuz/W/FRcj50o+eqj7VdozuZAxPeITJP1eyvy
 UcQeQFlvnkoC1MCGc6Bs0GYakOG3SWHVX3btwwm0LFkJ9JqR/x8WdHX
X-Developer-Key: i=tsubakui39@gmail.com; a=ed25519;
 pk=7zM5m4NvzHr0rwn6qxLwkStlbQSHVjPH3QS34kFPSQ4=
X-Endpoint-Received: by B4 Relay for tsubakui39@gmail.com/20261212 with
 auth_id=1857
X-Original-From: Miqi Zhang <tsubakui39@gmail.com>
Reply-To: tsubakui39@gmail.com
Content-Transfer-Encoding: 7bit

From: Miqi Zhang <tsubakui39@gmail.com>

On some laptops exposing the Bitland MIFS control GUID, such as the
TIMI A29R (TM2127), GET for WMI_FN_SYSTEM_PER_MODE (0x0800) is not
implemented and WMAA returns the 32-byte request buffer untouched.
Because bitland-mifs-wmi registers a platform_profile handler anyway,
reading the profile returns -EIO and conflicts with another
platform_profile provider on the same machine.

Factor out bitland_mifs_wmi_invoke() and check at probe time whether
GET 0x0800 is echoed back verbatim. If so, skip registering the
platform_profile device and AC notifier, and guard the profile
notifier callbacks when pp_dev is NULL. Also return NOTIFY_DONE from
bitland_notifier_callback() for events it does not handle.

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
Signed-off-by: Miqi Zhang <tsubakui39@gmail.com>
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


