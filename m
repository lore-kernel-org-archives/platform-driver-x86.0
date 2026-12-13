Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797183129;
	b=5ZIwa4UI3Fy6DCDCoJXA4Ur9Sy0tgNLn1U0Pj3IWuks3FQ1Ac3LV/7R1mzmK6PPprn8A
	 p0Pz/iO7EyoIf0V5dlmZevatb8ZyAfQYr3ziat0e07xjqiemvXPn/2y8Q3g14bPKjcti6
	 +584z3+mbzyJd3tPR60ldtR0P9BChKTtjeRupt1EFOw9smk2EFPwrd8J91wt4SltL3zxo
	 gmiBLNOlawVkA3O7cCaOIhMsmRxwNvoHk5TMQ3jygCfPSNiPROAOHxSfPWdD66IVjYFJv
	 uB+DriLISn/zN51oDaDCc45tiz9Y2cq07Q0fCfSbQh+lr/VkK8Kc4P6HB99WCDNzmzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183129;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2PGWdzameVioa0uIFTAr6LUU7FIgM+ySbARljBoxweg=;
	b=F6l28bRYfWK69KHXnglUphMnpZEgR5jNbJkxH0Sih3ZJgsvXy88c38BTGewW3f7TrZGe
	 Lerggdt9poxOXfPqp1U6t5EUioPBxVmEJPmXbe036DBSf7exRkE9hj618k7WIH6I4xLR1
	 Nx+ftSVw+aHilqog7Ab2ToCiKBeNhCtMVAFND8EtCw1Mz8pHQz0iC/+FvWtdOrj7pBTps
	 gKfvZj9WlzH+a/QTLAfwM847oqw8fhBnsS8qmoXPPFOpEsihjOal4c7oqOTdVivqZmymd
	 /ErB30hEarC1Tczn2iHxNfoxXngkht4+GltlkFeI+04w2BkJWZO4HgmhNcrtSshzdnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALPaNapR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A2F606A327;
	Sun, 13 Dec 2026 17:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALPaNapR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797183128;
	b=UL7HQ0z4K/Y12Ok+C70tednfFC0nWjaW4Pvhb8zRb4GgzDnrDuSMvj69czNZF7dDNxVH
	 TVLTj1/W9CWJctdLUWzwzZIeu3LD+hCrXFdijcwiho7Lw917Ga0GyzmQEp2oVR0iOZMA5
	 GQO5bfbwYwZYjlxv7YHAcqW91goBTBBw6C/NNKT78L76yhqdI6IAwGZWYAzVJwvq2uE5O
	 /xZZGLmeC7WkGX32czC6PSmLHkvGxZuMDhgrZuz1Y7ESJLqm2rfcfkyW9kGbfGS4ul6PV
	 skrtDUvn3zzMO7jkE15e04OCp7C6zI2VkPW83A6f/ALKLH0BD4NsxHghZBs45uZmXjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797183128;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2PGWdzameVioa0uIFTAr6LUU7FIgM+ySbARljBoxweg=;
	b=ou1vgcdfhIIi3K6/SQa//lNkgQ9JJqMVOEjH34wIwbZXDreqHnPbgNUgwk0T1+Fd0K6J
	 RLE5mRm1VvLCUkhGxHpSKDDkpKq05iHLo2ykdUqjrcw0XPLRmZw/7DolsU6aukh08iwdl
	 o3rIAxfLldMpEuwJoUyxwlVW1GvHBIuDDd/UeiIHGDJuw9YckpW5rj+qaxGoGP/xr9tYj
	 klAVrx+OJ1tK4k2hMHEIn2a3Ojr1Exv5Kufk3vSEYJzO22TfvhD5yn3aUmtrjWn8Qu6K7
	 Tf5q4e9dXTWq5eJ/PEAcJteT6NwUwWbYkVqSJrjJcib/ZSw5CaZUmsTquEjLlDkwZTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 12FF11F00936;
	Sun, 13 Dec 2026 17:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183128;
	bh=2PGWdzameVioa0uIFTAr6LUU7FIgM+ySbARljBoxweg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ALPaNapR+UTZOjFyGQfOgsHVQCPENG4wrfvGtJwSVKONDZlQ/5IhbFUxNuWm3c7jR
	 Mc01FEmCaUAIyY41+raTR8PKKojTu7rSuJb+sDOpnybzwWiehr3CkiaZ/CBStkdBsX
	 WfXobSXLwaBYNaesQG1IEpGBpUppjM4gnhDWWtw+kmBHP5G6ZDZY9h+J5Kxz4ak0Eb
	 OsVjdtp9w+bXb6CAflBdPf8m1SgOkRcMSbD4VPoNHS9Bs5ewopNBT5zABgA8yN1zVO
	 SkfK4EDwh9ICVDx2rzeoLj+sANonSvxiYM+3wFIqh8lHc+Rwqoofnehz74MA49CC9A
	 CznFLom75VGGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 966AA53600;
	Sun, 13 Dec 2026 17:32:07 +0000 (UTC)
From: Miqi Zhang via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 01:31:57 +0800
Subject: [PATCH v2 3/4] platform/x86: bitland-mifs-wmi: Export notifier
 registration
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
Message-Id: <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797183126; l=4438;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=kUt+6SlP0gmiJZlrB/FapvaFkFddaONgZ1zzf9pyG9c=;
 b=fqD709y5A2K7XObjXduwL8u+GfThPoNjQNUIN8OUmrwBdK/JOijyV9XJn4L68MpD2SB5N8624
 pxSt5B62TmDCKkNNMU7J4mVLhxFBKvLn7E0NY2LS/rJ2C6Mmmi1dsz/
X-Developer-Key: i=tsubakui39@gmail.com; a=ed25519;
 pk=7zM5m4NvzHr0rwn6qxLwkStlbQSHVjPH3QS34kFPSQ4=
X-Endpoint-Received: by B4 Relay for tsubakui39@gmail.com/20261212 with
 auth_id=1857
X-Original-From: Miqi Zhang <tsubakui39@gmail.com>
Reply-To: tsubakui39@gmail.com
Content-Transfer-Encoding: 7bit

From: Miqi Zhang <tsubakui39@gmail.com>

The MIFS WMI event GUID (46C93E13-EE9B-4262-8488-563BCA757FEF) is also
used on laptops that control platform profiles through a separate WMI
interface. bitland-mifs-wmi already handles the event device
independently of the control interface.

Move the notifier action types into bitland-mifs-wmi.h and export
devm_bitland_mifs_register_notifier() under the BITLAND_MIFS_WMI
namespace so other drivers can subscribe to events directly.

Signed-off-by: Miqi Zhang <tsubakui39@gmail.com>
---
 MAINTAINERS                             |  2 +-
 drivers/platform/x86/bitland-mifs-wmi.c | 33 ++++++++++++++++++---------------
 drivers/platform/x86/bitland-mifs-wmi.h | 24 ++++++++++++++++++++++++
 3 files changed, 43 insertions(+), 16 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index ba7650cb86b..87a84141d7f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23697,7 +23697,7 @@ M:	Mingyou Chen <qby140326@gmail.com>
 M:	Ilya Gladyshev <ilya.gladyshev@linux.dev>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
-F:	drivers/platform/x86/bitland-mifs-wmi.c
+F:	drivers/platform/x86/bitland-mifs-wmi.[ch]
 
 REDPINE WIRELESS DRIVER
 L:	linux-wireless@vger.kernel.org
diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 4aa05b8b45b..f42a3b37f57 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -17,6 +17,7 @@
 #include <linux/device.h>
 #include <linux/device/devres.h>
 #include <linux/err.h>
+#include <linux/export.h>
 #include <linux/hwmon.h>
 #include <linux/init.h>
 #include <linux/input-event-codes.h>
@@ -39,6 +40,8 @@
 #include <linux/units.h>
 #include <linux/wmi.h>
 
+#include "bitland-mifs-wmi.h"
+
 #define BI_HOTKEY_CODE(id, low, high) \
 	(((u32)(high) << 24) | ((u32)(low) << 16) | ((u32)(id) << 8) | WMI_EVENT_TYPE_HOTKEY)
 
@@ -281,18 +284,6 @@ struct bitland_mifs_event {
 
 static BLOCKING_NOTIFIER_HEAD(bitland_notifier_list);
 
-enum bitland_notifier_actions {
-	BITLAND_NOTIFY_KBD_BRIGHTNESS,
-	BITLAND_NOTIFY_PLATFORM_PROFILE,
-	BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE,
-	BITLAND_NOTIFY_HWMON,
-};
-
-struct bitland_fan_notify_data {
-	int channel; /* 0 = CPU, 1 = GPU */
-	u16 speed;
-};
-
 struct bitland_mifs_wmi_data {
 	struct wmi_device *wdev;
 	struct mutex lock;		/* Protects WMI calls */
@@ -969,6 +960,20 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
 	{ KE_END }
 };
 
+/**
+ * devm_bitland_mifs_register_notifier() - Subscribe to Bitland MIFS events
+ * @dev: Device for resource management
+ * @nb: Notifier block for the events
+ *
+ * Context: Process context. May sleep.
+ * Return: %0 on success or a negative error code on failure.
+ */
+int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb)
+{
+	return devm_blocking_notifier_chain_register(dev, &bitland_notifier_list, nb);
+}
+EXPORT_SYMBOL_NS_GPL(devm_bitland_mifs_register_notifier, "BITLAND_MIFS_WMI");
+
 static int bitland_notifier_callback(struct notifier_block *nb,
 				     unsigned long action, void *data)
 {
@@ -1108,9 +1113,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 		return ret;
 
 	drv_data->notifier.notifier_call = bitland_notifier_callback;
-	return devm_blocking_notifier_chain_register(&wdev->dev,
-						     &bitland_notifier_list,
-						     &drv_data->notifier);
+	return devm_bitland_mifs_register_notifier(&wdev->dev, &drv_data->notifier);
 }
 
 static bool bitland_is_ai_key_scancode(unsigned int code)
diff --git a/drivers/platform/x86/bitland-mifs-wmi.h b/drivers/platform/x86/bitland-mifs-wmi.h
new file mode 100644
index 00000000000..5220d1c3fce
--- /dev/null
+++ b/drivers/platform/x86/bitland-mifs-wmi.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#ifndef _BITLAND_MIFS_WMI_H_
+#define _BITLAND_MIFS_WMI_H_
+
+#include <linux/types.h>
+
+struct device;
+struct notifier_block;
+
+enum bitland_notifier_actions {
+	BITLAND_NOTIFY_KBD_BRIGHTNESS,
+	BITLAND_NOTIFY_PLATFORM_PROFILE,
+	BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE,
+	BITLAND_NOTIFY_HWMON,
+};
+
+struct bitland_fan_notify_data {
+	int channel; /* 0 = CPU, 1 = GPU */
+	u16 speed;
+};
+
+int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
+
+#endif

-- 
2.56.1


