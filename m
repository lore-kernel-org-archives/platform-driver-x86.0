Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350846;
	b=3n4x8IUsvYGmBr2Bw66Wc7NTEdX4Ohgu1q56JY+BfTWMRUDw2SCtxiv3Dz5fpDQHTrk+
	 AwmiB408S9WXy+66oo3rJmVFzsMxDoR97Rc0iKCObYyGski6xhwYJ9CsB93keY2hJa0J9
	 WPEquix1xqrBiENHbY17K0ZsKSBl8QO10VRzsBiTfxdfa/03BXdTSG7rS8X37uGQfz6Zi
	 6m0KYWgxJejRukDnP/x30DcglcT1ftgeFMUPGIpcfwkzG1o3L+BP+bU3AupJ12mJKdWO+
	 5Dk6zCprflOR2Kvs2Vo32U7N9r/eT5ZDPqze6c+0kFB5dD289HdYnStLZnJXYaKMcmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350846;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bDmrUksgyRZWI4B1uAULJfz7JJrryVqtnvwcr4MwqKo=;
	b=PTUVb2HahoJwxKra8zJQThoD47+DKJidHa1dLIslr+JcwUSFn7UWM1XI18imlRE8iiHR
	 IT8fkgpJnGZi3pvMivtAz6cDy7uIxwS9jHeRnpYjS+WP1NobmYWNBVx1N+E7u9LLmDH8l
	 fUn2WoieDkRGFROYkH2gmSJRzOqUm1/LIywIPDIaZ1R1WpsbzmqKln4uf964tGzC1AOwY
	 Lvv2YhfTKNu3FfTYNElcIvGETb8HD678GUYl+Bj2K4BM2BsBo55o0hAIjE6NQBntbtzo7
	 4t85Ks1uDENsFhAx0zI0hFE2Is1UkpG0LjiWXpXOOSESDl3UMiS/wPZnQKIah9a58cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=kQOrySJd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=zD3q0TEA;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2DF606A6A4
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 02:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2DF606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=kQOrySJd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=zD3q0TEA
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id 429E0EC01D5
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 21:20:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Thu, 03 Dec 2026 21:20:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796350845; x=
	1796437245; bh=bDmrUksgyRZWI4B1uAULJfz7JJrryVqtnvwcr4MwqKo=; b=k
	QOrySJdcjmudVs+IYFON/mg5MJX7Cc8RzxqlSGAyO74udFK9eAWgPTPBwlZM+X2C
	6pg9lChpuFyEh/Wxyy+JqkEIKha/9ZpAbscPsiEqmsR36OlG5LE7mTTtAp4dSDcK
	kWtLf0HMn1D0YytJN593I6UoFbYi6YNMIfhnTwKs0V+FCaoOy6WkTOFMFnPW0n8N
	EVO95Vdexgc1y//JEWlhGT8zMjozCFjOA8Hve2e6v1PnwfXwx21BK9zrjvzPNdmg
	Pjk4ldF6nnrd83mEHBYlhPJVn2i7i/mjVpAc/QPYT4eb+M9Ptlus+rLa5VUNIsEy
	YGQu3BnbBF7ZJkhfnfzyg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796350845; x=1796437245; bh=b
	DmrUksgyRZWI4B1uAULJfz7JJrryVqtnvwcr4MwqKo=; b=zD3q0TEAxtfB+TeHW
	RIRvIJ52Ci2abAyC9+xJloPVFVGTAA7MbdkzRSEqMePZGsxJfy0CYGsWyy7NAfqJ
	7ZrSi0QMj7+pR1NRCFYzCuCazgX8mpv3b9xx7u+rxIVADr8z//k9zzxW/xA3dzxz
	5T8GpnoFutfmqLl7OnAYtua2oE/o8q8jPyfsqoiWA4TtsaMY+vKxwVgdm0xArP+W
	NVRzzVImtXXJVyUn/cTmuOZVJmVROBwT03uW8GwAuL0BJXKhBNRCUaB3WAgIkyXE
	/U8/DDyJz942PDkruEiF7EFFMDaYcAS4SKMwS7Nq7Ky2y0mYAB7qN/MZ5JHsNyy9
	dgD3A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796350845; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:gzES8UTBNSuczEleZ0EDEJFtWQ3qnvLxq7LHMnM9p4bKKcP
	dPxmNE45d3RK1dvaiL/LXZXVtTwRYxUiwNQWA8LDUsbZ8uTfhr/MW1R0pQrj2UWy
	FkIy/l4Dv3oMPl+5k0YyxZuxIKNzoFcUvzAANpXeCUHaxu3J12+r6VArOQjts8gQ
	XZIXq7mXSLa79lEw6KymkdFi45RSEkitADKRRe98AsJzFlyoe0bh495BpOUwvNaW
	NOe8AdnGEPmobbw539+vj5Os7UYRqkJOHD/2ZmJmzYmZXdxdLyDUnFSiD3nELIF0
	JvF8X99jJHwyMVJaKivj+xAk7Dl1SrcAiE//s2w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:lEeI0FhEtfUic4DFYCMyEJvonU2Q8h5hhe5HeziXGcA=:nxqHds59DZrn52FVK4u0+VkPYK9SUbBQXb/hyzw1JH8=;
X-ME-Sender: <xms:fCMSa9WnURE31mAjH23q0eRWYqR6U6IaV6YBhDxHqHtlkzsbKamINg>
    <xme:fCMSa3ozN337qGD5c0ntoSW2virLsLzwQNLbH9tYpN5UbhXcYfO2IiNXO5JxjkOng
    4W1XD_DNDfSoRk7SH_OtzV_5ubueFgGe-Swo3S3Om0Bdnzfi8iCf7eC>
X-ME-Received: <xmr:fCMSa5TiEp2J0-_23x0DvHA34ctpkuT3c-LMCMRFAXB8YRtHB-32OiAbtkoaEZI1NKpP-EDiNsWcK--vfqSY7nWzqSY>
X-ME-Proxy-Cause: dmFkZTFcxepBDbwXJiGX+tH7WvdqfdTwIUZOowWXvSCko0n3eZnQmF8+APQ8IxtNA8LfeS
    hbCTGE5zBR6Xw7Q3uOYFHVNJT7VRxDqBux5thNm2hFR9ACmPHNFf1pEUuxBTfJbdCWeZHH
    3PMsX+cQ6DRLpggETRxrQe4B7L1yYPTOBbjTTzM/EGm9rlMMHyhupsZpIk6RVhseAu/i6i
    ffuUAX7yi++XycNXtVPLmGsKjyxhao4OxKb+v8FmrEGndalcvI/FG5ziG5ZuTnfIsNi01a
    F5hQ5/QG/PYOrun3VMMTkEHr9jQGJzUE+N9vTKHdqBC6mjEkGdi73tzsXhFc94OVtdjLSh
    JQH5oy3RFjsFFabqpUglHNGKZNxRYDnFvie04Fggi74d2wNGRmHvUwPibd+Vu537mrxBkS
    1DNsriwZ86iDQphxIgnXk8ycDiHICwq4kfRr9dYMmpXNzZDpkor2ashvR190mEAP8wrVtQ
    msWErEpk2lH1JEZ7sfDUEQPOkmfqPPZV4C9cdVEa5ADv/ecSGbMCy062rOSV/KE9D7/4sA
    oZFpAyI4ZIiVL+J15Dn753z99cb6wmzk82FNry+zN4DlmFZOg+clG6B3+yBYulZoQGmVGW
    nadCxplaKv8h3uatPHfCHSlPvOclnvFS7pkKiyrwkNs7bvgjebmddFaDSr2Q
X-ME-Proxy: <xmx:fCMSax1sdJ-lzu-6zBXTtKo_OFXulj9gr_i4jd1fNKB4HCXc4kzK6g>
    <xmx:fCMSa1DU_OGghel8KNZDwYzU2Zt_9QMWDmI83zRdywDrMfdOqBnN-A>
    <xmx:fCMSa9hjD-64y76u0F5isGr93S9v6Ws5ySaQyY9mlBaJncJdbua0WA>
    <xmx:fCMSa3MhoLOLsROA2Qyi61S3-7S7ixhBhtFHj_FKBwKqgkHExnhh4g>
    <xmx:fSMSa84csmM4LFFMN0UVTPxkcqIjWCK5eqSUrVTPJwzDR2xCE9yNbCTz>
Feedback-ID: ibe194615:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 21:20:44 -0500 (EST)
From: Mark Pearson <mpearson-lenovo@squebb.ca>
To: mpearson-lenovo@squebb.ca
Cc: derekjohn.clark@gmail.com,
	i@rong.moe,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/13] platform/x86: lenovo: think-lmi: store attributes as linked list
Date: Thu,  3 Dec 2026 21:20:13 -0500
Message-ID: <20261204022032.3074618-5-mpearson-lenovo@squebb.ca>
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

Use a linked list for storing attributes instead of a fixed array.

Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/think-lmi.c | 55 +++++++++++--------------
 drivers/platform/x86/lenovo/think-lmi.h |  3 +-
 2 files changed, 25 insertions(+), 33 deletions(-)

diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x86/lenovo/think-lmi.c
index 6580b1401f01..7a24985882ea 100644
--- a/drivers/platform/x86/lenovo/think-lmi.c
+++ b/drivers/platform/x86/lenovo/think-lmi.c
@@ -1249,6 +1249,7 @@ static void tlmi_attr_setting_release(struct kobject *kobj)
 {
 	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
 
+	list_del(&setting->node);
 	kfree(setting->name);
 	kfree(setting->display_name);
 	kfree(setting->possible_values);
@@ -1440,14 +1441,14 @@ static struct kobj_attribute debug_cmd = __ATTR_WO(debug_cmd);
 
 /* ---- Initialisation --------------------------------------------------------- */
 /* Utility function to free record when not in the attribute_kset list */
-static void tlmi_free_attr_record(int i)
+static void tlmi_free_attr_record(struct tlmi_attr_setting *attr)
 {
-	kfree(tlmi_priv.setting[i]->name);
-	kfree(tlmi_priv.setting[i]->display_name);
-	kfree(tlmi_priv.setting[i]->possible_values);
-	kfree(tlmi_priv.setting[i]->current_value);
-	kfree(tlmi_priv.setting[i]);
-	tlmi_priv.setting[i] = NULL;
+	list_del(&attr->node);
+	kfree(attr->name);
+	kfree(attr->display_name);
+	kfree(attr->possible_values);
+	kfree(attr->current_value);
+	kfree(attr);
 }
 
 static void tlmi_release_attr(void)
@@ -1465,8 +1466,6 @@ static void tlmi_release_attr(void)
 		kobject_put(pos);
 
 	kset_unregister(tlmi_priv.attribute_kset);
-	/* Clear up settings array */
-	memset(tlmi_priv.setting, 0, sizeof(tlmi_priv.setting));
 
 	/* Free up any saved signatures */
 	if (tlmi_priv.pwd_admin) {
@@ -1505,7 +1504,8 @@ static int tlmi_validate_setting_name(struct kset *attribute_kset, char *name)
 
 static int tlmi_sysfs_init(void)
 {
-	int i, ret = 0, auth_ret = 0;
+	struct tlmi_attr_setting *attr, *na;
+	int ret = 0, auth_ret = 0;
 
 	guard(mutex)(&tlmi_mutex);
 	tlmi_priv.class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
@@ -1530,29 +1530,25 @@ static int tlmi_sysfs_init(void)
 		goto fail_device_created;
 	}
 
-	for (i = 0; i < TLMI_SETTINGS_COUNT; i++) {
-		/* Check if index is a valid setting - skip if it isn't */
-		if (!tlmi_priv.setting[i])
-			continue;
-
+	list_for_each_entry_safe(attr, na, &tlmi_priv.settings, node) {
 		if (ret) { /* We had a critical failure. Just clean up */
-			tlmi_free_attr_record(i);
+			tlmi_free_attr_record(attr);
 			continue;
 		}
 
 		/* check for duplicate or reserved values */
 		if (tlmi_validate_setting_name(tlmi_priv.attribute_kset,
-					       tlmi_priv.setting[i]->display_name) < 0) {
-			tlmi_free_attr_record(i);
+					       attr->display_name) < 0) {
+			tlmi_free_attr_record(attr);
 			continue;
 		}
 
 		/* Build attribute */
-		tlmi_priv.setting[i]->kobj.kset = tlmi_priv.attribute_kset;
-		ret = kobject_init_and_add(&tlmi_priv.setting[i]->kobj, &tlmi_attr_setting_ktype,
-					   NULL, "%s", tlmi_priv.setting[i]->display_name);
+		attr->kobj.kset = tlmi_priv.attribute_kset;
+		ret = kobject_init_and_add(&attr->kobj, &tlmi_attr_setting_ktype,
+					   NULL, "%s", attr->display_name);
 		if (ret) {
-			kobject_put(&tlmi_priv.setting[i]->kobj);
+			kobject_put(&attr->kobj);
 			continue; /* use loop to clear remaining items */
 		}
 	}
@@ -1664,6 +1660,7 @@ static struct tlmi_pwd_setting *tlmi_create_auth(const char *pwd_type,
 
 static int tlmi_analyze(struct wmi_device *wdev)
 {
+	struct tlmi_attr_setting *attr, *na;
 	int i, ret;
 
 	if (wmi_has_guid(LENOVO_SET_BIOS_SETTINGS_GUID) &&
@@ -1699,6 +1696,7 @@ static int tlmi_analyze(struct wmi_device *wdev)
 		pr_info("ThinkCenter modified support being used\n");
 	}
 
+	INIT_LIST_HEAD(&tlmi_priv.settings);
 	/*
 	 * Try to find the number of valid settings of this machine
 	 * and use it to create sysfs attributes.
@@ -1804,7 +1802,7 @@ static int tlmi_analyze(struct wmi_device *wdev)
 		if (setting->possible_values)
 			strreplace(setting->possible_values, ',', ';');
 
-		tlmi_priv.setting[i] = setting;
+		list_add_tail(&setting->node, &tlmi_priv.settings);
 		kfree(item);
 	}
 
@@ -1890,15 +1888,8 @@ static int tlmi_analyze(struct wmi_device *wdev)
 	return 0;
 
 fail_clear_attr:
-	for (i = 0; i < TLMI_SETTINGS_COUNT; ++i) {
-		if (tlmi_priv.setting[i]) {
-			kfree(tlmi_priv.setting[i]->name);
-			kfree(tlmi_priv.setting[i]->display_name);
-			kfree(tlmi_priv.setting[i]->possible_values);
-			kfree(tlmi_priv.setting[i]->current_value);
-			kfree(tlmi_priv.setting[i]);
-		}
-	}
+	list_for_each_entry_safe(attr, na, &tlmi_priv.settings, node)
+		tlmi_free_attr_record(attr);
 	kfree(tlmi_priv.pwd_admin);
 	kfree(tlmi_priv.pwd_power);
 	kfree(tlmi_priv.pwd_system);
diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x86/lenovo/think-lmi.h
index 54d5c3b8233e..d0d8428ee440 100644
--- a/drivers/platform/x86/lenovo/think-lmi.h
+++ b/drivers/platform/x86/lenovo/think-lmi.h
@@ -100,6 +100,7 @@ struct tlmi_pwd_setting {
 struct tlmi_attr_setting {
 	struct kobject kobj;
 	struct wmi_device *wdev;
+	struct list_head node;
 	int index;
 	char *name;
 	char *display_name;
@@ -123,7 +124,7 @@ struct think_lmi {
 	bool reboot_required;
 	bool thinkcenter_mode;
 
-	struct tlmi_attr_setting *setting[TLMI_SETTINGS_COUNT];
+	struct list_head settings;
 	struct device *class_dev;
 	struct kset *attribute_kset;
 	struct kset *authentication_kset;
-- 
2.43.0

