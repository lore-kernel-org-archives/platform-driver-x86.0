Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350848;
	b=VJGqXDRlvFANw0CmSgsmVZp3qRWt+FsrqU4NDVhFJ2UkSuyFEqU2L3dQ2IlNi3VZ1m+i
	 uwa3UlvPspnm2E1zdMOGcaQ5LR1JRVSZnQutUONuKlmBWsp6Gc8pGQo5kgy2CfTl57ys6
	 Vsj4JVIzNkJkpA41nm9u2rsygLOxwKZ188yOXv5cBVxCDvP6j8dCbGIlfDHHnjpXZ5Srt
	 hObnTNlX47eKDj+wtyAF837Tx2apUlfhk/RJ9ve3g3InC6SINtaN5H9ts3Ct3+JJGQK4f
	 KPrAlJGKv4c/w4pThr2bTcRjnppWjCjCurNDYrrCV5lfjI3X8h48ZVe+GlxI+3ly5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350848;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=AolD/p2+2EIgJ4m7I/y8M3iRMQqa+YMJQln6YttEALA=;
	b=aC1gc/x4tFBuvyqnyPxWGnK3wH9YNnOK9LZJHoEXFoBJL8uDm71yKjHt+14Z4TvKjWX9
	 iDHboFZ2VhARIMYiSrGl+uo+HAjjnHqM6v7VDUI8Uz69ZI+BYhMT3+mdC/fJUcHe6A2o7
	 DFGQhbKeg+MbJ2Ix5Q6B9sGDMCr1ZQSgRkvE4cW2vtIYXfflUN2fTeQvBfEcFfLptumbO
	 cqKZHvvb7Ir4AQcO8QTPUXl0lFCTKnokuYRXhFiTyVQ73kulwo+DgfUyvHfvKmNJx7ixl
	 Q4+Avt3GNFQrMvfut5n7Ppt/WcLG3lGRd/yWaMSc0KT6ylu8kv/EVykTeGhUovd0s4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=i1C0EIvq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=zVtl7F0P;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3399E606A68E
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 02:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3399E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=i1C0EIvq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=zVtl7F0P
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7D6E4140010C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 21:20:47 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 03 Dec 2026 21:20:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796350847; x=
	1796437247; bh=AolD/p2+2EIgJ4m7I/y8M3iRMQqa+YMJQln6YttEALA=; b=i
	1C0EIvqZeuKPlMjQWhRfuG8ZUgV2WAh9nMyKfLiVRpmRX1uT4oYYbf3pxBRkb5/p
	eioJUgdEyQSY83DMwlcAQyg8x+06qHQi0sAvDWD5+EYZwpz6X5vKOnFoGru7U/yp
	XCCWGafjBkcSX6xL/0l6uBH7A/qNGfzBHVm89496G/44uS1hgkrYZvCR7xTdk7Lj
	Iw6rDQNz7tspAvdwldJB5S8aCkdxfiY+iksLutiWng2MfxRNRyYG/j35XnWXEq+D
	yuQeVoyDVQPrbcygDhR8fnrVqUkCuR6FW3OkKJq8IuEwjCO37pQZEukMsiuU4HIc
	RreH43coyExe0N9vs1zEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796350847; x=1796437247; bh=A
	olD/p2+2EIgJ4m7I/y8M3iRMQqa+YMJQln6YttEALA=; b=zVtl7F0PAEGHOtYcS
	jLQ07j7JcxoTX2nsWw0McFp+FKnIMdyvvBHo+dlMYm5/1g+IUAWs2Vk28Yk17duE
	EDD2maXy3cw/kmDbX+JNg+583f/kjivgAvDBysEgLVw09N9Q7lBQ4a5EqEeZawUo
	EmwUqwc0pjqnzcP+3eO/mwEkCIB5IHAh3rIJWcC9zydovMsMHpbJn/tHA0RfV96X
	hiMHAkFitIELlEKgPNKZGYmOB38cTpsCKUy4XjQNBoGZJIaHTUj4mZZtpuE+w9Ge
	sacPZqXyReqnSNf+U4+yTK690VCC88z9jXRy1LnLbB0WIYQEEEHdxJPoRbRWvLlR
	cS6Fw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796350847; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:A/cdFcb+F3L5uArD1HPfUNVDRU73l1vny7ZTyG0CmIRe4GU
	Ibf3pHxuqb8YoXdkJg8LxaBNap1vVQhUXCQ9Mw+vITGjpnddtSO/Wv+T3FHSwSch
	EO0ijGcJIN2DCXLuFfZPtVsG55RGs7jYzJfeMAwxYaFgscg3bmoHbAwMW9uWgBUo
	rAotFCtoNF/+VDa2vbxjRklcC4LQh0kGZBvxwpVVOfrJMuxc3HCh4tl4ADpOISrx
	zWwzwV+O0Bg2Lc/avWo7SD2R0l0++LF35N3KdJ6HGbjwz3Uq2OylIy+52hoZqsKF
	ytHCPpjziH2OQijb2SscpF09SRObtEEYTsEBZEw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3D1Ou00MQYVFDcOqv2LWnXqFRYahLwP9XXAssJq27Us=:FdzxKqiE1l/Pfc1Mhk5uJIPFbwujzyoXvjexesXFurU=;
X-ME-Sender: <xms:fyMSa7x-SnHeND3wWgr95GjNlTfWl3EuM4SjtWypH0xBGIBtwH5JPQ>
    <xme:fyMSa9U9MlopV8lqf7UYXaGkUZb61IuVVa6PRS67B5aNSXo3LpYljS2UQ4grTzbaC
    auhPhmBGV-ut-S4qFTDB9RE0qGO4GgtTbyPSeaYXjJXV7_pcvv4srD1>
X-ME-Received: <xmr:fyMSa1MNKLVIric_Xg71XtcWc0CwfXMCSLZRT1jIiyBOA81qaPLTRGhStpFwi2Abwlo6KQrfHZWEuUni9BeG2sEtgK0>
X-ME-Proxy-Cause: dmFkZTEu0p+h0bexIEgc+X03gOwwre4jeGorg9DthjvZDd1GGi/jzaa+jskWNXCY2C2cGa
    9nk56YcNBww4E37U2QPGWLNOTAQ/vgIJJgjc2a64XvQjFESOnLH3XR38PPpD37u2XVoL0Z
    W1I4fg9pIFj0BBVOEw9KPRRJGk1qpNm0WBm+ib/mqTmMKMS326x5BqND/eVacMdw+OB9Y3
    KlHNS55cIu34y5VLbsibbUdvyIJQ4V0EYUS9Ts/RyCjArQZWya3WpydLED6T8O42jRovwO
    5unmugkU2L3ntqelOIE5vMy0K2clu26I+FHlB4dfcgo1FdPaaVzX2WKar5Ef4wYvFZaStx
    s6expMHrFbGj/fEKflcdBaTJ93twIwpraKBlCqTwBXJ6rh1snpBHqzm/9B9cmHyFQUuP6x
    PwlpWzlIsd+uCulrhHJVqHNI+zYVliQYHxD2tvKRW8Tk3N8u8Tzx3U9C+bZQ8GLMnvAZOE
    hMJwHJZIxbizzkpRRiP2RuxxhbPjQM+6i1qhd1boK2XM2T7cqNeBtzAjtba/uCdguxtFph
    uWUdEF53WX6hIzSUSO5qKoS5miNa/Zd5y9wlvkGRfwKQrxDYMTRzzZT+5aQcRNgUKW0RzB
    JNtWIPrJ2F6zfEbhv/GBULZujrFYjd6KlKlKz8/LhfH8xgHYrRYjg9nFXlYg
X-ME-Proxy: <xmx:fyMSa3A58-5mPc59Cn4ED-vxY2vLFEjC1v-aP8SJLySK6jC4fzcsZg>
    <xmx:fyMSa6fS9ukRj0blyQw8Njosi7c_V9RVhg1SgRK0XtiRTVhEoUSN7g>
    <xmx:fyMSa-PYNtg6X_5Rr8eAUW9thfgvfKCFwOaL5DeJDwz_WU8JtFbPog>
    <xmx:fyMSayLZuEnpNGTiIvzFnypMrlIEcW7CMu5Zs7fLAIGmg1SIRvkNGA>
    <xmx:fyMSa_HAHlLErKTXzGsz_-30pV_M34dBAZSlpWq5t4x4xGfdx1952quk>
Feedback-ID: ibe194615:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 21:20:46 -0500 (EST)
From: Mark Pearson <mpearson-lenovo@squebb.ca>
To: mpearson-lenovo@squebb.ca
Cc: derekjohn.clark@gmail.com,
	i@rong.moe,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 07/13] platform/x86: lenovo: tlmi: Retrieve auth information
Date: Thu,  3 Dec 2026 21:20:16 -0500
Message-ID: <20261204022032.3074618-8-mpearson-lenovo@squebb.ca>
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

Add authdata module for reading in the authorisation account
details from the BIOS.

Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/Makefile        |   2 +-
 drivers/platform/x86/lenovo/think-lmi.h     |  13 ++
 drivers/platform/x86/lenovo/tlmi-authdata.c | 135 ++++++++++++++++++++
 drivers/platform/x86/lenovo/tlmi-config.c   |  10 +-
 4 files changed, 156 insertions(+), 4 deletions(-)
 create mode 100644 drivers/platform/x86/lenovo/tlmi-authdata.c

diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/x86/lenovo/Makefile
index d22b56553297..f1600b562273 100644
--- a/drivers/platform/x86/lenovo/Makefile
+++ b/drivers/platform/x86/lenovo/Makefile
@@ -5,7 +5,7 @@
 #
 obj-$(CONFIG_IDEAPAD_LAPTOP)	+= ideapad-laptop.o
 obj-$(CONFIG_THINKPAD_LMI)	+= think-lmi.o
-obj-$(CONFIG_THINKPAD_LMI)	+= tlmi-config.o tlmi-attr.o
+obj-$(CONFIG_THINKPAD_LMI)	+= tlmi-config.o tlmi-attr.o tlmi-authdata.o
 obj-$(CONFIG_THINKPAD_ACPI)	+= thinkpad_acpi.o
 
 lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)	+= wmi-hotkey-utilities.o
diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x86/lenovo/think-lmi.h
index 07a235b3a886..75b21dcc2f42 100644
--- a/drivers/platform/x86/lenovo/think-lmi.h
+++ b/drivers/platform/x86/lenovo/think-lmi.h
@@ -13,6 +13,7 @@
 #define TLMI_INDEX_MAX        32
 
 #define TLMI_ATTRIBUTE_GUID "4B79FBA6-FFD4-41B6-8EA8-E81CDA0F5FC3"
+#define TLMI_AUTHENTICATION_DATA_GUID "1178acfd-78a1-46d8-a8eb-5f7cb74a3b4e"
 
 /* Possible error values */
 struct tlmi_err_codes {
@@ -75,9 +76,20 @@ struct tlmi_pwdcfg_ext {
 	uint32_t nvme_master_password;
 };
 
+/* fields specific to tlmi-authdata driver */
+struct tlmi_pwdcfg_authdata {
+	bool strong_password;
+	bool deploy_mode;
+	bool sys_mgr_pwd_ctrl;
+	bool power_on_pwd_ctrl;
+	bool storage_pwd_ctrl;
+	bool sys_mgr_setup_ctrl;
+};
+
 struct tlmi_pwdcfg {
 	struct tlmi_pwdcfg_core core;
 	struct tlmi_pwdcfg_ext ext;
+	struct tlmi_pwdcfg_authdata authdata;
 };
 
 /* password setting details */
@@ -149,5 +161,6 @@ struct think_lmi {
 struct component_match;
 void tlmi_attr_match_add(struct device *master, struct component_match **matchptr);
 void tlmi_attr_release_setting(struct tlmi_attr_setting *setting);
+void tlmi_authdata_match_add(struct device *master, struct component_match **matchptr);
 
 #endif /* !_THINK_LMI_H_ */
diff --git a/drivers/platform/x86/lenovo/tlmi-authdata.c b/drivers/platform/x86/lenovo/tlmi-authdata.c
new file mode 100644
index 000000000000..668d07029139
--- /dev/null
+++ b/drivers/platform/x86/lenovo/tlmi-authdata.c
@@ -0,0 +1,135 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Lenovo ThinkLMI authentication data WMI interface driver.
+ *
+ * Read in the WMI authentication settings and their properties.
+ *
+ * This driver supports the "Common WMI" approach implemented on
+ * Thinkpad, ThinkStation & ThinkCenter from 2027 onwards.
+ */
+
+#include <linux/cleanup.h>
+#include <linux/component.h>
+#include <linux/device.h>
+#include <linux/module.h>
+#include <linux/types.h>
+#include <linux/wmi.h>
+#include "think-lmi.h"
+
+#define AUTHDATA_ENTRIES 15 /*number of entries returned from BIOS */
+
+static int tlmi_authdata_sanitize(const union acpi_object *obj)
+{
+	int i;
+
+	/*Scan through query result and check it's sane*/
+	if (obj->type != ACPI_TYPE_PACKAGE)
+		return -EINVAL;
+
+	if (obj->package.count < AUTHDATA_ENTRIES)
+		return -EIO;
+
+	for (i = 0; i < AUTHDATA_ENTRIES; i++) {
+		/* Every entry is an integer which makes this easy */
+		if (obj->package.elements[i].type != ACPI_TYPE_INTEGER)
+			return -EIO;
+	}
+	return 0;
+}
+
+/* Get password settings from BIOS */
+static int tlmi_authdata_get(struct wmi_device *wdev, struct think_lmi *td)
+{
+	const union acpi_object *obj __free(kfree) = NULL;
+	int ret;
+
+	obj = wmidev_block_query(wdev, 0);
+	if (!obj)
+		return -EIO;
+
+	ret = tlmi_authdata_sanitize(obj);
+	if (ret)
+		return ret;
+
+	td->pwdcfg.core.password_state = obj->package.elements[0].integer.value;
+	td->pwdcfg.core.min_length = obj->package.elements[1].integer.value;
+	td->pwdcfg.core.max_length = obj->package.elements[2].integer.value;
+	td->pwdcfg.authdata.strong_password = obj->package.elements[3].integer.value;
+	td->pwdcfg.core.supported_encodings = obj->package.elements[4].integer.value;
+	td->pwdcfg.core.supported_keyboard = obj->package.elements[5].integer.value;
+	td->pwdcfg.ext.hdd_user_password = obj->package.elements[6].integer.value;
+	td->pwdcfg.ext.hdd_master_password = obj->package.elements[7].integer.value;
+	td->pwdcfg.ext.nvme_user_password = obj->package.elements[8].integer.value;
+	td->pwdcfg.ext.nvme_master_password = obj->package.elements[9].integer.value;
+	td->pwdcfg.authdata.deploy_mode = obj->package.elements[10].integer.value;
+	td->pwdcfg.authdata.sys_mgr_pwd_ctrl = obj->package.elements[11].integer.value;
+	td->pwdcfg.authdata.power_on_pwd_ctrl = obj->package.elements[12].integer.value;
+	td->pwdcfg.authdata.storage_pwd_ctrl = obj->package.elements[13].integer.value;
+	td->pwdcfg.authdata.sys_mgr_setup_ctrl = obj->package.elements[14].integer.value;
+
+	if (WARN_ON(td->pwdcfg.core.max_length >= TLMI_PWD_BUFSIZE))
+		td->pwdcfg.core.max_length = TLMI_PWD_BUFSIZE - 1;
+	if (WARN_ON(td->pwdcfg.core.min_length > td->pwdcfg.core.max_length))
+		td->pwdcfg.core.min_length = td->pwdcfg.core.max_length;
+
+	return 0;
+}
+
+static int tlmi_authdata_component_bind(struct device *authdata_dev, struct device *config_dev,
+					void *d)
+{
+	struct wmi_device *wdev = dev_get_drvdata(authdata_dev);
+	struct think_lmi *td = d;
+
+	return tlmi_authdata_get(wdev, td);
+}
+
+static const struct component_ops tlmi_authdata_component_ops = {
+	.bind = tlmi_authdata_component_bind,
+};
+
+static int tlmi_authdata_probe(struct wmi_device *wdev, const void *context)
+{
+	dev_set_drvdata(&wdev->dev, wdev);
+
+	return component_add(&wdev->dev, &tlmi_authdata_component_ops);
+}
+
+static void tlmi_authdata_remove(struct wmi_device *wdev)
+{
+	component_del(&wdev->dev, &tlmi_authdata_component_ops);
+}
+
+static const struct wmi_device_id tlmi_authdata_id_table[] = {
+	{ TLMI_AUTHENTICATION_DATA_GUID, NULL },
+	{}
+};
+
+static struct wmi_driver tlmi_authdata_driver = {
+	.driver = {
+		.name = "tlmi-authdata",
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.id_table = tlmi_authdata_id_table,
+	.probe = tlmi_authdata_probe,
+	.remove = tlmi_authdata_remove,
+	.no_singleton = true,
+};
+
+static int tlmi_authdata_match(struct device *dev, void *type)
+{
+	return (dev->driver == &tlmi_authdata_driver.driver);
+}
+
+void tlmi_authdata_match_add(struct device *master, struct component_match **matchptr)
+{
+	component_match_add(master, matchptr, tlmi_authdata_match, NULL);
+}
+EXPORT_SYMBOL_NS_GPL(tlmi_authdata_match_add, "TLMI-AUTHDATA");
+
+module_wmi_driver(tlmi_authdata_driver);
+
+MODULE_DEVICE_TABLE(wmi, tlmi_authdata_id_table);
+MODULE_AUTHOR("Mark Pearson <mpearson-lenovo@squebb.ca>");
+MODULE_DESCRIPTION("ThinkLMI Authentication Data WMI Driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform/x86/lenovo/tlmi-config.c
index ef5efae2e395..ddbf0307f810 100644
--- a/drivers/platform/x86/lenovo/tlmi-config.c
+++ b/drivers/platform/x86/lenovo/tlmi-config.c
@@ -415,14 +415,16 @@ static const struct component_master_ops aggregate_ops = {
 static int tlmi_config_probe(struct wmi_device *wdev, const void *context)
 {
 	struct component_match *match = NULL;
-	guid_t tlmi_attr_guid;
+	guid_t tlmi_attr_guid, tlmi_authdata_guid;
 	struct think_lmi *td;
 	int ret;
 
 	guid_parse(TLMI_ATTRIBUTE_GUID, &tlmi_attr_guid);
+	guid_parse(TLMI_AUTHENTICATION_DATA_GUID, &tlmi_authdata_guid);
 
-	/* At minimum need to support BIOS settings */
-	if (!wmidev_exists(&tlmi_attr_guid))
+	/* At minimum need to support BIOS and authentication settings */
+	if (!wmidev_exists(&tlmi_attr_guid) ||
+	    !wmidev_exists(&tlmi_authdata_guid))
 		return -EOPNOTSUPP;
 
 	td = devm_kzalloc(&wdev->dev, sizeof(struct think_lmi), GFP_KERNEL);
@@ -440,6 +442,7 @@ static int tlmi_config_probe(struct wmi_device *wdev, const void *context)
 
 	/* Register the other components */
 	tlmi_attr_match_add(&wdev->dev, &match);
+	tlmi_authdata_match_add(&wdev->dev, &match);
 
 	ret = component_master_add_with_match(&wdev->dev, &aggregate_ops, match);
 	if (ret)
@@ -475,6 +478,7 @@ static struct wmi_driver tlmi_config_driver = {
 module_wmi_driver(tlmi_config_driver);
 
 MODULE_IMPORT_NS("TLMI-ATTR");
+MODULE_IMPORT_NS("TLMI-AUTHDATA");
 MODULE_DEVICE_TABLE(wmi, tlmi_config_id_table);
 MODULE_AUTHOR("Mark Pearson <mpearson-lenovo@squebb.ca>");
 MODULE_DESCRIPTION("TLMI Config WMI Driver");
-- 
2.43.0

