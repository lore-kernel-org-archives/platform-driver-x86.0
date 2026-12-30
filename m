Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648993;
	b=efYIZv2xKSKV7AGeIaZTDyxnU2Om1HEYO5+QIEDAj8C3fqC0DWRT001Jjb9+SCrrPXjD
	 LWLQq4sdX64rcnfVEHAsr4XemYvuxzpxwaznSK3xpAHaBjrO8CAQ96i1nf2PHGsYBs9sR
	 QBafNmc0aneOTcKbULZkGHBzB/Pk65DK4J1EULKTp1id1Ska/TCEdsZSnT7PGaopVYgYm
	 tdB6LZgl6G0WPlBmLTMZFIRpMmGJWtx9dBu97gpCr/P8NjrC38RsxzHh1RGl8DIkSrha4
	 lUCVvp/kTTyIvxwfmxWHgGkGXL+SY1JXAjJHhj8+PU+Ha0Bm2siSB2xqExT24O7AOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648993;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-JNJ;
	bh=va67NAAey7nIskbcCCfOl74VIoXN50BS4hC11mrwQyE=;
	b=ZAafgEvoZ91RC2CQ7eHEpAK8i+p9govww/dvSUV33mx9bndLABnYXODCpRi7GZEdht0d
	 T3WFwdJZsDD0jvWRz/q5HdOxvQceps1n9jWm4+sfoDkgoTW5nDs/oftNNeLeGgYHwCzus
	 RH7vl9vtUelOwMgwJ4u98WiUvadvC+0jQWUBm69vLRhcf+bdqUWsBpjmGRgZseXiHBYEv
	 5RyA1TGwTCDcOLKPmzFndO5fmhS8qVfE6H4/eTTmoFqKYSgUSqEPEe4xLnD/2WJGK3/ge
	 4q/baRrB7pYEGa+ECcgOMQI/BBDBMBpXogrMAcl/qR363fdfefOZ01KK0l2EOGkUEfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=ElaLnJ3b;
	arc=none smtp.remote-ip=57.103.89.36
Received: from outbound.ci.icloud.com (ci-2004d-snip4-3.eps.apple.com [57.103.89.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0CB606A686
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 16:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0CB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=ElaLnJ3b
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPS id 695E91800D60;
	Wed, 30 Dec 2026 16:43:10 +0000 (UTC)
X-ICL-RepId: 01a2c7d5-8aba-7acf-be40-c14a3048305e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798648991; x=1830184991; bh=va67NAAey7nIskbcCCfOl74VIoXN50BS4hC11mrwQyE=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=ElaLnJ3b6TnO5BQL8q9C0pSfXg8Nb0367MfFMZ1BzdNFhaPeKH9aiNXDEOpGg+iw1qREwLNjDqGFPvKAGeUIGnIVsGwczFw6tdf8wrfzCYivjSuVkh4zfmVfBsqOQiP/AUSrCJNaAIeECiFWHDhvtoZZcE+rG7p+beFFfGE0HlcbPsPS+kal9hZqfvq/OokKeCoUzb1UJslI1N+eATkFDDKhAWkkQg4nb5jozyNLoNc7t6072q2GVL26eVeL92dXeEfg+X0CN8/pxgQpjxTFd+kYNmCXkrSFbgfK2JXzRQuxioX/rZz4w0eQ1igOJGQVo8ouQG0sEXXCxQjex1ZFjg==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPSA id C342718001D1;
	Wed, 30 Dec 2026 16:43:03 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 5/5] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 22:12:36 +0530
Message-ID: <20261230164236.4832-6-me@ciderboi.xyz>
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
X-Proofpoint-GUID: pTja2mPeBQMmN-LI04C8MImacpBX79Yn
X-Proofpoint-ORIG-GUID: pTja2mPeBQMmN-LI04C8MImacpBX79Yn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfXzf26ypyeEP7q
 2d7cHu1jiuXFsaWUE1SZy5neYjVdAOR/2FTsdXzyYDTXwPtQUcVBtS9FmjY6PQ+b/Bl5OMfAS9D
 s4sVYb29NruFlL2U6nTgJcXdKqDa68k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfX6Y0IKNreyZOg
 M8kNw4pWuyxLxRshDqbaoERuNysFFneqLsEXoW8O8pL26NvowJpJ7GdvLpKHETUve+w0AVJg64A
 ZLoU2qHR0mu14V++R1nLbdNWeq7qAvbXMLph9cmpVUnNeybIJesEURD9Tus80drG9ARdetSqAxy
 oXw63XJklt5g0yfWBAWLILHDl4VkwzWYS96e7kAb0w65WS9JOgr//WEbeY61wag+3Ayd9PN1+KX
 A5aTpYQmNu26wXhf2Sdv65fGH0EscbNOJnC9lOPabfSMVwiB9f6vG48xjkqqqv4lIojuGO5q8uX
 GhqJnaE5WUSb+rQXMytpMJeZfFSPaF3chDcBhjVkQrXfCLKGpqFBS9wDtRz1Mw=
X-Authority-Info-Out: v=2.4 cv=KtjYSmWN c=1 sm=1 tr=0 ts=6b35349e
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=swJqQDZ2nBgzo9bayqaB:22 a=SUtkaYZUAAAA:8 a=wa_G-IXeZyatpxPOgnsA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABbAEYtCmfJpryyRMUnAxUOSq5BJb0NUdktxMsGe7JkbF4zstz0S9z6iikKdZ4K7
 4jjAaUkb4hLcuN6Ta6ByXUU9KshABYdpL1se9C7QWPoEPkgcetrzcMM4sIE3AUB9BSu0uK
 T7JL6CRNo/U3pQdvldQfIGxqwH171K2262QtHaM3ZEafoK2g1reLhkvMkmjWCo/UzJsT1B
 gw9nmbSlNZusyMKq6d0niNlRWGMloNlBma5m+A7BGos5ItCJzmuowkQlogR/fiE+hZ4E03
 M267rcpGWdwgTeIH/4WjVI9X9rtr56ZgwrmN+FulXR2VrlxrUI1z6NySkN7Lb8JomV1OZL
 b4DWyoKOrx+hUiGppqFVt7XeSiKOUAMOMiqLsM5HkCsuQ/JwBvCsEO5bAGSCHcqHvh7Spa
 nrGEdnhGN3CMAW1PIbyFF7h74lg3d8OfNAIyX17smbi4os5Q2oTizqhrcGvHkXiGV+wqQf
 583Lut/ZGWwQYzVETXPRSAMbi+iVq9LHl2PYmrg2sECC6y8KX3HkJJFa+9csjvEF46Vmqr
 h8DBpKDFQ5+0JkTI9ba2eaSCCZfFoI9GAMfy50w41wXy0NTjZlzTMfRYfxYfINin2Fp6Zu
 HpPwOf4dNEDm2RUagThQxC4Q3WbfuL2nCyYHeoAsjsNY9MZDvyyDj6qdhctb9Q9yf/Y6i1
 0sYpAN0HvYM002COpXP1gx6o4EFWnL2ylGZrnKJZtjFrfWK3HvtsLC2gMnjpUNqFj13Pu9
 ZdRYWSdzPquxgHLEtA+Wwh34/YMxTooyWAUP8epZBS7EXJ1px930NH3Ij0yt8Yr3nHlzjd
 EgZemNMeJFG914JSE9U=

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
only reads it for PATH. Preserve the old behavior for an empty
ordered-list elements string by going to exit_list instead of emitting
an empty element.

Tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30): 32 enumeration
attributes and 21 string attributes enumerate; Battery Health Manager
reads and writes, and the Setup Password authentication object is
created.

Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 122 +++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   4 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  19 +--
 .../x86/hp/hp-bioscfg/int-attributes.c        |  12 +-
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  24 ++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  23 ++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  13 +-
 7 files changed, 149 insertions(+), 68 deletions(-)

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
index fb93bdc..6b23308 100644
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
@@ -187,7 +184,7 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 		case PREREQUISITES:
 		case SECURITY_LEVEL:
 			ret = hp_get_common_data_from_package(enum_obj, enum_obj_count,
-							      &elem, &eloc, int_value, &str_value,
+							      &elem, &eloc, int_value, str_value,
 							      &enum_data->common);
 			if (ret)
 				return ret;
@@ -231,11 +228,9 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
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
 					str_value = NULL;
 					continue;
 				}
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
index be858de..afb98b4 100644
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
@@ -220,10 +219,13 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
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
+				goto exit_list;
+			}
+			if (!tmpstr[0])
 				goto exit_list;
 
 			part_tmp = tmpstr;
diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index b6047f0..2dec408 100644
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
@@ -245,11 +244,14 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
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
@@ -281,7 +283,7 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 		case PREREQUISITES:
 		case SECURITY_LEVEL:
 			ret = hp_get_common_data_from_package(password_obj, password_obj_count,
-							      &elem, &eloc, int_value, &str_value,
+							      &elem, &eloc, int_value, str_value,
 							      &password_data->common);
 			if (ret)
 				return ret;
@@ -323,11 +325,12 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 				if (str_obj->type != ACPI_TYPE_STRING)
 					break;
 
-				ret = hp_convert_hexstr_to_str(str_obj->string.pointer,
-							       str_obj->string.length,
-							       &str_value, &value_len);
-				if (ret)
+				str_value = hp_convert_acpi_string(str_obj->string.pointer,
+								   str_obj->string.length);
+				if (IS_ERR(str_value)) {
+					str_value = NULL;
 					break;
+				}
 
 				strscpy(password_data->encodings[pos_values], str_value);
 				kfree(str_value);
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

