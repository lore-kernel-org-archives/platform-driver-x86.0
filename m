Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650171;
	b=2GRCOwiajYEqayrPeVXzyfsnTtLdIRGjC9Cbht4Cx6mEeCln7YN6sthLt6DPLZKJyOZv
	 7BEhNlbNsX4V8ZolI58S5KnQBxynckT2GqDE+7k8DTDTFvyAQVjXo6RlreRAN7pdZArSn
	 P6V9nfYLmBQT1dbo8/8/l35PJMn+M4OsN83FAp2EObT+cM3P3FAjkj1aGdL01f1WXae6n
	 btSIPtw9UpSs8Momt47tmjeVbNBrc6m5IKRw+zBeauWUrtSpm92beNZCl1ZxaOnzuktx7
	 IPGefaVYx1aztd6I+Ybp/vN329hDYCWptprTbmJPIOkNVogqz/ZrQidIFXHVwRovyIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650171;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=kb/5+s4T6EWzY2ZMmJqTaXMS8a3afsnjhcGPA67kF1c=;
	b=A27mF12lo/Mvf9cMgRNHxAuwesLioRF/ZqxB9G3KD/jAIFw6gdnpUWdZdagj1zwR9maT
	 NJtYsv6WKGcmu3aioqBhH3056geI2axGCP1mUYM2382IGYtlSGbgBao0v95L8T4CW1i8T
	 m8vy9t8/Eq2hV4iZJlh9c8EYFq1t5d7vQ6l1Foqp6PFtRBIw2+XrPAeOiYh4EUpJ6A5tC
	 zQDhRvowRN/7SsW6cs2lBAvFT314bEXWYgdm/+3cjqL+nPxPRMVzrJORE1IxYNK3kFBj5
	 LltawxQ9RnomkGNaGPXe7mOTNOiUrz1HPAEcam5Kn+w0d3lDEJUSCU+XH2vGdaP2WeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b="pC/d/wXe";
	arc=none smtp.remote-ip=57.103.91.42
Received: from outbound.ci.icloud.com (ci-2001e-snip4-10.eps.apple.com [57.103.91.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0AA606A68E
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0AA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=pC/d/wXe
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-8 (Postfix) with ESMTPS id 4A57918002B3;
	Wed, 30 Dec 2026 17:02:50 +0000 (UTC)
X-ICL-RepId: 01a2c7e7-8bb8-7df5-bc4d-f06e5bee1d5d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798650170; x=1830186170; bh=kb/5+s4T6EWzY2ZMmJqTaXMS8a3afsnjhcGPA67kF1c=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=pC/d/wXeElyNTMlspzwY2zL3VzGUj0HN6RCjWUAi7TdXplzmC1tI6cHEc67wSQHxLUPYb8y3l3pYxVIjXpekkJNrmHnBq6HtFYNN/7IiiyNTvA50PAJMgOZsoZlMKMwancwZ2ywFQA+DzcfOY9Ii6JDod4hTmDZOWI25zi2Jh6U+cIt5MW1g54OyMfpXvh5uryLlujQzhyDmxRyytOxJu7aWmL2cpIWT2UhZ2vTQD8FFYZgAYyrJXhmTSZ8TNkReQR3htn/i640uMIoiuoWPzlmgRkDdqIIoDGtbc/9sf1E3GfSOfSpJeH+YitNlLbU/YPidZB7znewBiwz9fXcT0Q==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-8 (Postfix) with ESMTPSA id C13B618000A7;
	Wed, 30 Dec 2026 17:02:47 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 1/5] platform/x86: hp-bioscfg: Skip unparseable enumeration elements
Date: Wed, 30 Dec 2026 22:32:28 +0530
Message-ID: <20261230170232.8405-2-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230170232.8405-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230170232.8405-1-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2pHH234gxMXL
 zta+cDXD4wn+KFUZ9Avcem6GRadAuauObI+iBviAX68ZoIjkLMFKPuS/c4t5cKKjhg4JkaIK5OW
 I3IlkRJKco+T8oYnmrhxAs4uZoXNNDGHxl/zsV9Ab1RNtddB8EYBEP03ygcl+BAOGT6ywnUX614
 uDNQRD4gybSH9NSO2encyxCeVtgsatJqsrPlgjPN+134KupfWDmUzIVHX/JNwPaWvUL9YS0ZsYn
 MLh8Q1qPS1W29adCODnbugcRKyhnKA2UhKO+X1Je1MHpvnU59VcvvzPDE89wcDs5F/hQx5RHU7p
 kndR+lbVAoVsvC1CqYZ0oHPR1ZAZyJtaZ5C78p6LF4gIfbmBuGHJCsCfoYSnSQ=
X-Authority-Info-Out: v=2.4 cv=MbL5KJ/f c=1 sm=1 tr=0 ts=6b35393a
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=xjfidZ8fO6b9a0a6N_f6:22 a=pGLkceISAAAA:8 a=SUtkaYZUAAAA:8
 a=vHGXpFcy9dIMDY-HiycA:9 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX4gd/3iYh+Etq
 j5yD6YJyjNNW6FackbKkuKvZHNMGswSFxxZyT0ECVEwkgJM/5+8uNeIRNcLbDyeBX3/eoE/uWFx
 2g75V9qh2sCum+yML+TGDf51XVQCyI8=
X-Proofpoint-GUID: UFuMgC_B7ySfh1367fzPxnQiaGAK_ZLb
X-Proofpoint-ORIG-GUID: UFuMgC_B7ySfh1367fzPxnQiaGAK_ZLb
X-JNJ: AAAAAAAB+8vem98I3NmQMZ27UR5y4RxGYt/tXBU+P6hd4dfHEyLEXFhRS76ZCbF7JHsi8J
 /p+sxxZAo2IFF2+0eSyopaAETeFK73+ecyuN5amHpO14BS43PoLvBpZnv2wP6hH0Md7yUL
 Y0XwBDJSSF5/V03rD2YNvhAHFeSuggrbN24LQfus/YCgYexSL4JUxNXFJzxuOmnjdiETMC
 axPXGDwqfuy/kw3PsbLp/OBqyx8Kp8HuWJ46dbM7gSGrhyzRlUPPRrp5pVfgA1w2Khm+1F
 cBdu8g5AoQllyTOlv5XRpWzNwxKlvxqB4xJLRA5i0RqerAlPaeCrOsU+yyUczvlAc6pRjP
 B7izLxiaFWxmYf+jBrAGNIbVSKtXTgZNK7OflgyEXgSAKCvX8rA+A+zUPpzBKcalNXuHhJ
 ogDIlBPA+0/WNCW2Vzxvmp8Q+E8zroeJTB2FUTXwCACuvTGVigj3mqKlwZtAqs0CsACPZI
 XvqDoMrv/Y2Ok5kdR5OObdLDNoM2zMMrLuyZTLCnXPMoAMjBCHsGt4ajv6uqB36eUtDRvw
 Wbfhtxz5vG+MT5fKxRuSVOh3kXz1etzntVcm7Nmm4fYk7zKlm/iG7jMRkKh1KIbYYdPFMJ
 mXnhJquwv5CD69N54HWNh5ASZOYJS4/xqFaCTi7EBnfDC9bKRBslh+yNyaRl4l4g6gHvjA
 XW5SIldL9OPt4wOjPc8nSoaMhgKhjx1sYwbWKRDF+ic4f89tJ9JwZee5FADesiKpvfQ2Ku
 eMQMW7dPzsBhVNeMo3WSomftGnTxNpDTvcZjRwrCaLx3x5upGfqzgjylXf9+5W22jvnGMa
 2ZmtSRewCA==

Enumeration packages from HP firmware can contain empty or malformed
strings in optional fields. For example, unused possible-value slots are
returned as zero-length strings once ACPICA accepts the firmware's
zero-length CreateField calls, and hp_convert_hexstr_to_str() rejects
zero-length input.

The enumeration parser currently aborts the whole package on the first
failed conversion, and its string guard compares element indices even
when a zero prerequisites_size shifts the semantic element position.
Compare eloc instead of elem, skip unparseable entries, and compact the
valid possible values while storing their real count. Propagate -ENOMEM
from the conversion instead of treating it as a malformed entry. This
also prevents sysfs from exposing empty possible values and
validate_enumeration_input() from accepting empty writes.

Fixes: 6b2770bfd6f9 ("platform/x86: hp-bioscfg: enum-attributes")
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 .../x86/hp/hp-bioscfg/enum-attributes.c       | 38 +++++++++++++------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index cc18cd7..158b78d 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
@@ -130,6 +130,7 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 	char *str_value = NULL;
 	int value_len;
 	u32 size = 0;
+	u32 out_values = 0;
 	u32 int_value = 0;
 	int elem = 0;
 	int pos_values;
@@ -144,12 +145,17 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
 		switch (enum_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (PREREQUISITES != elem && ENUM_POSSIBLE_VALUES != elem) {
+			if (eloc != PREREQUISITES && eloc != ENUM_POSSIBLE_VALUES) {
 				ret = hp_convert_hexstr_to_str(enum_obj[elem].string.pointer,
 							       enum_obj[elem].string.length,
 							       &str_value, &value_len);
-				if (ret)
-					return -EINVAL;
+				if (ret) {
+					kfree(str_value);
+					str_value = NULL;
+					if (ret == -ENOMEM)
+						return ret;
+					continue;
+				}
 			}
 			break;
 		case ACPI_TYPE_INTEGER:
@@ -211,31 +217,39 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
 		case ENUM_POSSIBLE_VALUES:
 			size = enum_data->possible_values_size;
+			out_values = 0;
 
 			for (pos_values = 0; pos_values < size && pos_values < MAX_VALUES_SIZE;
 			     pos_values++) {
 				if (elem + pos_values >= enum_obj_count) {
 					pr_err("Error enum-objects package is too small\n");
+					enum_data->possible_values_size = out_values;
 					return -EINVAL;
 				}
 
 				ret = hp_convert_hexstr_to_str(enum_obj[elem + pos_values].string.pointer,
 							       enum_obj[elem + pos_values].string.length,
 							       &str_value, &value_len);
+				if (ret) {
+					kfree(str_value);
+					str_value = NULL;
+					if (ret == -ENOMEM) {
+						enum_data->possible_values_size = out_values;
+						return ret;
+					}
+					continue;
+				}
 
-				if (ret)
-					return -EINVAL;
-
-				/*
-				 * ignore strings when possible values size
-				 * is greater than MAX_VALUES_SIZE
-				 */
-				if (size < MAX_VALUES_SIZE)
-					strscpy(enum_data->possible_values[pos_values], str_value);
+				if (str_value && str_value[0]) {
+					strscpy(enum_data->possible_values[out_values],
+						str_value);
+					out_values++;
+				}
 
 				kfree(str_value);
 				str_value = NULL;
 			}
+			enum_data->possible_values_size = out_values;
 			if (size)
 				elem += (size < MAX_VALUES_SIZE ? size : MAX_VALUES_SIZE) - 1;
 			break;
-- 
2.56.1

