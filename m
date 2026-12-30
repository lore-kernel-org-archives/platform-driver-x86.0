Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650179;
	b=Z5iFtbGtfotp+D3MlONTjMoGhAokRHOQjm1NMJzXNbX25X7Y1mXzg2590V8HSYUs5WI/
	 /JOQX8MahG9A5UcWJEIhBBAp86iycsYzgsnz43HpWy+EwY6AUOdFjD32YtqZN1jNUNMaO
	 s/raTG5y4M2BLKzqUzmsLP0AMmT8XtGoWeOeBIPieSTQNPo7lszUDvHqjzlinmZ+fKnZa
	 a6ZdGL7QWptJSTI8PZW2OFQb2orXkmh+6qQQxY0i8sYGG6PEWKQClFcVtIIIczWDj2lVE
	 HJPP6s49nLi2Q0PcvpTJHnGzw/gyYSd0BwYmhPwaBR/xHPX2t+mndWVm7WhBss8gcVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650179;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-JNJ;
	bh=jM1fWQPK8ZlPuVCpgknwUVZ2XiCzcUzZiLdUTdCziXU=;
	b=AcYFeC9s8qCRzJ6dQTpvyZQFrpR8Mgx8WIWHO9YDSQdjPhVJTY9XfeyM5b+m9muTdP2Y
	 uO1CJNt17xGrgGx01tiqslNhkMxkPrnHJOhE47sxKVt8qr6wwYzOcRVyEvZsaZgUDDq2I
	 k0Jc3bjCD/EvLHVobt35g/MCb4jh5Eu4bKmDl3azTC/YnOicXvRYuoQIjDBj08qfmqMja
	 N+9IsITqnnZS+b4TxHBh/RAA8dVAr3I9YG/pCUnqZXM+AA0uWnvuAYygmlN4XS3zqM1Bc
	 szBTek9qrBuuw7YPOfsgyWKhFAkqU4+UpYe0+GPA9Xpuq4oMtqr2ix7mfudxXIBqaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=LMrrsQt+;
	arc=none smtp.remote-ip=57.103.91.13
Received: from outbound.ci.icloud.com (ci-2001a-snip4-11.eps.apple.com [57.103.91.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4E3606A686
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C4E3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=LMrrsQt+
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-8 (Postfix) with ESMTPS id C718A1800122;
	Wed, 30 Dec 2026 17:02:56 +0000 (UTC)
X-ICL-RepId: 01a2c7e7-a49d-71b5-9e55-0e505e4febde
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798650178; x=1830186178; bh=jM1fWQPK8ZlPuVCpgknwUVZ2XiCzcUzZiLdUTdCziXU=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=LMrrsQt+VgWGi1Lz40pM1Hp6xrwCuOMlTb4CkYDEodrq1Zsfvj4oYwYQ0bnYrD5MW/A/fZonTiO6yrLYtNvBsilbdqNK+A1Bpi5M8CosgfMHHrZCgMswMrC1nlbYOs6WqiC89CaY5rHB3mZsiVyn/BXzhYM29cSKoVHMQQGcXWQOnq5ezkU7cQcAGKuDeyo7Cik7Uq/mI3pvOJE6O65AQrP6PxjNpHDvD/r9ulgNuJ/TOY0RN9WXyljfdIqHAHUVUjnWy5RLhPbQq7mYF63JqUELLQo9LdVfytLdW+FxvR0Gq/17lQs0wb9xTcBHuiSRV+x6lsyvAO340f/pjI1GBg==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-8 (Postfix) with ESMTPSA id 089C518004A5;
	Wed, 30 Dec 2026 17:02:53 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 3/5] platform/x86: hp-bioscfg: Check element types in multi-element string fields
Date: Wed, 30 Dec 2026 22:32:30 +0530
Message-ID: <20261230170232.8405-4-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230170232.8405-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230170232.8405-1-me@ciderboi.xyz>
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
X-Proofpoint-ORIG-GUID: pXUMpKuRbK5Td41Wv1sgUdK7mIs2Dnvr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXwTTfp1f4Mebj
 Qj12S/Fdx6ItKIrSBJL9OMeLj8o4XMXNbva4rBt6W4U1UMn5A5hqTYPYtAd/kZh4Aui2eQvnEbw
 wJ17qHWuKJ8LRFiZcZPMkKqNc41Bd9E=
X-Authority-Info-Out: v=2.4 cv=D4zSufRj c=1 sm=1 tr=0 ts=6b353941
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22
 a=y_sQRuLYfanAyLy2Fkar:22 a=SUtkaYZUAAAA:8 a=AkvEN6sHCw8Fo5HK23kA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX8jKZjkJ0zqqP
 GBvOLx4mWHaqg+hyQoEozp5W3QXkTsnOJvpl5o4Q1Xem5XFYACwC7hUGkis3kr01L+3JGuiLJdN
 GCSobFYIR3l92ech0+Yc4u3Z/MLHNHJAlpfUBu2c1SCUVQ7kxhyCTBMkq9X3A6veNW26gQTar0x
 4cHQTlrbFZXal+eFmJGP1ty0oqDDdIJwidJ+ubZnPFCxWxanoZRvkilwSfxUg/fxSUe8pr48hqX
 lMnPoLKJyWEiQAiVMHwTFx0mUtDP9Nf9LGJbmfXY3XcqomJJdzQholV72Xv2RhYjo492XJaI9fP
 wYBsXRf8CW36IpxOtfWK3ka2ZWNGHwjnhd+ZyAJC6y+/zjL0aT58N+UJfj2q0w=
X-Proofpoint-GUID: pXUMpKuRbK5Td41Wv1sgUdK7mIs2Dnvr
X-JNJ: AAAAAAAB6Lqn9FF+LnBe0nQO5xD35VnYAWvSHoWXFtZjcMhZOf0GfJZgKpTVq4VbE3c3zz
 ZJVm9C3HWZHLUuB4jAs11U5MZBgZIuprZihYh3xW2yDTzjL/rFtzM3dgdH1XM38SIb4rDn
 Mg7Ky0H3i/o7UlgkwXfPfQshlfvFVohoaSP55z+SMnLGaZoUEKED7Uy6BdhXqoghcznFIR
 i3GPYMLn1C2YRqGEblFinWJLpTP9WJpiB3/KXA0T0g7Q3TNFgD63ZQx319DF70M/PMra1q
 7TxmxeYhYuF4BVpusXq0PHS+55T8ic9ueYIrsb08GV7GSdQlXVFLtxr9cUwRwZlQKyQAkR
 4+NowcclZueAPSi9G7SX+fdhsKM0ZDwCLCxNCA3DcuSHlexAyGq3sLKaRUqLU+P1VUn+hM
 75Vj8fFwaF+e1zcHrSGsKgEFTTJpM6BfnM2g9g81hEGQeyOemvoQ0bh9kgNS6IWU0o0WVa
 BNAGm11p8MJeqr2vnvZf4o+Tw9JHOo1gTyXiMA6qBA+SZonQmN8p9RymPviVTAuK7RS+oz
 Kj5z6xAWh+/s8hu6tVg7+vmsISMJ9Ubm7F2JUZi2IXEd6NW1QjKejpBiRq8Fwre/1wCt6+
 n8pCp65GW6BA6Ir5QLd/g1D5CvAebJn27MgkAQ4/w2YIz34RzfUT0E/4cbFWBA4sbS9EV+
 xBryrPqP68g8oWT2YgsuSXQgfBAE05pmQWBOB9DVW4+B+rM+HX44eeK1JomXuwC21/Zv1j
 HkkKcFdxtvl4WbQBIAyyqbavP1gZjlzufMHg2bwXpl6d+hvvl0XULPFQ/yZ/B2oPgtje9S
 nQaWK0J1/rbZYYQD7zdwOBT5FJ0=

The prerequisite, enumeration possible-values and password-encoding
loops treat every package element as an ACPI string and read
union acpi_object string fields. A malformed package with a non-string
entry can make the driver interpret an integer as a string pointer.

Skip non-string elements before reading string fields. In the password
encoding loop, continue past non-string entries, compact the valid
encodings into their own output slots, store the real count and
propagate -ENOMEM.

Fixes: 0e0619a13da7 ("platform/x86: hp-bioscfg: consolidate common package-element parsing")
Fixes: 6b2770bfd6f9 ("platform/x86: hp-bioscfg: enum-attributes")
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

