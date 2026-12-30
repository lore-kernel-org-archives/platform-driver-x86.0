Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653264;
	b=ZwwsMfrlM31k2jDWj/48YYEsOj/tUGUDG+LHEHJk9Pfmr//KHf+n34vVzqKnootJ2XMp
	 +6sszrkV2gl4x8V76HB5nqBdt9gdfWe69Ez4KBG25sneU8x9oCWH7d9jfglVRCeYc9wMW
	 p1c/M9fM9adJ221q7vy+NSHljQv29LAbSF8LHTCLg4Rn6VGsgrJSCndHXDSEL8689Nfkn
	 +7Ni4tUIoInQ8DfUuvXY0wT6EH1yW+4S3h2nwFlCl+KDHS4ZSRq8eRNqFuyaEiZSABDXD
	 ubnDENvCM1Ib3IPl45Q7sW3B2yA1OFAI946+SuHU97LK4FY2WOQhH2qDMRLzEe60Vsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653264;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=U2VDiWH4trOkouojs5dd3f/xU/e9griLhjwFjZ2bIPs=;
	b=Xr9uvEgFtB4gHZzdzkS9WswBVC5yKcadIKwdqFxdcZLNhBTPwjn1ypqt69kEzjpEGQPr
	 uPkl0ON3hMOEqeElHdvscmShLL6HfgQoc84KmKUM2/iEXu7qz+OdhuYn77gH476Fhrs9t
	 YbZpufPk9XYhE8nDMl83t3BmMvo49TOMa5O3l5t8RVMic84TrB/Mq2jxjh+5rTEoHNlyC
	 TnwXzSLZmL37FLfoxX1oKRHAXczMNPQy4Ies0pi8d3qzKD2UAR0arcKFLhMXdkIa3XH3+
	 xbrOT7THCbmKir30p4LrPdOKmDH/CnUcwkXQijp9yfTjm7fjNgtI7lflkZnwZwEREWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=nGDI4YZ+;
	arc=none smtp.remote-ip=57.103.89.201
Received: from outbound.ci.icloud.com (ci-2005g-snip4-11.eps.apple.com [57.103.89.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DA8606A697
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DA8606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=nGDI4YZ+
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPS id 31E86180076E;
	Wed, 30 Dec 2026 17:54:21 +0000 (UTC)
X-ICL-RepId: 01a2c816-b53b-73fc-a894-3a564874103a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798653263; x=1830189263; bh=U2VDiWH4trOkouojs5dd3f/xU/e9griLhjwFjZ2bIPs=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=nGDI4YZ+aP+s+zblM8e0Nda4D11bOIG2aBVAZqqnqcb8gkT6R3t0V1gna21fFGoc/RK91TnYyVtWGuFQ1FeixIrxuTm09rhez4LGddCeif+K8KnKhT6QN/utVHW4P3mm7A9heZdIsYJhvcJ07QSgQsfjpdPaSMT8Px1P12whZvX/nlFjoBvYrpc2ewSa2D7rgDAU+Eam3lxs/M/s+pHjnPVCsXAAm6gCIzMSFmDxyBMj02ExVlHifafYsHkCLF2TTGyEiT02HR0Y7keVFctDgNvCyTrZPW9wBta6ASeg/ncgltM6pjilR+rlSDSt49zfDOdO9KREiZbkuqcZ8AXr9Q==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPSA id 27DB218000B8;
	Wed, 30 Dec 2026 17:54:17 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 6/7] platform/x86: hp-bioscfg: Tolerate string in password size element
Date: Wed, 30 Dec 2026 23:23:46 +0530
Message-ID: <20261230175347.19935-7-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX1MEs/PqhvkwG
 puu1w+TC2e4rWxzMGUeKGLPhlg4JgAPf68zISx5klmS5qCAny0IGEnG5BhhygAqZ1OjAB0U4eCu
 4ElSoSDBUuk2wHyiYSsOmEMRY5RgwqcSTl61S9C/vkgaMG/VoCj76klcSvS9Br/l2rnGGZUczl4
 RtX7QV+onmuQcn4hj4OtQzmvqATNffqigr6HvRVIh280grY61QcSUSQ6X6OaxLBacas4WpTyuFo
 6nRt2hP66WhoGp7g+W8S7RhbnYegapjcSTD0AaqQIwTaPUyFjCCjVcG1ZDfWK2mNRv8jnXpJCRA
 RJobK3xYJWxOA7Osx0KTds1WGil+s3Bd5CevvvDYAoz1MwC/joeLcvcz09BCO8=
X-Proofpoint-GUID: z4wSa8n1z1bBtf4b5tA_h6X6vkUnJr8t
X-Authority-Info-Out: v=2.4 cv=RYMFmFtv c=1 sm=1 tr=0 ts=6b35454d
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22
 a=ip1r3hEevcMRvXd7E94j:22 a=SUtkaYZUAAAA:8 a=4EeXJz06pTGG7FXzFy4A:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-ORIG-GUID: z4wSa8n1z1bBtf4b5tA_h6X6vkUnJr8t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX5Gq1FLSWs2AN
 IuL+QvvI90RZcmpzlIeE048IBTNDcvnhq+v55oHQ1kUb2OBuG2pJfunT9J17SZ2YXiek2UI0Hzh
 D/zwouLbVcfRLKTWHAemHmlwca9a/Mg=
X-JNJ: AAAAAAABRHuH2pgbx6xc+i3nKgVEQQJHIN3SsnJL6l/RZtg/TSyOhjy7aeMr+tD7VVpEv3
 /cX53ZlJJNkSsP3DugHh2/W35LKDWyp7g//YZY9ZMulITg6mImdGVnRHsMUafb+24Ec5nd
 wpj5BMF+/ih8fqww1XIpCE2exeoTbv/V40vtvWGSy428liHwLhjHJHDalvESYRFQvYhADF
 o41dCgWC9zMuKzqodg4JyhZ1q0FDarbNdPDhm6Dlyl/ymyh4gp9F58Xu3tDof7uOcd44U+
 +g2fGcgkSrPuU+5GoZOLfkgGjhK2afNBO/LJD9IifKmL/2W1ZMS9CQ9ho87ZjtNyZblK5c
 mjZ8Z4Rx+9XLSDPXOK4eJyOOfp3OCBQQpd8STsb7nP9IS8W9ORDEISEpHsnm4F1seYj3cC
 sw3L1yf61Pwl9IvJk3C95QruBrcFW/JltfBz79UYkTwxQt8nh3Xir9hB49ag6Ef1HIuNUj
 InqdcnSCV9LPHOpVZXe8lcV+jw8M2qddsuMH+LMNOHB1oAdjo+jy3Cwl7Rj17TbcwR336O
 LEIxs+ECSYoa3uabAcD1rrDVgfvwWKDmJZL76fqmdgyOAafF3QeRFknrHB59iJ9N+meIi5
 M1OrvZMJxxF2+y7bbHKEIvr62bvh9gFEfSgySZMS/yVkXNMNBqPA3oeQ8+I8kgpBKkpLqM
 GuxNdVWO2OzkQwbuqXd44+gO+nskrS3bVlcvBypfz98b7y4xzWY3RFIXWNQMezEalOXeNF
 GjuNO92bm0wg7RSderJjdxfR2AEvYgIxxU+G/G2RO54NDcEZj6WYSFPIobmaY9BG5XC/yo
 7cHT4YhBzT0rrkIWz4dOBLP5dw==

HP firmware can put an encoding name string such as "utf-16" in the
PSWD_SIZE slot where the password parser expects an integer. The F.30
OmniBook X Flip 14-fm0 WQBF package uses that layout, still provides an
empty PSWD_ENCODINGS string after it, and keeps PSWD_IS_SET at the
following element.

Treat a string in PSWD_SIZE as an empty encoding list instead of
aborting password parsing. Leave encodings_size zero and advance eloc
past PSWD_ENCODINGS only when the next package element is not a string,
so a firmware that omits encodings for the zero size still reads
PSWD_IS_SET while firmware that includes an empty encodings string
consumes it normally. This keeps the Setup Password attribute populated
and parses is_enabled from PSWD_IS_SET.

Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 9520fcb..167f16a 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -244,7 +244,13 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 
 		switch (password_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (PREREQUISITES != eloc && PSWD_ENCODINGS != eloc) {
+			/*
+			 * PREREQUISITES and PSWD_ENCODINGS have their own
+			 * parsers; a string in PSWD_SIZE is handled by the
+			 * expected type check below.
+			 */
+			if (eloc != PREREQUISITES && eloc != PSWD_ENCODINGS &&
+			    eloc != PSWD_SIZE) {
 				union acpi_object *str_obj = &password_obj[elem];
 
 				str_value = hp_convert_acpi_string(str_obj->string.pointer,
@@ -263,8 +269,28 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 			continue;
 		}
 
-		/* Check that both expected and read object type match */
+		/*
+		 * Check that both expected and read object type match. HP
+		 * firmware may put an encoding name string (for example
+		 * "utf-16") in the PSWD_SIZE slot. Treat that as an empty
+		 * encoding list and keep PSWD_IS_SET aligned: the following
+		 * PSWD_ENCODINGS element is only skipped when firmware
+		 * omitted it for the zero encoding count.
+		 */
 		if (expected_password_types[eloc] != password_obj[elem].type) {
+			if (eloc == PSWD_SIZE &&
+			    password_obj[elem].type == ACPI_TYPE_STRING) {
+				pr_warn("Unexpected string in PSWD_SIZE at elem %d, using zero encodings\n",
+					elem);
+				kfree(str_value);
+				str_value = NULL;
+				password_data->encodings_size = 0;
+				if (elem + 1 < password_obj_count &&
+				    password_obj[elem + 1].type != ACPI_TYPE_STRING)
+					eloc++;
+				continue;
+			}
+
 			pr_err("Error expected type %d for elem %d, but got type %d instead\n",
 			       expected_password_types[eloc], elem, password_obj[elem].type);
 			kfree(str_value);
-- 
2.56.1

