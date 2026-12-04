Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350845;
	b=pSF+sxjq4RaDZ9amhaGTRdpZ+CdJLW8ZtTM+JtvwQL1X+kfeloSCvYBEo6zYeJ5SgdxU
	 WhgtsuAmGjQ+G0bZ5vaJru3QIZChbmT4OPEUYy3+WgNFPnk4TPZD560zTTHDK0PFjcurJ
	 Hh2oNaAfueyEGSzxFGD4DknNytsQ6lYoRHvujXp94AEi39lgLPeVZdo1rgCClABiitr+t
	 EhPefynw3Cl9As3+yHY/bin9DcVCdLyEIzXUECggPRRALlbJyipvz/pOVVNbCsXCeLNd/
	 9zkpxYtrWZtDhUy8p6rWHkFkw3DpYrNRawTTycvvJ3gAQ5qSaYlgtfCosxjoibZEIvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350845;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/sUzX9nmUg4ph7GfK1NVocafADUyu1XRzTet6PehDDo=;
	b=UH+g71o+8FHIbrmrgvZ+MmKbglJXV+7jtwOy+HBbuzbwcqaeQ58Jh4/WYhO9n7bZJyIn
	 hK5ckzngUvq9L1ZO8AXGCsmHoUCTHSvN75A5+4NJAzQjF9gA6d0EjxR0MI2LZqnb/5hNS
	 olYwHzUp0cYjdS7BcTccUCMW2vW1aCGT6t9eHAu8sUwCAR8c/CQamTw2h9Fe39VV9PvZM
	 iBGogLnxyZOHd9mdTlsSRuIQqJGzOVv/ocw8KYBckgxEBvQ6mcQC6+JPeSlmr7ePWzuf5
	 BqbseVI5S0Ojyroj6ss7UKTLK++g4emL9KlcRR1BJVtpeBOVf/L/LjxTx0wZ9ByJkbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=mzaqP6zy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=oZwTDsnJ;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8968B606A33B
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 02:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8968B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=mzaqP6zy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=oZwTDsnJ
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id DE744EC01EE
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 21:20:42 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Thu, 03 Dec 2026 21:20:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796350842; x=
	1796437242; bh=/sUzX9nmUg4ph7GfK1NVocafADUyu1XRzTet6PehDDo=; b=m
	zaqP6zyAJHeiywl2MMWXpYI60P6OitCTRpcv8rP4daIFWdWwL2ypz9i8bcqqFz8a
	gpQ1HAPlltpDov+uSgHOWkjL1AMLiFMtGEUMTgs9onr6RFvIlIH7lObBuVYKFpME
	RF8SbSfjE84Rj7mFbVlKZ1u98PtmuwA4rx2f64drNpYnwVVO2+Gecrj+mO8gTeqU
	8V5aqdUEMH+VtIJ8svJ0HrAU4rhhrB2WcB2BRRoOgxiXwcxfWZOsigHEj1QLhCI8
	dTVi6uAUqx6UZ30Qz1YOCfjsdJW3Zg0IMHitr9OzYqiCNPDP/9eXEge/hHOdYrbG
	vxUyYfJ3eGZkxtaJ1Tv0w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796350842; x=1796437242; bh=/
	sUzX9nmUg4ph7GfK1NVocafADUyu1XRzTet6PehDDo=; b=oZwTDsnJryYy7HRWf
	nf2WSwTCrcUC8lxQXbv+4OkjvpyUty9kNyPSWCtHDWYFAmjNYYCmLJUyGAtLHH6b
	WRcYXevLef19yTYmPRxRzISi95UuXXlQepcmp3Ing4pkGMAJzlfY+rbG1gIXdXKQ
	WUcqIqShqd4S/BVlKYw2K2G1s2nTMZbqkn0KtQ2+BLwiNJJ5tYijMFuPq+fKycvL
	R8NjYm/2jQ4ti90wOLveTFRnBgqtH7z9WyvRUpyc2LxC8+xqIWJvsRxt/C3z++j8
	OQqk/xbREpX/+z8fG5GWqomxDAmFN/1/wBJ3/honb076doL+CVZa3VgZHAsfO5qn
	gBWXw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796350842; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:e4Qu0fSaiJj34sRTcGHrfJjpi6wtpodoLcAT3mpt6s5d1vL
	pML8ePca4dlrQQp43MxOSGxz10alBY9dz8oL7JnSU3G18I0nFF8fHv/Dc6wwIC5V
	DczCx15PjVL814Vj3pp3NxqHpa4pf7WCa1osGgg6vxDbbpaEIldJ4Ua9vHSOwnbk
	lqOvB6eHi8JiNXIV1iggsSuHIU7ZeaLs/nboeTcXo2JEhW31uw7XI2tx3UZYnOfW
	8gFdEEXRrnwpo8UbkUCkFTLsnk0D2RpMYdTUFcNnnx1V1my/ZQHVMpBlVyZVNEsU
	Ns16KaV/6Xq3R1JimfM4619v4w+dgLwnPA+CIGw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:p7nAFFnKagOh/EQIrm1M7k6XyrJ1kSb/oX+SOTuRTZY=:HhKjLovlrBmHcfHmCExeBczgErJOr9LsiourmDoArIc=;
X-ME-Sender: <xms:eiMSa64PY9--A1LTgoHfonP-QgMdxaGK7iToLsdAh8gmmSIBqXX18g>
    <xme:eiMSa99g-cc3p2Vs0wu_zRUeeuEic-9MV6pFuAx9YEoBuHCVXO1HuQo3g_a1-RiQh
    Z7SB-iTqDlJ-SeGZer6-k_1un0yysn-E9W1g-sTNSHbmm4NTFs9GO6m>
X-ME-Received: <xmr:eiMSa5X0pFWp5GRKd4w1dwn7e8ksT2N92GXTD2I_qQUGlvBqtH7zSrOLYeTBtZcTe3wJWj6bbROuBeYGtyaq1Kk1TDs>
X-ME-Proxy-Cause: dmFkZTFcxepBDbwXJiGX+tH7WvdqfdTwIUZOowWXvSCko0n3eZnQmF8+APQ8IxtNA8LfeS
    hbCTGE5zBR6Xw7Q3uOYFHVNJT7VRxDqBux5thNm2hFR9ACmPHNFf1pEUuxBTfJbdCWeZHH
    3PMsX+cQ6DRLpggETRxrQe4B7L1yYPTOBbjTTzM/EGm9rlMMHyhupsZpIk6RVhseAu/i6i
    ffuUAX7yi++XycNXtVPLmGsKjyxhao4OxKb+v8FmrEGndalcvI/FG5ziG5ZuTnfIsNi01a
    F5hQ5/QG/PYOrun3VMMTkEHr9jQGJzUE+N9vTKHdqBC6mjEkGdi73tzsXhFc94OVtdjLrO
    uPrDr8MPidIknHN0Mpnxh6FAdWXuPz3N5ZQGLjKC2KirNAgSrfTW8sm2AG51Zo1j+QLu/E
    7R+OfaPNZ6preoUUZSu1/xZCVv2OgVkUIUopgYIrVtWPk/s/u++CzGAProNnGY0w195aSE
    dpUaWtbSyEIwtS1vWIiGoiGQLjmsmN20F7EIP0qWfSZgldUZ4sExjiQi/5ocjEAeWvaNqF
    jqSGl3udHxjoSKhUhNpMMpuHCeO2RQv79iLxCGtAWrXNCpvYiAkNK0NwFr3A9i7epEUtOe
    yDTondpR89wVC9gVHfK/N+QLkS4nl+cWSxhuy+o1si/dDOzPyjEMdGwWuktg
X-ME-Proxy: <xmx:eiMSa4r8vuhJ-dXyF7GaCFTWqsN51ePRCkRAm-eYcDCRZXeWYD721w>
    <xmx:eiMSa7lA-r4mMF03VMXCyfZsfLeX5jiPTaLl7-g33NS2nVgO-VdtAQ>
    <xmx:eiMSa43iKLTArMfx-Qeu83Ce3f4_c-CoxckB3kyQEyeEfKu5F8neaw>
    <xmx:eiMSa4SyLbnoPbCsUm4jvNYH8H1Ie0-_LkFdfDmXOJVzp2JyQ3Wyxg>
    <xmx:eiMSa2v6Z9KVgINyW9kHApF1lPW0RWVZh8XREjy-jAvSp9cxilGKBV0a>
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
Subject: [PATCH 01/13] platform/x86: lenovo: think-lmi: Convert name arrays to pointers
Date: Thu,  3 Dec 2026 21:20:10 -0500
Message-ID: <20261204022032.3074618-2-mpearson-lenovo@squebb.ca>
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

Change the name and display_name properties of the attribute setting
to be allocated instead of static.

Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/think-lmi.c | 24 ++++++++++++++++++++++--
 drivers/platform/x86/lenovo/think-lmi.h |  4 ++--
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x86/lenovo/think-lmi.c
index 2c45c98ec0ec..c060a0a360ca 100644
--- a/drivers/platform/x86/lenovo/think-lmi.c
+++ b/drivers/platform/x86/lenovo/think-lmi.c
@@ -1255,6 +1255,8 @@ static void tlmi_attr_setting_release(struct kobject *kobj)
 {
 	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
 
+	kfree(setting->name);
+	kfree(setting->display_name);
 	kfree(setting->possible_values);
 	kfree(setting);
 }
@@ -1525,6 +1527,8 @@ static int tlmi_sysfs_init(void)
 		/* check for duplicate or reserved values */
 		if (tlmi_validate_setting_name(tlmi_priv.attribute_kset,
 					       tlmi_priv.setting[i]->display_name) < 0) {
+			kfree(tlmi_priv.setting[i]->name);
+			kfree(tlmi_priv.setting[i]->display_name);
 			kfree(tlmi_priv.setting[i]->possible_values);
 			kfree(tlmi_priv.setting[i]);
 			tlmi_priv.setting[i] = NULL;
@@ -1686,10 +1690,24 @@ static int tlmi_analyze(struct wmi_device *wdev)
 		setting->wdev = wdev;
 		setting->index = i;
 
-		strscpy(setting->name, item);
+		setting->name = kstrdup(item, GFP_KERNEL);
+		if (!setting->name) {
+			ret = -ENOMEM;
+			kfree(item);
+			kfree(setting);
+			goto fail_clear_attr;
+		}
+
 		/* It is not allowed to have '/' for file name. Convert it into '\'. */
 		strreplace(item, '/', '\\');
-		strscpy(setting->display_name, item);
+		setting->display_name = kstrdup(item, GFP_KERNEL);
+		if (!setting->display_name) {
+			ret = -ENOMEM;
+			kfree(item);
+			kfree(setting->name);
+			kfree(setting);
+			goto fail_clear_attr;
+		}
 
 		/* If BIOS selections supported, load those */
 		if (tlmi_priv.can_get_bios_selections) {
@@ -1815,6 +1833,8 @@ static int tlmi_analyze(struct wmi_device *wdev)
 fail_clear_attr:
 	for (i = 0; i < TLMI_SETTINGS_COUNT; ++i) {
 		if (tlmi_priv.setting[i]) {
+			kfree(tlmi_priv.setting[i]->name);
+			kfree(tlmi_priv.setting[i]->display_name);
 			kfree(tlmi_priv.setting[i]->possible_values);
 			kfree(tlmi_priv.setting[i]);
 		}
diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x86/lenovo/think-lmi.h
index 017644323d46..8ced29253f40 100644
--- a/drivers/platform/x86/lenovo/think-lmi.h
+++ b/drivers/platform/x86/lenovo/think-lmi.h
@@ -101,8 +101,8 @@ struct tlmi_attr_setting {
 	struct kobject kobj;
 	struct wmi_device *wdev;
 	int index;
-	char name[TLMI_SETTINGS_MAXLEN];
-	char display_name[TLMI_SETTINGS_MAXLEN];
+	char *name;
+	char *display_name;
 	char *possible_values;
 };
 
-- 
2.43.0

