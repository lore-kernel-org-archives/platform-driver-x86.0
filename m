Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652003;
	b=5PpS6J6OBYhRRsUlr/XH/dGxhmWwtfifSrr341IM6Fa9pkxuyk7LxOIiXKJbZPqGDmCG
	 kdB8I5y9O5D7sDzWyX0JpVp1gsOoezFX569tfLuztmVHpGl2NpqFQrNYSmZLldQzZYZj6
	 k8PZ8mgg6onrxmXr5dOIzyX6EeZkLaMXAx149R7KI2EAtgShQlrh3WipHcpLSQg+7hJOr
	 wgTgQXLv/m6iUTcq6L9+Rz/AsUcVpN6SQ/4byO9ZsTSlKEmprp/8zsT7jsHYym974zrD2
	 A6y9moSiAqi4cXUg+/kKdnXbyf6615nayoCeRrDDsEk+WQPaYPy/Bq/lgAk2i+gwp4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652003;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=kb/5+s4T6EWzY2ZMmJqTaXMS8a3afsnjhcGPA67kF1c=;
	b=zxBJjIu8uVWosEKHgPgXPmdp+6djfhzJ4Tk2k08Ny/SWVwFM11ye2FDUxUVOddTPFf41
	 xxF9KMjWMVAq8O07VtFJ2cwmU1Ixca1gusqh9F1JM4oaz4y+Ua/Q8/4ZsQcP+DKg9gWkp
	 bt/85HYELw1naosJEiO+4Qpmn3HFvuajkPQNhIortSi03mNmDbPJ/bJ4nEvOPH+YjAlvx
	 /Fr96TUNbt5nTTvmH4XSjlKVCxRqVVQNdAIRsVbM52WvCIH4wti5KlvmzfLm9qU085bOO
	 S8uUFhyr98y99VrgJznC946tphb36nyf1NrzoF+L/zqznqowvH5YhRyf5uyFILeAVPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=YlK29Sd6;
	arc=none smtp.remote-ip=57.103.91.116
Received: from outbound.ci.icloud.com (ci-2001l-snip4-3.eps.apple.com [57.103.91.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80572606A685
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80572606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=YlK29Sd6
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPS id 65AB51802EB9;
	Wed, 30 Dec 2026 17:33:19 +0000 (UTC)
X-ICL-RepId: 01a2c803-7475-7ff8-b169-aa3ba6697c4c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798652001; x=1830188001; bh=kb/5+s4T6EWzY2ZMmJqTaXMS8a3afsnjhcGPA67kF1c=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=YlK29Sd6QneK8FOFvbb5rL6LSI+3Q+9YnaeUqDJxVcDjNlp8M87ZSVaG/Dx7OqIGIFxLV3voCoeILQLBMezdzoih6d2sbQvvVCEl2rIP7vXlfa3aPiGZsk0FsT5QShzhgXnD/pQbI0ihDDeRwuwcaOP7Vgyq/gRAENXuUEJUeZxNK8t9vl5gc7CPry8Hlc4P5vpLd9ObAXP0rhS4KSXbxvuiUPfoFDL2ie91WRvIRAyeUDfILQVVGX65dvmUPoIWisAd263sQ4p61sBBF0w5bdbN8thQ6jPuhUGtRkZ54O1gOqivRyFUKeWxnKsxc0+LQVQANdoOmYOWtBiDKAyEcg==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPSA id 767A31800C92;
	Wed, 30 Dec 2026 17:33:16 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 1/7] platform/x86: hp-bioscfg: Skip unparseable enumeration elements
Date: Wed, 30 Dec 2026 23:02:55 +0530
Message-ID: <20261230173301.16686-2-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230173301.16686-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230173301.16686-1-me@ciderboi.xyz>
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
X-Proofpoint-ORIG-GUID: WAe9Sf94iJCyWOM1Xnnc3kDWDEWDqJ4Z
X-Proofpoint-GUID: WAe9Sf94iJCyWOM1Xnnc3kDWDEWDqJ4Z
X-Authority-Info-Out: v=2.4 cv=HqHjiETS c=1 sm=1 tr=0 ts=6b354060
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=th0q2FIQvm5gKUiVmdG8:22 a=pGLkceISAAAA:8 a=SUtkaYZUAAAA:8
 a=vHGXpFcy9dIMDY-HiycA:9 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX4YlzrrRjQ4Mb
 TQ9QXADkEUqK9hec9bhsKBeNaHiRc84ikjcD+5t0W2EkJt7MLbv5pIQcs9QYDUfBUl64leBakxg
 0D131pNE61NbtVWVXusg4JRGK97yFraFRZH3IpIZVP/EfAh4UCEJQm8fKQS8IRFZmzk+ttA5K82
 w5GBDSHltRWBBbK/82nuoPQQ/BMlFZJGO5zY0i1C+EKnXX3Gd7U/ROrHsb/ADq7geIhxwZTiplK
 vU9eu/RLZXuEDjJXGj+TjFq47dJyEB9ettRLe+pBMT3H75YNsFfju38QvrXoUKxHWDhRvgifCRi
 syv9NxXuOOHSJYIuHoIHjeQIgE+sq/SaBqXWtn+7/AyfrNhyRRy9rwBScBSYNo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX70dFzTgqzXeM
 +BY1zjSP9fwU5pGzeC5BOHem7/HTR2Z7GJPu7V8DQ+Qk8T1FGjuE732pGjItiCuddXCkf4A2WJp
 /mLYr5uyLF1A5X1NtpGGBz4pAKwJhyo=
X-JNJ: AAAAAAABLNI1G/A78WSRXZUdj8X4kkRGXeTYkzdJfmLdVmj8d01enqDMX9csIulUkRuhkI
 rqG2wyQfMkLEMZRNaNKJIcF0qrcvOUGzgLysrqQIhSakUPGCSGU/+vZHAFXyNjqejiq3mb
 fGpvx+K2BErWP5hC5k0MWcBZ0u4xH8HrEzYbnxhPZdVKWW0fjfwIv3PPIgR2x11HPTm6mq
 ujoyiR0NG0/2+wvHKewnOytCuihg3/xro6YtshJHlNC727pYCbZOpCSOIxSZ0lGeCUsg0l
 3O88xguaD96XDZtiRLC/KJpKVOoHrRtNb8y7rIZfnxrP0fEE44519ewa3Vl3AJXjQ/wUn3
 Z29d2qFh0oV5KrRZlV6dgFG23UrqMNMVxLhSHmNg7Vtxogm5Uiy1Q9Kcpaawu0/MU23kpg
 SnUXyA5gl8INs2xZxk6acyx5WhloprQcbim5wWZb39PogZq+BjJ9yjx6jhhZI87MBFLazw
 SWkJgZkpkxCQjYYTI0HWVS3S9yFnEhD/zOQjDtJ10GGiz6OJW22Wxddtil9g73+dqKs/yl
 J7UssZ32oyEPqh0Cl+07ojS4qOlchq1gVWuiqSurutEljiYXUQF8W2JJjUxev+AvZWLlAM
 un1Tkes8t3NOKTOdAZvGEGnfb4L6M8g/HCDBEH23WpWnpovWEEeDAVMpsoIjPEI84gctJJ
 ra9BZtTYIv8klsQebcPGgRmdJ1SHZq6+pGVb9OwycIl8wBk6kkvoglp74kMVk9crl2uDJo
 XVZiszY7nMiExRwbeVzwvlQ9t5gaazywIY4Fukl0Z4XFm/eB5ZGeZDB8SYMITiptapdg/B
 1tzlrTSnzE8=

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

