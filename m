Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653261;
	b=jbNlA2MmmuIQDG0Tzvo5vlsKT0CRMd//WvR+Xv06JcUNeV7lx7wWxwYWDEhAhndPYs3q
	 u4BQlVZlb8n67g4twA0My2J1txGru6lRs85lQEnHepyyvoCaWbFgotuFQs07nHRSky4Ht
	 pWOKWWP4sojfBjq1NXJLd9YAyDmhjjDIdgV4lEQYukCjRCb8XHG4F+HJKrZVlXagx9sOD
	 WGC1q7InN1Nw0xmOxgdzA+kPR83xx2hi398LEf6770WTZ5XJOlAwqJ/YOhWgRCc+ZnQNw
	 4JoJBfhAM6/1Xk040EUEo/odp7ZNHs5Jk2b0RLIF63YcLSpHgz7z3BLKTJJtBnzEhnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653261;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ;
	bh=A/es6k9RbJ+RUdGrsvpoQ5QbBQtIHfVYAzAmEALADas=;
	b=hjQA2+/pTnRrIrF5MI8dLbVkPwNwIVXWahe72APb2VBJf7SGPLsXG8KlgRObYSr0f91X
	 KYHX7C4m1g5u925rIxp9zibNL1Kn4sYyYD5VXlSfJw23NiKaDP2QsziBlgC0vNPxl84+U
	 4wEYGavmjpIC7iIQIV1xp5AQ5m0nQm3GqkygzoZf7m+HKZlB46TQG6aNo5s6P6IoDn90I
	 BvjkbOgZNMIVcP+xP+kEJV4IaIq0glJaKiXGOd0tO4HLAnHwYL4jY/vY50sDnn/V/oUq1
	 7rB9I462QQAZhDLNG80bCj/gQ6S1eWBJskgQJLt8EvQOpwEI0bHexJKmorlfiQdjh1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=hVci2m9w;
	arc=none smtp.remote-ip=57.103.89.141
Received: from outbound.ci.icloud.com (ci-2005a-snip4-11.eps.apple.com [57.103.89.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F399F606A695
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F399F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=hVci2m9w
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPS id 18173180076D;
	Wed, 30 Dec 2026 17:54:17 +0000 (UTC)
X-ICL-RepId: 01a2c816-a922-7582-9423-2efaf01426a8
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798653260; x=1830189260; bh=A/es6k9RbJ+RUdGrsvpoQ5QbBQtIHfVYAzAmEALADas=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=hVci2m9wlaEFIuhpDWcbLweliV0B5ZX+KQacY7u7yUXMvvsAKrUbnlF7fWzPfxhYH6+EUpgzty7+/B7DE8+3B0r0Zz7tXamztH1xKSctmyaVUDqHQunW4k+gYzS6FYhq8krhvZyVudPhQif/olVyox3yaXDeCBglyUsEQybVySixVpAeBVkAL0KV+bFHEoXmIhT3+vhBT+ZjcqAG/fJRmzrPlHCv4VzDzy7rGMUKnDnhHDpPvMW/2sxH2w6lRp0NkIffSR8ywJdSsMuMUhI6LWg1nVTa2PZ0lbZ5vs4K4HgDQpdDDd09lxwccnKsleqDjyo6GV60v8dxA0oGegx6JQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPSA id F190A1800773;
	Wed, 30 Dec 2026 17:54:14 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 5/7] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 23:23:45 +0530
Message-ID: <20261230175347.19935-6-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX6kAVQ8iE9r4w
 ty//BSzjZOfIxNVWWj1beiaQFr7w0XgAq/2mknxpL5FPixk5VGdO/p/+Dk6AbJwQIzZp5Sob1Fi
 /q4J6xaLnFtQButqB98PuZm0awfQZqc=
X-Authority-Info-Out: v=2.4 cv=abH0Dhot c=1 sm=1 tr=0 ts=6b35454a
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22
 a=P7etdGM06G5P9IIgWVMO:22 a=SUtkaYZUAAAA:8 a=wa_G-IXeZyatpxPOgnsA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-ORIG-GUID: bU2CJEbJwqzBZEbbdS-mcBP5pW_2QZDw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX9kEkGZ5xqEh/
 YHqc3LaaWnC+lDoCNuSebd4mU/cVO+KmFgDyhiAt3c+mlb4Jc87FXVH+XmXl0TBgLIcT0E7n95+
 Pu4bhZ+CFztszupI6lfkoxRN6t//538ztGearFO4C86pk0ZdRulhIoyrM+UWb2CrrV9pIueEByN
 YWxWsYbfDl0JRYDjOWMWF/3QraybobpS2Jp9mXmlywyXkK26JwpgrLRVB+P3lj0SlZKDyAo0joT
 eePnJdrtQz96WpcNBaWy5bHlste33Ydvy5e1u44xHF5cMxITBolVvnbFkGRoRZmGFwG9iNWE2s5
 X3B44eCKua9evEv/daMwlK8tQBM0YQF0DoJpbO11OFKqe7yuPb9wQDRufCqwHQ=
X-Proofpoint-GUID: bU2CJEbJwqzBZEbbdS-mcBP5pW_2QZDw
X-JNJ: AAAAAAABJT0nddjQ5S70rNPv1WHu4yvfHCw+FIQwP+GxHyj0vdKPDrgvjcOPeStEMBrUR+
 7LBZEWCAua7YuhFvsSko8Lif+KYS136qWfdhyYhvvTCQTpk4+xfaQ/lBNIT6X5Zldt0tfW
 DW1kQTOaRTaehqPde/O8D1AaOnbt16CChXQfoXjobY/Pom+3OeGiamMWI/synmx7yA/6x5
 /eExmA8DPY+UKAZd37+TkxZE+4gSCEtxqkrg+uMh2cBNSgXstbRJCdUcEy0uNQVo1Sm/aE
 rh2xNOPchi0u92GKgtvK2U/lHKhFkRFkou+odTWeCCEqiIDWF2mctikUsDsQoegamvbUc9
 Kn/fMidYhybGLh56Ly9HfwGb0jBnToHR7DTMp2ktZES4SYaop8i47wKC+GBHf/Rg7hH47A
 MX4aTwxPlvhcCOYTA5l9YFtmQ24wjGsAi31igOTntLvcbQUI83dWgRS1DsIV6V+EX5p2BQ
 pWXEtNT7DEVICX76VVlWV+yNRLIXK7RWPVOaPqJxMoKCIAhmcvnYH2YFN9kUTczj1c6ohB
 5QyxUFSHIN3MbRC+1t+aClHViQ0oeDSKFcXyTFS9NRO3A6kLBxpBuLn44EbKVabR5TmBVf
 fYhbDCcWJccuvGixBI8VNKXKPOl1fJYVR6XfAFNzwEMoEjzsey3Rf8C2W6mumqerp4iapD
 mJ21YlwmSXcCjzVWyg3OBPVvCb9WDFR7fZXsKOOieFqA7d/6QSz/zgikBR71XXZpf6GVfU
 JZKWUOXahAADVs4uPXwj/+eaqcsHH+hb0c1O9P04FohlxDYVLlpxAAeju4EqEJfmJRWxIt
 seUOmFZMTFZbKsJE788UMfybRQxy

HP firmware packages mix two ACPI string encodings. Values produced by
ACPI buffer-to-string conversion are "0xNN" tokens, but package literals
and values produced by ACPI ToString() are plain ACPI strings.

The hex-token decoder skips chunks it cannot parse and succeeds if any
5-byte chunk parses as hex, so a plain string like "Enabled" is
partially decoded as garbage. Validate that the entire input consists
of "0xNN" tokens separated by one consistent delimiter (spaces for
implicit conversion, commas for ToHexString), with no trailing
delimiter, before using the decoder. Add hp_convert_acpi_string()
returning char * or ERR_PTR(); it calls hp_convert_hexstr_to_str() only
for validated hex-token strings and otherwise copies the string with
backslash and control characters escaped like the other decode paths.
The decoder is now only called from the wrapper, so make it static.

Use the wrapper for all package string fields: attribute names,
enumeration strings and possible values, integer and string values,
ordered-list values and elements, password encodings, and common
prerequisites. Pass the common helper's str_value as const since it
only reads it for PATH. Propagate -ENOMEM from string conversion in
enumeration and password parsing. Clear ordered_list elements_size
before going to exit_list for an error or empty elements string, and
skip empty password encodings strings.

Tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30): 32 enumeration
attributes and 21 string attributes enumerate; Battery Health Manager
reads and writes, and the Setup Password authentication object is
created.

Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 122 +++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   4 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  21 ++-
 .../x86/hp/hp-bioscfg/int-attributes.c        |  12 +-
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  27 ++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  30 +++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  13 +-
 7 files changed, 158 insertions(+), 71 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index e71eb05..3497ce1 100644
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
@@ -456,6 +457,91 @@ int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *
 	return ret;
 }
 
+/**
+ * hp_is_hexstr() - Check if a string is a sequence of hex-byte tokens
+ * @input: String to check
+ * @input_len: Length of @input
+ *
+ * ACPI buffer-to-string conversion emits each buffer byte as a two-digit
+ * hexadecimal number prefixed with "0x". Implicit conversion separates the
+ * tokens with spaces, while ToHexString uses commas. The whole string must
+ * use one consistent separator and must not end with a separator.
+ *
+ * Return: true if the whole string follows one of those formats.
+ */
+static bool hp_is_hexstr(const char *input, u32 input_len)
+{
+	char sep = 0;
+	u32 i = 0;
+
+	while (true) {
+		if (input_len - i < 4)
+			return false;
+
+		if (input[i] != '0' ||
+		    (input[i + 1] != 'x' && input[i + 1] != 'X') ||
+		    hex_to_bin(input[i + 2]) < 0 ||
+		    hex_to_bin(input[i + 3]) < 0)
+			return false;
+
+		i += 4;
+		if (i == input_len)
+			return true;
+
+		if (sep && input[i] != sep)
+			return false;
+		sep = input[i];
+		if (sep != ' ' && sep != ',')
+			return false;
+		i++;
+	}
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
+ * the token format; plain strings are copied with backslash and control
+ * characters escaped the same way as decoded hex tokens.
+ *
+ * Return: allocated string, or ERR_PTR() on failure.
+ */
+char *hp_convert_acpi_string(const char *input, u32 input_len)
+{
+	size_t size;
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
+	size = (size_t)input_len * 2 + 1;
+	str = kmalloc(size, GFP_KERNEL);
+	if (!str)
+		return ERR_PTR(-ENOMEM);
+
+	len = string_escape_mem(input, input_len, str, size - 1,
+				ESCAPE_SPACE | ESCAPE_SPECIAL, "\\\r\n\t");
+	if (len > size - 1)
+		len = size - 1;
+	str[len] = '\0';
+	return str;
+}
+
 /**
  * hp_get_common_data_from_package() - Parse the package elements shared
  * by every attribute type (PATH..SECURITY_LEVEL)
@@ -469,8 +555,7 @@ int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *
  * @int_value: Integer value already decoded by the caller for *@eloc,
  *	       when applicable
  * @str_value: String value already decoded by the caller for *@eloc, when
- *	       applicable; reused and reset to NULL while walking
- *	       PREREQUISITES, same as the caller does with its own copy
+ *	       applicable; read only for PATH
  * @common: Destination common_data struct for this attribute instance
  *
  * Called by each type's own hp_populate_*_elements_from_package()
@@ -483,15 +568,15 @@ int hp_convert_hexstr_to_str(const char *input, u32 input_len, char **str, int *
  */
 int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 				    int *elem, int *eloc, u32 int_value,
-				    char **str_value, struct common_data *common)
+				    const char *str_value, struct common_data *common)
 {
-	int value_len;
+	char *prereq;
 	int reqs;
 	int size;
 
 	switch (*eloc) {
 	case PATH:
-		strscpy(common->path, *str_value);
+		strscpy(common->path, str_value);
 		break;
 	case IS_READONLY:
 		common->is_readonly = int_value;
@@ -534,14 +619,13 @@ int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 			if (obj[*elem + reqs].type != ACPI_TYPE_STRING)
 				continue;
 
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
@@ -729,7 +813,6 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
 	struct kset *temp_kset;
 
 	char *str_value = NULL;
-	int str_len;
 	int ret = 0;
 
 	/* Take action appropriate to each ACPI TYPE */
@@ -762,15 +845,14 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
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
index 8a3e21c..3b05d94 100644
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
@@ -502,6 +502,6 @@ int hp_wmi_error_and_message(int error_code);
 int hp_get_common_data_from_buffer(u8 **buffer_ptr, u32 *buffer_size, struct common_data *common);
 int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 				    int *elem, int *eloc, u32 int_value,
-				    char **str_value, struct common_data *common);
+				    const char *str_value, struct common_data *common);
 
 #endif
diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index 33d0d74..5020af3 100644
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
@@ -146,11 +145,10 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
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
+					ret = PTR_ERR(str_value);
 					str_value = NULL;
 					if (ret == -ENOMEM)
 						return ret;
@@ -189,7 +187,7 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 		case PREREQUISITES:
 		case SECURITY_LEVEL:
 			ret = hp_get_common_data_from_package(enum_obj, enum_obj_count,
-							      &elem, &eloc, int_value, &str_value,
+							      &elem, &eloc, int_value, str_value,
 							      &enum_data->common);
 			if (ret)
 				return ret;
@@ -233,11 +231,10 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 				if (value_obj->type != ACPI_TYPE_STRING)
 					continue;
 
-				ret = hp_convert_hexstr_to_str(value_obj->string.pointer,
-							       value_obj->string.length,
-							       &str_value, &value_len);
-				if (ret) {
-					kfree(str_value);
+				str_value = hp_convert_acpi_string(value_obj->string.pointer,
+								   value_obj->string.length);
+				if (IS_ERR(str_value)) {
+					ret = PTR_ERR(str_value);
 					str_value = NULL;
 					if (ret == -ENOMEM) {
 						enum_data->possible_values_size = out_values;
diff --git a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
index 15a940c..b95376a 100644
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
 			if (eloc != PREREQUISITES) {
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
@@ -198,7 +198,7 @@ static int hp_populate_integer_elements_from_package(union acpi_object *integer_
 		case PREREQUISITES:
 		case SECURITY_LEVEL:
 			ret = hp_get_common_data_from_package(integer_obj, integer_obj_count,
-							      &elem, &eloc, int_value, &str_value,
+							      &elem, &eloc, int_value, str_value,
 							      &integer_data->common);
 			if (ret)
 				return ret;
diff --git a/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
index be858de..f855f2f 100644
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
 
@@ -153,11 +151,12 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 		switch (order_obj[elem].type) {
 		case ACPI_TYPE_STRING:
 			if (eloc != PREREQUISITES && eloc != ORD_LIST_ELEMENTS) {
-				ret = hp_convert_hexstr_to_str(order_obj[elem].string.pointer,
-							       order_obj[elem].string.length,
-							       &str_value, &value_len);
-				if (ret)
+				str_value = hp_convert_acpi_string(order_obj[elem].string.pointer,
+								   order_obj[elem].string.length);
+				if (IS_ERR(str_value)) {
+					str_value = NULL;
 					continue;
+				}
 			}
 			break;
 		case ACPI_TYPE_INTEGER:
@@ -191,7 +190,7 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 		case PREREQUISITES:
 		case SECURITY_LEVEL:
 			ret = hp_get_common_data_from_package(order_obj, order_obj_count,
-							      &elem, &eloc, int_value, &str_value,
+							      &elem, &eloc, int_value, str_value,
 							      &ordered_list_data->common);
 			if (ret)
 				return ret;
@@ -220,11 +219,17 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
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
+				ordered_list_data->elements_size = 0;
+				goto exit_list;
+			}
+			if (!tmpstr[0]) {
+				ordered_list_data->elements_size = 0;
 				goto exit_list;
+			}
 
 			part_tmp = tmpstr;
 			part = strsep(&part_tmp, COMMA_SEP);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 5a3ca91..9520fcb 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -225,7 +225,6 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 						      int instance_id)
 {
 	char *str_value = NULL;
-	int value_len;
 	int ret;
 	u32 size;
 	u32 out_values = 0;
@@ -246,11 +245,14 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 		switch (password_obj[elem].type) {
 		case ACPI_TYPE_STRING:
 			if (PREREQUISITES != eloc && PSWD_ENCODINGS != eloc) {
-				ret = hp_convert_hexstr_to_str(password_obj[elem].string.pointer,
-							       password_obj[elem].string.length,
-							       &str_value, &value_len);
-				if (ret)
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
@@ -282,7 +284,7 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 		case PREREQUISITES:
 		case SECURITY_LEVEL:
 			ret = hp_get_common_data_from_package(password_obj, password_obj_count,
-							      &elem, &eloc, int_value, &str_value,
+							      &elem, &eloc, int_value, str_value,
 							      &password_data->common);
 			if (ret)
 				return ret;
@@ -326,11 +328,10 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 				if (str_obj->type != ACPI_TYPE_STRING)
 					continue;
 
-				ret = hp_convert_hexstr_to_str(str_obj->string.pointer,
-							       str_obj->string.length,
-							       &str_value, &value_len);
-				if (ret) {
-					kfree(str_value);
+				str_value = hp_convert_acpi_string(str_obj->string.pointer,
+								   str_obj->string.length);
+				if (IS_ERR(str_value)) {
+					ret = PTR_ERR(str_value);
 					str_value = NULL;
 					if (ret == -ENOMEM) {
 						password_data->encodings_size = out_values;
@@ -339,8 +340,11 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 					continue;
 				}
 
-				strscpy(password_data->encodings[out_values], str_value);
-				out_values++;
+				if (str_value[0]) {
+					strscpy(password_data->encodings[out_values],
+						str_value);
+					out_values++;
+				}
 				kfree(str_value);
 				str_value = NULL;
 			}
diff --git a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
index 63b4d62..346d711 100644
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
 			if (eloc != PREREQUISITES) {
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
@@ -192,7 +191,7 @@ static int hp_populate_string_elements_from_package(union acpi_object *string_ob
 		case PREREQUISITES:
 		case SECURITY_LEVEL:
 			ret = hp_get_common_data_from_package(string_obj, string_obj_count,
-							      &elem, &eloc, int_value, &str_value,
+							      &elem, &eloc, int_value, str_value,
 							      &string_data->common);
 			if (ret)
 				return ret;
-- 
2.56.1

