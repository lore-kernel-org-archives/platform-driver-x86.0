Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634852;
	b=G4CGAdYjbSYCPGb+OQHLfYQznwjeqBJzkbjyDQqBgHbdsJtMQXNaZSbCTYbQ6RDvHrKl
	 465nnGlkp52mDpjoEzjJNB0AIMshX2cEjYnkYw4wrT8Xui1Vt2hJWrIM02WJnT9JTzCKB
	 pu4KAAaxgHQ//OsdXT57cx+lOyvmLflM7cCsjw++sGFUAxUikjGXqv5kzFyp/HeE6a+vJ
	 BbwZez5sWiEsHktdWFhMgOYrbp+wV0O/Zd2wB3TEJxwdzRPBQy2IzcWgECma2388hnf6h
	 4olY2B83EDKOWp4IkNFsvySqqbrMLh6OVZJrN85Ip+3nOIqvSbNLQlGgMYmsohxgTYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634852;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-JNJ;
	bh=srCawVnXQuGgPKwAbbrMk7oYI/DQ9bg5DSLRQAwAkOA=;
	b=aIgRnXewAwuf87hkHcfJJ707t6FaezEKud+8zV9iz+v1Pp6diUNYIRR4c7vRUzC7CnQJ
	 N2bwHJv5CAW2ogsuJnE/MkQwTWIgANzc10DKAJ2i2eYwdF65n2a8GZWhuZMlOviOmxUlW
	 X+QFMvc+fmWjQATvZMiU9XYaX/iv8JwzWVAkgvDWGrjmJLRCFuCRr92SaLwg0+UmRVCnA
	 FWrD6sH2tbvgLPRHGMWm5St7kMXvjU2Y9CliNNJK19FMyo6ChPHP/EaNq1lGs1ndy58UE
	 kSrWVRf8kiFIw5q8av0kNeeOfcQ3BjwOu3kdyf3Byo33Tril1jT6Wv0EM6RAdbKVwZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=hGN7MAZ8;
	arc=none smtp.remote-ip=57.103.68.38
Received: from outbound.mr.icloud.com (mr-2001l-snip4-5.eps.apple.com [57.103.68.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B45D606A335
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 12:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B45D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=hGN7MAZ8
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-10-percent-1 (Postfix) with ESMTPS id 9CB2C18003C2;
	Wed, 30 Dec 2026 12:47:29 +0000 (UTC)
X-ICL-RepId: 01a2c6fd-c521-74bf-9cf5-296041e5e279
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798634851; x=1830170851; bh=srCawVnXQuGgPKwAbbrMk7oYI/DQ9bg5DSLRQAwAkOA=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=hGN7MAZ8QtdTMax2JR3xDQbqcrayDCQmE6iCbNKvlvGtV8p/hpZKNqC+HzgkskndV0HEU0s06Lf4nkCYx1oLKHQVe+IcHUwJhgVQF7iOnSqa6X0uz3I23AlXFrP1tEczYODN0oJQh4XCHuNnJ0WaZpTVUCp1q7/AMmdAuJ0qepU541RhlSHlmQuixqxPty21BBVIwzmzlwGr9Ufelquqd5tMK/m82Q+HPOHJ1FTfvP4hEOyU4wixOWHX+RZ8/UtnVVU1F1fW1V1F7PCfgf7DcxHkprjudJFNsJW5O1P5wMojRM4vr5IWVlTJvPEcqMuSFT24POArxl1VVxRNUlo4rg==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-10-percent-1 (Postfix) with ESMTPSA id F2DBD1800240;
	Wed, 30 Dec 2026 12:47:26 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 18:17:09 +0530
Message-ID: <20261230124709.4511-3-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230124709.4511-1-me@ciderboi.xyz>
References: <b32ccb65-28a4-d497-f07a-a8bbfc00cd75@linux.intel.com>
 <20261230124709.4511-1-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0OCBTYWx0ZWRfX/+CARaSOSXO2
 s8Zizmhlaxi/ODaUw+v32r5DlK70+YAJah9XWF1KZLfkS+TaDU+kUO4RukL6UhRQqYMTDBfAvzJ
 rHLkdnLmveS9sEUkhcymUhMw1lCnGQA=
X-Proofpoint-GUID: N-Itpo3I5Goi56fUrXdyYTS4tKcxbZeL
X-Proofpoint-ORIG-GUID: N-Itpo3I5Goi56fUrXdyYTS4tKcxbZeL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0OCBTYWx0ZWRfX8YDrlKo5Nn/z
 jwk2L7xJvpMTvn1eFfTpAy6Zn5/szjlPmRwIAkc1GpyYnhtuYwuq8R9zJyW6QegPunBQ7ZynSSC
 hAgJDvftAqyMpOk9nutDbw9qNohAjcprrJB8He2KIucgDgYAkjBlrcNAn94QFrIkPyjjYNwOOau
 yw0C5oVOm9mp3jvlnF9Y5Q8zaoNFZNHdHnbOKvjJgVWziXgbItBvxH6GT+1VlvTFPYm8kFw09Cj
 vAjmLa/Z5XqOQ0n/XxpBYeduX7QTwYtzRD2AxcDIZaby/OgGgPr4p+lhd0rR/FtQUv1Llw+n8RD
 Aj1f+02WnGxAIoz1ObBC9/aTpQAC09gEY9OjLEhOniQX032E3/1oq/eg16Ym0s=
X-Authority-Info-Out: v=2.4 cv=Q4hHcI2a c=1 sm=1 tr=0 ts=6b34fd62
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=umCF9qffkTw3Y9rqVfUS:22 a=SUtkaYZUAAAA:8 a=hSEXtImnzZY_KXT9Bq4A:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABwGi140vnGYjLWuLIr+UJSsJg9aIZdgqQsBiJNRGGnsHOyDrQ+4ygux9k8ssGGE
 bhIvmKP6Y6q7w9Xg2Gheagi/bgXKflz8rcsd9mNXDDGIfbfr1cJLjsSlnHfagJH6fljSD3
 JfhZBfvukUdLua5c7XDiTqakDE76qtiS2qBRVowdxyuUUl9GFGnfCvkZvyhgxu5dXaHqgD
 TKtvfrbhaUPA+tOxCSPI0TuEI1eOGxfArwjVLtyEe0X5Tl7gRa4/V+Fl+HIR8+NwWRvLqk
 VHHranKlv3vCo8PBcdj0oAQB4ZN6A28t5dhAceaUwhHCd1TBF5JNWz7SMmfZS34WiRowB0
 Bf3RuU+S/bW0F555jRNQglquotzV+JoAbOkVgqHP0yMMdK3KcdUgwKvmA6oJVQLAwKm0g2
 nNdJPHcwXsgd2e5UHddumyLTwTLj+QcrrW2y2WGZ7Fa+oyv+dypYwpeC3g6AZqeeRnQzk4
 KTuweI/4oppOz6lKDbuDEXu0Aoyhb83pckM7KPtRNV0hs44cnWkfYJxrzmPSphbmpZhSS8
 V2cxqBtG1iGykr9h2DSOcgKD/+wIPXiBpvZ4K8AOL1vHt+Hm4yoKpN8nXwgbNft+nK2I45
 FATHC4NIG5QrRs52nPrCvnMvKOID01OJtwlGnHCDm/5zX4hesZ3MHZmPgdn2ZR/oclXhW5
 O5ydKu6MmhrMGslk1u354XQvQO4oNLj+2lgok1mPQC1Q5luhfTvFAsw70LdqgO5OpLpeDz
 qFnl9s16nRfv8kG+4+tvGzUznawNZ71vtaAx7pNh9hCOckWesnKIR2X6VBRxw+7MFSKWNa
 qr3xJ47VWDVDNgjaKQ==

HP firmware packages mix two ACPI string encodings. Values produced by
ACPI buffer-to-string conversion are space-separated "0xNN" tokens, but
package literals and values produced by ACPI ToString() are plain ACPI
strings:

  - enumeration paths and common prerequisites are plain strings;
  - string attributes use ToString() for names and values;
  - password attribute names are plain strings.

The driver unconditionally passes package strings through
hp_convert_hexstr_to_str(), so plain strings fail to decode. For
enumeration packages this aborts before current_value and possible_values
are populated; for string and password packages the attribute itself is
skipped.

Keep hp_convert_hexstr_to_str() strict for hex-token fields and add
hp_copy_acpi_string() for plain fields. Select the parser by package
element context instead of guessing the format from the string contents:
string/password attribute names, string package strings, enumeration
paths and common prerequisites use the plain-string helper; the other
fields retain hex-token decoding.

Tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30): 32 enumeration
attributes and 21 string attributes enumerate; Battery Health Manager
reads and writes, and the Setup Password authentication object is
created.

Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 48 ++++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  1 +
 .../x86/hp/hp-bioscfg/enum-attributes.c       | 11 ++++-
 .../x86/hp/hp-bioscfg/string-attributes.c     |  6 +--
 4 files changed, 56 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index b945e14..d53ef83 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -399,6 +399,37 @@ static int hp_alloc_attributes_data(int attr_type)
 	}
 }
 
+/**
+ * hp_copy_acpi_string() - Copy a plain ACPI string
+ *
+ * @input: ACPI string contents
+ * @input_len: Length of @input
+ * @str: Allocated copy of @input
+ * @len: Length of @str
+ *
+ * Some HP BIOS packages contain plain ACPI strings where other fields use
+ * space-separated "0xNN" tokens produced by ACPI buffer-to-string
+ * conversion. Copy such strings without interpreting their contents.
+ */
+int hp_copy_acpi_string(const char *input, u32 input_len, char **str, int *len)
+{
+	char *new_str;
+
+	if (!input || !str || !len)
+		return -EINVAL;
+
+	*str = NULL;
+	*len = 0;
+
+	new_str = kmemdup_nul(input, input_len, GFP_KERNEL);
+	if (!new_str)
+		return -ENOMEM;
+
+	*str = new_str;
+	*len = input_len;
+	return 0;
+}
+
 int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len)
 {
 	int ret = 0;
@@ -531,9 +562,9 @@ int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 				return -EINVAL;
 			}
 
-			if (hp_convert_hexstr_to_str(obj[*elem + reqs].string.pointer,
-						     obj[*elem + reqs].string.length,
-						     str_value, &value_len))
+			if (hp_copy_acpi_string(obj[*elem + reqs].string.pointer,
+						obj[*elem + reqs].string.length,
+						str_value, &value_len))
 				continue;
 
 			strscpy(common->prerequisites[reqs], *str_value);
@@ -759,9 +790,14 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
 		temp_kset = bioscfg_drv.main_dir_kset;
 
 	/* convert attribute name to string */
-	ret = hp_convert_hexstr_to_str(elements[NAME].string.pointer,
-				       elements[NAME].string.length,
-				       &str_value, &str_len);
+	if (attr_type == HPWMI_STRING_TYPE || attr_type == HPWMI_PASSWORD_TYPE)
+		ret = hp_copy_acpi_string(elements[NAME].string.pointer,
+					  elements[NAME].string.length,
+					  &str_value, &str_len);
+	else
+		ret = hp_convert_hexstr_to_str(elements[NAME].string.pointer,
+					       elements[NAME].string.length,
+					       &str_value, &str_len);
 
 	if (ret) {
 		pr_debug("Failed to populate integer package data. Error [0%0x]\n",
diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
index 8a3e21c..a8ba4ff 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
@@ -486,6 +486,7 @@ size_t hp_calculate_security_buffer(const char *authentication);
 void *hp_ascii_to_utf16_unicode(u16 *p, const u8 *str);
 int hp_get_integer_from_buffer(u8 **buffer, u32 *buffer_size, u32 *integer);
 int hp_get_string_from_buffer(u8 **buffer, u32 *buffer_size, char *dst, u32 dst_size);
+int hp_copy_acpi_string(const char *input, u32 input_len, char **str, int *len);
 int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len);
 int hp_encode_outsize_for_pvsz(int outsize);
 int hp_enforce_single_line_input(char *buf, size_t count);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index ac944c1..e78fc74 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
@@ -144,7 +144,16 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
 		switch (enum_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (PREREQUISITES != elem && ENUM_POSSIBLE_VALUES != elem) {
+			if (elem == PATH) {
+				ret = hp_copy_acpi_string(enum_obj[elem].string.pointer,
+							  enum_obj[elem].string.length,
+							  &str_value, &value_len);
+				if (ret) {
+					kfree(str_value);
+					str_value = NULL;
+					continue;
+				}
+			} else if (PREREQUISITES != elem && ENUM_POSSIBLE_VALUES != elem) {
 				ret = hp_convert_hexstr_to_str(enum_obj[elem].string.pointer,
 							       enum_obj[elem].string.length,
 							       &str_value, &value_len);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
index c433b67..053ce9f 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
@@ -154,9 +154,9 @@ static int hp_populate_string_elements_from_package(union acpi_object *string_ob
 		switch (string_obj[elem].type) {
 		case ACPI_TYPE_STRING:
 			if (elem != PREREQUISITES) {
-				ret = hp_convert_hexstr_to_str(string_obj[elem].string.pointer,
-							       string_obj[elem].string.length,
-							       &str_value, &value_len);
+				ret = hp_copy_acpi_string(string_obj[elem].string.pointer,
+							  string_obj[elem].string.length,
+							  &str_value, &value_len);
 
 				if (ret)
 					continue;
-- 
2.56.1

