Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302380;
	b=Mom1LWPRCeaHUI6Sqz5GEuI/g5aDGtjxrIy2ebGcvzYPRIAT1mOahoZ66kg/eoXPN7ZH
	 XEZ/ZiNEfM+DZ9t1pjZS/6ZByzqQiEmd3P0lVwv/JpnReXkfAJFSSMZV7mC8GmTfiITyU
	 tQXNpHQKd/YvHoefGXGNbN1hqeAT+gB1W+eMw+IcE9qXvrouT9jDIcHAVS00zjAky9I+k
	 HU7HmtaCqUKYPD2eaBwabPfFAiKEAD9NtW1EigYbEcMf/HzHQgbtOG7ejGE4GLXeyW2kj
	 Zvu2cWRcr6+ax4ZuQTPzypniGXgR0lQ0SuI2OZep/qloykLKxTiwn1KhOF3fH23cmNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302380;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Npi+iihLUH9xjQAjGV26JxiRUf/33JYj1o+VmImoc60=;
	b=BFb4LOfDfUesWyvD6U/FA6pnNweRmo/rJqAJKY+0TbPm0j4ptce+3DHLUdowfXRNaZYm
	 RnlCyL+BYf4krzsWE9wPS7vY2Wgz56RUdn9TyzmPa51ae+ab1BSH//uiEcZLVE+hOENkJ
	 22+RcQlJnZUVbUncxz/7kD4ikjeDEBqhGvb28NrLXorFwtTwdKi3VX9n1SpbZ0IAWcAS9
	 8kLb/4QOeQGAKrE/N84PttWZny7tovJyXTXtPvqNPH4bygx6wfLM4z6w47boHDZEmcDdp
	 TrjUCDlBywTk61E0nRbnSGM1UlO9J8GuUqAN7RuTmpqMc58X0kxQGXhkLY8fUIlwF3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=On2VVKlE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1C5606A680;
	Tue, 15 Dec 2026 02:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=On2VVKlE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797302380;
	b=KTC8fA8iLiM3FF7X1pVRMpW2R78YrOUcrUfyxfcTJ5s+4qxcMpGwukLDC9f3PjtzUtyV
	 iCio7Jg5q+a3G2h1RKMYg/R12lIemajI369bMw42Jgc7PofTlM07InChsjFPpm1dPHD1e
	 AuLXsCM2xIlys88ce7C9VD2kAUfLHvuG562Xbzvbj5ayN12NFkGAPxRLApirx8WWudDUZ
	 oUOkeOpeN+UVXM0aKFxkuxNbX54StPg0GebLNRiJNCcACFsfbshT9lehQN8skhVyAwO/1
	 RC48wXeJ0ewDN6oGK2/7Xi7g7qmu+DCbDejOft1HfNVbDSON/9tZ8+SfyK7ZPM56w6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797302380;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Npi+iihLUH9xjQAjGV26JxiRUf/33JYj1o+VmImoc60=;
	b=QYJQBOkWf4wbeHTAaMBbnd7e2+3ZmHhwL4mYnMi+u47XwAZfIuWV8LenHpUMoh9/9rt0
	 G5pqsfxCBXYyMRTEQY/LxY30TxptEjulIIDvodmnBeJ04hKQcIxv0QWgh2RJdv7z0n9nm
	 8I+6bxQrABJbNINtPMJbxfzkgngl+fos7zlZGQfxfZm4jQrdSEjHHpYDtzVSKaCfOQO0C
	 VKCoiM+g9IvNKIaMz3ERoONbdno+8Il7TfKttGFY5wQYY5/hsivVnXYJtJ/kfCxPIu0s+
	 RuhBdZszJ/KbY6geNOxxa2GdyzSgz+NHykBiTj5RUefGT6A0zLiMdhIN7F426wUZcmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D4EA1F01565;
	Tue, 15 Dec 2026 02:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302380;
	bh=Npi+iihLUH9xjQAjGV26JxiRUf/33JYj1o+VmImoc60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=On2VVKlETZNnTLyHhE3PynnvSG//B1+BjXPJAt0UolC/pHVLFtRWJUr1my/dc4j30
	 6lYIlutHP+la3gAIO+bgCJLfNlH+2HdqxW7j2EEhphzyRpfE+lNx2sb6xnvhMdnFko
	 ralYu45//ci8ADxQ0Z+empvG2jStvWTUQgWGVfe0dWDwDbIqF1LcgauQNq0EUAO/q5
	 AuVU7/8SHlTn4Ih9o+b71lR5wGr4CEa7Z3laZmUWB36IcI0iHbGj5L/gKihrlg7/Sg
	 N9qK0s/LrXT3jWNlFbpUBPQC75eW1dUfoIe7kXf2x/GvP4XPwIYK7vhYZ+HqZosfnp
	 nfbpSZUS+IGqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E36453F32;
	Tue, 15 Dec 2026 02:39:38 +0000 (UTC)
From: Miqi Zhang via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 10:37:52 +0800
Subject: [PATCH v3 3/4] platform/x86: bitland-mifs-wmi: Export notifier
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
Message-Id: <20261215-huaqin-hqwi-tm2127-v3-3-f24c0525c877@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797302377; l=4675;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=t4slblQRuOtEYK0xdClkh5DlruUHrGfduS0gLBOOZs4=;
 b=b6RU9yU0Rifk56Y0LRfvwcO1xp4dEFRaDlnMSj1cfUMHPeRkhrrj0Op4NjPC0/q+Zc7ArXaFg
 cWrTkoLOMNJBez7zmO8slWVRS1TYXnsvYowiqo0Btog2JWKlEXqMSbn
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
 drivers/platform/x86/bitland-mifs-wmi.h | 33 +++++++++++++++++++++++++++++++++
 3 files changed, 52 insertions(+), 16 deletions(-)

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
index f032aeb775b..595c1279f9b 100644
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
@@ -972,6 +963,20 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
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
@@ -1111,9 +1116,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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
index 00000000000..f19e4085e44
--- /dev/null
+++ b/drivers/platform/x86/bitland-mifs-wmi.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#ifndef _BITLAND_MIFS_WMI_H_
+#define _BITLAND_MIFS_WMI_H_
+
+#include <linux/kconfig.h>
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
+#if IS_REACHABLE(CONFIG_BITLAND_MIFS_WMI)
+int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
+#else
+static inline int devm_bitland_mifs_register_notifier(struct device *dev,
+						      struct notifier_block *nb)
+{
+	return 0;
+}
+#endif
+
+#endif

-- 
2.56.1


