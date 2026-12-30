Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652006;
	b=lLkFjdIkONZtvmDTm7m00jfghxdb4e8drWZ6IsB+ikr0ckuWTFiNXVIKNOjSZx2U4O6r
	 tAZRdP5nr/2y5WgNFq4C6x3znjjVDmvfiU/doD+I2gry5EuR6EWn9qUtn5fNBZ91q+Nec
	 tyhnDHaCcZUhHH5457LmLs4mXQcR96sQQOEjcD6EjFfmscH98DG/VpfzkrHjRXOjccog5
	 KfcQ/Nn2Ulg50EypMFLGEw3df6TS22BD5EyTWSHyH2U4aGC5zySIZNebJOiO2i1/Jy8C6
	 FyD20cmUnCk3nMRnwIeVYUs0tcrMTnaXNwWKjGHf+g3X0p6ehZCDUmgBcCYFnGQh1Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652006;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-JNJ;
	bh=T3UsTsOJWLd6LcAVf4XCAmOZs2FqF22mI4ygOU69P4g=;
	b=XZjkZ7fmMosNiqSg/DJNQemaVzCCR8teKosVHIvsh0zbq3peN/4Q0zxPYAgb3vtVf7uv
	 buiwFWphe5I08G2iX2JoJyBfDTBJ+E+fRU/eEhUmNrepp8Rqevla9NIGH04bkswaYQKfv
	 qccVzGZOl7P/n5Z+rUjDg2kzV8YSNtuxVJunH4t3XaVj7iwjEBLAe/B9tQbgeRPFkc04V
	 NePic3gFDzxWBbEXHvJlvx2aHg8jP/px3fAT2omGrtW8wdEfB+17E6KviRdflkQTbBpIx
	 PtEBPogGPHHHQAL3y1/Fcu2oYNxwmhK0YAEZlyzC5d0/+5t5p/p0Rc9CnNs1+6fi1SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=fwfhFeG6;
	arc=none smtp.remote-ip=57.103.91.106
Received: from outbound.ci.icloud.com (ci-2001k-snip4-3.eps.apple.com [57.103.91.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2604A606A69C
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2604A606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=fwfhFeG6
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPS id 0B0741800CB5;
	Wed, 30 Dec 2026 17:33:25 +0000 (UTC)
X-ICL-RepId: 01a2c803-8aad-736c-a90d-9bbeacb07583
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798652005; x=1830188005; bh=T3UsTsOJWLd6LcAVf4XCAmOZs2FqF22mI4ygOU69P4g=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=fwfhFeG6ctjr+GgqkiudvqQLnSuJNuJgk3YlSWosa7LTwzs6WP7KUsfnotfZeNnkJlJ7s2KiTDPydhoktL5+JrahQ7QWlPUIKjPPQMb7ljFgwWrkgS+hGvcPQKA8ExVHlu10LcNKNAnmu4tWlDtfYGTqAqidqUvxMY9A7Gu1gLi9sirDYD5Aelr1Kc750dZNsXVAD7CK9YS5V8MGbr+JP+qxcQtf2gHoVeAiBljLZSQcxCyyxWJsicmEBybxXjkz4zZzirUXlfRxXGZ0q7hDcElsJvKpzZOOcyL+SeRvPnQNuHQuPpZB63qUYBYvUkAkblItvRFOrZZM/nFs8WwxeQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPSA id 7EF611802EA0;
	Wed, 30 Dec 2026 17:33:22 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 3/7] platform/x86: hp-bioscfg: Check element types in multi-element string fields
Date: Wed, 30 Dec 2026 23:02:57 +0530
Message-ID: <20261230173301.16686-4-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX9g1b+TVBusF7
 rR0QsYAd26TM2o/X8uj/76OISSKQcsrtXIKcke72IhNPFxDLklWlNn0LOKvFUQAh3jWEuIGpkay
 bdCBYPfK+BLf+SA8qj7/XhmqF+WrMDc=
X-Proofpoint-ORIG-GUID: 8PU2YVkQlg0Qagw6lC9p6Kjxu7VYgp1-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfXx51Q3baWfOVs
 aW29FCvV0CNE/wcynuZmUEM5O+szv0t5WLuYIjaM2O5VTUeVR4awaSM5rjcgsLeoVlUFBEjtK58
 N1SRgJwCmBSAUR8R8KUGO+CAnYpZ19n78arK31daZRoGUibCNgKBvwwVTpv05ePjxmTpkZpjQfj
 5TeiC/jtveF12Z7JRwM+96x2p9R65uoL7IX9ja8HhoJCjnBCaxamJfvEnq+49zcIDPH6gPq3JUB
 1AssPR2keOexyYwdrq05O579Cj0VkfWLnX49h8j8lGxgOtQ1+3ahR+jVVrv8ENxF4DsPihHrfsP
 eQH00RYCoNZSTo2AxqN2BlAg1GSdcV6YVb7XNQXpahkj82AVwuvp/AMC6T12nE=
X-Authority-Info-Out: v=2.4 cv=X6LHu2Te c=1 sm=1 tr=0 ts=6b354065
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=871Mr51So83XRmefo0B0:22 a=SUtkaYZUAAAA:8 a=AkvEN6sHCw8Fo5HK23kA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-GUID: 8PU2YVkQlg0Qagw6lC9p6Kjxu7VYgp1-
X-JNJ: AAAAAAABQYEdAURo7Bq9M0IW3D7Bx/UTpQjxnJrstDCNwAiVHd+wduzaNOl+WiQ6I3IXIp
 xEDhQISaPxm8Jq3N8pY5u6VW39alIKa8rKDhsaYMEozSEV7xQzCfmwTvY80b5qAkFWmjnE
 BoZ15offTpA4+2yxNo6+bU0TF9DKe3XWWeeMVaIdB6pYBAvIqcaPt316ueeGizECe8bz03
 j7X1fd06b294AxrItcOggSJliw1YcHLpvSczdhugCChRghkpuMU9sRuIxijjimHZJ5Way0
 G+BDMDZJJ0wxz/SxhER4pSj6n4XY4Pl3yh+DCZLK2GxiSWbWEFb4xc7TN7ghXueq2IU/ZQ
 X/KbynClCSE5vFmlzEfpxpQEAGG3/iYRLITzeKXeuV3QJEolQKlaPZxYfC74SRZC8JDrHG
 8Td60ncxegxpvZFALEoekbZEHEDDlS1x4rY0feqHFMvnbezU+/U1QbaB0f4kfLgzfvQ5n1
 4ttLGoOk0g3F1V7r9Egkaaw/JipnhslHfMSPfDXGEsudWQvJeFfKhka8ehSJbEuLQovSeU
 67hR96BLZtJXfr3BRivgqFv99I+bTOQkbC7Olj9914UKK8DmdelAK4EtNYSMedElXHOMm2
 zm65Bh9k27LtjTN4rAIYXsck0DS1/5rUra0mNEH3aYo8FxBJAvgKMWlw7hG+fLb/GdMzeI
 9IDPVf+oBdEpVGc6ULF2LQdJj71dCi678nW2tuvDTWmjpdS5RTzJyZSQTS8u7VqzshKWuc
 71mTpmEMamb1RhZN7IScILhEiBFmDvuGQ5fPwkmU/O4o+k24tHzI98glvqLMq9ud5UK0fj
 6w==

The prerequisite, enumeration possible-values and password-encoding
loops treat every package element as an ACPI string and read
union acpi_object string fields. A malformed package with a non-string
entry can make the driver interpret an integer as a string pointer.

Skip non-string elements before reading string fields. In the password
encoding loop, continue past non-string entries, compact the valid
encodings into their own output slots, store the real count and
propagate -ENOMEM.

Fixes: 6b2770bfd6f9 ("platform/x86: hp-bioscfg: enum-attributes")
Fixes: 6f2c06d5a467 ("platform/x86: hp-bioscfg: int-attributes")
Fixes: e6c7b3e15559 ("platform/x86: hp-bioscfg: string-attributes")
Fixes: 4b2672ec71a3 ("platform/x86: hp-bioscfg: order-list-attributes")
Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  3 ++
 .../x86/hp/hp-bioscfg/enum-attributes.c       | 10 +++++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  | 29 +++++++++++++++----
 3 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index b945e14..e71eb05 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -531,6 +531,9 @@ int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 				return -EINVAL;
 			}
 
+			if (obj[*elem + reqs].type != ACPI_TYPE_STRING)
+				continue;
+
 			if (hp_convert_hexstr_to_str(obj[*elem + reqs].string.pointer,
 						     obj[*elem + reqs].string.length,
 						     str_value, &value_len))
diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index 158b78d..33d0d74 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
@@ -221,14 +221,20 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
 			for (pos_values = 0; pos_values < size && pos_values < MAX_VALUES_SIZE;
 			     pos_values++) {
+				union acpi_object *value_obj;
+
 				if (elem + pos_values >= enum_obj_count) {
 					pr_err("Error enum-objects package is too small\n");
 					enum_data->possible_values_size = out_values;
 					return -EINVAL;
 				}
 
-				ret = hp_convert_hexstr_to_str(enum_obj[elem + pos_values].string.pointer,
-							       enum_obj[elem + pos_values].string.length,
+				value_obj = &enum_obj[elem + pos_values];
+				if (value_obj->type != ACPI_TYPE_STRING)
+					continue;
+
+				ret = hp_convert_hexstr_to_str(value_obj->string.pointer,
+							       value_obj->string.length,
 							       &str_value, &value_len);
 				if (ret) {
 					kfree(str_value);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 4875bbc..5a3ca91 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -228,6 +228,7 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 	int value_len;
 	int ret;
 	u32 size;
+	u32 out_values = 0;
 	u32 int_value = 0;
 	int elem;
 	int eloc;
@@ -311,23 +312,39 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 			break;
 		case PSWD_ENCODINGS:
 			size = min_t(u32, password_data->encodings_size, MAX_ENCODINGS_SIZE);
+			out_values = 0;
 			for (pos_values = 0; pos_values < size; pos_values++) {
+				union acpi_object *str_obj;
+
 				if (elem + pos_values >= password_obj_count) {
 					pr_err("Error elem-objects package is too small\n");
+					password_data->encodings_size = out_values;
 					return -EINVAL;
 				}
 
-				ret = hp_convert_hexstr_to_str(password_obj[elem + pos_values].string.pointer,
-							       password_obj[elem + pos_values].string.length,
+				str_obj = &password_obj[elem + pos_values];
+				if (str_obj->type != ACPI_TYPE_STRING)
+					continue;
+
+				ret = hp_convert_hexstr_to_str(str_obj->string.pointer,
+							       str_obj->string.length,
 							       &str_value, &value_len);
-				if (ret)
-					break;
+				if (ret) {
+					kfree(str_value);
+					str_value = NULL;
+					if (ret == -ENOMEM) {
+						password_data->encodings_size = out_values;
+						return ret;
+					}
+					continue;
+				}
 
-				strscpy(password_data->encodings[pos_values], str_value);
+				strscpy(password_data->encodings[out_values], str_value);
+				out_values++;
 				kfree(str_value);
 				str_value = NULL;
-
 			}
+			password_data->encodings_size = out_values;
 			if (size)
 				elem += size - 1;
 			break;
-- 
2.56.1

