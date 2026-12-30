Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636070;
	b=rqLtpJ9X3l8MvmCnUrXMacUwRpGzXhOmpxpWhCimk8wuSU2kVpHf0tveB6xyvOMMX3yj
	 l1+XShpsDY/Vy1wLmseH8CLBDlyKUrour+boju/8kIH8YaaoX5LxIPDoysCe25Mj9JJce
	 oAAWCohyRnWCQs02CEgt0GfYvqtmJ/pgtWB/B9NoDzEnUAe4/MOoLhKjXjXwhHk7VWcY9
	 5xa3c2fTwkcMv8lCgykLz5uBDENhnNbiTIBk2Yc3V4Jd6Of+fr9knhVIN5/uapxA8YyNB
	 ttpp+B9dfabyymAoKsGKcrRjPGAoT+rObMAV9AL9NiBDLGkFlfvxjN1UgIVKj7gUSqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636070;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=6MYMnQyW9zAM0quFpzoVJvFIdMVceVloBWUUygQWPWY=;
	b=iBqPRM6VxkZe5FWfUjqtOIkc+wObOnlU8upYoZcfs8TgkFEB/2J4lx7GV5U6XXYloV+U
	 e32CF3SES2eQlEmGBlGwaCDj0QffBkD0zib8ykdwrabTLA4wK2DgUaQ1aGkfIgFG3Wuc9
	 4ui2+kbMie6hLtoYnS0j6ckDX23dkFnwQS52kfy3F21n5fJDzsv5wMR7qpjOrSvlrj+el
	 mOpv1JSf0dOY1oqd/2LPYOShToqED50ziT05gHMdULBjAja3GPorlTQG0AYk2TTOQKcT4
	 yB2v3G5t+ZTMJpWbWV/7K3CZiAIemZFh+Lh7hEiXy4BKTdr5VBWZJtSByAOcbyBGNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=R2FOiSdC;
	arc=none smtp.remote-ip=57.103.77.144
Received: from outbound.st.icloud.com (st-2003j-snip4-3.eps.apple.com [57.103.77.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C69606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 13:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=R2FOiSdC
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPS id 8836C1800216;
	Wed, 30 Dec 2026 13:07:46 +0000 (UTC)
X-ICL-RepId: 01a2c710-5684-7488-a94f-f3406ab43a6c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798636069; x=1830172069; bh=6MYMnQyW9zAM0quFpzoVJvFIdMVceVloBWUUygQWPWY=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=R2FOiSdCR2U2IlAD+rA5yImr0vVynrEo/YLjYYH736Dz0JNcPznpADwT3GYMq6RfONlF2/QwnRjvVw9yB3HnqnEbNjsO/XsnacKcbzmdLYC37RUcT6df5jwMsWCpjonJQ+v6VLwEm5xuKGtrhAd2cnrp0lE6PPf37TIQrZ6tVqc+q+uYEMHAr+xRujhfFiDRS9eDZzRSD+xteX68Kor3FcrWK5XbVbw9N+CT2y5DrtPc/onkUO0UjFQqmzUQ6s95awkhABjAXlWhpJLbRIhWB9JlZQRKOFnD+qPVnRcBc13P5SGr48YbD9H0RUVcGSWuLD8wWXBhS/IM73C6dI9IiQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPSA id 44F501800566;
	Wed, 30 Dec 2026 13:07:42 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 18:37:23 +0530
Message-ID: <20261230130723.7088-3-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230130723.7088-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230130723.7088-1-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX9qx0wxm+wuOg
 Cxh7q1ioR1TQb7grPnTaISyyHhcu6jfPJQZBrEb0DnEG2BUSo5iefFelBPXGXrv5g3ls37XRDDk
 Dq3KghFX3Ytu17TQfUsWEIHRbCcFkV4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX4of/Sz5uwMeE
 wCAwa9uTUaErX6RVYAetyDBgFrhf8Dgzut+MEjhx5QbSsoBTLZA4x7FqoQr06qxqzE2OSd6WERG
 xy/ptbZPgd+fCcwEwgkvDI7E/2qx0vmJ9nn4ilpbwcLWZ3GlqLJH8RsRWsEO1n6uaEzT/IK/a8X
 kJyc8Ziq38nZe+S8ds4msNTRIm6ESl4Ta8t6toaJMhHsP5tI6iteqtoNt9x3y7d06uWOCgka3tk
 mKurq1F2s9PImS/zThRxp43eY7CT1IS0nsqmu4Zmm0qB/w9YD5gjKxJ1uzA+OFfGIF1yLcOul4a
 /f3UEt8os0sGaluo5RPFP7xvDooridTjmDiS7Wt3AxUGVgjTMAcaxyJ//kaF0I=
X-Proofpoint-GUID: ge8ioRg4t6FH6vfW2WV9BdpIehfOjGbg
X-Authority-Info-Out: v=2.4 cv=WMXqzXsR c=1 sm=1 tr=0 ts=6b350223
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22
 a=wG_hwgY8LjaoynV9rlWb:22 a=SUtkaYZUAAAA:8 a=4oEcq0gnLqDhuL2ORrgA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-ORIG-GUID: ge8ioRg4t6FH6vfW2WV9BdpIehfOjGbg
X-JNJ: AAAAAAABevJPDsTInROWhvlGCIWUZxnHJYgXg0mtSx8g0JCpqZLNvBLFEK7TBBHSQr7GeK
 8RYdl29I9LOq8LuE54ah+gB2hyuM8V/Afpxg3SCwwWBwcW+pSBqa4GKCvBWI1yp9SK7uUW
 dgzaU1KtSLtvKFN0wei5ajPoXbjeASX6LB8PovkO3x/ezBJAEJMQEa9fpymEEIhEQXNdJX
 p7Bcm9OC4LXv5cC/r9vn5GShTadE4nn6GzDXy5hmWgnCbJXnc8ukV+3MBJ8xq3SHx4Kf6i
 z3OX6Sb0BqxO3pxbLhMVEHD8c6gSKizGKCKhMMNeT5LbSRf/S/C0itdBG1vwcZ/UMVVsPo
 iq3xxSylcCw1tazA1hbki8pNq3mflbqUfD+yDat0HqgBx/JhgXXZhlSjblZUGXMY3Ykx/+
 a7GLleLYfBkKzx9GpToeavRagBRF+MalZD6C35klmr+cw+NzZXur5+p9vOgvKQiTiA/Em+
 EiTbwXec6gSsXhVhaqDWKwCQ2EYUb7n1vMdZuIZkOY9hdanAwiFKHlGfdwmyTDNBZ+o8hr
 cgKabbI1FY+XhxKrRzUoxnzXnTgDrRZHkRHC5OTYeGmEUclBPgwYqw5Gl9xrwO8jwJyR0e
 FD2NNti6hYep/yboIPl+FCoOOxcpG4K/rFK/nkW/4HnlgQXPAJBoMYXE7UatTLBMxJ89Gj
 lbCj7VI+WCX+Jc0Pp81GoukfvI6r1Fgf6DwcFPotYq+pmDSzwYpC1nk3eyEZufVZqdQo0h
 2EaCduHeFvBB8AHASPEod16SHISuCBEeMS3ISFK9gjFhXWuzO6btKueL38lk7Mnj/6oNy8
 52YArCsZr3ZNWq9nk2BsaM5cIRBz

HP firmware packages mix two ACPI string encodings. Values produced by
ACPI buffer-to-string conversion are space-separated "0xNN" tokens, but
package literals and values produced by ACPI ToString() are plain ACPI
strings.

Keep hp_convert_hexstr_to_str() unchanged and add a wrapper
hp_convert_acpi_string() returning char * or ERR_PTR(). The wrapper tries
the existing hex-token decoder first and only falls back to a plain copy
when that returns -EINVAL/-EFAULT. Any input that decoded before takes
the same path; plain strings that previously failed now parse.

Use the wrapper for package string fields that can contain either form
(attribute names, enumeration strings, string package strings and common
prerequisites). Do not select a parser by attribute type or element
index.

Tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30): 32 enumeration
attributes and 21 string attributes enumerate; Battery Health Manager
reads and writes, and the Setup Password authentication object is
created.

Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 57 ++++++++++++++-----
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  1 +
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  8 +--
 .../x86/hp/hp-bioscfg/string-attributes.c     | 11 ++--
 4 files changed, 52 insertions(+), 25 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index b945e14..b9b9297 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -399,6 +399,39 @@ static int hp_alloc_attributes_data(int attr_type)
 	}
 }
 
+/**
+ * hp_convert_acpi_string() - Convert an ACPI package string to plain text
+ *
+ * @input: ACPI string contents
+ * @input_len: Length of @input
+ *
+ * HP BIOS packages encode strings either as space-separated "0xNN" tokens
+ * (ACPI buffer-to-string conversion) or as plain ACPI strings (literals
+ * and ACPI ToString() results). Try the hex-token decoder first so valid
+ * hex inputs keep their existing behavior, then fall back to a plain copy.
+ *
+ * Return: allocated string, or ERR_PTR() on failure.
+ */
+char *hp_convert_acpi_string(const char *input, u32 input_len)
+{
+	char *str = NULL;
+	int len = 0;
+	int ret;
+
+	if (!input)
+		return ERR_PTR(-EINVAL);
+
+	ret = hp_convert_hexstr_to_str(input, input_len, &str, &len);
+	if (!ret)
+		return str;
+
+	if (ret != -EINVAL && ret != -EFAULT)
+		return ERR_PTR(ret);
+
+	str = kmemdup_nul(input, input_len, GFP_KERNEL);
+	return str ? str : ERR_PTR(-ENOMEM);
+}
+
 int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len)
 {
 	int ret = 0;
@@ -485,7 +518,7 @@ int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 				    int *elem, int *eloc, u32 int_value,
 				    char **str_value, struct common_data *common)
 {
-	int value_len;
+	char *prereq;
 	int reqs;
 	int size;
 
@@ -531,14 +564,13 @@ int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 				return -EINVAL;
 			}
 
-			if (hp_convert_hexstr_to_str(obj[*elem + reqs].string.pointer,
-						     obj[*elem + reqs].string.length,
-						     str_value, &value_len))
+			prereq = hp_convert_acpi_string(obj[*elem + reqs].string.pointer,
+							obj[*elem + reqs].string.length);
+			if (IS_ERR(prereq))
 				continue;
 
-			strscpy(common->prerequisites[reqs], *str_value);
-			kfree(*str_value);
-			*str_value = NULL;
+			strscpy(common->prerequisites[reqs], prereq);
+			kfree(prereq);
 		}
 		if (size)
 			*elem += size - 1;
@@ -726,7 +758,6 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
 	struct kset *temp_kset;
 
 	char *str_value = NULL;
-	int str_len;
 	int ret = 0;
 
 	/* Take action appropriate to each ACPI TYPE */
@@ -759,14 +790,12 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
 		temp_kset = bioscfg_drv.main_dir_kset;
 
 	/* convert attribute name to string */
-	ret = hp_convert_hexstr_to_str(elements[NAME].string.pointer,
-				       elements[NAME].string.length,
-				       &str_value, &str_len);
-
-	if (ret) {
+	str_value = hp_convert_acpi_string(elements[NAME].string.pointer,
+					   elements[NAME].string.length);
+	if (IS_ERR(str_value)) {
+		ret = PTR_ERR(str_value);
 		pr_debug("Failed to populate integer package data. Error [0%0x]\n",
 			 ret);
-		kfree(str_value);
 		return ret;
 	}
 
diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
index 8a3e21c..83bc312 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
@@ -486,6 +486,7 @@ size_t hp_calculate_security_buffer(const char *authentication);
 void *hp_ascii_to_utf16_unicode(u16 *p, const u8 *str);
 int hp_get_integer_from_buffer(u8 **buffer, u32 *buffer_size, u32 *integer);
 int hp_get_string_from_buffer(u8 **buffer, u32 *buffer_size, char *dst, u32 dst_size);
+char *hp_convert_acpi_string(const char *input, u32 input_len);
 int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len);
 int hp_encode_outsize_for_pvsz(int outsize);
 int hp_enforce_single_line_input(char *buf, size_t count);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index ac944c1..a57ae03 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
@@ -145,11 +145,9 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 		switch (enum_obj[elem].type) {
 		case ACPI_TYPE_STRING:
 			if (PREREQUISITES != elem && ENUM_POSSIBLE_VALUES != elem) {
-				ret = hp_convert_hexstr_to_str(enum_obj[elem].string.pointer,
-							       enum_obj[elem].string.length,
-							       &str_value, &value_len);
-				if (ret) {
-					kfree(str_value);
+				str_value = hp_convert_acpi_string(enum_obj[elem].string.pointer,
+								   enum_obj[elem].string.length);
+				if (IS_ERR(str_value)) {
 					str_value = NULL;
 					continue;
 				}
diff --git a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
index c433b67..6a95d55 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
@@ -136,7 +136,6 @@ static int hp_populate_string_elements_from_package(union acpi_object *string_ob
 						    int instance_id)
 {
 	char *str_value = NULL;
-	int value_len;
 	int ret = 0;
 	u32 int_value = 0;
 	int elem;
@@ -154,12 +153,12 @@ static int hp_populate_string_elements_from_package(union acpi_object *string_ob
 		switch (string_obj[elem].type) {
 		case ACPI_TYPE_STRING:
 			if (elem != PREREQUISITES) {
-				ret = hp_convert_hexstr_to_str(string_obj[elem].string.pointer,
-							       string_obj[elem].string.length,
-							       &str_value, &value_len);
-
-				if (ret)
+				str_value = hp_convert_acpi_string(string_obj[elem].string.pointer,
+								   string_obj[elem].string.length);
+				if (IS_ERR(str_value)) {
+					str_value = NULL;
 					continue;
+				}
 			}
 			break;
 		case ACPI_TYPE_INTEGER:
-- 
2.56.1

