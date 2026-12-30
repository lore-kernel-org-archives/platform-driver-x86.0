Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.75.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640822;
	b=ZQZsVEIWrdpZl7alUggBVElcDsRMOjiAOBuTWaBjOif0VMBo/aneg0IDtHHNDmbApr5b
	 RG1ZSOAfDrLK0GbXran1xrzieWMry/heHrX6VPQ2UzAWzj3WbQ1e9mTOmYnPHJLVYmcdM
	 FH5yqtOvVOsWJ+L5TS521SAFQEqJHjDpbA3Cdyxc10ZjYQR/VKreSJ4MC7CVip+sU88r7
	 duxLjUfITBMg1n5BJ9Rp2mabhGYJ1I/rd2vykvVhysoI0FGrYbzsMKE65rR9H0/VhKQ3Q
	 YtEy7cxJ+5WJvXqDZA+qYXYTDqQJGDz/cE+oOHzXBqzp6H02VvJ+weUy8WBJgsOqlhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640822;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-JNJ;
	bh=PpB6PWfaJaGR+P371snMGpGNwuryjAhs7UU01+Mg+po=;
	b=EgxgY012cJoT+tx22Rxak7VY6UUwQL3fewxaDkjiRDGqr+89Lmm8Lv38m1SRnsBaDwEs
	 Sa3nUYeoCPVGfe1NTofcedGBboHwHKHFaCnfretuusxl+w+FLkb3g/M67KB6i36zmeZ+L
	 RlJ2H7LbvdM+374FRIZP7QCE4LRcRlpa8UbvC9V88+daXQ/l0BEZ39xGhh8DoB9JIEAT+
	 5xdsQib04LupWL51sqNI8GOZGTPOKUfA3DykQ/MEIWInKtvGCESVtE1anuab4Mo27wvUi
	 HZp9b2mxtF7CwMn7/wLBm+9X6XG2Xe2tl5/7cf60Ab9Yd0VP/TpXV9BxaaI0s9aDLyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=rln+ku5t;
	arc=none smtp.remote-ip=57.103.75.52
Received: from outbound.ms.icloud.com (ms-2006g-snip4-10.eps.apple.com [57.103.75.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C4B606A682
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 14:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C4B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=rln+ku5t
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPS id CAA2F1800158;
	Wed, 30 Dec 2026 14:26:59 +0000 (UTC)
X-ICL-RepId: 01a2c758-de23-7406-8dfe-458b3c2a16b4
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798640821; x=1830176821; bh=PpB6PWfaJaGR+P371snMGpGNwuryjAhs7UU01+Mg+po=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=rln+ku5tLq6E6l9a/W1SovMk+pKBpSjYnd09sQNi2R943ILB+z2eS7MiiyOezLyFSEd1C/t+B9IzSs5zP9hZkgIrZkj4PFoP8LyEKzSCthMvXEvXHXE+DV9kUHfOyMWH6kg9XhOnQUUEGVSb+5LPZRy6WrB7AI/MHDaSvd7ftyO5uX9EpChFJXhvPTbHhAeqcBdLuFovQ49LtIZnbNiy795NBMM2TzljXkZTMk5BKaaZ1+ixtON9MswpTi4/dOsyPwAKoNzzkFjdYp76YpLAfReHH1bcsC74yOSbpvZHcjyHhxRn4ls7Eu7OfnS5fMNfmiWRJrZl/ftoxhHqFvunIw==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPSA id 2B5CA1800168;
	Wed, 30 Dec 2026 14:26:56 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 19:56:40 +0530
Message-ID: <20261230142640.4846-3-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1NSBTYWx0ZWRfX7yK7qcSCZ3th
 uX3l+ki7trpZ6ZZHYzOjvhE7QYzzmVSVUGOB9jeUrqRCf+1r4oh7NrKVDyN+3Cl3fVr8c0wQYoc
 QwyRboiTMEeBYR/UxgVUNJx//TsbFbE=
X-Proofpoint-ORIG-GUID: jwxnMvK9IT0s4NnVSw9OgLK8JnVlgqjf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1NSBTYWx0ZWRfX4JMxw3R3yQNJ
 6J8FhzPCa3+cNFe/NguqBwBZCkHtB/xJJH9XiJ79NH883JJJcz7N8w1UEzUAtcBEhSbpHEXontl
 TGKcNKeukn1/vwI1eEaacH9H4ZQW3jREGXh0Mswc1Nj0ZwWfeyzL6G4WUUxRvXadHa4YiXTaQQR
 gj85dQ/8C43Jfs6q22bk1tJSwsWJV3qniFijmKkJYjkEcarig/jeC2eYv2pkzafDNAsecZ0ZKQP
 gATypgmL50druUh13PwSoTbcrBGAVCMlhCJDz/+QpSUmBwqqABCnHysiT4N1sMVHIlFBLyrdmvN
 qSFwr3rfYW5x0jMH6dOWtS4QwpD4VZ01ibkmNqRkphtB0kMcm786Z5iqZQHmjU=
X-Authority-Info-Out: v=2.4 cv=X6LHu2Te c=1 sm=1 tr=0 ts=6b3514b4
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=871Mr51So83XRmefo0B0:22 a=SUtkaYZUAAAA:8 a=2UG1HgzyW6Kr8lEJGRoA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-GUID: jwxnMvK9IT0s4NnVSw9OgLK8JnVlgqjf
X-JNJ: AAAAAAABrQkOIxTTcVgFyn31Rz9zssHNtFffl4f/9azC0RMOGPQ9zujX1uNe3txKX7ZT3B
 NqVBBEBo/T6m5HyaGgvXRqb8gTdEnjUecKsAahpoet8f9G2V8SdibyDcRywYaZ9j5OJ69j
 x6t8zFC5s2xT6o6q8EeamRkrxJtVb8e/5n69DDi1CmTx8s1sXyeU2hBKWgMOt9ASqZ3QDH
 yHF0ArLAnZ+wVbamC0n8+ydoHdc7Plw3J6p0v4GJJXCPkT/w0cYfyxtGGJfsdEXlF4IYxC
 b3N59UdRPoAVIvO2+5a7bNsbjD1lnynenj03WdOuZyLw671CIXvyZboZ3/QPKJeeZmzD/F
 B2R/q4zik5E1RkOF7F+BDOd0DL2ocRqijTTf4rhfIk4WXFHkF4tRKdyr9VIjOMyAVRxohZ
 5qwUKxsPe4h29dPcrORIrjw8R/IyThrsEfWLxPvQ7XXHsiXGoMIXYh3h9s6Ff1yLbBdCgT
 8FhzZFo5CnvUDpvN+8TKRfv16jv+BggvVEUNQM4zxiXGmgsbQRxr2fsKWsc9wOTxqJVYAv
 7EqHeZmIgNAD144fBdDhjJB0WsZ/ptWZQVVvOuaJElAnTWwjOTbRa4wL0kXRGjUK1CuQcF
 DXJN64VjoQIU5ob7/6bFGwQhY4v8KqbSDXKqVa7wvKJe3Q6BZXj7HcpODNL0pvf4Qc7xle
 LVSH+hlY+vd7Lqrm/iKYsaUFdyHjcbTyh441RYOjWq4qbSZYFAEXsb1StV0jZQZHkmi+Xr
 Yzp8mi9DAKFgIoWDiIx83PX9/EntfO46gHah4EwfH2x5pPegW4I6Prb7uYDKnwUd7TuXys
 +LXgjYulsrHQk47FweeEwBT63LV52lQj1RhkzA3j4NA0Mg==

HP firmware packages mix two ACPI string encodings. Values produced by
ACPI buffer-to-string conversion are "0xNN" tokens, but package literals
and values produced by ACPI ToString() are plain ACPI strings.

The hex-token decoder skips chunks it cannot parse and succeeds if any
5-byte chunk parses as hex, so a plain string like "Enabled" is
partially decoded as garbage. Validate that the entire input consists
of "0xNN" tokens separated by spaces or commas before using the decoder.
Those are the formats emitted by ACPICA implicit buffer-to-string
conversion and ToHexString, and the decoder already accepted both due to
its five-byte step. Add hp_convert_acpi_string() returning char * or
ERR_PTR(); it calls hp_convert_hexstr_to_str() only for validated
hex-token strings and otherwise copies the input unchanged. The decoder
is now only called from the wrapper, so make it static.

Use the wrapper for all package string fields: attribute names,
enumeration strings and possible values, integer and string values,
ordered-list values and elements, password encodings, and common
prerequisites. Also compare eloc instead of elem in the ordered-list
and password string guards so a zero prerequisites_size cannot
pre-convert those fields before their dedicated handling. Stop leaking
the converted value when kstrtoint() rejects an integer attribute's
VALUE string.

Tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30): 32 enumeration
attributes and 21 string attributes enumerate; Battery Health Manager
reads and writes, and the Setup Password authentication object is
created.

Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 102 +++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   2 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  20 ++--
 .../x86/hp/hp-bioscfg/int-attributes.c        |  12 +--
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  22 ++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  26 +++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  11 +-
 7 files changed, 134 insertions(+), 61 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index b945e14..c500d6f 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -9,6 +9,7 @@
 
 #include <linux/firmware_attributes.h>
 #include <linux/fs.h>
+#include <linux/hex.h>
 #include <linux/module.h>
 #include <linux/kernel.h>
 #include <linux/printk.h>
@@ -399,7 +400,7 @@ static int hp_alloc_attributes_data(int attr_type)
 	}
 }
 
-int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len)
+static int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len)
 {
 	int ret = 0;
 	int new_len = 0;
@@ -456,6 +457,78 @@ int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *
 	return ret;
 }
 
+/**
+ * hp_is_hexstr() - Check if a string is a sequence of hex-byte tokens
+ * @input: String to check
+ * @input_len: Length of @input
+ *
+ * ACPI buffer-to-string conversion emits each buffer byte as a two-digit
+ * hexadecimal number prefixed with "0x". Implicit conversion separates the
+ * tokens with spaces, while ToHexString uses commas.
+ *
+ * Return: true if the whole string follows one of those formats.
+ */
+static bool hp_is_hexstr(const char *input, u32 input_len)
+{
+	u32 i;
+
+	if (!input_len)
+		return false;
+
+	for (i = 0; i < input_len; ) {
+		if (input_len - i < 4 ||
+		    input[i] != '0' ||
+		    (input[i + 1] != 'x' && input[i + 1] != 'X') ||
+		    hex_to_bin(input[i + 2]) < 0 ||
+		    hex_to_bin(input[i + 3]) < 0)
+			return false;
+
+		i += 4;
+		if (i == input_len)
+			break;
+
+		if (input[i] != ' ' && input[i] != ',')
+			return false;
+		i++;
+	}
+
+	return true;
+}
+
+/**
+ * hp_convert_acpi_string() - Convert an ACPI package string to plain text
+ * @input: ACPI string contents
+ * @input_len: Length of @input
+ *
+ * HP BIOS packages encode strings either as "0xNN" tokens separated by
+ * spaces or commas (ACPI buffer-to-string conversion and ToHexString) or
+ * as plain ACPI strings (literals and ACPI ToString() results). A string
+ * is only passed to the hex-token decoder when the entire input follows
+ * the token format; everything else is copied unchanged.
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
+	if (hp_is_hexstr(input, input_len)) {
+		ret = hp_convert_hexstr_to_str(input, input_len, &str, &len);
+		if (!ret)
+			return str;
+		if (ret != -EINVAL && ret != -EFAULT)
+			return ERR_PTR(ret);
+	}
+
+	str = kmemdup_nul(input, input_len, GFP_KERNEL);
+	return str ? str : ERR_PTR(-ENOMEM);
+}
+
 /**
  * hp_get_common_data_from_package() - Parse the package elements shared
  * by every attribute type (PATH..SECURITY_LEVEL)
@@ -485,7 +558,7 @@ int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 				    int *elem, int *eloc, u32 int_value,
 				    char **str_value, struct common_data *common)
 {
-	int value_len;
+	char *prereq;
 	int reqs;
 	int size;
 
@@ -531,14 +604,13 @@ int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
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
@@ -726,7 +798,6 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
 	struct kset *temp_kset;
 
 	char *str_value = NULL;
-	int str_len;
 	int ret = 0;
 
 	/* Take action appropriate to each ACPI TYPE */
@@ -759,15 +830,14 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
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
+		str_value = NULL;
 		pr_debug("Failed to populate integer package data. Error [0%0x]\n",
 			 ret);
-		kfree(str_value);
-		return ret;
+		goto pack_attr_exit;
 	}
 
 	if (!str_value || !str_value[0]) {
diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
index 8a3e21c..6d4b4ef 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
@@ -486,7 +486,7 @@ size_t hp_calculate_security_buffer(const char *authentication);
 void *hp_ascii_to_utf16_unicode(u16 *p, const u8 *str);
 int hp_get_integer_from_buffer(u8 **buffer, u32 *buffer_size, u32 *integer);
 int hp_get_string_from_buffer(u8 **buffer, u32 *buffer_size, char *dst, u32 dst_size);
-int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *len);
+char *hp_convert_acpi_string(const char *input, u32 input_len);
 int hp_encode_outsize_for_pvsz(int outsize);
 int hp_enforce_single_line_input(char *buf, size_t count);
 void hp_set_reboot_and_signal_event(void);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index 8e0cd2d..b4c2d48 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
@@ -128,7 +128,6 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 							 int instance_id)
 {
 	char *str_value = NULL;
-	int value_len;
 	u32 size = 0;
 	u32 out_values = 0;
 	u32 int_value = 0;
@@ -146,11 +145,9 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 		switch (enum_obj[elem].type) {
 		case ACPI_TYPE_STRING:
 			if (eloc != PREREQUISITES && eloc != ENUM_POSSIBLE_VALUES) {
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
@@ -219,17 +216,18 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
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
-							       &str_value, &value_len);
-				if (ret) {
-					kfree(str_value);
+				value_obj = &enum_obj[elem + pos_values];
+				str_value = hp_convert_acpi_string(value_obj->string.pointer,
+								   value_obj->string.length);
+				if (IS_ERR(str_value)) {
 					str_value = NULL;
 					continue;
 				}
diff --git a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
index 07654e8..3ba7f8d 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
@@ -141,7 +141,6 @@ static int hp_populate_integer_elements_from_package(union acpi_object *integer_
 						     int instance_id)
 {
 	char *str_value = NULL;
-	int value_len;
 	int ret;
 	u32 int_value = 0;
 	int elem;
@@ -159,11 +158,12 @@ static int hp_populate_integer_elements_from_package(union acpi_object *integer_
 		switch (integer_obj[elem].type) {
 		case ACPI_TYPE_STRING:
 			if (elem != PREREQUISITES) {
-				ret = hp_convert_hexstr_to_str(integer_obj[elem].string.pointer,
-							       integer_obj[elem].string.length,
-							       &str_value, &value_len);
-				if (ret)
+				str_value = hp_convert_acpi_string(integer_obj[elem].string.pointer,
+								   integer_obj[elem].string.length);
+				if (IS_ERR(str_value)) {
+					str_value = NULL;
 					continue;
+				}
 			}
 			break;
 		case ACPI_TYPE_INTEGER:
@@ -185,7 +185,7 @@ static int hp_populate_integer_elements_from_package(union acpi_object *integer_
 		case VALUE:
 			ret = kstrtoint(str_value, 10, &int_value);
 			if (ret)
-				continue;
+				break;
 
 			integer_data->current_value = int_value;
 			break;
diff --git a/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
index ccb1ea0..607e5e4 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
@@ -133,7 +133,6 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 							  int instance_id)
 {
 	char *str_value = NULL;
-	int value_len = 0;
 	int ret;
 	u32 int_value = 0;
 	int elem;
@@ -141,7 +140,6 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 	int eloc;
 	char *tmpstr = NULL;
 	char *part_tmp = NULL;
-	int tmp_len = 0;
 	char *part = NULL;
 	struct ordered_list_data *ordered_list_data = &bioscfg_drv.ordered_list_data[instance_id];
 
@@ -152,12 +150,13 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 
 		switch (order_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (elem != PREREQUISITES && elem != ORD_LIST_ELEMENTS) {
-				ret = hp_convert_hexstr_to_str(order_obj[elem].string.pointer,
-							       order_obj[elem].string.length,
-							       &str_value, &value_len);
-				if (ret)
+			if (eloc != PREREQUISITES && eloc != ORD_LIST_ELEMENTS) {
+				str_value = hp_convert_acpi_string(order_obj[elem].string.pointer,
+								   order_obj[elem].string.length);
+				if (IS_ERR(str_value)) {
+					str_value = NULL;
 					continue;
+				}
 			}
 			break;
 		case ACPI_TYPE_INTEGER:
@@ -220,11 +219,12 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 			 * Ordered list data is stored in hex and comma separated format
 			 * Convert the data and split it to show each element
 			 */
-			ret = hp_convert_hexstr_to_str(order_obj[elem].string.pointer,
-						       order_obj[elem].string.length,
-						       &tmpstr, &tmp_len);
-			if (ret)
+			tmpstr = hp_convert_acpi_string(order_obj[elem].string.pointer,
+							order_obj[elem].string.length);
+			if (IS_ERR(tmpstr)) {
+				tmpstr = NULL;
 				goto exit_list;
+			}
 
 			part_tmp = tmpstr;
 			part = strsep(&part_tmp, COMMA_SEP);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 7110c8b..081fd43 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -225,7 +225,6 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 						      int instance_id)
 {
 	char *str_value = NULL;
-	int value_len;
 	int ret;
 	u32 size;
 	u32 int_value = 0;
@@ -244,12 +243,15 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 
 		switch (password_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (PREREQUISITES != elem && PSWD_ENCODINGS != elem) {
-				ret = hp_convert_hexstr_to_str(password_obj[elem].string.pointer,
-							       password_obj[elem].string.length,
-							       &str_value, &value_len);
-				if (ret)
+			if (PREREQUISITES != eloc && PSWD_ENCODINGS != eloc) {
+				union acpi_object *str_obj = &password_obj[elem];
+
+				str_value = hp_convert_acpi_string(str_obj->string.pointer,
+								   str_obj->string.length);
+				if (IS_ERR(str_value)) {
+					str_value = NULL;
 					continue;
+				}
 			}
 			break;
 		case ACPI_TYPE_INTEGER:
@@ -313,16 +315,20 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 		case PSWD_ENCODINGS:
 			size = min_t(u32, password_data->encodings_size, MAX_ENCODINGS_SIZE);
 			for (pos_values = 0; pos_values < size; pos_values++) {
+				union acpi_object *str_obj;
+
 				if (elem + pos_values >= password_obj_count) {
 					pr_err("Error elem-objects package is too small\n");
 					return -EINVAL;
 				}
 
-				ret = hp_convert_hexstr_to_str(password_obj[elem + pos_values].string.pointer,
-							       password_obj[elem + pos_values].string.length,
-							       &str_value, &value_len);
-				if (ret)
+				str_obj = &password_obj[elem + pos_values];
+				str_value = hp_convert_acpi_string(str_obj->string.pointer,
+								   str_obj->string.length);
+				if (IS_ERR(str_value)) {
+					str_value = NULL;
 					break;
+				}
 
 				strscpy(password_data->encodings[pos_values], str_value);
 				kfree(str_value);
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

