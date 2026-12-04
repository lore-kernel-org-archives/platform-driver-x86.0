Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350848;
	b=td5Xa6NWA9P3cTqXO0edOqZGJZhC7E45dpVZUWZamEAxQYxuC32x6r5FxkAIPQb2webS
	 gZDXWqGozDLoe8GzovIiwPMYzJdq4Asv1YIYceTQaxFJxmGBL8jMa8lZgDSNLTCgMNNvP
	 Y7BI5PYj0qHwOeOyWj+e0DVtZjTDrcrlu/HYf6uZtLl7QE1pph8W4ue+j2a+JJq/qGnQE
	 DefR69YAMj8q6Xr3Zg8WpKZmWWg2TE0/ECOGQY3tL4dkNiFcxDjeNGWZDa6nAVmJtiZu7
	 hHIxYyB/LXsqnVK2hf0Gq+qO89Wj80nnLSvnFcrlQfjyXMyxgZNCrk6SxZ6seGx/2Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350848;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=qALUAsVAoM3Ve6hQLEYAh9ljNK40Ck7abhsp9NIwLCk=;
	b=wOmXVaeYGxoKZyG83M9VAGhBOzJe6+X0SgcJUpXUECrdbm/3Vp4Hzv2E+WziEW9ir5ef
	 z4EozVwjH+UR1KOQ9IBWDxH0k6OwrVjLe73AANiYXwi85YXiJ5bQwi9TbTadqiqclff8L
	 ZRv3ptfJ6zfQHGpeKrpHMeYj3oDiluaHSzdVNg9vOQ/wpVOagHqRlYzgu1SrIb82SETAV
	 uYIVWQ27XWduMgixzqmspLFMeiRVbmvY+UVSPVw3iU8yQLG/II6ArHzOEAwHuFuP3L2eb
	 /tHe3Aa8vQ2lhn1wNm354x1wRJcShXKXsO+U0oRx4R74j/jLOSZq6HaHo4K1JiRQRYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=ZRjwKurg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=sIT38+sb;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE1A60A260A
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 02:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE1A60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=ZRjwKurg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=sIT38+sb
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id AE531140015E
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 21:20:46 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 21:20:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796350846; x=
	1796437246; bh=qALUAsVAoM3Ve6hQLEYAh9ljNK40Ck7abhsp9NIwLCk=; b=Z
	RjwKurgg0vrzS4qT88OoH5xuKIig/5bvVuVIHkyNNM51caWyDOwvnXDqaBcXSy4R
	jKft5PZSRyT+tYJN3X76VGzt7BuHFwj/+ig70AfR4dNwZynMBZKZ4AlvzUyzkUWz
	bv7Le4fBtriA17E+yy7/CvvxU7AGCT6Ddeaapj0auLQATsseks3ZqZaLf3c6c7vp
	tM2efsZpCEp3hukZvFw+ehP3z5jEJ/DHxMaIHu0EaJ7jfA8MRBJ+Eluvl5mfG/EJ
	mq39gT84BB7BnJB5phDK3l1rHnXukGCUgrja10LpSXJGvt41ov6eeiGehz6BWXod
	UXmnXhIbw2VVJzfLTkW/w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796350846; x=1796437246; bh=q
	ALUAsVAoM3Ve6hQLEYAh9ljNK40Ck7abhsp9NIwLCk=; b=sIT38+sbA9GziBrFq
	3O3StTETrtS+XVCByoAJig4LvS1aHYWhljWSucggioF2CuTKeHtN+q9Qs37JawVR
	7D5m1jySMZk1jtvzToBnAJSdu3wJbMSdNlg0iYkAmlCIPRd2RQX7w8RYDVjiig6t
	fNjd4Ty065OoA5/8JkfCNJGb9lPRByT9JTQX3GniKZctbKvUZqOm1iyRxLOKVn29
	MzJ6zh9S3q2aRlIP3vJ+zUzoCojJ1JfVa5aVCuT1UnlG6soNFNgHd9ssI4qDwSvv
	yciqAiqfZaA/4KTflk7iyPt3sQRbfz2Qa8gy3tz2lUtq3osjvYUQ5u1QK5RpBu2/
	SAnvQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796350846; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:iWKWPzveTyW2+TnxY+422RCws50AxagY1mhRz1sXQIVfr09
	LqpWp00EJBBFCJDhyFbfxrE/1mCjg4PMZqceDDA69sskxPiDVxiKsG13+ySnuqk5
	eqoXVg5cwggMB9UPE16yP/lfkoyoA1ZM5gsgSQkNn543mTBLvR3XVd0rS/YUeaRI
	iG2rjHS4qAoVysBvgCmWqYUHCQP6yMVEJPHL5uztN6KHVsVAwcXUaAgtW8J/9I3F
	0uouQvT8uZ1DOjycC6TW0R0V9PZcT5fmyrZvuZ/mC4xCJ2Nc6HkksE7dXyg18GPa
	zin3MiYFGW6LfeHdzRK19JJx6Fj9Rj8Q2Of+yrA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kc6kqaJqjRl4LiXjte4oiBAofQd8XRKcCodUd2xobSs=:WpQQHQZLcZNZdxo/E2czG7GvfOJW5g7DI0MRUp2+f2s=;
X-ME-Sender: <xms:fiMSa8_P06h8ibtqLswHM0O2XAc79_iibMCeJGo5az5KKqzco5zWwg>
    <xme:fiMSa-zUBJbFuc2dreY1QgkXM16n2HLLzev1vL4PRwCpPEKZ5PgNLYDl7lmCL_qDx
    r6mMvMfhEgAiwc8iimxDUE_hrCRdBxbBHzzd8KsafaMKbTvUklnl3E7>
X-ME-Received: <xmr:fiMSax4MxZxLj5TLBjtXJBcBSNizCyBtNqjqvASNr5UJhfOkMdcPXVgNZcCsQcKGuUMtj5etwPjRsUcSFYvTeMV_9Xg>
X-ME-Proxy-Cause: dmFkZTGDUIChJ5E1FVrsf3oBD0u0XvSWJGF1x3aqdZ828n8qXtoqEhuHmGn8MkgSPQmBIL
    gTARmxhW2rjLlGV/wt8vI2u+zxDsyPAJ6IOdPq2DGP17K3ry+W3q6E0bm2p7r8ZTw2BiPj
    /wUcQE55eApTh5KxQI91yS6c7NEoK+xXF7s+/rMjPsCmrsbIKbJFykN2upx1NW0caT09r/
    Av6uMaHHh2sEz1077PSIMnxtSzy/Xl5nLlF0/spmdlqh6Tx2CTXkz6eFGI2i0fPdgkPMkb
    ADvZyRmKGYQ0DAsuyYkNgHDqQNbOyfeKd2SyrjNKu/aNAJsQZBUGv1jzVmPeGecQpFyoPe
    mnGmnVTOCIw4RKCDVKoZ70zNXmse11WR38cR4pI0/l4DSZH94o+tCOEdsRjKxvVjItfStc
    Zx4QrxyJcuHGCKTfJBnmXOuHH3YNWvphEHTpbm/gSOQI5OPkqR6Fn4oGf0p0HFSUt0xoRn
    8Dtyv9HcthdeOBLomLj9pR+QtxJ0vlUW5mW5Q59SAroyh0utdyOARFzcoKHeB7t0rd2roa
    XPlG67QLqNvTZiWVKVgdIq1WvHnX4PBdgYm6Nq9bT15gf75g7i73gGsXl7hFOw5/EhzLop
    4iyqU/tMudkfgaAXntE+f9RQWK1CfKnQR7F/WtG5et1ndtFYl5C9Bwhag6Yw
X-ME-Proxy: <xmx:fiMSa98X2oaWWiHBk1WfZDvZ145GnMIcTkD9ZAOoC5IAumH4AX6Imw>
    <xmx:fiMSa-pBb1N1yV6DYv9Ylj7qzaDT9gM8h8Md6_E56LgS7bxeI5vkGQ>
    <xmx:fiMSa2pqOKCYjILXNpKBiYZNkYk3dqIFIT8jnKiWQuTWvbPqn9md9A>
    <xmx:fiMSa50ZlxXNBvR0_CD9fkclQ3yXSHUZUumRg02gB_UQll3mOnwVOw>
    <xmx:fiMSa7o9kPKUtwmv2W0btmTQ3dqcdV__9IAKHnI8kwGX6fjJVXFTuyvZ>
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
Subject: [PATCH 06/13] platform/x86: lenovo: tlmi: Add BIOS attributes sysfs entries
Date: Thu,  3 Dec 2026 21:20:15 -0500
Message-ID: <20261204022032.3074618-7-mpearson-lenovo@squebb.ca>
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

Implement the sysfs entries for the attribute settings, along with the
ability to modify and query them.

Implement the save_settings and pending_reboot sysfs entries.

Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/think-lmi.h   |   1 +
 drivers/platform/x86/lenovo/tlmi-attr.c   |   4 +-
 drivers/platform/x86/lenovo/tlmi-config.c | 362 ++++++++++++++++++++++
 3 files changed, 366 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x86/lenovo/think-lmi.h
index 82f3644b9089..07a235b3a886 100644
--- a/drivers/platform/x86/lenovo/think-lmi.h
+++ b/drivers/platform/x86/lenovo/think-lmi.h
@@ -148,5 +148,6 @@ struct think_lmi {
 /* Used by tlmi to sync the different sub-drivers */
 struct component_match;
 void tlmi_attr_match_add(struct device *master, struct component_match **matchptr);
+void tlmi_attr_release_setting(struct tlmi_attr_setting *setting);
 
 #endif /* !_THINK_LMI_H_ */
diff --git a/drivers/platform/x86/lenovo/tlmi-attr.c b/drivers/platform/x86/lenovo/tlmi-attr.c
index 04c2ecf5053b..8818010a45cd 100644
--- a/drivers/platform/x86/lenovo/tlmi-attr.c
+++ b/drivers/platform/x86/lenovo/tlmi-attr.c
@@ -21,7 +21,7 @@
 #include <linux/wmi.h>
 #include "think-lmi.h"
 
-static void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
+void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
 {
 	if (setting) {
 		list_del(&setting->node);
@@ -33,6 +33,7 @@ static void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
 		kfree(setting);
 	}
 }
+EXPORT_SYMBOL_NS_GPL(tlmi_attr_release_setting, "TLMI-ATTR");
 
 #define ATTRDATA_ENTRIES 8 /*number of entries returned from BIOS */
 
@@ -157,6 +158,7 @@ static void tlmi_attr_component_unbind(struct device *attr_dev, struct device *c
 	struct tlmi_attr_setting *attr, *na;
 	struct think_lmi *td = d;
 
+	/* This should not be needed - but make sure settings list is clear */
 	list_for_each_entry_safe(attr, na, &td->settings, node)
 		tlmi_attr_release_setting(attr);
 }
diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform/x86/lenovo/tlmi-config.c
index 9f57b0ba8dc5..ef5efae2e395 100644
--- a/drivers/platform/x86/lenovo/tlmi-config.c
+++ b/drivers/platform/x86/lenovo/tlmi-config.c
@@ -18,6 +18,7 @@
 #include <linux/mutex.h>
 #include <linux/mutex_types.h>
 #include <linux/stddef.h>
+#include <linux/string_helpers.h>
 #include <linux/types.h>
 #include <linux/wmi.h>
 #include "think-lmi.h"
@@ -28,6 +29,359 @@
 #define SET_ID          1
 #define SAVE_ID         2
 
+static DEFINE_MUTEX(tlmi_config_lock);
+
+/* ---- Helper functions---- */
+
+static ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_len, const char *str)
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
+
+/* Send request to BIOS and scan return buffer for error codes */
+static int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method_id,
+			struct wmi_buffer *wmibuf)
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
+
+static ssize_t common_type_show(char *possible_values, char *buf)
+{
+	if (possible_values) {
+		/* Figure out what setting type is as BIOS does not return this */
+		if (strchr(possible_values, ';'))
+			return sysfs_emit(buf, "enumeration\n");
+	}
+	/* Anything else is going to be a string */
+	return sysfs_emit(buf, "string\n");
+}
+
+static ssize_t common_current_value_store(char *name, const char *buf, int wmi_id,
+					  struct think_lmi *td)
+{
+	char *new_setting __free(kfree) = NULL;
+	char *wmidata __free(kfree) = NULL;
+	size_t namelen, valuelen;
+	struct wmi_buffer wmibuf;
+	char *start;
+	int ix = 0;
+
+	/* If a save has been done then a reboot is needed */
+	if (td->reboot_required)
+		return -EPERM;
+
+	/* Strip out CR if one is present */
+	new_setting = kstrdup_and_replace(buf, '\n', '\0', GFP_KERNEL);
+	if (!new_setting)
+		return -ENOMEM;
+
+	/* Calculate and alloc buffer for command string */
+	namelen = struct_size_t(struct wmi_string, chars, strlen(name) + 1);
+	valuelen = struct_size_t(struct wmi_string, chars, strlen(new_setting) + 1);
+	wmibuf.length = namelen + valuelen;
+	wmidata = kzalloc(wmibuf.length, GFP_KERNEL);
+	wmibuf.data = wmidata;
+	if (!wmibuf.data)
+		return -ENOMEM;
+
+	/* build argument buffer from inputs */
+	start = wmibuf.data;
+	ix = tlmi_populate_string_buffer(start, namelen, name);
+	if (ix < 0)
+		return ix;
+
+	start += ix;
+	ix = tlmi_populate_string_buffer(start, valuelen, new_setting);
+	if (ix < 0)
+		return ix;
+
+	return tlmi_request(td->config_wdev, 0, wmi_id, &wmibuf);
+}
+
+/* ---- Attribute sysfs ---- */
+static inline struct tlmi_attr_setting *to_tlmi_attr_setting(struct kobject *kobj)
+{
+	return container_of(kobj, struct tlmi_attr_setting, kobj);
+}
+
+static ssize_t display_name_show(struct kobject *kobj, struct kobj_attribute *attr,
+				 char *buf)
+{
+	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
+
+	return sysfs_emit(buf, "%s\n", setting->display_name);
+}
+
+static ssize_t current_value_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
+{
+	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
+
+	guard(mutex)(&tlmi_config_lock);
+
+	if (!setting->current_value)
+		return sysfs_emit(buf, "unknown\n");
+	return sysfs_emit(buf, "%s\n", setting->current_value);
+}
+
+static ssize_t possible_values_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
+{
+	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
+
+	return sysfs_emit(buf, "%s\n", setting->possible_values);
+}
+
+static ssize_t type_show(struct kobject *kobj, struct kobj_attribute *attr,
+			 char *buf)
+{
+	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
+
+	return common_type_show(setting->possible_values, buf);
+}
+
+static ssize_t current_value_store(struct kobject *kobj,
+				   struct kobj_attribute *attr,
+				   const char *buf, size_t count)
+{
+	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
+	struct think_lmi *td = dev_get_drvdata(&setting->wdev->dev);
+	int ret;
+
+	guard(mutex)(&tlmi_config_lock);
+
+	ret = common_current_value_store(setting->name, buf, SET_ID, td);
+	if (!ret) {
+		char *s;
+
+		td->save_required = true;
+		/* Update setting so read back shows correctly */
+		s = kstrdup_and_replace(buf, '\n', '\0', GFP_KERNEL);
+		kfree(setting->current_value);
+		/* if kstrdup fails, we'll handle it in the show */
+		setting->current_value = s;
+		return count;
+	}
+	return ret;
+}
+
+static struct kobj_attribute attr_display_name = __ATTR_RO(display_name);
+
+static struct kobj_attribute attr_possible_values = __ATTR_RO(possible_values);
+
+static struct kobj_attribute attr_current_val = __ATTR_RW_MODE(current_value, 0600);
+
+static struct kobj_attribute attr_type = __ATTR_RO(type);
+
+static struct attribute *tlmi_attrs[] = {
+	&attr_display_name.attr,
+	&attr_current_val.attr,
+	&attr_possible_values.attr,
+	&attr_type.attr,
+	NULL
+};
+
+static const struct attribute_group tlmi_attr_group = {
+	.attrs = tlmi_attrs,
+};
+__ATTRIBUTE_GROUPS(tlmi_attr);
+
+static void tlmi_attr_setting_release(struct kobject *kobj)
+{
+	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
+
+	tlmi_attr_release_setting(setting);
+}
+
+static const struct kobj_type tlmi_attr_setting_ktype = {
+	.release        = &tlmi_attr_setting_release,
+	.sysfs_ops	= &kobj_sysfs_ops,
+	.default_groups = tlmi_attr_groups,
+};
+
+/* ---- sysfs entries --------------------------------------------------------- */
+static ssize_t pending_reboot_show(struct kobject *kobj, struct kobj_attribute *attr,
+				   char *buf)
+{
+	struct think_lmi *td = dev_get_drvdata(kobj_to_dev(kobj->parent));
+
+	return sysfs_emit(buf, "%d\n", td->pending_changes);
+}
+
+static struct kobj_attribute pending_reboot = __ATTR_RO(pending_reboot);
+
+static ssize_t save_settings_show(struct kobject *kobj, struct kobj_attribute *attr,
+				  char *buf)
+{
+	struct think_lmi *td = dev_get_drvdata(kobj_to_dev(kobj->parent));
+
+	return sysfs_emit(buf, "%d\n", td->save_required);
+}
+
+static ssize_t save_settings_store(struct kobject *kobj, struct kobj_attribute *attr,
+				   const char *buf, size_t count)
+{
+	struct think_lmi *td = dev_get_drvdata(kobj_to_dev(kobj->parent));
+	char *wmidata __free(kfree) = NULL;
+	struct wmi_buffer wmibuf;
+	int ret = 0;
+
+	/* save command triggered by writing 'save' */
+	if (!sysfs_streq(buf, "save"))
+		return -EINVAL;
+
+	/* Use lock in case multiple WMI operations needed */
+	guard(mutex)(&tlmi_config_lock);
+
+	/* Check there is actually something to save */
+	if (!td->save_required)
+		return -ENOENT;
+
+	wmibuf.length = struct_size_t(struct wmi_string, chars, 1 + 1);
+	wmidata = kzalloc(wmibuf.length, GFP_KERNEL);
+	wmibuf.data = wmidata;
+	if (!wmibuf.data)
+		return -ENOMEM;
+
+	ret = tlmi_populate_string_buffer(wmibuf.data, 1, "\0");
+	if (ret < 0)
+		return ret;
+
+	ret = tlmi_request(td->config_wdev, 0, SAVE_ID, &wmibuf);
+	if (ret < 0)
+		return ret;
+
+	td->save_required = false;
+	td->reboot_required = true;
+
+	if (!td->pending_changes) {
+		td->pending_changes = true;
+		/* let userland know it may need to check reboot pending again */
+		kobject_uevent(&td->class_dev->kobj, KOBJ_CHANGE);
+	}
+	return count;
+}
+
+static struct kobj_attribute save_settings = __ATTR_RW(save_settings);
+
+static void tlmi_config_sysfs_release(struct think_lmi *td)
+{
+	struct kobject *pos, *n;
+
+	if (!td->attribute_kset)
+		return;
+
+	sysfs_remove_file(&td->attribute_kset->kobj, &pending_reboot.attr);
+	sysfs_remove_file(&td->attribute_kset->kobj, &save_settings.attr);
+
+	list_for_each_entry_safe(pos, n, &td->attribute_kset->list, entry)
+		kobject_put(pos);
+
+	kset_unregister(td->attribute_kset);
+	td->attribute_kset = NULL;
+}
+
+static int tlmi_validate_setting_name(struct kset *attribute_kset, char *name)
+{
+	struct kobject *duplicate;
+
+	if (!strcmp(name, ""))
+		return -EINVAL;
+	if (!strcmp(name, "Reserved"))
+		return -EINVAL;
+
+	duplicate = kset_find_obj(attribute_kset, name);
+	if (duplicate) {
+		/* kset_find_obj() returns a reference */
+		kobject_put(duplicate);
+		return -EBUSY;
+	}
+
+	return 0;
+}
+
+static int tlmi_config_sysfs_init(struct think_lmi *td)
+{
+	struct tlmi_attr_setting *attr, *na;
+	int ret;
+
+	/* Create sysfs entries */
+	td->attribute_kset = kset_create_and_add("attributes", NULL,
+						 &td->class_dev->kobj);
+	if (!td->attribute_kset)
+		return -ENOMEM;
+
+	list_for_each_entry_safe(attr, na, &td->settings, node) {
+		/* check for duplicate or reserved values */
+		if (tlmi_validate_setting_name(td->attribute_kset,
+					       attr->name) < 0)
+			continue;
+
+		/* Build attribute */
+		attr->kobj.kset = td->attribute_kset;
+		ret = kobject_init_and_add(&attr->kobj, &tlmi_attr_setting_ktype,
+					   NULL, "%s", attr->name);
+		if (ret) {
+			kobject_put(&attr->kobj);
+			goto out;
+		}
+	}
+
+	ret = sysfs_create_file(&td->attribute_kset->kobj, &pending_reboot.attr);
+	if (ret)
+		goto out;
+
+	ret = sysfs_create_file(&td->attribute_kset->kobj, &save_settings.attr);
+
+out:
+	if (ret) /* Clean up if any failures */
+		tlmi_config_sysfs_release(td);
+	return ret;
+}
+
 static int tlmi_config_bind(struct device *dev)
 {
 	struct think_lmi *td = dev_get_drvdata(dev);
@@ -35,6 +389,13 @@ static int tlmi_config_bind(struct device *dev)
 
 	/* Triggers the bind callbacks for registered sub-components */
 	ret = component_bind_all(dev, td);
+	if (ret)
+		return ret;
+	/* Create sysfs entries */
+	ret = tlmi_config_sysfs_init(td);
+	if (ret)
+		component_unbind_all(dev, td);
+
 	return ret;
 }
 
@@ -42,6 +403,7 @@ static void tlmi_config_unbind(struct device *dev)
 {
 	struct think_lmi *td = dev_get_drvdata(dev);
 
+	tlmi_config_sysfs_release(td);
 	component_unbind_all(dev, td);
 }
 
-- 
2.43.0

