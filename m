Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648982;
	b=X9f2pE7xphNOyZg+Z6t03EYeY+F48XlvsaIxVRzPy+JIzTedVzOr7a0u51bco7ley78l
	 8vd006naW/AuwQzcck9idfdBtn8AuUnWplTInJzw7aAbKFNdgCLpSUJRHL55A+wDU2AQB
	 U/GmkGXFxOUDKdXzux9KKfi9I6OuX+jjiltbSt6MeUMnPYExgG3Y5AdBUWSQu+dA355As
	 5+8H4xcs6t7x92L57UF9HXeZT30rGCHvHBhLSw0LnSEHWxKrKg8ImGZbeuYPJsK/qKeqk
	 LBjxmQHoN8tW4r64ZubFFYY0wptlUfgQaSoPkYWC/xkSmDZ1bjGiuIIjEpfcIKgE+Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648982;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:X-JNJ;
	bh=CoWnzgo19oeWlCIKc4DmE+PJ/fKf8HRY8SJeGNPX/qk=;
	b=r7ETleZlgXtewSbd08csIwlvFrGOthiOnGk3B6BdHtel5N/F0y8aY7KIUjOfqsXKF4i8
	 DR0oonUKq6tF8nZcY7INdVKbdg617+a+CpK4lPn3z5cupY4EWhCo17/FsuEOAqHIZnTkg
	 a1LVCXSdMswDY/d/8z51N6b/cLjNXmyXFx+H0xl5wOWEf6bwUY27+Qa3IJ1oTX6XXxavd
	 S0OPhHRLXftk4MVKq2QsrnbkanLnZ665fq3AUwyfpITAbrw+8IyUlErM2YA0Oduv9WIwn
	 LP26Lhxpm42TeM3WoVgQaQeyQuerA79jvvMn3vCKFjz/418kwWSnhttfD/DdC47RXrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=YndbUrse;
	arc=none smtp.remote-ip=57.103.88.194
Received: from outbound.ci.icloud.com (ci-2002g-snip4-3.eps.apple.com [57.103.88.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830F5606A68E
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 16:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830F5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=YndbUrse
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPS id 9202F1800167;
	Wed, 30 Dec 2026 16:43:00 +0000 (UTC)
X-ICL-RepId: 01a2c7d5-6435-79b6-9fc8-2683ac4d3387
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798648981; x=1830184981; bh=CoWnzgo19oeWlCIKc4DmE+PJ/fKf8HRY8SJeGNPX/qk=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=YndbUrse6av62o9/SP4LBIz2FuoDQkknSSKI3Oe5rGxoAuEU17h5dOP/VCJwIKFBcpzkn9bKC3tGGDL3InsaYUu0/PQIcfd0LcqaBdCLlWFW3HX1anlTFglCYedXMeOeUNL/wVSWNG8EsJ2hA4C/cgSvZkVzoQLKj566UyILYn8YjxRCsEnA8jAvgexjZ5l11K8ZMuKYkkey2tVDmIqXc64LXYu3mTd7MMfSE++qKjj5t3Sheg9dzQV1BNodvFI93WKkW+7JsojMcZY2JNTYj8dwe+jiqDoLjht3NvvlLYCkyiCBaZjaHy84Zih5jIRw5z/aS5yA5EIo4v3rPJAwAg==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPSA id 9F70F18001E5;
	Wed, 30 Dec 2026 16:42:57 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/5] platform/x86: hp-bioscfg: Check element types in multi-element string fields
Date: Wed, 30 Dec 2026 22:12:34 +0530
Message-ID: <20261230164236.4832-4-me@ciderboi.xyz>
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
X-Proofpoint-ORIG-GUID: xCLV70q6nZaNHFy1EVrYWK49HYQrsArn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfX6aCmkbzeiHIL
 cfZKBoXfmXKMI0dfgEAzDRIcLZFY9LMPrEVdaxL/kBG7WLqfEjYhrbcmfLmjtlFnqGgQeG//WMl
 T2YrsfTjozUvpEYlI20qamksMKcrkCI=
X-Proofpoint-GUID: xCLV70q6nZaNHFy1EVrYWK49HYQrsArn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfXxiaJFt6LtfDJ
 WMnlS4GM4PI0A40vvT8Efr5zzDdOYoyYxgZMq0ZjL3ogpFiKl0tQTziaHqff0lDCM3z7Q70noJh
 FDsXgANIKsSxKnpXJA6y/GCbA0m2nQxj9cuD4QmypKKCIFhxX7kCjNMRC48Z0I9hqDfb9PRU703
 c7YLQQ0cxOKWNRN3DWaGdOpaMooqlfySl8NuoGNdcxNrNKabOFvzk1y22dAet6fS41r7CWgNmdt
 e0yFj+6AE04T4/xowAbS6DMBycVyCw+lsOgj1TKHEtFb4xyICLS27hzM9n1dyyb6ZcvcCDkSfNV
 trwonPbjkSTMDdoIXfaBLCV5M3CNQJQpGRkJ3Fo1yQAJlC4S7dTIRCSxxzoPBg=
X-Authority-Info-Out: v=2.4 cv=R52WitRX c=1 sm=1 tr=0 ts=6b353495
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22
 a=QOASFx3vMJ8LQt1gGM8n:22 a=SUtkaYZUAAAA:8 a=N-eupk-E-nDgF2M9nR8A:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABXFzCPfjcQEIgdHhTZ9s9ghkq4qao16ErpPxiXb4YnT6frnOM1fG8cYI5vB270e
 mIlg+oFpMVHQX1A2cMIOoH+Ykz77XDBeldutBfzAmEbSmdKednyF94vBDtsjDtf2oL6dKH
 8+IcQ0tHBDnHxAPzDF+/f28CW51QVAIge+RBLWjcEjqm8jtKnqct8vNcYBSjcKg+AamTzb
 Kgs1qZS1elN3digEb4jgBHfg+JNEe9rD7Gc8TWAe/2DRmRSzYDatnc55Iad+zN8wB4ZuT5
 MGtg7N7CG9+6/eRKAKXhp7Kth9wmX6E2Rl4lGMmpSaHzRNzaKJu2hOkFpb5J0FUXJUhKzc
 Nq935kqHIjhChyQBRA7FpH6+S3Yxu6mIp2fDgCm0Ivqxohn5Ojlk6d4w+CUSiod+STV2qV
 fyCqNx/liVHu/nvVWsC6G+oH4UbCETIKAh4SQHOHa2Ar2qpMFPrw+OBeXY+T9MHWOMhm7S
 UGBTP1hSuoUwGxDAKTZR47CyhZMSYClkzDiIaN/kcYX0dxKFj426QbGBhZ2YXgAcIExekk
 Hr7k1Xwrcd2R492eU3/Rv5+vDch8TkfYjCxQ+ZUoAszwTCtHOjUOkF/e2l3FFrv2OfNHAQ
 ditzgKR+9IuI4CmugVkTTutctZn4OEES6482ag8AdPO5ui1totMdLvl7L4QmPBisP+FBga
 VX7FCp00pW0PiMQDnlGfNN5HpJ54ymyVLy6jC4/aY7RqWZWRAfYReBx9logN/XvGWgjMo1
 yR2v0Hybse3y5Or7G2x5nYy5KVtTB0PgFL9UfeedKf93rHnSpzYaQrYQ==

The prerequisite, enumeration possible-values and password-encoding
loops treat every package element as an ACPI string and read
union acpi_object string fields. A malformed package with a non-string
entry can make the driver interpret an integer as a string pointer.

Skip non-string elements before reading string fields.

Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
Fixes: 6b2770bfd6f9 ("platform/x86: hp-bioscfg: enum-attributes")
Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c           |  3 +++
 drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c   | 10 ++++++++--
 .../platform/x86/hp/hp-bioscfg/passwdobj-attributes.c  | 10 ++++++++--
 3 files changed, 19 insertions(+), 4 deletions(-)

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
index 8e0cd2d..fb93bdc 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
@@ -219,14 +219,20 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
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
index 4875bbc..b6047f0 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -312,13 +312,19 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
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
+				str_obj = &password_obj[elem + pos_values];
+				if (str_obj->type != ACPI_TYPE_STRING)
+					break;
+
+				ret = hp_convert_hexstr_to_str(str_obj->string.pointer,
+							       str_obj->string.length,
 							       &str_value, &value_len);
 				if (ret)
 					break;
-- 
2.56.1

