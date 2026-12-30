Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648976;
	b=N/aTxHVtGhm64Bg7gSvZKKE8OmgCTDEF02qlqHZyNjgEavobnk9BsUch6rt+xv3XehaF
	 58ctD3K9jVu1BdWz2u5GZdz03lZzyYHySGJY0co2z7QhT14/enLXtSdHq4mJFl3rJ58cP
	 KQORbPFPe6EhaI1t8fD+hyP3dzqIk6HvLoHwrhspLXnGuuRgoNI5erTqXvVB0qzW1y8op
	 hLsAkodXu9ZHcvhC+8+VGGB9K9GxKMmkZSxNRv996f5Ck1QxQiwiYX7rXuE4vJIWZ3PlR
	 U59VoZI1r46r2y4Ln+NYxOzAdDiurqI69aqe1asrGRMryKePZ2TER3HHcug9CdPMYPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648976;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=dzJvaAk35BU/7LpeHI65+Ez/4iVGIWkdrPoEV0MJ0gQ=;
	b=JvmbnCeb8dQLbwrh0tnNrCQYLO3C82AVAagZGCrjMqixXzLJClrNjQYkHIHkrNFm+XBi
	 FeWSfoZWv/ANgMg2RAwjWsGhwKZ3USRV+z4jrF3yR16VlbeKXsxXuJhWajxkXT3DDkNwN
	 4rt80aqChuVXjcxBipW5tNWNIEk5sOA/oXWb8IhRX1aCA0uv+uWVl/hQc7nF4TCq2JZLL
	 uNt4QETaYQ9DduxPgS5y1Zomp25WXpSm6fZTdkq/jhhIfOf6sodP1i9Lq2T4KEjxoEZB/
	 QF42bjqD8sV4Rww8eM5Bw8zf39n78xnLd4yxvvQQB2I1yP3JKGsW89vDHJpLo1MRJzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=FQ8nUW19;
	arc=none smtp.remote-ip=57.103.89.172
Received: from outbound.ci.icloud.com (ci-2005e-snip4-1.eps.apple.com [57.103.89.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D13606A68C
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 16:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D13606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=FQ8nUW19
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPS id 57CC1180017A;
	Wed, 30 Dec 2026 16:42:54 +0000 (UTC)
X-ICL-RepId: 01a2c7d5-4be4-7542-abef-6ca4e759c1a5
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798648975; x=1830184975; bh=dzJvaAk35BU/7LpeHI65+Ez/4iVGIWkdrPoEV0MJ0gQ=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=FQ8nUW19ETxvtuK+s7SgSm8Ks7X8jCMjdrOVwwPVFMQQG3qGPndYyyX2tP5poUIB4q0161qWq9lC49HmJwOH9231qvbQat5VLhcnkegdPSYcMrvAmrT6csCzBQVveS58KnfW1aZ1llLZW/cSwV6KN+wdAbbdhxKrzGqZZ42nkMfjEm21nbTvstxIc4ik5yBCfV5pU8eOU2ppBIFFrFcP/skJIxEQD+hvh4zk44dgI3PbxpHXL/Z1T1rBMOy1EKO79melDVfIrJth6rwJ6blACetMlgJm6ldAQFSD9se0E/b57XuK6b5ecYzjwLEYwfJepxSxGH+Maqd0hlx05jjZoA==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPSA id 853841800183;
	Wed, 30 Dec 2026 16:42:51 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/5] platform/x86: hp-bioscfg: Skip unparseable enumeration elements
Date: Wed, 30 Dec 2026 22:12:32 +0530
Message-ID: <20261230164236.4832-2-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230164236.4832-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230164236.4832-1-me@ciderboi.xyz>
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
X-Authority-Info-Out: v=2.4 cv=Yc4odARf c=1 sm=1 tr=0 ts=6b35348e
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22
 a=788SybWvmYwSByz6lwXL:22 a=pGLkceISAAAA:8 a=SUtkaYZUAAAA:8
 a=vHGXpFcy9dIMDY-HiycA:9 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-ORIG-GUID: pxzScsMijZb3R1APnvV0RmRvqZCkmnPG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfX/NRynK5SxXk2
 BDUsP5difmkbvi9n61fhkiMvfGn++EhxZu5TRI4VTUYAxMoImw5NdFXiZtY7WoxH01rI9ABUfQJ
 1L4OhQsRfoHQ7A/j6d9gya9DdRSvKy1jKHA1trvl/5Vulsx20Kzz/iF4RtPr4hMhkheQwwbOOt1
 gs4lgV78GyiceldB1mAARnyB6xwyBoMvja3pGJvoR5tPJMYjvSpZkZo8l7EV741mWrg4cOGsTT2
 0/uX8lJFu7b882vquDEAQ3oKHfUV9IFlVg4ByXL3P0lX3nR3zZq177vwNKag6RD4LoCmkWxdN7B
 IFY5PCtmZKTUeL1+AQNrKWykEvXLPztvsNBPh8ahFUJp6Gt5CxHj5YKZtjqEK0=
X-Proofpoint-GUID: pxzScsMijZb3R1APnvV0RmRvqZCkmnPG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfX3kCai3qHufB1
 oDkSlNApsYanIgKcUTwdofSiI+ppgYjTRrXRLj9Be/tg01yahvqc0HsMSI0MWImwFTvoWe3UBMu
 iNidnygwvfd3ilWvIZAurIlqvShyLO8=
X-JNJ: AAAAAAABbhrhsaqjTEOkW4bFoUB2V0JXOLufTAmXgGT3fnXrE49nYFzrz1byw5WK2ipKMK
 z//Vi6cOSsX8M8zL8VindGvxZjDshTdAiXaGpkOU8KzblkMbYWZaAo0VtnRT9eTCkeLcbt
 k4A0auObkXpxXU2k5VrCLRrGp8tFHko/pszfZwh4wPQNI7hnN7edy4DBG0WpsGYmyE5+jV
 0iDxXlD+xWJTLObgVr9AIS43685nDVf124Bu6exyvXB7nZRyBXj7LUEvQ5UKyhmari7Rjm
 jCpvbFXvRst4lxBPMqwAQaFMDmjElRDn0sVDkoNCtwZMGLj4+AkRXFDzydoz3VMT/QokJh
 f+pHovtzpQXYY+CTM7is6NS04CunjZ0vCqDizZ7+hMgncmOSOpj0X0DQCRuclGrsaU+xRH
 lN/iPDuhygk1yU95HGojsxLWW0UokG3yjVhf+bd764+bSxd1w+UFVNJPw8t6Jy0aqEzDYn
 YJCe27WqAElVxQe8sKG9n8c0QZak0G4L/uGhslfnp53SfchNGFyg985+DJ7HvHZS+9niGl
 q/sBeUONZw3nK6rE2CgbUr6/famongIX2ZN6TcnR7gH5YEPGr8s/MbMX2a9FA4do3hw1h5
 /VNLeteOSNIB0P/us8wQJVBjHgZBzabcAHYAOaeYZNWqIvRs1blBNxttBkv2s6qe+PUGRC
 X0qQfvnwkrcB2T61IZ4YI6XLxZ/D5E2mzTVr8JsPm3thbicjAWRANdCut/dNRvL8SnkgVj
 YXL9nYMnpzEso4VswmKeD2ydK/sjZkiVxLOSgl10wCLlzV+rgtha8U1GNoxlAy0Iqka3gx
 dI24VaT54w==

Enumeration packages from HP firmware can contain empty or malformed
strings in optional fields. For example, unused possible-value slots are
returned as zero-length strings once ACPICA accepts the firmware's
zero-length CreateField calls, and hp_convert_hexstr_to_str() rejects
zero-length input.

The enumeration parser currently aborts the whole package on the first
failed conversion, and its string guard compares element indices even
when a zero prerequisites_size shifts the semantic element position.
Compare eloc instead of elem, skip unparseable entries, and compact the
valid possible values while storing their real count. This also prevents
sysfs from exposing empty possible values and validate_enumeration_input()
from accepting empty writes.

Fixes: 6b2770bfd6f9 ("platform/x86: hp-bioscfg: enum-attributes")
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 .../x86/hp/hp-bioscfg/enum-attributes.c       | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index cc18cd7..8e0cd2d 100644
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
@@ -144,12 +145,15 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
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
+					continue;
+				}
 			}
 			break;
 		case ACPI_TYPE_INTEGER:
@@ -211,31 +215,35 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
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

