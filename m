Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.93
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653252;
	b=te/rewoOIRvTRl2og2jbuBQhemjzjX70BIYIeLChg09coOZN9NUHk3ALA/J35aL+eZ6Q
	 /oxH1BSi9n5rB4mybkVtXnN4qyJSDalTAB0dk7qcn/i6WPhg2HIXF/mrchzyk1N8SShEH
	 vkxDHIa4FLys9ca2WDcZMr9ewBQ6Q25R16a/KpxFX1zuc4TFQqgtO7VM/nhePHrfey8WK
	 +XBKM49OERTXt0joz07hexf7wH3tuYl1zNqt32YB5hIhjyUWZ2ebEBrltqrcWT9wmVSwE
	 oEhgJStXCYeOcIbaK22Coy6MeX6verKOQTuv/D78FOHpCXkwcBz/mJfI/Tv66ej648A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653252;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ;
	bh=J2gzHI7z8qIdjS1DJW4/U6rPIycWEcXzpwkWfTY7q7A=;
	b=V1ncNmCy0EBoxyPDLNmPOjrUzbauc0dpOlOdzS6kGIFNox56GHfmaCw0KJPcMmg8jqPw
	 SccK/EotU6sOxhKk4RUu7D+m238Hk4IMVpQy15M/we+0AJ9BNV/R1dwmu2Fj8eUYGTaTC
	 o+av2Ssw5ujvXQ7uQs/Y78pKhqstuUoPgQiggKW98sjv1yHMXu5VWYg5C0edWHrnNGDkB
	 BfHAgvPtSHHcgS2bWTuHDo40k6g0HeWhLwb9W56UVXCCD5Qx1rWDeP8a4VNF4t8WaS+VZ
	 uTKEqk32b4ivyCJ3WxeE5B0HtXGaypC+ohTgbyLsYrK0u5zgOacfcG6vs3ECIB89IjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=cl9KpUkf;
	arc=none smtp.remote-ip=57.103.89.93
Received: from outbound.ci.icloud.com (ci-2004i-snip4-11.eps.apple.com [57.103.89.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D0A606A69C
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D0A606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=cl9KpUkf
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPS id EB8B5180076C;
	Wed, 30 Dec 2026 17:54:08 +0000 (UTC)
X-ICL-RepId: 01a2c816-8570-7d62-8437-247b512bba40
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798653251; x=1830189251; bh=J2gzHI7z8qIdjS1DJW4/U6rPIycWEcXzpwkWfTY7q7A=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=cl9KpUkfl30xn2o47pOs5EDWAUlFCQCviUsxkOA/37aD0vYvWHtxh47/CKLpNmM2THTnnzqk9iZelM2NEV8EEj/2ZH/suT3sssbbQiMismA1z7QcCLb/E7DkEoID+h3YGcLRS9eyW6XSvB20eTOdBigF3WoVilGQYjQj7/V0HoupCc5yoHxG6rQSOxB1tv+pFkAWesdtv/OMSb84F12bpLyrGpKEqjQ+S3SO+jKb2aZJEBn+uU99VUKGbnHjkvAloDze7/5YButPkC2MxH6b3nErtBZxxArCijZ/ysmcWGjbWNtP/WQ5+YphmZUDxr3pmz0zrn4JK/9WPofxJ0/5CA==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPSA id D5E3B180076D;
	Wed, 30 Dec 2026 17:54:05 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 2/7] platform/x86: hp-bioscfg: Compare eloc in package string guards
Date: Wed, 30 Dec 2026 23:23:42 +0530
Message-ID: <20261230175347.19935-3-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfXw040Q6MP+QxS
 GXga2N2wWs2mc8H1/5W1xSvaiiPGEEUZMCdaifmfxiusZiVpBORoSBv+fAcyFrBXorUldvOQVSM
 ept681R++cdxiqYJJaWSfXCN8ZDG2daNzlFVtvPDecVuYgsvp6STG5Lo/lLjzWofsRI31zBSlNb
 ahmM1drQs9d7zZnoPPh3FmqNrTCBf3MytKWxsKVDzAR7Qee6uc2B0XuUBlwbs5VRE9OP5grS5qp
 3+HQTW0UjTRaKP3biZWQgeDDcGjfmISsdDp/ijdlGe0O9KeiWBHPle02af7+fBX4e/Lw6Lct5XI
 EqC8tL+txSgXO3LBO2rcq6Qm9gwlIrnpn/tVcopW+PwOU5KeRNEYs6XEPpO/Oc=
X-Proofpoint-ORIG-GUID: nx_JHb3J_YNAm6ZvMSi8bJHfl3yy94A0
X-Proofpoint-GUID: nx_JHb3J_YNAm6ZvMSi8bJHfl3yy94A0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfXw3oj8HVoK87V
 pcwNvs0P/n4AUBpHTXEgmkcREtFW0jo1FREsEbThHe+NbXG+/hqfoUNWySKlw7dZYtvHaidBMEI
 EhyVwprBX2sf5tVnJfr8om8CGCTqbb8=
X-Authority-Info-Out: v=2.4 cv=Fa2iV5+6 c=1 sm=1 tr=0 ts=6b354541
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22
 a=H7SFQoNpLJNAuO5utOd4:22 a=SUtkaYZUAAAA:8 a=p-HHp99oOsaFbEul1xgA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABrIPTYTQ91fK3TaAahavwGPUbOKsLzVBh6ihMJVL8dtaAbZOrzRR0d9z3yC8kiz
 mrqrHEyELUNGd9J6K8rCNeRHaNox5+RxmGxNjgYmrobxS7ScUFhc+2rTcnTenhb2pBy7X3
 AFqXdH1hG3LwON5CaLsDZlDBXCjnTYxgrqGPFogrXzaokiw3zSSTcYhasUOto7THC5OGAW
 RRymsfdoIxaeiGK0yMJfrg/+7K2y40a0cOM5DvzVvuy2g7o6AB+5UVnCK/EsIx0jJp97Wi
 CEGEccoigb7RnXMd9h6B2TBJ0aGUFwNZv7RCljv+JM39i70jJIfF0QPElQBIiR352wIg4O
 NtJRPSwXOMiJfx0OGWh+gO2Q5PN8zBiDHpBpnlP8qvUgCoCSJgCxXxF+cLSftdOodjVnoE
 1yGiZ5wLO8Vtb30hYuj7ofz+jHt5Hz07xjyffdwt9Q47khF6L0cC6OPfMy2WuLGf/Ble5+
 bDvJ6sbQXlGEb3Vq/r/IV66P6RKpIeeEs7D9t+TF+6yRzMsSGnQkVia21Pzn8G0o0gZB03
 iZCnjZ4uLo+em4nZcSvyPUFgVzlUkfjcIThxof6aiBCdO7RdfNGoBGkW/bp/UQ+7GfsPro
 PT56cUhkmlyRa+yUVHUtOE3YBfrYR1paBXQVzLTI9vdyXBWugXI1rf3jnz30Y+mDIqNtQ2
 R4nBCoFqcF8s7LmTQKaE4es0BF9xixCdmK3P20ygYbB7O6ykU+Ed/7Q3qU3kADdmvJwjps
 +XMYAtn8zQLWv44lkqo1Ted5AxG5GVOTk9LoOSRiBUVGVEC9wG2Ppaa7++LH+H91QvnsXV
 3jAGIxU=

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

