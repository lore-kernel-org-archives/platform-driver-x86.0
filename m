Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350844;
	b=urMsDHU9RyYza584NmfI/rUxfLl/zfqaOuhCkVMT+EufBViu49MnkkNVfqa689giZpv0
	 BC50EsY1aYDshdifcfcjE1vW8Gz43gehWfiKapQ0Mr3fGH59eN4VbsszRZhL9LXdMEbh+
	 Yt8T9gkBzf8gfdVFpkjz+rBmRnqEM1wY7iuMB1RDpNIaWC8Vj28nqRbg5vIlPKcUX8Xum
	 +R35qiHTrCvtU2TbGtsJzZ0ip1me612RZr16UpgsTPm/zbKfoH7C7KhcTO3jIYWVP83rV
	 L7h69uCEOmoymtRxPGATnuHa3MURLR5enNEClTtCo7gv0FPnO7dHgFkpKF2Vs2cyT8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350844;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=WQ6jS+3H70qU2BtA9YIJZwkQclJk1sJrf6Rm/DVGj8s=;
	b=nV+HIJ9KrX7/mivytvqJ76YZbXJfcA55LawdsuRt9ylfg2wqfXsALOM/wPgChsWzZx/u
	 4BfP2Q9FhvrYvvlpCAPCfMNATAd/Sc9WcOr/Cqm72nNvu7urw4FP+gqetg2ONuDWksCQa
	 YwDru/hJjo3u0yRyRGtpehDD5fru2Ju6Vw8o30ezQVKOAL1Ndb9qUAdzgbXhDn1W8B1ct
	 cQ2hmgF/JOgnTx/iPWn1pD9ZlmPMMPRpF49q/UjQE5AuP3Ty/pMF4Cbop8PJ43eadjZs5
	 lEckR8+83K4sAF2KCHl5QKevthanM62/r5eD9aV1gI+p4mo2RtUSjnBjylta0AhVb9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=Jb1mTvUF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=2LZgi8X4;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAD9606A687
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 02:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BAD9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=Jb1mTvUF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=2LZgi8X4
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 8E219EC020C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 21:20:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Thu, 03 Dec 2026 21:20:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796350843; x=
	1796437243; bh=WQ6jS+3H70qU2BtA9YIJZwkQclJk1sJrf6Rm/DVGj8s=; b=J
	b1mTvUF8ai4ZY1oQ2+MiD6AuyxxdJZpUme1hb0k/CrKF/eUXtFIF0n3JP3KyUNLT
	TOK1tm3zcSZr2x3G6FrXw63OwtzcI5f1d+ikZFKL2IZWfQDQZgskrCdCqP6HsDU7
	xjPpFEohPDf97n/a7l7mXkB50F6Lra4yucBhx26LlF8IYMPO9Z0O7cBlSDmywdP/
	v1tTIrtCpdsH5FuInRKMIl6qdlnQGVb4r1TJJnW9Vh/7qxbbpcGxj4Wu+A6GN2O6
	9sDTY7JvmzB407l+3FpcM9lasa6ril9vlNyhpokQBeIojL9X02hyFM6oKisFwX4L
	X6p7SDBIfFXTz1NiJg8/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796350843; x=1796437243; bh=W
	Q6jS+3H70qU2BtA9YIJZwkQclJk1sJrf6Rm/DVGj8s=; b=2LZgi8X42AhBuxHBX
	6g+SizYsXEOEbTv8cXvye5+2suthILdIIDB94QYA+y/+PlaFTMrumIA5iROf4U3a
	+OKPJJlBTWQP83HlmZxwh/KfmybsYEOXwTsqJDGnMDn/HDN8nHoPU6gdEwHXDUtk
	JAL5fzS3y1M6SUv38DFk2xpCQVC/pkZizxskINCF/8gx5f3fQ5KuscgMyqMuZRyo
	tlbjbg573l8GYqciAPABFp3EHqaN/ZamdKIeF1oGP6lkU11rMan6X0qB7v72llA8
	wRtjv5LzkuEqxYEFHx9gEOcwFbbLIS5qngrqszZAmTu8DWbYojuP50r3v9yP3t7f
	PWOug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796350843; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:VQtCH/C5rKTlQ+tAtJwcjlb3vfkMR8ZvOrsiSWWhdBiJjcW
	6pSexdWV+9HZLK90y+Hq0c55BLyJRFYs3f4Ok7yBRJ+1oOYSW8Lb1TOK8C/t8N7N
	fB/8kwFXjw3bJVfk2wm+HIbqphBHl0Mphkw1V0SP1fOAIIyl+ktkMrbgGZGHcqIu
	w9ctQlZ6kcmjPgFHT1LPw+LnUoGIe6R8InvTAjeK3CRbw9B9ntWdrcUOMr8c4vsu
	FY4K4kEYj/uv7bMg35X/gygVj3jHHXfBuespz6XxFJULF4rQ9TYOft/sucT0B9w2
	T8DoBIQD5xIGMMVfztg0i42SapT0aHw9Uj40A/g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gpOhciRRMkdzWFCiY0SYmgvDJFHbHLYkGmxJKxuHJFA=:vPu7myTrlQTeLkvj3YWV7c1mcjtVATeFcriYJO1Iz6A=;
X-ME-Sender: <xms:eyMSa3LztV-t2HWrTfgRbGSLjqD25tr3B0W4EXotn9-oJv3CQGSO3w>
    <xme:eyMSa1NzltTVJvz-jrM8PU7XaRkqbaBbLmiHAfaCq2ES6NPzmHZsFrVnAXF1X0Mu_
    1fgp5xm63CBIOiqhfCcA0l2WUMM2_nTcr8ivbkn1l--UcPWY8C2CsM>
X-ME-Received: <xmr:eyMSa_kHCm6apwCa0cqwM_WseloM7d3OhKJt8J3FxqvrdGvAk3odobd8HFaFyNGu-sDA_SVVsPeN_J-3A4jkDHZwfM0>
X-ME-Proxy-Cause: dmFkZTFcxepBDbwXJiGX+tH7WvdqfdTwIUZOowWXvSCko0n3eZnQmF8+APQ8IxtNA8LfeS
    hbCTGE5zBR6Xw7Q3uOYFHVNJT7VRxDqBux5thNm2hFR9ACmPHNFf1pEUuxBTfJbdCWeZHH
    3PMsX+cQ6DRLpggETRxrQe4B7L1yYPTOBbjTTzM/EGm9rlMMHyhupsZpIk6RVhseAu/i6i
    ffuUAX7yi++XycNXtVPLmGsKjyxhao4OxKb+v8FmrEGndalcvI/FG5ziG5ZuTnfIsNi01a
    F5hQ5/QG/PYOrun3VMMTkEHr9jQGJzUE+N9vTKHdqBC6mjEkGdi73tzsXhFc94OVtdjLWp
    DUTtUSpRQXLfW0pIE7Xpb3pIKpM0pEVgWH3ZOTj7Jat8h3y6rhAN63oupWH4xcU+wmC/Vw
    SH/yfWrZDT8x6QIGV6j4+GYYWABz3Q8yXtOf1r3L7Zw7GbxcvX6rbguYcZmaGJCQxleqTS
    oxEg8pDBmSWULfYp5JNeTRRtRFDBUdO3VYpIzwmc5wy/1yx+dgMgIekURX8rKWKPgmAK06
    czEuLUGKj7CxTsBMQfA4KIhPyVDVM8OKwnHMsfdGK1LWLwgIE1EPVCnVia3IwqlcUrK9Z0
    E4bnJrL91PQNu8srNB7yeDTIKhYauCBfnP2TCocqLlS4eGsxpVBHglrgB6+g
X-ME-Proxy: <xmx:eyMSax4WZLOiyKMl2iPNGmchIQXYg65OTDUHCMJf5UkUBmr41iwg8w>
    <xmx:eyMSa70csUhyX6h5_p53UMvyIuu7JoXhp7Eo5e3CmEACxbcH45UsTA>
    <xmx:eyMSa0EoYOx7J5ObbBNdmpaRCyCF7q5cdkefyx6KqrpUZISao3fPpw>
    <xmx:eyMSaygYRqucqnkiev8n7fmzFJ0yUT8-Nw_vO3UE7BWxGgCwzmDkFw>
    <xmx:eyMSa10X9dk4aDiHumWoXOkGdblrblVRXyQHoEU1jeZZrS3Yu3W6Af72>
Feedback-ID: ibe194615:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 21:20:42 -0500 (EST)
From: Mark Pearson <mpearson-lenovo@squebb.ca>
To: mpearson-lenovo@squebb.ca
Cc: derekjohn.clark@gmail.com,
	i@rong.moe,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 02/13] platform/x86: lenovo: think-lmi: Clean up attributes if not added to list
Date: Thu,  3 Dec 2026 21:20:11 -0500
Message-ID: <20261204022032.3074618-3-mpearson-lenovo@squebb.ca>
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

If we fail to add an attribute to the attribute_kset list then it will not
get freed during the subsequent kobject_put.
Make sure to free resources before going ahead with the rest of the
cleanup.

Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/think-lmi.c | 87 ++++++++++++++++++-------
 1 file changed, 65 insertions(+), 22 deletions(-)

diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x86/lenovo/think-lmi.c
index c060a0a360ca..63ea212b4bda 100644
--- a/drivers/platform/x86/lenovo/think-lmi.c
+++ b/drivers/platform/x86/lenovo/think-lmi.c
@@ -1444,6 +1444,16 @@ static ssize_t debug_cmd_store(struct kobject *kobj, struct kobj_attribute *attr
 static struct kobj_attribute debug_cmd = __ATTR_WO(debug_cmd);
 
 /* ---- Initialisation --------------------------------------------------------- */
+/* Utility function to free record when not in the attribute_kset list */
+static void tlmi_free_attr_record(int i)
+{
+	kfree(tlmi_priv.setting[i]->name);
+	kfree(tlmi_priv.setting[i]->display_name);
+	kfree(tlmi_priv.setting[i]->possible_values);
+	kfree(tlmi_priv.setting[i]);
+	tlmi_priv.setting[i] = NULL;
+}
+
 static void tlmi_release_attr(void)
 {
 	struct kobject *pos, *n;
@@ -1461,8 +1471,10 @@ static void tlmi_release_attr(void)
 	kset_unregister(tlmi_priv.attribute_kset);
 
 	/* Free up any saved signatures */
-	kfree(tlmi_priv.pwd_admin->signature);
-	kfree(tlmi_priv.pwd_admin->save_signature);
+	if (tlmi_priv.pwd_admin) {
+		kfree(tlmi_priv.pwd_admin->signature);
+		kfree(tlmi_priv.pwd_admin->save_signature);
+	}
 	if (tlmi_priv.pwd_system) {
 		kfree(tlmi_priv.pwd_system->signature);
 		kfree(tlmi_priv.pwd_system->save_signature);
@@ -1495,8 +1507,9 @@ static int tlmi_validate_setting_name(struct kset *attribute_kset, char *name)
 
 static int tlmi_sysfs_init(void)
 {
-	int i, ret;
+	int i, ret = 0, auth_ret = 0;
 
+	guard(mutex)(&tlmi_mutex);
 	tlmi_priv.class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
 			NULL, "%s", "thinklmi");
 	if (IS_ERR(tlmi_priv.class_dev)) {
@@ -1524,14 +1537,15 @@ static int tlmi_sysfs_init(void)
 		if (!tlmi_priv.setting[i])
 			continue;
 
+		if (ret) { /* We had a critical failure. Just clean up */
+			tlmi_free_attr_record(i);
+			continue;
+		}
+
 		/* check for duplicate or reserved values */
 		if (tlmi_validate_setting_name(tlmi_priv.attribute_kset,
 					       tlmi_priv.setting[i]->display_name) < 0) {
-			kfree(tlmi_priv.setting[i]->name);
-			kfree(tlmi_priv.setting[i]->display_name);
-			kfree(tlmi_priv.setting[i]->possible_values);
-			kfree(tlmi_priv.setting[i]);
-			tlmi_priv.setting[i] = NULL;
+			tlmi_free_attr_record(i);
 			continue;
 		}
 
@@ -1539,9 +1553,14 @@ static int tlmi_sysfs_init(void)
 		tlmi_priv.setting[i]->kobj.kset = tlmi_priv.attribute_kset;
 		ret = kobject_init_and_add(&tlmi_priv.setting[i]->kobj, &tlmi_attr_setting_ktype,
 					   NULL, "%s", tlmi_priv.setting[i]->display_name);
-		if (ret)
-			goto fail_create_attr;
+		if (ret) {
+			kobject_put(&tlmi_priv.setting[i]->kobj);
+			continue; /* use loop to clear remaining items */
+		}
 	}
+	/* Check if we had an error during the attribute creations */
+	if (ret)
+		goto fail_create_attr;
 
 	ret = sysfs_create_file(&tlmi_priv.attribute_kset->kobj, &pending_reboot.attr);
 	if (ret)
@@ -1561,39 +1580,63 @@ static int tlmi_sysfs_init(void)
 	tlmi_priv.pwd_admin->kobj.kset = tlmi_priv.authentication_kset;
 	ret = kobject_init_and_add(&tlmi_priv.pwd_admin->kobj, &tlmi_pwd_setting_ktype,
 				   NULL, "%s", "Admin");
-	if (ret)
-		goto fail_create_attr;
-
+	if (ret) {
+		kobject_put(&tlmi_priv.pwd_admin->kobj);
+		tlmi_priv.pwd_admin = NULL;
+		auth_ret = ret;
+	}
 	tlmi_priv.pwd_power->kobj.kset = tlmi_priv.authentication_kset;
 	ret = kobject_init_and_add(&tlmi_priv.pwd_power->kobj, &tlmi_pwd_setting_ktype,
 				   NULL, "%s", "Power-on");
-	if (ret)
-		goto fail_create_attr;
+	if (ret) {
+		kobject_put(&tlmi_priv.pwd_power->kobj);
+		tlmi_priv.pwd_power = NULL;
+		auth_ret = ret;
+	}
 
 	if (tlmi_priv.opcode_support) {
 		tlmi_priv.pwd_system->kobj.kset = tlmi_priv.authentication_kset;
 		ret = kobject_init_and_add(&tlmi_priv.pwd_system->kobj, &tlmi_pwd_setting_ktype,
 					   NULL, "%s", "System");
-		if (ret)
-			goto fail_create_attr;
+		if (ret) {
+			kobject_put(&tlmi_priv.pwd_system->kobj);
+			tlmi_priv.pwd_system = NULL;
+			auth_ret = ret;
+		}
 
 		tlmi_priv.pwd_hdd->kobj.kset = tlmi_priv.authentication_kset;
 		ret = kobject_init_and_add(&tlmi_priv.pwd_hdd->kobj, &tlmi_pwd_setting_ktype,
 					   NULL, "%s", "HDD");
-		if (ret)
-			goto fail_create_attr;
+		if (ret) {
+			kobject_put(&tlmi_priv.pwd_hdd->kobj);
+			tlmi_priv.pwd_hdd = NULL;
+			auth_ret = ret;
+		}
 
 		tlmi_priv.pwd_nvme->kobj.kset = tlmi_priv.authentication_kset;
 		ret = kobject_init_and_add(&tlmi_priv.pwd_nvme->kobj, &tlmi_pwd_setting_ktype,
 					   NULL, "%s", "NVMe");
-		if (ret)
-			goto fail_create_attr;
+		if (ret) {
+			kobject_put(&tlmi_priv.pwd_nvme->kobj);
+			tlmi_priv.pwd_nvme = NULL;
+			auth_ret = ret;
+		}
+	}
+	/* If one of the auth entries fail, we'd best go and clean up */
+	if (auth_ret) {
+		ret = auth_ret;
+		goto fail_create_attr;
 	}
-
 	return ret;
 
 fail_create_attr:
+	/* Release any kobject items */
 	tlmi_release_attr();
+	kfree(tlmi_priv.pwd_admin);
+	kfree(tlmi_priv.pwd_power);
+	kfree(tlmi_priv.pwd_system);
+	kfree(tlmi_priv.pwd_hdd);
+	kfree(tlmi_priv.pwd_nvme);
 fail_device_created:
 	device_unregister(tlmi_priv.class_dev);
 fail_class_created:
-- 
2.43.0

