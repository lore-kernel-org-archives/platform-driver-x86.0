Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.75.93
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640818;
	b=Xzw7XLQj6Yuyao7SN90YsOLNtLosGsGqZo+241KpyABWlVyjnTP2hdBXAP9uUz279FtD
	 BwMf2P3B6u3CDmGOH3vXMCVczGbMyRIbCfgWWAnxgQvJLpcjT+Y5QInCM/zx6nMT8tYLV
	 hsnMMUJQp9R2cd8PT0dSMLeu9SD3PBgnBngJcXBfKuhGQIX/R9TrU4BblzWpHdRq3Uh5f
	 /ne7U3mi1Q0eGLTgYv5cIXQRcRWWhFdiV3IYBwAKcauj0urY04a6EGlpxx+wYzDxH3wX2
	 OeuxZGy0ZmVrUBN2/U05+qBgmmJRcpMCDOZKakScYorPcm4TTc8up1nvkfGBUlqfSSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640818;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ;
	bh=4fJcdpy7N6aWs4A8OvVu0Ool4WJ+Igjy740xz7iGqHk=;
	b=RVYmsT8qe8JOSJ9f+HD2p7+p1NsmDVm2mOQoQMZYdEnAD/ojtD7/M6XzNb6SXBW8Q0Yk
	 uTf0pDXbyT3mWUwro93JQqaPR6c3ZOR5p3DFGXFQg1GHHc8KbfILWuR1tqZ+IOPV8n2NU
	 EvFnjNwx9uTmp3T3YpGhAB5lrfvIv3zqJQpgjH51lGKhSE6hq68mnZrqJqk2fRIMB1YA7
	 f4YS9AKdkxaf/uGhStoTNhMf+Xxfz63ZWK9xWjFoAv3FFyK3EACSTnoMBbS/mAeq9iuOK
	 kss9OErW7/7z63CeHC94apDp1zZ/QwrRwdojpYeuVDhrcgujVw0kQHgOVhakQJWvXLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=Y7UI9LWu;
	arc=none smtp.remote-ip=57.103.75.93
Received: from outbound.ms.icloud.com (ms-2006i-snip4-11.eps.apple.com [57.103.75.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC14606A682
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 14:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC14606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=Y7UI9LWu
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPS id 088801804A0A;
	Wed, 30 Dec 2026 14:26:56 +0000 (UTC)
X-ICL-RepId: 01a2c758-d355-7348-a0a9-7ed05ac9116e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798640817; x=1830176817; bh=4fJcdpy7N6aWs4A8OvVu0Ool4WJ+Igjy740xz7iGqHk=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=Y7UI9LWujgxLwMa7xo2vttLPOjcAVFweWm349PxcbblSz6EJEM+D+tdi9W9+mUfU8daGJnWGzlYAtTSNpv9Hq9Qc6S74Ho/rqIA2pMceYSd+lCpHi4GdznPqeFy26mcwe+dopGFQa50rRGWvj+20MGyo9jkFi5tiG5hRTPhmr6X9ZFG9v0623MSyaQE1NHVKHJcrkjRpOauFvhi+Jp9zGcHwhKWscDxnAXJxCbz6ZvpzxLOXkOBnGnFWUNqVs53MX8R4snXZVh3wp+6QAmTETgIPvXPvfB11FlQvhRiCVWzNVR4aHrIr105aHNgkvfRX+2Qt+jX+8oHvunRoH9rIWg==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPSA id 8DF301803122;
	Wed, 30 Dec 2026 14:26:54 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] platform/x86: hp-bioscfg: Skip malformed enumeration and password elements
Date: Wed, 30 Dec 2026 19:56:39 +0530
Message-ID: <20261230142640.4846-2-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230142640.4846-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230142640.4846-1-me@ciderboi.xyz>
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
X-Authority-Info-Out: v=2.4 cv=JqtkP84C c=1 sm=1 tr=0 ts=6b3514b1
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=__9QxtVTdCNDNBp0H-tI:22 a=SUtkaYZUAAAA:8 a=TwmoOgjGWw_eBH1d3jMA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1NSBTYWx0ZWRfX40+xJQfsjXG8
 RWRLakQkKi9Ma/vixc8ROsSJU62aR9dXgrm8u1kr/zSDhDZFPEThQ5+hj5dVvcj5KQ2x/cD0kEU
 0HDfPTZCcTATBAzKZUD1tVWbtrcv4GM=
X-Proofpoint-ORIG-GUID: kRjqQoGV7ZKzRNZAqqGqRgHxOQW15jWh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1NSBTYWx0ZWRfX+/L1h0nYfa3l
 wFhIks5mNp/IwiYPSWt85pr4pmqcxucVH21ZSKHYSS/jDiNh/pzC6tWnKqCx88GcYA/cH1hznsy
 P5vfbF6+XbFdT7MC5/vDxUiD+Z7DwDemmmadGYZz1ewVmytK6g6mfpS3vlAHv8Se/cS3JozyZGC
 S8BeugG3nrw7LgwEWdmUBKNAPC6sqZRUB/ZSudfAeJJoKLyPRYcEPpu6iOClUyfFOTBd0UCZXbG
 h677zyhFe7qUNLZABK6JApF0SeKxojl9RpMY5G3W7S4HjoHe5Nhn7i6xkFN2/x/aucUr/vU6ydD
 lyOLfrGTnwANv8K0Mypr5uzo415Mk/lE9BNyfCKfYWPi9zD4+XOD831IkMc/II=
X-Proofpoint-GUID: kRjqQoGV7ZKzRNZAqqGqRgHxOQW15jWh
X-JNJ: AAAAAAABxpwxvtm9o33r0b9RONeLxacjyrvIUfATnXxLmG6ng/+Y8H4LrnAC9dZjeLVsId
 b8gJGhr8LKgIGjC3ipDR3/HGKOyGC4IRV9J8AnnqE9tBiFtOoZLVaum16cF/xAMXsRZjmS
 yzmmdX40h1u0re9bX08313MY5loqGqE5ztCncI5YnH9rTSN6aLcqE1NwoASRpy/mssRhJW
 nfnj5c8R0bvBkFFqufGII2wDLkq44eijuIdfEyVFbG149giFpzZI2ftF+PsCshHfn1Z3ZX
 8KCeJp+4hW+ThPFrhe54S8DcUEYm0JvSPbFXe+RQSybOjpoyaEcszYc7uuxymTCEyXAfzg
 bLvfc+tHh1c9HRLwYidrwK8AnAs30kj0qhAfDsEf/2SVUa9nySyhFJHWUZgoJvQvd9k7I6
 OzH4H6vgcqyaAiiIAVZwGkiuq5rWS/wGiHrkeGDX/DvotZ9PPkEVotU2cWvVECjsaQ0bzZ
 Wem/hwMGhYTNTRlnYgJSh7+PWZvtKrLhsJthJbDhQBHT0289zabgxDiWKMx16ouwlk+Rjr
 RQKZjys+VaDEzm1I4kEtT1lbrp8fPY1Fa/obDsbhLPq+E793wUJyhm2bHCi0etiyj6iMVj
 OnEwSTVz4Rx8+x9W/XuWFC9TiV+IBPy/LvMiHlt626e4fA9kfFHyxa0k+545y4xrQub/RF
 9XGvclso4dYMIh4dPOPaBuSRErJpiWqPZtw16LQ4AR2A0qEtKprt49t9lnlStYIZc8kKDj
 Ukjcng9g+fIpuFuYPaejBbYB0B6cM0hjkGX+Ih1f6k7kLqNncWMmEJWdehHzIwma0Ova1y
 MX19NjOLlPIq0MR75Lg8n4BC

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

The password parser also aborts on an unexpected element type. HP's
password package can carry a string where the integer size field is
expected, so warn and skip mismatched elements instead.

Fixes: 6b2770bfd6f9 ("platform/x86: hp-bioscfg: enum-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 .../x86/hp/hp-bioscfg/enum-attributes.c       | 32 ++++++++++++-------
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  7 ++--
 2 files changed, 24 insertions(+), 15 deletions(-)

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
diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 42fc1a8..7110c8b 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -262,10 +262,11 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 
 		/* Check that both expected and read object type match */
 		if (expected_password_types[eloc] != password_obj[elem].type) {
-			pr_err("Error expected type %d for elem %d, but got type %d instead\n",
-			       expected_password_types[eloc], elem, password_obj[elem].type);
+			pr_warn("Unexpected element type at elem %d: expected %d, got %d, skipping\n",
+				elem, expected_password_types[eloc], password_obj[elem].type);
 			kfree(str_value);
-			return -EIO;
+			str_value = NULL;
+			continue;
 		}
 
 		/* Assign appropriate element value to corresponding field*/
-- 
2.56.1

