Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302379;
	b=HNqff7gB6GxqN11hGPL02PDLqfpMnkWvRsWpj0umnoGeeYgxN25IWc7KTtSURH/hvYyx
	 zUO57mP0KvXzudOhh1e3nYvhRgy/Z8bcBAebqPvMczaQozwzv4L96rSwjvKbUEXyedMLc
	 3JAF1h93EEUuX0i7LhLTRC1ZDFQwVQWeAjHC1vyZQw9EOUYxHNrSRsVbE2gRrgovjvIrR
	 xiVxZT0XXu16vVdNffPykaWsJDBq5bTE1W0XTifPtWsbCy4fWDHou7HZ7+AxIS5cZiQB6
	 jscOEXdCmTF2SVp4Gcw4tP+3XYPoYRbCCD9d+Rm0hLZRYHHz5DD5BfQk5fdtSlfTAkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302379;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ljWXagEqx9d389MfODxPQ9Y3qEhmd7Wi9zXD8u8Pmoc=;
	b=2AdKi8NCUX34MEB+p3Ntka8h1gzJzOPUjsJNyzvFr+RyF35RaUuGmtLj8P4Bm4Zx08Cb
	 IQ2Yy0eMx+qlWuP3DV0GVQFLwSdV6DdnrnmdVLjeXciqaeSD0bBlOMDCZrJ5LT0jFZFa8
	 XSx6smhjim7lgj/haTF7TDdfCZES8DsRNiKcZj9FY2PRi0qGbyt572werT2jhf48SK/J/
	 QhurXNtFQu17tjbsgGA6KaCuJzXxnX3tb6oyXQqsGz+M8Azl4TcGT6K90gjVN7xqXtmnu
	 cBQ0dXk93SzrcXKUxCQ+ERsT4FigPVu0QLYh3Gm7bcXhQHJe4BJR3bdzx/mIZiR6N7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihB4ydg3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E4D606A31F;
	Tue, 15 Dec 2026 02:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihB4ydg3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797302379;
	b=ost7UzfcvNLpami+qowUAfl49UMqPD2H5z5LLU50MjLIamrjNUDC+9jHKZMpM0rrvW6w
	 Ke+BcFM5QTVPX+/FZE5BIEDtQY0U3/TjYRZNoIjC4kn+uHhnwt2FcOVWq9tLYyyLkre3c
	 M5cud4DtV6tIwDX2qO1IRh5m3qymtckCcM8CRnA9TWJ6UufgYJurZ3+6WcJCd8JaSq0/w
	 4kI3yrU/gnJDOL+MK41fyJZnt6kIpKNAlvvPcM6Lu5qEIvcunZmfWx+vMZj9Wc+8+qW23
	 R6WyUnH871lID5LrhKedtE1zJ2s//53wTqEmCZCWpG9fn7QnT12eJi/a/LcSdoA2RhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797302379;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ljWXagEqx9d389MfODxPQ9Y3qEhmd7Wi9zXD8u8Pmoc=;
	b=MZSVRitfKA3VYA0Dsr0hhAkah9vimz21pQowv5Nu2BBxkqTM/vAN4mESLUKRvb5WFULG
	 /D5PwfoEeh/3CvlyGwlclw2o/zq3V0qpfaZIgSx2DU8SHyYyLXuXgJc/z/9E8esiWtp7x
	 pO/Mwqt7AgTTS+qQIp19j03fGiIf1n0F+k6pTFROtjUjF9EBk8BTMjEhWTSgIsmV+H4yO
	 0ihykcntjlS964QBAE6Wo/mTFBL2WyrwJ2DBWcAZC8Pj3TxmP82ha/Icufzyuvg6UiIHU
	 AdkDHIkRs+ZrvTGFxfKeXiIFLCHHvWDH3+tXtwG+cK48KfVXaXwS56omQa2vL4AFYeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AB05D1F01564;
	Tue, 15 Dec 2026 02:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302379;
	bh=ljWXagEqx9d389MfODxPQ9Y3qEhmd7Wi9zXD8u8Pmoc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ihB4ydg37Fs44M+OIT5NC67qfWkK3x1QDTVFv91dU5jPi/7cpK0iywdXM+70FWh8l
	 I+eLoIwUC4qgPwOormcFmnkeEM778OkFkkGZpxQBsRwnwJj0Jdt/Wgr4BGtXrSSq+x
	 KIYqj6QlIPxbEgxcIomuzYrjNlxnjJd9QPDKKuCka9n4kx87HX1zdV/Ku2OXMa6s/f
	 fma5PRGISQqcXoeHhVyeyq64sYa6cK0xyZmcWkBHwP9tUjcgrX1aFvmt1ri0so/qOU
	 EwjXzaGCroOrO7GgDqn9GuFMSVZr6RZN+TuoHtRqxQJJCGY/qEg3Ofu4AEavyofwFg
	 KMFc56z/a8TPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 37D2F53F28;
	Tue, 15 Dec 2026 02:39:38 +0000 (UTC)
From: Miqi Zhang via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 10:37:50 +0800
Subject: [PATCH v3 1/4] platform/x86: bitland-mifs-wmi: Skip platform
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
Message-Id: <20261215-huaqin-hqwi-tm2127-v3-1-f24c0525c877@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797302377; l=6283;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=RWcSqAoVEUGCqtli96kPl4WG/7GEpDkd9AiL18I+BgU=;
 b=InFIEjKlkrPqKkiAC2z5qnTt3RDu1Dx7Wz3pBwpsoR8Uh7CvHyGshi62XkXGIYMvU3tVOFsN4
 I6eRRhOaLk1CAcIgncJYX9GmmnVbs8eqPfrxkTw0FsVe5T1qa6RE+HU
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
 drivers/platform/x86/bitland-mifs-wmi.c | 105 +++++++++++++++++++++++---------
 1 file changed, 75 insertions(+), 30 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911faad..31c0b11ab42 100644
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
 
@@ -361,6 +371,27 @@ static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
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
+	if (out.length != sizeof(input))
+		return false;
+
+	return !memcmp(reply, &input, sizeof(input));
+}
+
 static int laptop_profile_get(struct device *dev,
 			      enum platform_profile_option *profile)
 {
@@ -923,23 +954,51 @@ static int bitland_notifier_callback(struct notifier_block *nb,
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
@@ -996,23 +1055,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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


