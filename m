Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653255;
	b=AkEAcBTNxdPeoyykhp4d/VPe6iRwzZnEXTqsI+Srvxd5rPpxwbycupQSWuN1g8/z+PxP
	 djsEK03YB/O828hD/YkwMzGbslUJtdTjbaXCO1KucNl4EgVzrik0WL+uqjDdXEwQ5T1K8
	 3krck6XUYwCIHiecwvuOA4J4tCK9s8VI7MwfziYkCvIcxEU7vqmbsl2OOr4LMyvhFQpaC
	 EUn6QjEHM3YEcqIH4HV0dQSqJXp/PVBltqzinZGMu/QPx2IRdv6LZgCTe8QKJaY2GHPuc
	 nJCcCBxpJAdHf1CFjJk/n8unhm0Myf6QGex/oR48fGibN6f+66Oi5SFFZ3I+/lo8cMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653255;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=T3UsTsOJWLd6LcAVf4XCAmOZs2FqF22mI4ygOU69P4g=;
	b=tjQ93Gdacgixl/QnhlYLTj7JCZGMr2CKMe7q+dLWKzuI6Lm2u5fx4cVcBP1mFS2Oo/jD
	 sbt6vJsECG6t0BZk6DaIRGz4LzTuk8LM59vFOVq/WUd1Rq0x8FDCLPcXZvVw6sQ2hAgFg
	 YTfEv0apvOF7/mEQfMB1lAXX6DtVKAIxsu/fj2mNjS4tJX7MjnZaKczacXr9lHewCAZAZ
	 mK/4gt+GRr1gXmJ2xPb0/aOZzPAaD8xVUH/4F29+dZUdSJNQ2Bv2WS5J7X8lYrbwdnWF1
	 W5U0NnzbdNSCAnjUQFGDVuLayqzH96amMs7QIvWcfWdur98vnhjnvgTKcqYf45QRvyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=ob111y4F;
	arc=none smtp.remote-ip=57.103.89.172
Received: from outbound.ci.icloud.com (ci-2005e-snip4-1.eps.apple.com [57.103.89.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEA9606A691
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEA9606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=ob111y4F
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPS id F272D1800764;
	Wed, 30 Dec 2026 17:54:11 +0000 (UTC)
X-ICL-RepId: 01a2c816-9143-7573-b78b-1f7d009b6e7c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798653254; x=1830189254; bh=T3UsTsOJWLd6LcAVf4XCAmOZs2FqF22mI4ygOU69P4g=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=ob111y4FAbEMXi/hw4h6HmfueEI10iTYxZYmAavo5VHq5zMkDZWFNp3OSSSZaXDEWYpWW3XBkEl2ta70IlCvi49KBsnKgv7z6SvvYdjKk6VY6eB7D68TIkFNe9ozLgOJDfY77w+upRiEJrEl9StSVh6PwWvUDb1SvMBn0r5q4DeTxWz0eaBs+1Yr8XF9Wn80lNz6hENJAps4S3s6MR4X71AzSX4X+dXiuLaHuuSTkybq9qXPPV78TZvJgMNN9bEwUfIhIjeCGqtTP5x2eYxcYXc3yr70YqhXtYC4iR9NKiF1aEr4w6kUE3DHT6WAKwLnOM9fP5OwVghRNuxX17RmDQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPSA id E7A9A18000B8;
	Wed, 30 Dec 2026 17:54:08 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 3/7] platform/x86: hp-bioscfg: Check element types in multi-element string fields
Date: Wed, 30 Dec 2026 23:23:43 +0530
Message-ID: <20261230175347.19935-4-me@ciderboi.xyz>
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
X-Proofpoint-GUID: r-xzFU-oST-mIGmE94vfX6MFpx9CNsv7
X-Proofpoint-ORIG-GUID: r-xzFU-oST-mIGmE94vfX6MFpx9CNsv7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX+NtHoVApXH0x
 oKURwpAJO0Aw9UdztfHhWyzrPozsu4StLTh4xDXvT6bhhB3ivFDIoJAeid4Fnw2LyH0Op2SlKSR
 s3vuGiLdWPuyH4Skl2hUqMI6/XLdhZ4=
X-Authority-Info-Out: v=2.4 cv=QcfzLcbv c=1 sm=1 tr=0 ts=6b354544
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22
 a=vWEuqzmjIV6et-hjIAuW:22 a=SUtkaYZUAAAA:8 a=AkvEN6sHCw8Fo5HK23kA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfXxt3ncvc3yw1y
 MuLX8ehphNF4Xr/T7JsXaLjXOfcGiYW4+RCTjUGXMuhtRAZ1r8V4SOiKbs5BWyrXVvMqHJBYC3X
 o4WCIXOrsC4P5UTtuuAOvbGDzPArQWoOyqBCLQeTKWgafEfWrtkUuRD/A/O43FFh0p5nu/CFL9B
 lehyNYxyehQRN5H8Rvi46nHNQoCamph1kfhDJR7D2qEiI/zpxrkx31eiqaywfdN2PliPptrP7qD
 L616d0x8BszGas4MlT3aPEJULP9OUVPGUCIO34SE06iG4XX+jQG0Bye9O1lFrt2QKxhyx6cpNjw
 10t4HqXyNkBhUiIdNhqLRY5Fv57y3lJmC0utky+jfzvJYo9hzKnub2INHDmLW0=
X-JNJ: AAAAAAABXSrGCgcdwR3ThS4jGOMLVpnfH+BboOW1viO5BPLWcIvuEE62Wdve23RvqHhJ5G
 h4bBEtH4BkoBnLyvWIkLROeMGu01m38LMKzpsjpvhdRJV9D9pZEoX7vojrxHfo+aU4h3Rd
 F62WCkYPOs5ALe3uQoA+pkhVflLOTehA6XkIBrfA9GgLV61sdCtPfkQ9W5NDrC8//X3CvN
 GN/mCqbt9Uw7crt6qkwiyCZvY5ovWN+etntaFIqVsirr0a6sqoEFufkhwT4/f0WVXA6U5A
 S+LR85HXybw/N6tFhjtrrap72kbAypcdQIUDOb0SEUE7Zm2+JKU1LVKv3x0mejOUfo1Yw8
 PLsBr5LIC5+C+0v5rE5buzjaDgaLjGpNRY+c6p2DdYL/zisvH364CVHNBGvY7c1+r3Ofwm
 Q6IF/5yls1npAtyHFMYsd85uigoRLfk529N3Nj4LICyopRfnc6exX72N+XMHEbEABfDKsw
 eZka3TE8YHyj+800n8Fm1Yv8uOcg6SbQkVSQ7uDyr+bWATLqNXznI+pSrO7vhxWC2KZaNS
 1KTOqH/twlWAM4i/Z+OppFTUxwNy/j3U3mAPltYW53WG6rRP+ICACETEu2Xc3ZS5l9gRYv
 VGGTRETdSrhXHZu0IisUUp4yVP0KGBhSHHfmY4/l6Kmmh+E+BzSwLrmONw8Ny60nrPlEsa
 QA70bOGbAP2oKPYKIw9la+MhOHM9spJR8VhvvzbAK/jhtdYVikNeOAWGOLAPyS+bsejNOY
 YtH1HWOPybvQhxF0slp1WkMDp6xReWZ99HfqWEzt877oGcxv6oUvgIKGrhxcx3y4QjFOf+
 MFPzGv01BipM90ov2Zb07XMx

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

