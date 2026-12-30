Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.75.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643488;
	b=Gwd25Qz6VWfXjIdMX2XdCEnxUXUAEtjkzQ+JUZr5SA4Dc9co1lo8X6LkiyX+Dk0cvsAi
	 Q/2Y7zSkebKBBmjMBAhqACIPkk9ev2z8ksV8UzBz/t8CeqhAw+IUOrcPFrE75v+15cp1o
	 6pe5gn6Y+nplAVg1wzOtnH9KVvG08t47H8NDvZnSvxT27uD+CSQ8w1odTCVfF9uatnyyo
	 a0AM9QJj6EXKHqSJgsSZ4s0P8oY7/N/jYEUs4J4xfIIqzlrJ0Ng/fvvYxho/92XI0Tr79
	 mg+0v7H1jf4rzG1SwKwicEmmaYKaKejI+1O4YrA1nbTurtsBpxuiYGamE3vrxkl2moA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643488;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=Vg3XDLO/l+ct484MVvDT+MkPGuMy7s0Z4QdMz0m2vjg=;
	b=YimlNDyxy8nTR+w7s/qNEPEYWDkyKv+jABuwThpKwZisKyIGxzN5NRMM9xDwN/J23zEI
	 XfpV71UNluTbvIYHm/6EYSZJCaveJqoJQVlTOYlNER5stKCsYKkq4vK18OdE6WB2JKPJZ
	 2XgAzpOaYxK5qf6LwQdjz6Im7nShqtpoMYQJjgUV+1UbdVlFfTHdA5TcNcInTrjT82ljT
	 NxSd8HmQaGSgJ2HoejANIMDtz+3VjQcvGHVHDUAT/rt9DeaE6P3xwCEqyMwIhYe4FLckb
	 f/SpWgHi/yqVWfDzY4Rn2L6ncY55ctmpwhGLBYeJ1hjUOoaAqK6a97hgBogjXrahi7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b="ALz/HpeH";
	arc=none smtp.remote-ip=57.103.75.78
Received: from outbound.ms.icloud.com (ms-2006b-snip4-5.eps.apple.com [57.103.75.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BC1606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 15:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BC1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=ALz/HpeH
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPS id CB431180016D;
	Wed, 30 Dec 2026 15:11:24 +0000 (UTC)
X-ICL-RepId: 01a2c781-8832-79e4-a939-7eab55e21875
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798643487; x=1830179487; bh=Vg3XDLO/l+ct484MVvDT+MkPGuMy7s0Z4QdMz0m2vjg=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=ALz/HpeH1u1RXhe0Tzji8kV7tIrtOvrTlsiLhYhop3R2Q67c/9tONyRQoQH1MyiNYhaQI2rChICfRmyQMr6yxzinaNdLkSphoBLZyloHyA4d/CJHaXkN07iOSaB5ZWgpGIZYVmgzy3oYlZ1Ln14SQRHjJsMu1bRU3zji5RTWFJ51/aGCTaHMMhHrVSBDhGARoDh6X4XKWIfxKOyvTu5iHHRtK6JBSQLRKWfoBJ410nGM5pi1zBsSvtXmAaEwoO5AMXPfcS7MirI6fm32fOvNxiteY47ThvUrt/MDWZfnZXwdAO230C+kc/FD2uyeBIRgbbztJ6K1e/+AQsxgJ/eXtQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPSA id 90F301800126;
	Wed, 30 Dec 2026 15:11:21 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/2] platform/x86: hp-bioscfg: Skip unparseable enumeration elements
Date: Wed, 30 Dec 2026 20:41:05 +0530
Message-ID: <20261230151106.6320-2-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230151106.6320-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230151106.6320-1-me@ciderboi.xyz>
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
X-Proofpoint-GUID: RswT2VhKQjl2wCAZ4nyTFxSydPnqbk-x
X-Authority-Info-Out: v=2.4 cv=b84ncdGx c=1 sm=1 tr=0 ts=6b351f1d
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=bDOeu6LTRK7_zQhwhcr3:22 a=SUtkaYZUAAAA:8 a=vHGXpFcy9dIMDY-HiycA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1OCBTYWx0ZWRfX6mb+2oxbXpJ2
 0DnyrRZ3cXSmV6WKlAf4e8UAr2YAAc1zoqZj6aaBTkraUoWyVtn9icwfoQJW19ZEJlgowGOkS1g
 2n4enoUEl5Zpamv8nqEKeKqEN6/ZKIw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1OCBTYWx0ZWRfX6K5dTMCN9r3B
 u++LMrs50vzl4UUmgTgkTk0/fgy4r1vwsxekoqqzcfbbwfE3/EQAson06sMewvNwyF6O2wx3l7u
 EzkyUq2H7x4i4UTAmQKvLBY1JiU20n/8XyCjfA2fqRN050HyPK+yYKIwMzm2R66ob/8nj/OyjSq
 Mwqg+LAYPsFPDJbBCkTZ+pIb00VS2e0kc/dEHRP9E9MRWH6ZH4H0Ag0K1fdj8P9ir4wj8MwbpL0
 PIMOUjJ+QZmLKYBAL0LNc5FQGTSPy2eARuVv0YYvpCecWtJ/iBH/5k3ub7+FPn2JXISHDlTaES9
 lKHyf4ouB/TN/U3n2XQtTM0lxEsfg+NeVmzh1tnJq/IdYj4UK401iINJ/ZtC70=
X-Proofpoint-ORIG-GUID: RswT2VhKQjl2wCAZ4nyTFxSydPnqbk-x
X-JNJ: AAAAAAAB3bLQ1xc1cbaQIO1iSo5lmZUFsLFzsOjVuAH/29V/yAgbChIP/BR+uc8VM35f1o
 qMLuuOEwp1SUd+WhWd5AaPQMSzvjxzdL5tINdW/IFT/vI/K2LmaXWbpe59ASxLVTusdgnA
 qoa7CP4txN5+S+KcE9WF8RZuTxI30pcg845LUL/cne/rkFwZLZc93s/M1bdkAo7i5Bvsza
 pL/3/cSaAh2ihZlKOuy9wq9evCt4Oaz2wlCvdMnkWdEHGmT2Zngk6UG1nJuQN6esYPEb8E
 eD/I4XZT4W8zwoc5il7+V2bGIMv+3v7OjSiAnTHpN3kW9dQmdZ/Vu//w8/TTJTXcCmVCm+
 Vp0idtWAcEtMsufcn+JWjpEysbzj90PjFh1AO8v2Ds9CNSZzSqnv0/wjHp+PH5nVWTQqdD
 8qmyz6m+I9BFuChut+C9fV0ThF4WxuQcpAB+W76fC73vOvQ6DaemYBu4eMT0Rfvd/wOLeI
 yHJ3pAhW0e1t7i04WZDAcfOt/933a383xjVwO58ikcW5NEZ1FFCFbjMY2N2IhJJ94l0MrI
 0NwV0fa06KB5hY2HHPQnV9Y/cA2X5huwCwz6k9/8a/jQsscIUbjR21gujTpYWIQP/A4IyB
 WjRwikTJEU5kmMrxBGGGayBpjOPbnl3RKIJDh7gCaCiArawJr+3X/0h1JKRe2fRL2lExGg
 6GQ7H8Z+8jzU2lHQ64yOxNw6zpAXoQ511yEgIYuberDHR7hH8hhvMFp6r8QziS8fNeGnQ5
 NjARCSW3I7SVDe69L55DuIQqWbkeAi2Lfqb3PCF4KMLXq3HmHQOTU7ynn8kJPiFzUfkzxX
 v15uhg==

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

