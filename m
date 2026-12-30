Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.75.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643491;
	b=f98jgzHpltKOmXc5uYU7txoR2g67beiuqk+PFFHyASIDGrXzniknmGbP1H7pVChHf8xK
	 kYA4vd0ZnkYNG7oBH2FQzJdPKVYjnbBA/CQb0AzZ66PH8hny0rimZ8xWnJu+OdkXiV+Am
	 JROgv7YhKF0HRVCUkby9ta1Lexhadu0U0BYJMybEF7SGkEdHUpmL//OwOTOHoT5GGzW3I
	 voH4o6GsX7O8nW48VFTqszEuyof5LDZW8vLU0gS2xQOPHLSdXICphMcY/QOeXEtMu99rO
	 bS45i6z2lgCKDjhtd33vWV0ZuTNU3Jp7HuWX8BS+1E+aT1nyyoSICN8mHoQdOh5KFXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643491;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=QCVrK9n6/cssyJ4kRQk/d7y2O+mwkajYGxJS8aGFLLM=;
	b=ClR+e5vkW8f2MGpfMRSdUgr+gBPoEAL7uLmCB3V+66JlAHqRqQEDutyphsD4y2+3Rqti
	 e4z86myBEuxarko08j4nYfGXilGUEuQ7zK+zJqSu7svejva/TagHFA1cdKPkfMPctv0gm
	 6NniTIojKuQWOALzT1z4O4WnZavvq8PObZg0owf5j97E8Qy5xVTDDXl+QPaIInIql6x4B
	 +rGsIFyK/TLUqD7QFCfuYft8PGSUQgdGemr0YHke+US3mszgRnTpRISX6pMEVnWt+9Whl
	 6ykrRcl8f3hhpQD2JVFhskd1WCPAsiGb8OUrp8DTE2WLzF7Z5y65yzs5jx45ObX92PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b="WvSQAW/G";
	arc=none smtp.remote-ip=57.103.75.23
Received: from outbound.ms.icloud.com (ms-2006d-snip4-11.eps.apple.com [57.103.75.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7CA606A68F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 15:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7CA606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=WvSQAW/G
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPS id 93C161800392;
	Wed, 30 Dec 2026 15:11:27 +0000 (UTC)
X-ICL-RepId: 01a2c781-931f-7bf1-8536-5f3c5bb31ed3
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798643489; x=1830179489; bh=QCVrK9n6/cssyJ4kRQk/d7y2O+mwkajYGxJS8aGFLLM=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=WvSQAW/GRCBwzDVJz9WuywMLMdiwoR9Y+FN+qJOorFwvYAub5RGxqJIjta+JHXCqpaOOVv2CjBv99nVgoMe0Kf8UPkiq9bD/8Ttj1AhUqiNz0idSwMOwipQkuCQVXdmneJwcFIebNN6jL5JadyP41BUqz2ffBfunOnZbHrpNS92H97EK7KTunSb+os57xhKO6AtYagD3xZfk3TQC+0OMoyZhfp5HAoMBUZ8Tf4F4HRa0hwx/60PjvAX4g1gs7aYJMmmLWsnMk2Q4LsRbGdpRWbDixsRrUJN3dCVUyqz5WAqBp/yZkSOj4tXAvD06AqZEojPIcRvkL5rnU5Ih6rAgaw==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPSA id 9589A18000AA;
	Wed, 30 Dec 2026 15:11:24 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/2] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 20:41:06 +0530
Message-ID: <20261230151106.6320-3-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1OCBTYWx0ZWRfX7vIY3hbDvyWE
 4EQxSd5NppHIm06qeyWP07MG5jJAG3V/gnUK0eeSjUzc0SVnN3eyHSlTpKi8EoY+s5ydCBUGiHZ
 TsMeWXYHQaomZWQCC8wby0xGpYPzwqhr9erTu41mgdecd2QTpx+8Hb0VE+gfx3Ed22OMRtHASCT
 LEAWp1rR5g9+YIrpPpd0b22ESh/bPbYXJP4sNYOzzaGMWu4HS3rtahVCXHWC2dV+H33cXEAiq40
 1ZzD0SKvm5HvqQpTcQYxWnjrxcV2nDPb7WCi+M6+thf+S/0fv7VlZUTbG5pI7Zt+kn4EV23+WPL
 hvsoo8xrGPWkd9D/udL0RMhI8QG4/YFOevzRAQdmRBicMq79udZKsum+PuYvlo=
X-Proofpoint-ORIG-GUID: Vb4HOJdD6oZ2FhkRntvXlUxPlkmdhST4
X-Authority-Info-Out: v=2.4 cv=d65gWhjE c=1 sm=1 tr=0 ts=6b351f20
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=1eZBntpQQtp-Twv6SD3W:22 a=SUtkaYZUAAAA:8 a=4U0PS8LNGnLfX3VQ6qIA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-GUID: Vb4HOJdD6oZ2FhkRntvXlUxPlkmdhST4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1OCBTYWx0ZWRfX49dLEX59Fnjd
 O0zco5ZuxjoI1o/SkByRopQak4eoIJ4hd42Aiv/H7aXKJCRmOP+LDVhZqVVQShrz2BACGUq7ywz
 E80VYVf/b9+Vf+0NxVx4RNxwKdL4OE0=
X-JNJ: AAAAAAABEQG5o/LDHsM/JJI/Un9tNYY3pmRVLwtVOtVzyaxhEcDCxDLaMTVrl7kAc19xjr
 FBaluqJ2ct/KJW2hJuuCvDd9hVePvhfeXfQjMpjom0cjv0WxVaih16L6jOZXrvmd/d7fTH
 yD6MBaereevCPronbGOpaYH51IVWX2re7mnmQN7YKDCrQU466ELfRyF8I/DEvicV6pDQ0c
 +n/lY8n7SiyvOLpXQzA+LWBFnSvKU7klYzu6tzD2P2PbRscVqV2Lm/MCz61UHpnNFHHhlz
 6rsPlUVpnmvFZmz/d7KiDJ55ZnPLkcSn67QolJBYSFn11ZlFWixnFn3bbO5YP4UVTFE4Et
 nedCzFOPugac0Gx8B5J3Aev4TeXy5SJWHDjXd0Cofh0wlr08Sf9poqVW7Oos8ymkXSgUbH
 e+5lkFDezgWSBhoiAaRlrpKiiUIaVDbMufHyVmap+0UWvSucRHJ6mpKG+w842KO/cVjmQm
 /PU/KvAf3hPSVkToFRvA/Rt0L/uBONWJCsnadO+9Xq8bhpyA6+9KeldKPkD7jQiPlZBSEc
 ImLS0jYIZM1GGVs94HY7TR2nHMxj/62KYCYryAnUEzce8vRxpF7pM5PfzpaSDRe58MgSe/
 Ke3WDjRaLkmoEwPgZTP4ifxkSJudZEx+yVS8x+MRXH4Ox16eJoYHSXYaI+UrQjoUmPCPrD
 /HVOP9uRyF9TBnoa06l6+9J1aIsLAG8axYQbnpFaJTxBVl1SRRno3cYGJz8M85cucC7KWp
 xptpoctXRAW3oYXWzNVOYGnFZaLGrMrN13HfPUXxm7MYFMQfOcMKCG3K0Z+7/eBZNSDimB
 FBNjebESOQo0u187Ew==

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
prerequisites. Compare eloc instead of elem in the string guards so a
zero prerequisites_size cannot pre-convert those fields before their
dedicated handling, and check element types in the multi-element string
arrays before accessing their string fields. Pass the common helper's
str_value as const since it only reads it for PATH, and stop leaking
the converted value when kstrtoint() rejects an integer attribute's
VALUE string.

Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
Fixes: 6b2770bfd6f9 ("platform/x86: hp-bioscfg: enum-attributes")
Fixes: e6c7b3e15559 ("platform/x86: hp-bioscfg: string-attributes")
Fixes: 6f2c06d5a467 ("platform/x86: hp-bioscfg: int-attributes")
Fixes: 4b2672ec71a3 ("platform/x86: hp-bioscfg: order-list-attributes")
Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 125 +++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   4 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  25 ++--
 .../x86/hp/hp-bioscfg/int-attributes.c        |  16 +--
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  24 ++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  31 +++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  15 +--
 7 files changed, 167 insertions(+), 73 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index b945e14..3497ce1 100644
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
@@ -531,14 +616,16 @@ int hp_get_common_data_from_package(union acpi_object *obj, int obj_count,
 				return -EINVAL;
 			}
 
-			if (hp_convert_hexstr_to_str(obj[*elem + reqs].string.pointer,
-						     obj[*elem + reqs].string.length,
-						     str_value, &value_len))
+			if (obj[*elem + reqs].type != ACPI_TYPE_STRING)
 				continue;
 
-			strscpy(common->prerequisites[reqs], *str_value);
-			kfree(*str_value);
-			*str_value = NULL;
+			prereq = hp_convert_acpi_string(obj[*elem + reqs].string.pointer,
+							obj[*elem + reqs].string.length);
+			if (IS_ERR(prereq))
+				continue;
+
+			strscpy(common->prerequisites[reqs], prereq);
+			kfree(prereq);
 		}
 		if (size)
 			*elem += size - 1;
@@ -726,7 +813,6 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
 	struct kset *temp_kset;
 
 	char *str_value = NULL;
-	int str_len;
 	int ret = 0;
 
 	/* Take action appropriate to each ACPI TYPE */
@@ -759,15 +845,14 @@ static int hp_init_bios_package_attribute(enum hp_wmi_data_type attr_type,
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
index 8e0cd2d..6b23308 100644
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
@@ -219,17 +216,21 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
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
+				if (value_obj->type != ACPI_TYPE_STRING)
+					continue;
+
+				str_value = hp_convert_acpi_string(value_obj->string.pointer,
+								   value_obj->string.length);
+				if (IS_ERR(str_value)) {
 					str_value = NULL;
 					continue;
 				}
diff --git a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
index 07654e8..b95376a 100644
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
@@ -158,12 +157,13 @@ static int hp_populate_integer_elements_from_package(union acpi_object *integer_
 
 		switch (integer_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (elem != PREREQUISITES) {
-				ret = hp_convert_hexstr_to_str(integer_obj[elem].string.pointer,
-							       integer_obj[elem].string.length,
-							       &str_value, &value_len);
-				if (ret)
+			if (eloc != PREREQUISITES) {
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
index ccb1ea0..21aa743 100644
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
@@ -191,7 +190,7 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 		case PREREQUISITES:
 		case SECURITY_LEVEL:
 			ret = hp_get_common_data_from_package(order_obj, order_obj_count,
-							      &elem, &eloc, int_value, &str_value,
+							      &elem, &eloc, int_value, str_value,
 							      &ordered_list_data->common);
 			if (ret)
 				return ret;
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
index 42fc1a8..2dec408 100644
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
@@ -281,7 +283,7 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 		case PREREQUISITES:
 		case SECURITY_LEVEL:
 			ret = hp_get_common_data_from_package(password_obj, password_obj_count,
-							      &elem, &eloc, int_value, &str_value,
+							      &elem, &eloc, int_value, str_value,
 							      &password_data->common);
 			if (ret)
 				return ret;
@@ -312,17 +314,24 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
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
+				if (str_obj->type != ACPI_TYPE_STRING)
 					break;
 
+				str_value = hp_convert_acpi_string(str_obj->string.pointer,
+								   str_obj->string.length);
+				if (IS_ERR(str_value)) {
+					str_value = NULL;
+					break;
+				}
+
 				strscpy(password_data->encodings[pos_values], str_value);
 				kfree(str_value);
 				str_value = NULL;
diff --git a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
index c433b67..346d711 100644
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
@@ -153,13 +152,13 @@ static int hp_populate_string_elements_from_package(union acpi_object *string_ob
 
 		switch (string_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (elem != PREREQUISITES) {
-				ret = hp_convert_hexstr_to_str(string_obj[elem].string.pointer,
-							       string_obj[elem].string.length,
-							       &str_value, &value_len);
-
-				if (ret)
+			if (eloc != PREREQUISITES) {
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

