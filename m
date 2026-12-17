Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496882;
	b=cxMZEDEOCSwsD75dVPMOaJG8n6L47E+Nuyd491b4gv325ymaW96Bn9XAkfNw0vI86+NI
	 TlAH9kUdPH8pb85H4bvWzLDOHXg3+QZqW05jy2udx6IwgDP9PFfSkP6NnjsDHlOn21L4D
	 JyzUgdD6hKm64gxPRAgrm+r5DvwBx8qQOhsAAXsj207WGuRjlb/oqQ/AyAvYvjbNxJ3aD
	 xgfaxp7SfcfAxi+EnH26Lup5wPzqPMdjkL2CHfN30kcCCG2aIvLClhPibD4+/oY1Ku4M1
	 K9GqsIsdaksC3dAGkCWzrDEf9ZVTKmAuAdN4zwBtvaO9flIspH8aO2vWeVvtF6pL9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496882;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=RnuElLk/M+DUlVN2/O0K4T3vp88JsqSRcsLMD3mT1YY=;
	b=CwmlqblvzetHm6WoRR3Alr20DMECiusuilOlHUnWP9wZTQvFizOAyfO8FAMxjKgnq10h
	 WSAOXcxMx4yzGgciWkUTAO0SYE6ifCzRY/Nzlr8d+yprOP43eTKP+JZw2Pbj54slfY3uh
	 YO35QGBopeHCah7Z11Uek9z3oXaZY+kdcbsTcetI3mxm7W4IuWfghYw6J5iE5fb+3/Ih0
	 gk9ud0sZCxdvIF5D3wG5LV8wXciUYUbWWC0eaYaL2jM9T7MF8rWL2K3fVZ/AF32BrzaK8
	 xCDH+c+XAKVqRBT/eHVUc/B3g1Z5EVqvSIbZG2D8hZtutpC3RatOpvuYj6ODIa2VQeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b="Y5iU6h9/";
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A13A606A699;
	Thu, 17 Dec 2026 08:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A13A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=Y5iU6h9/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1797496807;
	bh=RnuElLk/M+DUlVN2/O0K4T3vp88JsqSRcsLMD3mT1YY=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Y5iU6h9/lyXSNdhdNKw+zVFwvQp068Le1NZrDqujhgpJ+ZGJEZCgKydkyAf28TNMj
	 VoXSSsA4CjH/yfZcWZ1nFESeiIyn8U+YXUMQQJ1RcXCAdPL9hpUtNlx/A1H08g/f3l
	 LKJb3xsSrlP4TvTF3N/G4c8b1Q5jsMj1+/Lo2hys=
X-QQ-mid: esmtpgz10t1797496800t7dc6f997
X-QQ-Originating-IP: hVo/Qp3+gyq2FoE8wGOuPj/r1w7OwgANk6XWUT7w9y4=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.242])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 16:39:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17546721530166985757
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Cian Ruane <cian.ruane1@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Fritz?= <rf@colorcube.de>
Subject: [PATCH v6 2/6] platform/x86: huawei-wmi: Share Fn Lock encodings between ACPI and WMI
Date: Thu, 17 Dec 2026 16:39:49 +0800
Message-ID: <180DEF969D941205+20261217083953.231837-2-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NOIkHYnr7Vzd9ST9ishI+xG6qXIujbOEt8j+j7S5wTWC4gEEr4xBGJOX
	yZ2as+UEBxbuaC+kNj7d8SjRyb7LkjZcHW5oqY8H4MYEw6NxH0q3XKSwTAY50K3j7L0dreC
	mLgLmmGFQDDxwK0Xat4XigWOw+vnWonlBE+M5MT6fKTeWbhNNtiZ/CZOC80Uq242A5eqflA
	xjhhjuV92c6tyvvDIz/pQ3dWqrGtj0mJq0eZyy8+HjYl5ZI9iVV8OvWUKFOBBXP0KjpKuAY
	J7D7bdgXQtWHQhEm5umY6nq4tqL9c4C7gtUCHDa85FLUZYBvGIGocNYlo81QkD714FU615+
	Yl6H2x9qoCYcWiVUq0vKsrTs+rcVNbrbylp3mzmLCZ4CSrpP/1G8/aJ6rfNfcvZdnjEHH4V
	Sf/zQrmcWwgAax5If7votSWeay7341h7AkBgnKS6BwKH3MbkdcFKU4lR35Tda6B8jl5PM7w
	lsyaiguVJxWNVbzamjIyCanezL/4ZioT3hLb0yUW9UnE9oal0VTIQB6KeBKetwgPqyNXTgx
	awXIcX9Cp5LGTqtnWSFoMMgGqqtO7AQmk60PeyWSKzPRzbX9Dt8GGj7K3gZSU0vHPe4ppiS
	JqKj3dPKydzMVJVhX8hu+Eg7IeuBI59SoXy4f7dXJJ8F82C+qBZg8fhk3q2/owoIqmsSzRJ
	mKT81eoOQ5y7VVbgkOzjvskkeJxwvRE32FwKB+BLKuB4hF1BqL8o67azOpQvzoo0QHnh4LK
	kyyIVTbPDXjGtsZ/8fuUEfHsD2MdL79cvtiut/GGR9PJISX798C6bDoyzlhbpJy+U5W+RLP
	WDNJIw19lrmkCx+REnXIj/cZxic70FGORlYy2K1sw2PUibTkNTgLRMQpT6z+v8WPiGSZFMJ
	3JGN5OAXh1Ed84XvIBQj7abBPbuoG5RHNwQUpgLCbJnz25wz9iFtqF95ul/jxiFFP2pq2/H
	VImAwjEWqzWX+fWEAU5ZF3FJ0XV92tTu5WMJ+olLQms2yaMgG3YZUiJnEC0PyQRHjmzNAXF
	YwfmDlSd6L/PQflf5GgsMQDeafDf0=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

Both interfaces encode off as 1 and on as 2. Give the values common
names and use them when building the WMI argument instead of adding
one to the sysfs value. The store path already accepts only 0 or 1.

Leave the two read paths alone here. The WMI fallback also accepts
leading zero padding, unlike the ACPI method.

OpenAI Codex helped with the code, changelog and QEMU tests.

Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/huawei-wmi.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 984790204..7354ed285 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -709,8 +709,8 @@ static void huawei_wmi_battery_exit(struct device *dev)
 /* Fn lock */
 
 /* GFRS byte[1] / SFRS byte[2] (FRSR) fn-lock state values */
-#define FN_LOCK_ACPI_OFF	1
-#define FN_LOCK_ACPI_ON		2
+#define FN_LOCK_OFF		1
+#define FN_LOCK_ON		2
 #define FN_LOCK_ACPI_STAT_OK	0
 
 /*
@@ -720,13 +720,13 @@ static void huawei_wmi_battery_exit(struct device *dev)
  *
  * GFRS response buffer layout:
  *   byte[0] = STAT (FN_LOCK_ACPI_STAT_OK = success)
- *   byte[1] = FN_LOCK_ACPI_OFF (fn-lock off) or FN_LOCK_ACPI_ON (fn-lock on)
+ *   byte[1] = FN_LOCK_OFF (fn-lock off) or FN_LOCK_ON (fn-lock on)
  *
  * SFRS argument layout (CreateByteField(Arg0, 0x02, FRSR)):
  *   Value is read from byte[2] of the integer argument, so it must be
  *   passed as (value << 16):
- *   (FN_LOCK_ACPI_OFF << 16) = fn-lock off (writes 0x55 to EC 0x6C)
- *   (FN_LOCK_ACPI_ON  << 16) = fn-lock on  (writes 0x5A to EC 0x6C)
+ *   (FN_LOCK_OFF << 16) = fn-lock off (writes 0x55 to EC 0x6C)
+ *   (FN_LOCK_ON  << 16) = fn-lock on  (writes 0x5A to EC 0x6C)
  */
 
 static int huawei_acpi_fn_lock_get(int *on)
@@ -752,11 +752,11 @@ static int huawei_acpi_fn_lock_get(int *on)
 		return -EIO;
 
 	switch (obj->buffer.pointer[1]) {
-	case FN_LOCK_ACPI_OFF:
+	case FN_LOCK_OFF:
 		if (on)
 			*on = 0;
 		break;
-	case FN_LOCK_ACPI_ON:
+	case FN_LOCK_ON:
 		if (on)
 			*on = 1;
 		break;
@@ -776,11 +776,11 @@ static int huawei_acpi_fn_lock_set(int on)
 
 	/*
 	 * SFRS reads byte[2] of its argument via CreateByteField(Arg0, 0x02).
-	 * on=0 → FRSR=FN_LOCK_ACPI_OFF → EC gets 0x55 (fn-lock off)
-	 * on=1 → FRSR=FN_LOCK_ACPI_ON  → EC gets 0x5A (fn-lock on)
+	 * on=0 → FRSR=FN_LOCK_OFF → EC gets 0x55 (fn-lock off)
+	 * on=1 → FRSR=FN_LOCK_ON  → EC gets 0x5A (fn-lock on)
 	 */
 	acpi_arg.type = ACPI_TYPE_INTEGER;
-	acpi_arg.integer.value = (on ? FN_LOCK_ACPI_ON : FN_LOCK_ACPI_OFF) << 16;
+	acpi_arg.integer.value = (on ? FN_LOCK_ON : FN_LOCK_OFF) << 16;
 
 	status = acpi_evaluate_object(NULL, "\\SFRS", &arg_list, &output);
 	if (ACPI_FAILURE(status))
@@ -830,7 +830,7 @@ static int huawei_wmi_fn_lock_set(int on)
 
 	/* WMI fallback */
 	arg.cmd = FN_LOCK_SET;
-	arg.args[2] = on + 1; // 0 undefined, 1 off, 2 on.
+	arg.args[2] = on ? FN_LOCK_ON : FN_LOCK_OFF;
 
 	return huawei_wmi_cmd(arg.cmd, NULL, 0);
 }
-- 
2.55.0

