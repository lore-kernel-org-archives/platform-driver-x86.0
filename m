Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653249;
	b=bGf3SsyXIfr7vx+w7gLJFm3Pc+OGion8Awm3/seFhaGUrF/xTyIpmfOV2nXkUR6E73cd
	 TXKQGh1s9us6CXMX4NT06lvkfRgXkqIcaKabgZXTWGfhHTHPLCy/DNuOxilPpzAP2rKFE
	 eioWIgYNhUALb4d0KSuW3BA2mHqmPUyI1QV0RuN91g5VB3/RYknOLMajl+bsrzdKTeZKe
	 yVxIrxw5hQe25+zCPK5P8JXfjIkObcygLk/fcMiHKV9kN/3kAa3tT3gAFGRTvQ+LwjrBA
	 PzW80NoEqe0hn5kzsZBDsQTYPEWG7xBlCYS5S2MKl7yNn+hPmZw9aH5fRLQFKgadzww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653249;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=kb/5+s4T6EWzY2ZMmJqTaXMS8a3afsnjhcGPA67kF1c=;
	b=dc/aUgWxpGjbc5Xt8xGtVEyuhQpEkv0HfdFhVbQ8jDk2l2+tmnLDlUrVEDinRpgxwIGj
	 IqxAxWTlZ1RYUHi9pYPHjc7TjTnuqT27wFpFs/ovDWM4AjuDGnzqTjVFIfEIrKcs3S/FR
	 umSvgcll5XMl2o0YsOTHJpEVMFrigu5XGVlrgeChyKFrSzYa1kjDE2zyg02jt17UT2nmI
	 GRT+34IpJQuWXRiFToqnIk3nm+pB0tOW+xwRb4oyfHw/wEKNZQXUtff/617+EOIp3VVn9
	 xugEOmgxa5zKMnN/6c04EGODHHmePTrg0nWiF68Q7g0u3RKGvTuHwPLlhQUE83s9byQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=dXP4yRMx;
	arc=none smtp.remote-ip=57.103.89.155
Received: from outbound.ci.icloud.com (ci-2005c-snip4-4.eps.apple.com [57.103.89.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12937606A695
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12937606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=dXP4yRMx
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPS id 1F5E91801C47;
	Wed, 30 Dec 2026 17:54:05 +0000 (UTC)
X-ICL-RepId: 01a2c816-7a61-7a39-969d-abfc63fcfa4f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798653248; x=1830189248; bh=kb/5+s4T6EWzY2ZMmJqTaXMS8a3afsnjhcGPA67kF1c=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=dXP4yRMxfi+6fRn+2ZnwDT5lVT2hXsRWVqY+Uia6Pil3fuzILdV+ds7cPG6GUPQG079SZ52ObagrM/AjwdYs4riPKe2fObl75zLEF+HR51zYtY4pZpzAVK9Z6s8/DQldcGa20Zl5nDBM1eTuz42cMFRy9PX/ZjarQtig9Fm0ZezbRzCo3cAvvfYrZEj5B5IQ1fV9DNNevukOPP9NSyJlp8mjW2w7GfEievBnsHaEOXoAWd/dwtamKncsSMXyHgMGLacJOzZKhumcGp1eZaYqW08O/d2YopE3W2mKxv1t99zhkQcZyiqVNJmhhkhGTWPD2O3wme90/IwhZxqI7Xjsgg==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPSA id DD057180045C;
	Wed, 30 Dec 2026 17:54:02 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 1/7] platform/x86: hp-bioscfg: Skip unparseable enumeration elements
Date: Wed, 30 Dec 2026 23:23:41 +0530
Message-ID: <20261230175347.19935-2-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230175347.19935-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230175347.19935-1-me@ciderboi.xyz>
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
X-Authority-Info-Out: v=2.4 cv=A5v5rKWG c=1 sm=1 tr=0 ts=6b35453e
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22
 a=rTYalSTkCNLXJ8AnNgZk:22 a=pGLkceISAAAA:8 a=SUtkaYZUAAAA:8
 a=vHGXpFcy9dIMDY-HiycA:9 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX+hdXvJF1uoco
 EoT1KnRUTMLcUwy+FIJ/l7dOyv+tEF7viaF5a3RqBR99Swp+vds9BE08yYFU5wyKcX4HYqNCUog
 UHnTg86Or6F5ig7/Un4XBmlvNvlf7Kw7f4/fdLXfloEMhpoVwgdPpzOaRep3v532lDxplLxh7rO
 d5GFt86Hz+xdbxUoOK+NQo2vYr8JFpf5ghdRhF3ptHI75vGt8yIJs+rvdMFtjTGobCIvWOrOnX4
 X6ugycO5tgnwZ+NfuGS4okcfHqy7M7qSZtQtbGlDSzhlA0hNMbFE266nTnwG3CA5YillzPSVAeq
 XdA1ShG2wwOiIn0h96Q13LEzOpkBdt88CVCaIopQIy3E32iI6lWwU4CA+wWwz0=
X-Proofpoint-GUID: NhlziSBDMIlGoF4U6bcIBEVFmGWfXihN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX3iTL4YNFrbz4
 GhNBcapAoshHZB2QXIDcOr1Vqhulf698rr1uLOpeQX2BuTX7YkBq5fIKiuotSmJTVnSTeiI2XM3
 Cqze8AQRo8m9B+GK8yFlObV6OLv0UxM=
X-Proofpoint-ORIG-GUID: NhlziSBDMIlGoF4U6bcIBEVFmGWfXihN
X-JNJ: AAAAAAABMQBSTY/08rexkHE8OGtYMV0jqouaHPCX9nuhGGT1seOvMxFRpWO0ac7tu/z4vT
 SJYbcK18Wuzmw0nm1VwMzjsPQtLNFAX+oJfXs2i/NGa2LzIsTgzjnwf0CawWAcLTVHzAB1
 UOBftOtzm3SrAQJFhP3bZSbL2Jj8D4A0CkyGcPQ3thb9/ePGjmT8/inO4E1CfXT8EeNcOp
 tU+r7y96N/tk2uHEkk+0e7OWlp+h2D1Xvq5VdqXthIdf9h+HjifCh8oaoPpFqKFt0G2pov
 kv03+pEvpqPxboZo6SX65gqR8FKciOD3JA65S8MMDvu11ncPUytiHCu6iJ7+JeHJMxUoPQ
 E4n6btw856FNaqx8qIN8/97VpKD8wSKfUPdTSwOgFUgkTmWxXo855WZaoY3VPi1lsMaAE1
 kq67R79wYm02R08/MmF5AZf8IvflmPdsEAFGklHu6ZlwCiJOoiart9795b8bM7zQus/D2p
 ZbGDHu+HyBoMIQF0iN4oVcM0bSUMue1xa9P3hKz+dN/6saq8VTMo6ew9GH7wpIqpdW+Tei
 8nmVcqtdlkJyCk3wM7xfEFcHFsRuHJpoC0FXNs402iscLJa3Y4nmtoaIoCvAkc9bM+0lco
 2/kSCxRmJ1AbrmP76sC0dvjYsmUeGXxHhkPpFiJqGgY8o1uNXLE3Rurdnj2ax93ju9dj6O
 EulgB3wj0fwfvDxizR5N4dXenNVICDkWbcOkgFvA7W6rObov225NeAMo5hCyH/53HitX4I
 FzcPcREm/+4KtPMItaeUq8NWS0RCbBLSQMd1V4Gqo2s4DgH+9V1Bzh2DNiIY5eAi6I+Qv2
 e67+peSoyC1nZQ==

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

