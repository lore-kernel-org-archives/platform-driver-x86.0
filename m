Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350849;
	b=vOsCNpe4wNLUW1ohdW0ANdEE6XkNDpg2eIqPrQfqgk0DRlqFHPbHJAiuCrGRYB6Qsfht
	 Bg7+vj3DPTamsj+fPJ05VILz8yf3PCxiW5WSVQG+Tj6dmpSIx1Sx6X4U0JU5qMP5gJYVe
	 8WDGBgsLgwyCE4juOs67womaUac0SZkiqtlIpW9nZAdvSGg4qIfNM+VCnYqns+MWFQd1T
	 vs2YRa6Cz7ehnMKMxORM/RqbRM3sahvOGziaH9JPiE8naPEz27LF48CQZ49vssXvu1UVM
	 Z0qOz8QzZvzXov0se+UIjuzMBrujDfF2Q5TbJbN7FEz3IskKYYIkP7RzKh5OyrR0rtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350849;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=QxAqtbhDl4BJmD4ZOGqILmhkUK3KbBo3WkDzY1pLgWw=;
	b=nrNkg/P3+1YPbU/DbKTClSLUfBZ1HRDG86IEs34U03nDVA1tO1BxHcw8pC2vGksoPmoP
	 8vv/kb5YdcuSUmcNJQJ469FplpjiAwCTejDk5PnIxTQesxxJpAEAd++61+fXrBcfgPCBf
	 G7KNxKyZvZ3wX6DQW3R0L/jpA6ltLh/ngeZKaGppVmBTBKPRhNOaoYcjcZetl87vxlbiC
	 Yj0Y1Cf0uAP7hj7uzMGVzBjJtenfeWUiKb3NvmQq6fHSgWhh0JHFfcaCmC1khz6DbIjB1
	 /L+zWbzTiyyZv918BwzRsF3jcNVVXqfPtfwJmM+ioiLdIkzKUdFRKrTBi+S7tJ7oGZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=jiF7mGg1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=CirU4Sqr;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A3D60A263C
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 02:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A3D60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=jiF7mGg1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=CirU4Sqr
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 27DF41400175
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 21:20:48 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 03 Dec 2026 21:20:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796350848; x=
	1796437248; bh=QxAqtbhDl4BJmD4ZOGqILmhkUK3KbBo3WkDzY1pLgWw=; b=j
	iF7mGg1J9VozRs9h9WNAlvidYKaFeTDBYIUi1bBzrO33P2bnZYMB2YTQf562a2Cv
	wMwVkdP5pH5fO0TNp7wiQuMVjt/OE79jFmYUoBd0bm0ubZimvPgRWiO1OCyC3M0L
	zEdb5p3fcd2WMjGmfeCo0HiOfUrh+T+YIIRjerez4rbfturRLa4fRFbCGgfrGY0p
	e4pI4OyDSFGpCz/KPJZhkLFlC+yrtQoiTKDLr34D3Y5BhC1CWtwLtd/5QsGSY182
	IrYPMOHpucfqeihnZjxTcC1TALCCSP9x3IAwwfUtX67kplJhyb4GYjJvqUF7bJeN
	BTGsQ3xPlcpn0DWHOB+JQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796350848; x=1796437248; bh=Q
	xAqtbhDl4BJmD4ZOGqILmhkUK3KbBo3WkDzY1pLgWw=; b=CirU4SqrJTC50XINs
	RV8Ag5PBdhxcBPMj42IOb2GBTPZ/sboPbCZjPLndM1J4CuXjiDGflr8Vu2qk2PEI
	HAaKgT3ARXmwvdWYO+CS+pVl9hS6brA5iELG3mx4L81ZTBTnV+Ayt5qWLp8wNhwp
	Z2cGCH5HVDPXRasEzZqPcg2NlQxswVt8+uxHgYwChBs71XqQOONMwtpZ0vHTrulk
	7gV94aGHyXyAM7+cCVbMunpc/yZwpOpIz7huLwYkB6XsmskcBBsqIhpUxBYoZz+M
	+PmIRArow8ADGOA9Gln46c2mAiRk7QZ06Vva8jI2iCco4jsleObO7FSGaMjRJWeD
	4l4Zw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796350848; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:MSfNOIA11lyYj3QSUjAiZUBbcmF/mW+Xi6oBHkOGCWBLx06
	nxOE0Oq8ZsY9doFQEIfIf3uz/fVa0L78GN8xjDTvWdRb05ckv8GYrla0pE8Q5s72
	Hmfn0gGDUeEd+qgarUG/Mkb66cPiWh661vHSwoLC850RS85ombz/bo7OHEAwzYR/
	BIKRn3727L4G/ZlL1TMsSxA7RqIggE3ntmuytw7YYb2+suZXdAcf7CRTMnhFowOP
	gpxBqmBBtz7RIgug3LMDbMEmIL2u5/qSMyBVkdrQxR4hHT8Fxu8Fz0a8SwW25NrI
	yPx410MD79QjmQ1DLzi/PPSwlAIu7kaE9if2AOA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8+MPpWNZFslx8Blzx4vgtxKbnBN5ayYocH3UO7M4DC0=:qAnLFArxP8XxTtLTEHQPF40NfJMfOf3CWuDpwexXq6A=;
X-ME-Sender: <xms:gCMSaz-KHbEtYHLAY0Lyww04SmDi9bhkcpR9sh_ZSPf7Zkj79s6ONg>
    <xme:gCMSa5zWKVpbSc1SV5u2ltaBpmALOdPTC3eR-uLAcp3ypB_dwyBqoV-yANq0iWODM
    EwfJH5qTEpGyvB_CZJYbGNE7D-bL4LFoNWttAPcrJB-T_b0RNNTXATE>
X-ME-Received: <xmr:gCMSaw7kSo7gCoNaUZUYElgm0VWxuWB-zrY1vYHIzEAioKSfk_r5o868MP2ntnN869IrOv5bKjdB1KFLhzggNXjhMRk>
X-ME-Proxy-Cause: dmFkZTE26Gy8HiUjq3o5F6EbRzg5j09yCoDAh1rbCAHCVGg9S0Wm0jHj36Drj+ss0mLSXt
    gKA9+9dpe4Se9nVsxeZ71sUnqpLhouCcyCjb0GVhuYMxNbJ3qSt4C2yfSxT3zisOIKwpAk
    4/eS3TJO5k1reCeZVfNAXfO6hiXjReciVZDy3KYQ8gII+G3e9Yuy6H8VOpw5xKECGweRbU
    GcpZ8NLE1tqw5P9gWf0k3GQEUidwPBB4trnfnkwu4+P8a5dcY5jCk9uZ8jIh1AUdbPNSef
    OUNzG1XvEkp+S9xexFwW6tm22KMIs51qPkpNK7EjMmX9+QFGqHiVB1I9/U68fWddiDXpde
    ytZSzZr5YwfLX4CO+qwQVCgtVjEupv4QKNS1p8Oe8TXhO4We/lW3zHZtyh2Dp+S50TLi92
    j/kj7DTiuttt1z+YCP6YOu2dtIAZcSIIrHpi0Q6S4UKDTVm7QaPVgwL1SplXfxhO4vkTjc
    pkZEdiC5XcxR02QXayFY/j2/wgH4NhC9FW692AomSR8iDRbLJJ1oRHED5IuPRdEfmeAHHO
    KVwRUPcNeG2/8VZwfEyCkmsHBsWkE8KSv7ysKrunepr8FajwE2k9+OL97M3IJSlN4bPpHr
    Ps4gWk5uvqIVs5jMHDWUzqXV+uVySb52soGSSS9rPc3nzOCjyCaVChOas7VQ
X-ME-Proxy: <xmx:gCMSaw-pGM7hou2PuE9DwrElttIKfy28nWPRKin7DWCdufxgOnfBew>
    <xmx:gCMSa1ozxFekXA0OqMIKmtWVd4eZlhWKH5wy3R9TDi07oqrLNKwsxw>
    <xmx:gCMSaxrXjXzLGyPdDGCzW_qGHc-349H_ZZd2ekelQ4cuTFbsGqEDhQ>
    <xmx:gCMSa42A3HdEzRCb_2eSFdvv9GwsWOBMD4NaBabuy_9B9QocaQUh3g>
    <xmx:gCMSa6CShhEXYd-w22P4rNbnYvMTb87kQR9Nhx2ry8rdQGC7QrqO2AhU>
Feedback-ID: ibe194615:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 21:20:47 -0500 (EST)
From: Mark Pearson <mpearson-lenovo@squebb.ca>
To: mpearson-lenovo@squebb.ca
Cc: derekjohn.clark@gmail.com,
	i@rong.moe,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/13] platform/x86: lenovo: Move TLMI helper functions into wmi-helpers
Date: Thu,  3 Dec 2026 21:20:17 -0500
Message-ID: <20261204022032.3074618-9-mpearson-lenovo@squebb.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
References: <mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The tlmi_populate_string_buffer and tlmi_request are going to be
needed in the upcoming tlmi-auth module, as well as the current
tlmi-config module.

As we can't have circular dependencies they need to move out of
tlmi-config.

The wmi-helpers module already provides helper functions for the
Lenovo Legion platforms, and seems a logical place for these to
move too.

Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/Kconfig       |  1 +
 drivers/platform/x86/lenovo/tlmi-config.c | 59 +-------------------
 drivers/platform/x86/lenovo/wmi-helpers.c | 65 ++++++++++++++++++++++-
 drivers/platform/x86/lenovo/wmi-helpers.h |  5 ++
 4 files changed, 72 insertions(+), 58 deletions(-)

diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
index 16569406c946..c59461cf5f4a 100644
--- a/drivers/platform/x86/lenovo/Kconfig
+++ b/drivers/platform/x86/lenovo/Kconfig
@@ -218,6 +218,7 @@ config THINKPAD_LMI
 	depends on ACPI_WMI
 	depends on DMI
 	select FW_ATTR_CLASS
+	select LENOVO_WMI_HELPERS
 	help
 	  This driver allows changing BIOS settings on Lenovo machines whose
 	  BIOS support the WMI interface.
diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform/x86/lenovo/tlmi-config.c
index ddbf0307f810..bb9c5f720c24 100644
--- a/drivers/platform/x86/lenovo/tlmi-config.c
+++ b/drivers/platform/x86/lenovo/tlmi-config.c
@@ -22,6 +22,7 @@
 #include <linux/types.h>
 #include <linux/wmi.h>
 #include "think-lmi.h"
+#include "wmi-helpers.h"
 
 #define TLMI_CONFIG_GUID "816E5C9E-3E99-4385-AA5A-7353E14B781B"
 
@@ -33,63 +34,6 @@ static DEFINE_MUTEX(tlmi_config_lock);
 
 /* ---- Helper functions---- */
 
-static ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_len, const char *str)
-{
-	struct wmi_string *wmistr = (struct wmi_string *)buffer;
-	u16 len;
-	int ret;
-
-	if (!str || !buffer)
-		return -EINVAL;
-
-	ret = wmi_string_from_utf8s((struct wmi_string *)buffer, buffer_len, str, strlen(str));
-	if (ret < 0)
-		return ret;
-
-	len = le16_to_cpu(wmistr->length);
-	wmistr->length = cpu_to_le16(len - 2); /* Remove the extra null added */
-	return len; /* minus extra null and + the length field */
-}
-
-/* Send request to BIOS and scan return buffer for error codes */
-static int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method_id,
-			struct wmi_buffer *wmibuf)
-{
-	struct wmi_buffer wmibuf_return = {0, NULL};
-	char errstr[32];
-	int ret;
-
-	ret = wmidev_invoke_method(wdev, instance, method_id, wmibuf, &wmibuf_return,
-				   sizeof(struct wmi_string));
-	if (!ret && wmibuf_return.data) {
-		/* extract error string */
-		if (wmibuf_return.length < 2 || wmibuf_return.length > sizeof(errstr) * 2)
-			ret = -EINVAL;
-		else
-			ret = wmi_string_to_utf8s((struct wmi_string *)wmibuf_return.data, errstr,
-						  sizeof(errstr));
-		kfree(wmibuf_return.data);
-		if (ret < 0)
-			return ret;
-
-		if (!strcmp("Success", errstr))
-			return 0;
-		else if (!strcmp("Not Supported", errstr))
-			return -EOPNOTSUPP;
-		else if (!strcmp("Invalid Parameter", errstr))
-			return -EINVAL;
-		else if (!strcmp("Access Denied", errstr))
-			return -EACCES;
-		else if (!strcmp("System Busy", errstr))
-			return -EBUSY;
-		else if (!strcmp("System Locked", errstr))
-			return -EACCES;
-		dev_warn(&wdev->dev, "Unknown error condition %s\n", errstr);
-		return -EIO;
-	}
-	return ret;
-}
-
 static ssize_t common_type_show(char *possible_values, char *buf)
 {
 	if (possible_values) {
@@ -477,6 +421,7 @@ static struct wmi_driver tlmi_config_driver = {
 
 module_wmi_driver(tlmi_config_driver);
 
+MODULE_IMPORT_NS("LENOVO_WMI_HELPERS");
 MODULE_IMPORT_NS("TLMI-ATTR");
 MODULE_IMPORT_NS("TLMI-AUTHDATA");
 MODULE_DEVICE_TABLE(wmi, tlmi_config_id_table);
diff --git a/drivers/platform/x86/lenovo/wmi-helpers.c b/drivers/platform/x86/lenovo/wmi-helpers.c
index 687caa226263..e735771bb8d7 100644
--- a/drivers/platform/x86/lenovo/wmi-helpers.c
+++ b/drivers/platform/x86/lenovo/wmi-helpers.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- * Lenovo Legion WMI helpers driver.
+ * Lenovo Legion and TLMI WMI helpers driver.
  *
  * The Lenovo Legion WMI interface is broken up into multiple GUID interfaces
  * that require cross-references between GUID's for some functionality. The
@@ -13,6 +13,10 @@
  * drivers uses a common procedure to get data from the WMI interface,
  * enumerated here.
  *
+ * TLMI interface uses multiple GUID interfaces for BIOS settings and
+ * authentication settings. A common procedure is used to get data from the
+ * WMI interface and check for return error strings.
+ *
  * Copyright (C) 2025 Derek J. Clark <derekjohn.clark@gmail.com>
  */
 
@@ -33,6 +37,65 @@
 /* Thermal mode notifier chain. */
 static BLOCKING_NOTIFIER_HEAD(tm_chain_head);
 
+ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_len, const char *str)
+{
+	struct wmi_string *wmistr = (struct wmi_string *)buffer;
+	u16 len;
+	int ret;
+
+	if (!str || !buffer)
+		return -EINVAL;
+
+	ret = wmi_string_from_utf8s((struct wmi_string *)buffer, buffer_len, str, strlen(str));
+	if (ret < 0)
+		return ret;
+
+	len = le16_to_cpu(wmistr->length);
+	wmistr->length = cpu_to_le16(len - 2); /* Remove the extra null added */
+	return len; /* minus extra null and + the length field */
+}
+EXPORT_SYMBOL_NS_GPL(tlmi_populate_string_buffer, "LENOVO_WMI_HELPERS");
+
+/* Send request to BIOS and scan return buffer for error codes */
+int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method_id,
+		 struct wmi_buffer *wmibuf)
+{
+	struct wmi_buffer wmibuf_return = {0, NULL};
+	char errstr[32];
+	int ret;
+
+	ret = wmidev_invoke_method(wdev, instance, method_id, wmibuf, &wmibuf_return,
+				   sizeof(struct wmi_string));
+	if (!ret && wmibuf_return.data) {
+		/* extract error string */
+		if (wmibuf_return.length < 2 || wmibuf_return.length > sizeof(errstr) * 2)
+			ret = -EINVAL;
+		else
+			ret = wmi_string_to_utf8s((struct wmi_string *)wmibuf_return.data, errstr,
+						  sizeof(errstr));
+		kfree(wmibuf_return.data);
+		if (ret < 0)
+			return ret;
+
+		if (!strcmp("Success", errstr))
+			return 0;
+		else if (!strcmp("Not Supported", errstr))
+			return -EOPNOTSUPP;
+		else if (!strcmp("Invalid Parameter", errstr))
+			return -EINVAL;
+		else if (!strcmp("Access Denied", errstr))
+			return -EACCES;
+		else if (!strcmp("System Busy", errstr))
+			return -EBUSY;
+		else if (!strcmp("System Locked", errstr))
+			return -EACCES;
+		dev_warn(&wdev->dev, "Unknown error condition %s\n", errstr);
+		return -EIO;
+	}
+	return ret;
+}
+EXPORT_SYMBOL_NS_GPL(tlmi_request, "LENOVO_WMI_HELPERS");
+
 /**
  * lwmi_dev_evaluate_int() - Helper function for calling WMI methods that
  * return an integer.
diff --git a/drivers/platform/x86/lenovo/wmi-helpers.h b/drivers/platform/x86/lenovo/wmi-helpers.h
index 039fe61003ce..f9c05aa25d69 100644
--- a/drivers/platform/x86/lenovo/wmi-helpers.h
+++ b/drivers/platform/x86/lenovo/wmi-helpers.h
@@ -10,6 +10,7 @@
 struct device;
 struct notifier_block;
 struct wmi_device;
+struct wmi_buffer;
 
 struct wmi_method_args_32 {
 	u32 arg0;
@@ -31,6 +32,10 @@ enum thermal_mode {
 	LWMI_GZ_THERMAL_MODE_CUSTOM =	   0xFF,
 };
 
+ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_len, const char *str);
+int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method_id,
+		 struct wmi_buffer *wmibuf);
+
 int lwmi_dev_evaluate_int(struct wmi_device *wdev, u8 instance, u32 method_id,
 			  unsigned char *buf, size_t size, u32 *retval);
 
-- 
2.43.0

