Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350845;
	b=ibrEOpmcwtyiWRHKPsvTIIPwSot+/VbAJwLgznSOGRsh1PCRj70/GRIVXhFstsh7N6G9
	 62GqWXS3B06WUgEk8z2gAAXkIgLSz+qHjrHDE25hjQOmEePXKW5pCkI//wvv5GznA1X7j
	 s0Rilh/uoCUqrNCaRAEs/2dhdN3okg7ucgOSnEbtPHF1YEuiptOJ9VpC+Zxjcot9qj+hV
	 xSLOyFftmuP9X11KGJ1UOvjEL7P7LmZF5V5f8PK6f4RzK83xMNnkcvxVxdQFmpFxm+Dtw
	 hv02tt91lRTsl/Tu3Nct1yzlEpAq5xqj11Zujjx8w3XOYXuOkqMPjqq+YKMwbcV9R/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350845;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=OOjezjbAiYMkvhLQhF+xTwVIUt7+MFZXaudBduF7nBw=;
	b=NeI1nwj1r+mwt4OTWC2j2plusA22YJbw4JkxcWcodOOUiNibco/MONK2gYLJYMwDVXGT
	 zPrsNUf1ONyUcRfDXBKKs4vpU2EjA2qGPI91FeRZl3Wys0a80YrtqXm9SifPgq66U2eER
	 LtiVOusxE37pkK9Np+djQ8Ib0/sHGPtiunalP6alCW8iNc/zBzQhZzGuULzGLpwYE3wV7
	 YaNJ7a9cMLZnHDLDyTfmiee7GkzdLIiWUnNrui4ZAnYk7C78NG7ux8jnN3L8LBYuF//Cm
	 Wdcx8fAEvJiYPVD1EF2VYrHrQ+yTmQ1lymVCVjxmoJq//jYs0axV94KJZ7k73lqJLHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=A8aTB9Nr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="D2Qu/okl";
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4492C606A681
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 02:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4492C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=A8aTB9Nr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=D2Qu/okl
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 33CFE140011B
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 21:20:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 21:20:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796350844; x=
	1796437244; bh=OOjezjbAiYMkvhLQhF+xTwVIUt7+MFZXaudBduF7nBw=; b=A
	8aTB9NrX51L9qfG/2eDEVVzAqP3tQPgjW7WvyQJr/UwP9atB3F1DAYVYxKnKpSi1
	QktwBeDX7fet5y+LC/kG1pO1Eow3KNmJZKRBKpxXnZfmb4NDj8ad+qeDVBFqKwrJ
	F5hn1VKnnXWQ16xougpwWHUMKFCxIoNYl5ukiYQFu8SXioKHsGuC8GeBQTSXBxwX
	Ws6WTjljlkcKUSPAaLjc68S6yHsRdWNB98JoGXgjDt9BApTISujAKpskfsCfo+mO
	8zougjDLHGlpXdJbMJm7HBbIZHYPso0zfUMonhUhzpd0Hcr+ZZmhOUwzDeVGubCn
	utGf0qbNVpInXyzJmg6cg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796350844; x=1796437244; bh=O
	OjezjbAiYMkvhLQhF+xTwVIUt7+MFZXaudBduF7nBw=; b=D2Qu/okl4os1+dgGi
	qYfTxmMvYIKv9m9rKa1MGEQ9WSuUlpkBbmhDauhoTvYnOWAo7Hj7sx8XRF1X9fTw
	WAQ+Gecdc8+enHRtvEJb/bFhx8xqv38PR6tyzl7hJuwVIwj0KHVXXgpoOLzhvkN6
	5zFhxp0ZbtavlNGqdDqbT9lmWy7OWt5bTmtR8JhzkQtx12fs2ySkh30zLos0r9mb
	8ftcYhrBQNLu1icCUDpS2QhBhREGpvU/2kpkn6MW4IR7cfJg+OD7MAvcRIldkXQ/
	qTZX/TjmlrqDAiICkTNHlaK+NUd9jzUKZaze8B4/0BuBxCZUrhATxJjTnXsJwk1X
	ZqcqA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796350844; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:VXrJ6Hjyx+CPmxCcYRLTYNTaymIdSziFI4DpRNHdgoXcjnm
	3KBVY7L4153Jy0pa3CkXI2OV/G1U72aUowAZFZMOFNfRZj7SiDjFFdC5EUHadvfv
	8ex/7tCF8bYHh+tfsTMYWR3MBXg+oadvyI7mep+OQzvOevGMa92vWs+JM0Q9h1so
	dHX95duyiLOyA20qCMYyHzAqa147QuszQJKS2fvfmtsDri1BHFEu1fU3gZWHJ2cQ
	EawSEqgAiqMrcDw7Cut9kvC1EuKEvHbNH6wmHFk3LLHKZYOtR2Ns8bd1ms4PwV91
	bhj+f+/zMYmPxbSw/jIsgb01yGnDNvXzZ9Sreug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1wu2qyH3DGyoyngSotWGyCSObFhBC3hcG/YCDF0O8J4=:/Xn6TnXlYmUfftQs88bSzosxsviUV+vL7oBHyMKgw34=;
X-ME-Sender: <xms:fCMSa3WZfnM9E2uGVcWild0sISuVJdGZC0PDlpcG4KArKjKP6e4B8Q>
    <xme:fCMSa5rU7yrboH0fHyUHnq0wbk9oG-DcvtbLIbBnED_2mPBwYiROxOJciU4eJDfxE
    X7pBk-Dzj7D4BzF8l5C62k8bGnREXdjDPLoHEvENSBjV9kbEEWKyPXX_g>
X-ME-Received: <xmr:fCMSazQ98r4t8ciMboauX3YCl1353vFuKn_Y49pVFveb7mhhKNFU4glRCUlWIEWHvqC-EkuEAdvFCzhW-ni5HeW9yP8>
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
X-ME-Proxy: <xmx:fCMSaz3CeQL81TbDIyHedbt5ePsp9rr78js7-21z8jVdoVbYQWr07A>
    <xmx:fCMSa_A_I_xxtWwO9tftQDHSHGythUu5a59Fh_m_1YP4eGFv5AYpWA>
    <xmx:fCMSa_j2nIzQpILq3LhRFlR78kh487T3cpc8O4AB621BLYu-R62Rvg>
    <xmx:fCMSaxOGlsktcw_nWIptm2fUnptGGp4Hj5YRPq5NghYO2FeNIJx07Q>
    <xmx:fCMSa-6QnvMWisCImasodCcO-FMC0hPHeEsPVArI4nOPP2CluZGkET-6>
Feedback-ID: ibe194615:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 21:20:43 -0500 (EST)
From: Mark Pearson <mpearson-lenovo@squebb.ca>
To: mpearson-lenovo@squebb.ca
Cc: derekjohn.clark@gmail.com,
	i@rong.moe,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/13] platform/x86: lenovo: think-lmi: cache current value at init
Date: Thu,  3 Dec 2026 21:20:12 -0500
Message-ID: <20261204022032.3074618-4-mpearson-lenovo@squebb.ca>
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

When we read in current BIOS setting at init, cache it then to avoid
having to process it later, as it doesn't change.

This does introduce a couple of changes in behaviour:

 - If the attribute value is changed we modify the cached value to show
what was set. Previously this would have read back the value - which
would have been wrong, so this should be an improvement.

 - Previously a malformed attribute (invalid name or value) would have
been registered, whereas now it is skipped. It is better not to show
invalid entries

During code review it picked up that if attributes are cleared the
setting pointer could be leaked with a driver re-probe.

Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/think-lmi.c | 67 ++++++++++++++++---------
 drivers/platform/x86/lenovo/think-lmi.h |  1 +
 2 files changed, 43 insertions(+), 25 deletions(-)

diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x86/lenovo/think-lmi.c
index 63ea212b4bda..6580b1401f01 100644
--- a/drivers/platform/x86/lenovo/think-lmi.c
+++ b/drivers/platform/x86/lenovo/think-lmi.c
@@ -1047,25 +1047,11 @@ static ssize_t display_name_show(struct kobject *kobj, struct kobj_attribute *at
 static ssize_t current_value_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
 {
 	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
-	char *item, *value;
-	int ret;
-
-	ret = tlmi_setting(setting->wdev, setting->index, &item);
-	if (ret)
-		return ret;
 
-	/* validate and split from `item,value` -> `value` */
-	value = strpbrk(item, ",");
-	if (!value || value == item || !strlen(value + 1))
-		ret = -EINVAL;
-	else {
-		/* On Workstations remove the Options part after the value */
-		strreplace(value, ';', '\0');
-		ret = sysfs_emit(buf, "%s\n", value + 1);
-	}
-	kfree(item);
-
-	return ret;
+	guard(mutex)(&tlmi_mutex);
+	if (!setting->current_value)
+		return sysfs_emit(buf, "unknown\n");
+	return sysfs_emit(buf, "%s\n", setting->current_value);
 }
 
 static ssize_t possible_values_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
@@ -1204,8 +1190,16 @@ static ssize_t current_value_store(struct kobject *kobj,
 				ret = tlmi_save_bios_settings("");
 		}
 	}
-	if (!ret && !tlmi_priv.pending_changes) {
-		tlmi_priv.pending_changes = true;
+	if (!ret) {
+		char *s;
+
+		if (!tlmi_priv.pending_changes)
+			tlmi_priv.pending_changes = true;
+		/* Update setting so read back shows correctly */
+		s = kstrdup(new_setting, GFP_KERNEL);
+		kfree(setting->current_value);
+		/* if kstrdup fails, show will handle null value */
+		setting->current_value = s;
 		/* let userland know it may need to check reboot pending again */
 		kobject_uevent(&tlmi_priv.class_dev->kobj, KOBJ_CHANGE);
 	}
@@ -1258,6 +1252,7 @@ static void tlmi_attr_setting_release(struct kobject *kobj)
 	kfree(setting->name);
 	kfree(setting->display_name);
 	kfree(setting->possible_values);
+	kfree(setting->current_value);
 	kfree(setting);
 }
 
@@ -1450,6 +1445,7 @@ static void tlmi_free_attr_record(int i)
 	kfree(tlmi_priv.setting[i]->name);
 	kfree(tlmi_priv.setting[i]->display_name);
 	kfree(tlmi_priv.setting[i]->possible_values);
+	kfree(tlmi_priv.setting[i]->current_value);
 	kfree(tlmi_priv.setting[i]);
 	tlmi_priv.setting[i] = NULL;
 }
@@ -1469,6 +1465,8 @@ static void tlmi_release_attr(void)
 		kobject_put(pos);
 
 	kset_unregister(tlmi_priv.attribute_kset);
+	/* Clear up settings array */
+	memset(tlmi_priv.setting, 0, sizeof(tlmi_priv.setting));
 
 	/* Free up any saved signatures */
 	if (tlmi_priv.pwd_admin) {
@@ -1707,9 +1705,8 @@ static int tlmi_analyze(struct wmi_device *wdev)
 	 */
 	for (i = 0; i < TLMI_SETTINGS_COUNT; ++i) {
 		struct tlmi_attr_setting *setting;
-		char *item = NULL;
+		char *item = NULL, *value;
 
-		tlmi_priv.setting[i] = NULL;
 		ret = tlmi_setting(wdev, i, &item);
 		if (ret)
 			break;
@@ -1720,9 +1717,6 @@ static int tlmi_analyze(struct wmi_device *wdev)
 			continue;
 		}
 
-		/* Remove the value part */
-		strreplace(item, ',', '\0');
-
 		/* Create a setting entry */
 		setting = kzalloc_obj(*setting);
 		if (!setting) {
@@ -1733,10 +1727,31 @@ static int tlmi_analyze(struct wmi_device *wdev)
 		setting->wdev = wdev;
 		setting->index = i;
 
+		/* validate and split from `item,value` -> `value` */
+		value = strpbrk(item, ",");
+		if (!value || value == item || !strlen(value + 1)) {
+			pr_info("Incorrectly formed attribute %s\n", item);
+			kfree(item);
+			kfree(setting);
+			continue;
+		}
+
+		/* On Workstations remove the Options part after the value */
+		strreplace(value, ';', '\0');
+		setting->current_value = kstrdup(value + 1, GFP_KERNEL);
+		if (!setting->current_value) {
+			ret = -ENOMEM;
+			kfree(item);
+			kfree(setting);
+			goto fail_clear_attr;
+		}
+
+		strreplace(item, ',', '\0'); /* Remove the value part */
 		setting->name = kstrdup(item, GFP_KERNEL);
 		if (!setting->name) {
 			ret = -ENOMEM;
 			kfree(item);
+			kfree(setting->current_value);
 			kfree(setting);
 			goto fail_clear_attr;
 		}
@@ -1748,6 +1763,7 @@ static int tlmi_analyze(struct wmi_device *wdev)
 			ret = -ENOMEM;
 			kfree(item);
 			kfree(setting->name);
+			kfree(setting->current_value);
 			kfree(setting);
 			goto fail_clear_attr;
 		}
@@ -1879,6 +1895,7 @@ static int tlmi_analyze(struct wmi_device *wdev)
 			kfree(tlmi_priv.setting[i]->name);
 			kfree(tlmi_priv.setting[i]->display_name);
 			kfree(tlmi_priv.setting[i]->possible_values);
+			kfree(tlmi_priv.setting[i]->current_value);
 			kfree(tlmi_priv.setting[i]);
 		}
 	}
diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x86/lenovo/think-lmi.h
index 8ced29253f40..54d5c3b8233e 100644
--- a/drivers/platform/x86/lenovo/think-lmi.h
+++ b/drivers/platform/x86/lenovo/think-lmi.h
@@ -104,6 +104,7 @@ struct tlmi_attr_setting {
 	char *name;
 	char *display_name;
 	char *possible_values;
+	char *current_value;
 };
 
 struct think_lmi {
-- 
2.43.0

