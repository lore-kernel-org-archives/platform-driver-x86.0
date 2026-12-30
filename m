Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648981;
	b=chRP41sMND2FP57iez+m1rMQM5Im0meMUI+uNyaANS5jFrlnvtwqwXNkBNDOE3DtQfT5
	 2ideTs1xcUPKPrbjC85N7sxB4z8PRKFLqRPhwk8dgkTHy1R2rKe0rYgIODO52LYFuLcNN
	 SlvKrmWUL4OzfOQUL0Xt7r/+5TZTyZ/nLO88U9ZNN/7wQE+8YxBPaOkF1fHme8uQH/Jt0
	 ARd63bV98mE3Gwc5Sbi/PwkCtOg92J0rVIFSlCP+qoNJktff13RwOKZPv/UYlA/uiuumh
	 vg/XZNnAOjCxSo5WWqpjL9SQFH2aWlEnlfUMSVHzXrRexTqebukVIBRlAEbHSAubIpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648981;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-JNJ;
	bh=J2gzHI7z8qIdjS1DJW4/U6rPIycWEcXzpwkWfTY7q7A=;
	b=S6Pj8IBKdHPavu4NmU1NNh9+5QWa3usi8njk43ix98uKHZNckLgTGjq5WylQ3Vo89wLP
	 BgDsG9apgZYPog/1vvvUjTVDjVCsbTiY1BKKBlKY9n0geqkU9yiCEPi1XKyN4dvL1d8CN
	 gc9Mp07tizYkRoVfutGX4oUU1cW9l+nBOHkjtNHdeF4CbhoQUcDs06qy8Ku1t3wlzwFxI
	 snmx/bKUfT5q7oUJSaubLVJiOLFYGYt+uXMZ8Dop4Of0PW2jXfYDZFKR7xL2ilc5TL9KS
	 xbDWB6GGBqYJleR87zFfB+igCncF7pyYWHzQEpJAxdwcq7MRvY06rfyxWrnz0C7HGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=fyCV9bxO;
	arc=none smtp.remote-ip=57.103.89.161
Received: from outbound.ci.icloud.com (ci-2005c-snip4-11.eps.apple.com [57.103.89.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB79606A684
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 16:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB79606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=fyCV9bxO
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPS id C63861800183;
	Wed, 30 Dec 2026 16:42:57 +0000 (UTC)
X-ICL-RepId: 01a2c7d5-592e-7299-a5d9-0f33fd6be1f6
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798648980; x=1830184980; bh=J2gzHI7z8qIdjS1DJW4/U6rPIycWEcXzpwkWfTY7q7A=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=fyCV9bxO3qKtTJHe4H/5ShqQiU8M/6kpOd5fuJ66TKcD9FwqGrYRUJ1YxqicrMa9WZ2NDVx7oUzf7i6Ixyv1wABoe9OIddRND0PetlvemS/Aby2OF3oHbR3wq6LHMRb2vwB4IXZLtIQEtNaYA17pgq99AQq7w3yLZvNDi/7QTRN3sdIBWVO4uEsfJ2KLuUgxZ0fbUmzUBh9PappZYHkwJuVHZOwY+bTNJ//iWLn/tSPnej1j+kkAuFLFDhwz+IW+mLRvxWu2RS78n3iGnfokAEYEtGydF3cWVs1nJEbPbJiqZQPv5CmgYKxdiWtqZ0I4wnY1aJKhvuiLuwNO0Apj9w==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPSA id 941BA180015E;
	Wed, 30 Dec 2026 16:42:54 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/5] platform/x86: hp-bioscfg: Compare eloc in package string guards
Date: Wed, 30 Dec 2026 22:12:33 +0530
Message-ID: <20261230164236.4832-3-me@ciderboi.xyz>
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
X-Proofpoint-ORIG-GUID: ROdGcGfCy5bLeR5I5bntfVRgrtZG1XXD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfXz2tIgL1J3rN2
 +GSlqAiWqQ9nBSVQgMa5QvZVIOMwgaR6K7SleRNsooLvlIQjCs3hyAbJlE81ScNtEwZ2JlnAcxa
 i4YEfYs65LnOZ09JIZshXDj/izX0GXs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfX4CJs4EGzOu1x
 0W8WYlDfVgNqlCiMvN2ej18iqDFoSlKP5VHYLWgdY8v9v/EoXnlVld147pSvC+AJZBR7iyMjrBd
 xSADphLCyhLZdrZ8SaFMDbtjuhIUNNDKY7huINOFx5GqvBcC6kQ2ji3r+0jo+mTNTn5RRt+MlY0
 CpCMFpUtGP/QMSwvhXGZLUTIrDqkuYETG7E9PhdwqE4UleXQY/LyftmHXY+7tEEOYq3C4Fj+mrm
 C+7oV5gAZcA0UKwEgs8gfE3qBkSdJkliEZskQqVkypvrHxu3f5J2dw2fBGqfPnaHyaoIPE75PbR
 2RY4pexoxwqIcxGa9x9jOhTwAUT8HIAxk50HEp60iNIVGKfdAl4xLJgEXFjJEU=
X-Proofpoint-GUID: ROdGcGfCy5bLeR5I5bntfVRgrtZG1XXD
X-Authority-Info-Out: v=2.4 cv=FsKQbGrq c=1 sm=1 tr=0 ts=6b353492
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22
 a=hHvwbdgKY0McbUz7__Iz:22 a=SUtkaYZUAAAA:8 a=p-HHp99oOsaFbEul1xgA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABhMUsSpGAxtg5HEhsZAlXbqeF30TLVMlYQwBsxUD91srusmerGrpcLKte+e+57J
 I3/1SUw8XXWmwRBmG+0Qo/m0xhbMdWCcOwz5oDU8Y2xMLTkOrWnv5W0yzuZYjMr0c7U/hs
 zx7BF+EGhNXzVMetO05uPeRaF7qtf58LJCCFSBhRLOGXVaZ0OGzSIUGfbj8t/zHmTGTYUD
 BQfxlcq6xtLI8kzT0+B58CX7IbkrhC9gaYU9EXDhYJi6bcUUzGB8GWMTWJuU++v3kwnMdv
 nVamSBA03GIXTZobPfJxjfaMXwuQ8IwMnjmsSGwWFHQgjMtz/Lco06g+mtZn/eUex5l1mp
 x13gfHVO9q3eTZG5OWH4Idk0ptRKuFsAnjx7mGaSFTVitJeOGdt8A+n/AXkqIae3+ngf3B
 huCONLK5w9k/mYQk7uQSdMubKo7O9cyDZ/QeG0GMvXTNFIdwf+PuFDkPDdHOvkNLH8Rsql
 UueqqQpTZ9ngOR3HhnOlAPyc0BIfA01kgPRMsH/biogRr+IsuPi4jUpKnj09hLuKXD12YV
 jCrc1Izxde/iZ3kgcUzwsO5tPUAJCN1STypebDOEImrLqJlQvS5G/s8OgR7uWpt1ny23t3
 MaalMX71qNfPN3a9NChGSgX/SZ6BqKQUc+KjYJn1mYtwORQb4A3NQwQs3zdAeuF3JIqED7
 8XGgotVXD/w23p+7ErPWsUbZyckDjqECaJyoLjTcuzqfDHAd001e0B1/DmEEXqVPMAXhVH
 eFaSDe59ALP9FBmOVFsUVQv9zydGHjbrcshPrRw+/nkyPCYT9YPyPBUL8zamcYa5wF4kKj
 BqrS

The package parsers use eloc for the logical element position and elem
for the physical ACPI package index. The string pre-conversion guards in
the integer, string, ordered-list and password parsers compare elem, so
when a zero prerequisites_size shifts eloc relative to elem they can
pre-convert a field before its dedicated handling (for example password
encodings decoded twice and leaked, or ordered-list elements skipped).

Compare eloc in these guards. Enumeration was already fixed separately.

Fixes: 6f2c06d5a467 ("platform/x86: hp-bioscfg: int-attributes")
Fixes: e6c7b3e15559 ("platform/x86: hp-bioscfg: string-attributes")
Fixes: 4b2672ec71a3 ("platform/x86: hp-bioscfg: order-list-attributes")
Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/int-attributes.c        | 2 +-
 drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c | 2 +-
 drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c  | 2 +-
 drivers/platform/x86/hp/hp-bioscfg/string-attributes.c     | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
index 07654e8..9ce5320 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
@@ -158,7 +158,7 @@ static int hp_populate_integer_elements_from_package(union acpi_object *integer_
 
 		switch (integer_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (elem != PREREQUISITES) {
+			if (eloc != PREREQUISITES) {
 				ret = hp_convert_hexstr_to_str(integer_obj[elem].string.pointer,
 							       integer_obj[elem].string.length,
 							       &str_value, &value_len);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
index ccb1ea0..be858de 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/order-list-attributes.c
@@ -152,7 +152,7 @@ static int hp_populate_ordered_list_elements_from_package(union acpi_object *ord
 
 		switch (order_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (elem != PREREQUISITES && elem != ORD_LIST_ELEMENTS) {
+			if (eloc != PREREQUISITES && eloc != ORD_LIST_ELEMENTS) {
 				ret = hp_convert_hexstr_to_str(order_obj[elem].string.pointer,
 							       order_obj[elem].string.length,
 							       &str_value, &value_len);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 42fc1a8..4875bbc 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -244,7 +244,7 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 
 		switch (password_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (PREREQUISITES != elem && PSWD_ENCODINGS != elem) {
+			if (PREREQUISITES != eloc && PSWD_ENCODINGS != eloc) {
 				ret = hp_convert_hexstr_to_str(password_obj[elem].string.pointer,
 							       password_obj[elem].string.length,
 							       &str_value, &value_len);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
index c433b67..63b4d62 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/string-attributes.c
@@ -153,7 +153,7 @@ static int hp_populate_string_elements_from_package(union acpi_object *string_ob
 
 		switch (string_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (elem != PREREQUISITES) {
+			if (eloc != PREREQUISITES) {
 				ret = hp_convert_hexstr_to_str(string_obj[elem].string.pointer,
 							       string_obj[elem].string.length,
 							       &str_value, &value_len);
-- 
2.56.1

