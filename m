Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350847;
	b=2SYoRHlHVEkM0prs1bB+eKmykBFGhOYLWt1StHpcobhnq10lfpFFQUfCEH5cIR9/zssA
	 KViYkIDJqXw+VctVItLXvOgvEPZA+3l7wx3moKafH2inn6eOcbjfs9VeXuKE701wH7nzU
	 DChmqNGBOV1IM2E2dtgRGk7KawPkwH7hdndbJKHRSil6v2qhpBuki2Mgbqf4jMZpccJnV
	 jWn+DG5kFSBZozWDJLR2GBA6ePGgscVYGXZSCL8xMBqs77f28nRXsY/eT3l69W/rQorIH
	 alV1FBZ/TwcPhVwjSbe3rcMOVvuL5bXBlbTBnK9md+AXrwVkpSywaqWq+/hr8n//wgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350847;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=0FanG7wRjGViRJCyST0A4bIrsDSnIxwSLfpYCbWhZrI=;
	b=MKXT67ZZLDD8XSk7nahHmNsOslBDGS6M+1XADrVdzBNg43fwjXprsvsfv7dhHAjIw8UD
	 FxoOf4tHwmSrrNfG07wguiL10gw2yDXstvSS1UpdnwcVIJERh0LwYn1FfJR1MDpgWk8Qg
	 DknbeO9W1er9F6eVO2vxv6wjWXJoMxEWWqfCjESPCzDShnaBCASfsUuet/mJ5JXwB1gmw
	 dnQ10Hh/jSts2T2ixwX9buOOvXTL0pBhWM2otqVi6n2bbyrL3X/e6wDVsSunpsgCZz5fN
	 V3yMz0dsr7loOwRYtXvoInEwz5ANbRy1JIPiEKu64fKUaZA75iT0mPtaLFiKQT8HmLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=c7alJGLV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="T2cMUN/O";
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A314F606A6B5
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 02:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A314F606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=c7alJGLV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=T2cMUN/O
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E464D1400116
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 21:20:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 03 Dec 2026 21:20:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796350845; x=
	1796437245; bh=0FanG7wRjGViRJCyST0A4bIrsDSnIxwSLfpYCbWhZrI=; b=c
	7alJGLVsJ3lrjX4wetFN9YzyxDU9E7kALNGlnUaXVPsvoUmK9jXt2PVf06xU/FFK
	jM6v/UfFBTw5K0i7UEquQlKG8gfi9o/w4dH141s535OFB+gTmqG0J9jKAkecoD9s
	yHIoGtNAQTJYWO9OdVsggOkazMseDIh4TXBBYaAH32xLCgBqN/N+juCpO7DbN9md
	JSMNcd2rOl3onrBhUD1eQBqpoxXnLF4TIUSDAyoRTem+z5vCyBnUti6cWxE4VBgM
	850Bqp/yuH2MAEbg1p7B5UMbPl5rl1+cVBq9uz3Ou7CxUNJqmgyOWuBlqe/UEYmy
	3oi53gmNkKiyr67nQZTzw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796350845; x=1796437245; bh=0
	FanG7wRjGViRJCyST0A4bIrsDSnIxwSLfpYCbWhZrI=; b=T2cMUN/OcntyJCZrU
	UE/Pig8rvqbUFQSawQSP7/me9lXu59k4JR1MYQi1X3Fo40ItiHY8bOiWlHmAtX26
	iZ04eIDVpMz2/oCyQ8mcvZLtldN/kh+p8vBIXfLgzz0dGr6c/LN/ZLY1jBpaMSPW
	2dNnYHgucCROwPDmh/OSAsRaAZW4vteGE8cbL9nuL8p66WNfNn9fVIX8CRg80Rke
	CslqmdHfWhFSmJ8yUxn9La1da5MYlN3wYAUxwDIqeXwLNgn2TlJNUDpybPjqfovV
	fT9TK91QBp+7fpv4hpGVPcEuHkw4hktNe8pLJyP+pYmGnHHTpbpGF7D05x90QOud
	rCEBg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796350845; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:PDJLkFxi5r/i6UJRKMqwg7SRfKpce3MKRkXwonpLGZrEU6t
	kWaz+rjo1la0Ajm3xJKVLeAXzucIpvyIWW7ZPA3Jp6VD71Vya4Zdb+6iPU7O+LS7
	m3Bg6HzQ17XcQFNv8mOU95Q7QNMV3vxill5CKoSd2pUHKt97XvFxpw7t2E/HfUe1
	5jOSg0BJFAjBRthZU39srLuSyuBagnkQp5/czALiwwBruMgpqI5T7TMydUvfPsDS
	jk8yTSh/1SNC1KTx/RdCzx2y7vennmExWWyNuwpbU19mGWDc9UiqFaUOQ4RTpS7w
	pQCjFNXV96QH+krQsTKX0jePN8zc5nkzgpa0JnQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qCtcvNwuiPwRkWgew8JVpUaQEWacq6cMCA1opTvrjM8=://1d5+aqQztV5iuKitZcuP4U8oBcQpoY0bn+ntOYKiY=;
X-ME-Sender: <xms:fSMSay4Ow7JVJ-5uebFOSlUfAKDsu7iJFAwDxWZozh6hHOg0NLYQOw>
    <xme:fSMSa1-9f6QhfAV9cdCpfYlic_raJl9ooSAG8JpX2URfatSBvlREgMkEHe7OnIN9E
    08UqlX8uzcsOQUrZznumQHl5NrZUTqb4pAM3NukJyV4_GWJcwTXjBmv>
X-ME-Received: <xmr:fSMSaxVX9TcxRpSwKNqaDj0JWC27nK1O1ptPOXhfOy0TNeUkD_ZLR5C64bstpuQHv704qhsXn5z0C9wPErlnA4yKiSI>
X-ME-Proxy-Cause: dmFkZTE26Gy8HiUjq3o5F6EbRzg5j09yCoDAh1rbCAHCVGg9S0Wm0jHj36Drj+ss0mLSXt
    gKA9+9dpe4Se9nVsxeZ71sUnqpLhouCcyCjb0GVhuYMxNbJ3qSt4C2yfSxT3zisOIKwpAk
    4/eS3TJO5k1reCeZVfNAXfO6hiXjReciVZDy3KYQ8gII+G3e9Yuy6H8VOpw5xKECGweRbU
    GcpZ8NLE1tqw5P9gWf0k3GQEUidwPBB4trnfnkwu4+P8a5dcY5jCk9uZ8jIh1AUdbPNSef
    OUNzG1XvEkp+S9xexFwW6tm22KMIs51qPkpNK7EjMmX9+QFGqHiVB1I9/U68fWddiDXpD3
    FOZDwNJ/i1QgSfC4VZQdlutJLnlDMJO++NFg6nNNO9M2eGqNux7E3dCSDHH0kl7Od/QRp/
    +DjAD9cqbvzQD+6d5o7rioYituU/MbCwV/6PWibtZEqu+mVHnvPq4bmqqBqP+x+xBHsXjp
    3EOHwz5479PKustttzo0BwnqPQiaxm/XpZyoRdeCvxOjW0hi7X5YXmWV4jtuZ96TTsBzE3
    kWls3WMLWc+6az1WsE9USeAQf6mjextnzxoZGtlrbONgwcouXkJCBZQiIxEyAjGQhE636H
    sytHGaJXwNlAyuFJPPQknFoaOi8zrtJoqKy67MTraRf4WuIAZ2P8SVChRgiw
X-ME-Proxy: <xmx:fSMSawrtd0sm9rdr0w9Yjwz_-2BkUcfLBzkH0k9AhN4pVhJzWSA3_w>
    <xmx:fSMSazmny6XgGMuH1rFvuQwIyIlrj5Kk-3kxvyrzJWKXg2i7Od8oaw>
    <xmx:fSMSaw2HaJsQ1Ify5psUdF9_pPIsNMYmcQImsvH9vwXj0yaQCx1pmw>
    <xmx:fSMSawS9EQNETShoGKhoE7tMECr2bCt29kinGagjW-UmQ-cc9xePkA>
    <xmx:fSMSa-vi41fKzfBiQU2RuiuQS9SsuYTMquOgz38Mj6Rrg5cRdID7vBo0>
Feedback-ID: ibe194615:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 21:20:45 -0500 (EST)
From: Mark Pearson <mpearson-lenovo@squebb.ca>
To: mpearson-lenovo@squebb.ca
Cc: derekjohn.clark@gmail.com,
	i@rong.moe,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for common WMI implementation
Date: Thu,  3 Dec 2026 21:20:14 -0500
Message-ID: <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>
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

Thinkpad, ThinkCenter and ThinkStation are implementing a new WMI API that
is common across all platforms.

This adds the initial infrastructure for reading in the BIOS settings.

The tlmi-config module provides the main interface, using the config GUID,
for changing settings.

The tlmi-attr module reads in, and verifies, the BIOS attribute settings
that are available.

Future patches will add the sysfs infrastructure needed.

Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/Makefile      |   1 +
 drivers/platform/x86/lenovo/think-lmi.h   |  10 +
 drivers/platform/x86/lenovo/tlmi-attr.c   | 212 ++++++++++++++++++++++
 drivers/platform/x86/lenovo/tlmi-config.c | 119 ++++++++++++
 4 files changed, 342 insertions(+)
 create mode 100644 drivers/platform/x86/lenovo/tlmi-attr.c
 create mode 100644 drivers/platform/x86/lenovo/tlmi-config.c

diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/x86/lenovo/Makefile
index 12816d8d5e24..d22b56553297 100644
--- a/drivers/platform/x86/lenovo/Makefile
+++ b/drivers/platform/x86/lenovo/Makefile
@@ -5,6 +5,7 @@
 #
 obj-$(CONFIG_IDEAPAD_LAPTOP)	+= ideapad-laptop.o
 obj-$(CONFIG_THINKPAD_LMI)	+= think-lmi.o
+obj-$(CONFIG_THINKPAD_LMI)	+= tlmi-config.o tlmi-attr.o
 obj-$(CONFIG_THINKPAD_ACPI)	+= thinkpad_acpi.o
 
 lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)	+= wmi-hotkey-utilities.o
diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x86/lenovo/think-lmi.h
index d0d8428ee440..82f3644b9089 100644
--- a/drivers/platform/x86/lenovo/think-lmi.h
+++ b/drivers/platform/x86/lenovo/think-lmi.h
@@ -12,6 +12,8 @@
 #define TLMI_LANG_MAXLEN       4
 #define TLMI_INDEX_MAX        32
 
+#define TLMI_ATTRIBUTE_GUID "4B79FBA6-FFD4-41B6-8EA8-E81CDA0F5FC3"
+
 /* Possible error values */
 struct tlmi_err_codes {
 	const char *err_str;
@@ -106,6 +108,9 @@ struct tlmi_attr_setting {
 	char *display_name;
 	char *possible_values;
 	char *current_value;
+	char *factory_default;
+	unsigned char access_level;
+	bool read_only;
 };
 
 struct think_lmi {
@@ -128,6 +133,7 @@ struct think_lmi {
 	struct device *class_dev;
 	struct kset *attribute_kset;
 	struct kset *authentication_kset;
+	struct wmi_device *config_wdev;
 
 	struct tlmi_pwdcfg pwdcfg;
 	struct tlmi_pwd_setting *pwd_admin;
@@ -139,4 +145,8 @@ struct think_lmi {
 	const struct tlmi_cert_guids *cert_guid;
 };
 
+/* Used by tlmi to sync the different sub-drivers */
+struct component_match;
+void tlmi_attr_match_add(struct device *master, struct component_match **matchptr);
+
 #endif /* !_THINK_LMI_H_ */
diff --git a/drivers/platform/x86/lenovo/tlmi-attr.c b/drivers/platform/x86/lenovo/tlmi-attr.c
new file mode 100644
index 000000000000..04c2ecf5053b
--- /dev/null
+++ b/drivers/platform/x86/lenovo/tlmi-attr.c
@@ -0,0 +1,212 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Lenovo TLMI attributes WMI interface driver.
+ *
+ * Read in the WMI configureable BIOS settings and their properties.
+ *
+ * This driver supports the "Common WMI" approach implemented on
+ * Thinkpad, ThinkStation & ThinkCenter from 2027 onwards.
+ */
+
+#include <linux/acpi.h>
+#include <linux/cleanup.h>
+#include <linux/component.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/kdev_t.h>
+#include <linux/kobject.h>
+#include <linux/module.h>
+#include <linux/string_helpers.h>
+#include <linux/types.h>
+#include <linux/wmi.h>
+#include "think-lmi.h"
+
+static void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
+{
+	if (setting) {
+		list_del(&setting->node);
+		kfree(setting->name);
+		kfree(setting->display_name);
+		kfree(setting->possible_values);
+		kfree(setting->current_value);
+		kfree(setting->factory_default);
+		kfree(setting);
+	}
+}
+
+#define ATTRDATA_ENTRIES 8 /*number of entries returned from BIOS */
+
+static int tlmi_attr_sanitize(const union acpi_object *obj, bool *valid)
+{
+	int i;
+
+	if (obj->type != ACPI_TYPE_PACKAGE)
+		return -EINVAL;
+
+	if (obj->package.count < ATTRDATA_ENTRIES)
+		return -EIO;
+
+	/* First six entries should all be valid strings */
+	for (i = 0; i < 6; i++) {
+		if (obj->package.elements[i].type != ACPI_TYPE_STRING)
+			return -EIO;
+		if (!obj->package.elements[i].string.pointer[0]) {
+			/* If first entry empty, this is just an empty slot */
+			return i == 0 ? 0 : -EIO;
+		}
+	}
+	/* Remaining two are integers */
+	if (obj->package.elements[6].type != ACPI_TYPE_INTEGER)
+		return -EIO;
+	if (obj->package.elements[7].type != ACPI_TYPE_INTEGER)
+		return -EIO;
+
+	*valid = true;
+	return 0;
+}
+
+static int tlmi_attr_create_setting(int item, struct think_lmi *td, struct wmi_device *wdev)
+{
+	struct tlmi_attr_setting *setting;
+	union acpi_object *obj __free(kfree) = NULL;
+	bool valid = false;
+	int ret;
+
+	obj = wmidev_block_query(wdev, item);
+	if (!obj)
+		return 0; /* No valid entry here */
+
+	/* Confirm we have a valid item */
+	ret = tlmi_attr_sanitize(obj, &valid);
+	if (!valid) {
+		if (ret)
+			pr_info("tlmi-attr: Incorrectly formatted entry %d\n", item);
+		return 0; /* Skip this entry */
+	}
+
+	char *name __free(kfree) = kstrdup(obj->package.elements[0].string.pointer, GFP_KERNEL);
+	if (!name)
+		return -ENOMEM;
+
+	char *current_value __free(kfree) = kstrdup(obj->package.elements[1].string.pointer,
+						    GFP_KERNEL);
+	if (!current_value)
+		return -ENOMEM;
+
+	char *possible_values __free(kfree) = kstrdup(obj->package.elements[2].string.pointer,
+						      GFP_KERNEL);
+	if (!possible_values)
+		return -ENOMEM;
+
+	char *factory_default __free(kfree) = kstrdup(obj->package.elements[3].string.pointer,
+						      GFP_KERNEL);
+	if (!factory_default)
+		return -ENOMEM;
+
+	char *display_name __free(kfree) = kstrdup(obj->package.elements[5].string.pointer,
+						   GFP_KERNEL);
+	if (!display_name)
+		return -ENOMEM;
+
+	setting = kzalloc_obj(*setting);
+	if (!setting)
+		return -ENOMEM;
+
+	setting->index = item;
+	setting->access_level = obj->package.elements[6].integer.value;
+	setting->read_only = obj->package.elements[7].integer.value ? true : false;
+	setting->name = no_free_ptr(name);
+	setting->current_value = no_free_ptr(current_value);
+	setting->possible_values = no_free_ptr(possible_values);
+	setting->factory_default = no_free_ptr(factory_default);
+	setting->display_name = no_free_ptr(display_name);
+	setting->wdev = td->config_wdev; /* Used to set attributes */
+
+	list_add(&setting->node, &td->settings);
+	return 0;
+}
+
+static int tlmi_attr_component_bind(struct device *attr_dev, struct device *config_dev,
+				    void *d)
+{
+	struct wmi_device *wdev = dev_get_drvdata(attr_dev);
+	struct tlmi_attr_setting *attr, *na;
+	struct think_lmi *td = d;
+	int i, ret = 0;
+
+	INIT_LIST_HEAD(&td->settings);
+	/*
+	 * Try to find the number of valid settings of this machine
+	 * and use it to create sysfs attributes.
+	 */
+	for (i = 0; i < TLMI_SETTINGS_COUNT - 1; ++i) {
+		ret = tlmi_attr_create_setting(i, td, wdev);
+		if (ret)
+			break;
+	}
+	if (ret) { /* Clean up as unbind will not be called */
+		list_for_each_entry_safe(attr, na, &td->settings, node)
+			tlmi_attr_release_setting(attr);
+	}
+	return ret;
+}
+
+static void tlmi_attr_component_unbind(struct device *attr_dev, struct device *config_dev,
+				       void *d)
+{
+	struct tlmi_attr_setting *attr, *na;
+	struct think_lmi *td = d;
+
+	list_for_each_entry_safe(attr, na, &td->settings, node)
+		tlmi_attr_release_setting(attr);
+}
+
+static const struct component_ops tlmi_attr_component_ops = {
+	.bind = tlmi_attr_component_bind,
+	.unbind = tlmi_attr_component_unbind,
+};
+
+static int tlmi_attr_probe(struct wmi_device *wdev, const void *context)
+{
+	dev_set_drvdata(&wdev->dev, wdev);
+	return component_add(&wdev->dev, &tlmi_attr_component_ops);
+}
+
+static void tlmi_attr_remove(struct wmi_device *wdev)
+{
+	component_del(&wdev->dev, &tlmi_attr_component_ops);
+}
+
+static const struct wmi_device_id tlmi_attr_id_table[] = {
+	{ TLMI_ATTRIBUTE_GUID, NULL },
+	{}
+};
+
+static struct wmi_driver tlmi_attr_driver = {
+	.driver = {
+		.name = "tlmi-attr",
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.id_table = tlmi_attr_id_table,
+	.probe = tlmi_attr_probe,
+	.remove = tlmi_attr_remove,
+	.no_singleton = true,
+};
+
+static int tlmi_attr_match(struct device *dev, void *type)
+{
+	return (dev->driver == &tlmi_attr_driver.driver);
+}
+
+void tlmi_attr_match_add(struct device *master, struct component_match **matchptr)
+{
+	component_match_add(master, matchptr, tlmi_attr_match, NULL);
+}
+EXPORT_SYMBOL_NS_GPL(tlmi_attr_match_add, "TLMI-ATTR");
+
+module_wmi_driver(tlmi_attr_driver);
+
+MODULE_DEVICE_TABLE(wmi, tlmi_attr_id_table);
+MODULE_AUTHOR("Mark Pearson <mpearson-lenovo@squebb.ca>");
+MODULE_DESCRIPTION("TLMI Attributes WMI Driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform/x86/lenovo/tlmi-config.c
new file mode 100644
index 000000000000..9f57b0ba8dc5
--- /dev/null
+++ b/drivers/platform/x86/lenovo/tlmi-config.c
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Lenovo TLMI configuration WMI Data Block driver.
+ *
+ * Main controller for the tlmi-* suite of drivers.
+ * Provides ability to set and save BIOS settings.
+ *
+ * This driver supports the "Common WMI" approach implemented on
+ * Thinkpad, ThinkStation & ThinkCenter from 2027 onwards.
+ */
+
+#include <linux/component.h>
+#include <linux/device.h>
+#include <linux/dev_printk.h>
+#include <linux/err.h>
+#include <linux/firmware_attributes.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/mutex_types.h>
+#include <linux/stddef.h>
+#include <linux/types.h>
+#include <linux/wmi.h>
+#include "think-lmi.h"
+
+#define TLMI_CONFIG_GUID "816E5C9E-3E99-4385-AA5A-7353E14B781B"
+
+/* Method IDS for configuration GUID */
+#define SET_ID          1
+#define SAVE_ID         2
+
+static int tlmi_config_bind(struct device *dev)
+{
+	struct think_lmi *td = dev_get_drvdata(dev);
+	int ret;
+
+	/* Triggers the bind callbacks for registered sub-components */
+	ret = component_bind_all(dev, td);
+	return ret;
+}
+
+static void tlmi_config_unbind(struct device *dev)
+{
+	struct think_lmi *td = dev_get_drvdata(dev);
+
+	component_unbind_all(dev, td);
+}
+
+static const struct component_master_ops aggregate_ops = {
+	.bind   = tlmi_config_bind,
+	.unbind = tlmi_config_unbind,
+};
+
+static int tlmi_config_probe(struct wmi_device *wdev, const void *context)
+{
+	struct component_match *match = NULL;
+	guid_t tlmi_attr_guid;
+	struct think_lmi *td;
+	int ret;
+
+	guid_parse(TLMI_ATTRIBUTE_GUID, &tlmi_attr_guid);
+
+	/* At minimum need to support BIOS settings */
+	if (!wmidev_exists(&tlmi_attr_guid))
+		return -EOPNOTSUPP;
+
+	td = devm_kzalloc(&wdev->dev, sizeof(struct think_lmi), GFP_KERNEL);
+	if (!td)
+		return -ENOMEM;
+
+	td->config_wdev = wdev;
+	dev_set_drvdata(&wdev->dev, td);
+
+	td->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
+				      NULL, "%s", "tlmi");
+	if (IS_ERR(td->class_dev))
+		return PTR_ERR(td->class_dev);
+	dev_set_drvdata(td->class_dev, td);
+
+	/* Register the other components */
+	tlmi_attr_match_add(&wdev->dev, &match);
+
+	ret = component_master_add_with_match(&wdev->dev, &aggregate_ops, match);
+	if (ret)
+		device_unregister(td->class_dev);
+
+	return ret;
+}
+
+static void tlmi_config_remove(struct wmi_device *wdev)
+{
+	struct think_lmi *td = dev_get_drvdata(&wdev->dev);
+
+	component_master_del(&wdev->dev, &aggregate_ops);
+	device_unregister(td->class_dev);
+}
+
+static const struct wmi_device_id tlmi_config_id_table[] = {
+	{ TLMI_CONFIG_GUID, NULL },
+	{}
+};
+
+static struct wmi_driver tlmi_config_driver = {
+	.driver = {
+		.name = "tlmi-config",
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.id_table = tlmi_config_id_table,
+	.probe = tlmi_config_probe,
+	.remove = tlmi_config_remove,
+	.no_singleton = true,
+};
+
+module_wmi_driver(tlmi_config_driver);
+
+MODULE_IMPORT_NS("TLMI-ATTR");
+MODULE_DEVICE_TABLE(wmi, tlmi_config_id_table);
+MODULE_AUTHOR("Mark Pearson <mpearson-lenovo@squebb.ca>");
+MODULE_DESCRIPTION("TLMI Config WMI Driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

