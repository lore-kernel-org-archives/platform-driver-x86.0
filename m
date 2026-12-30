Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652003;
	b=10ffMJzWA8/RjM+dVZ2ymfzz0QVZ9VMtfkCNjMlDdmUNgut7cxwclzP4mOhO5YRnJ7FO
	 l1D2XqreX7x2vIchh/OKOUBR/3OoXd9BnvkhNGXIToiOVfOrEFL9pOy/AWhTDhUxsJB6Q
	 9yO2Og5Rj5KR9+fX+4wF2C2o9q5qwtZKcds65N6L/IuBOsIo/aa4FfnMN5gJEzNLDAZXN
	 QO3o4csIkSF3gPrUf0KqeYquWlCqivl+0TdL8xvU1D0D5DgW2jSqyl5+vbh4boCaGMGoH
	 9rHAkhoNAgv/pDNMLlUjFakcUtfUQUaMsEHiLNJvDsZfAZfwN3/XQSKyXFLijHtnE2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652003;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=J2gzHI7z8qIdjS1DJW4/U6rPIycWEcXzpwkWfTY7q7A=;
	b=xFIsP7aixknkA11wreSV1SbojSlCPJWz0COUULzU/rQ6PsfO7arUlYOAMPofpAjF10d0
	 rL9/t5LFuSe4CxbCcE4JjXZ2kgx3pshFKV/eopH06Cy6V69xcKKrCUimQLe+LdH0wYxJp
	 RB2Eniu7FmTDQy/3SfsT1OuUY02ZHSH1B0z9Qe7OjlokN04NNOnFEo9YahOsYxuv7QBJW
	 HwqiN+Vd5tsO8qHlAyQnhzspKwr87ucrngrrQf5ZkbPGk9ONW9jYGmReCp/PxHkQzspHt
	 TZsWEMlousTPFCcwIaJ2Wzy3LgeJ9yhrbslXYVnTNZvTBywekzF5yAJi1vYGC9bIGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=Hul5YKgT;
	arc=none smtp.remote-ip=57.103.91.108
Received: from outbound.ci.icloud.com (ci-2001k-snip4-5.eps.apple.com [57.103.91.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F590606A688
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F590606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=Hul5YKgT
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPS id 0864F1802EB0;
	Wed, 30 Dec 2026 17:33:22 +0000 (UTC)
X-ICL-RepId: 01a2c803-7eea-77ab-8e09-182c2c6258f0
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798652002; x=1830188002; bh=J2gzHI7z8qIdjS1DJW4/U6rPIycWEcXzpwkWfTY7q7A=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=Hul5YKgT1w9fgXmf4yFhxHu1nOv+OP6H7hHcfUr0ejd/8d0eMbgdndNG4KAlVI5IR6LTKfnYbHj+/JyhEhol3n7wDfgIXPzmx9f4PZG9j0BOs8X6F0ibeJGCkzzegfeUf/jxLTC92OMaAzxpJHxNfg3k6vd1LgE+8/p8vNHB0wuhtg8rXcbk+gicTHLDbcK2WbJ5rZTnmH/BeNu83jdyZLO1UASluiPnaR9Cdx03EwdThYkBxq8EiBXWjt0pfEskAYoMqQHwAaFLfghg9qOxjVPQ/rYt0In7GSxNBC+ELbmO65EcelnQDpi7oe29xYHocz+DoaxCZiZOLCWnPc1IIw==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPSA id 7C1B51802EA0;
	Wed, 30 Dec 2026 17:33:19 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 2/7] platform/x86: hp-bioscfg: Compare eloc in package string guards
Date: Wed, 30 Dec 2026 23:02:56 +0530
Message-ID: <20261230173301.16686-3-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230173301.16686-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230173301.16686-1-me@ciderboi.xyz>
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
X-Authority-Info-Out: v=2.4 cv=dasVTnXe c=1 sm=1 tr=0 ts=6b354062
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=_mclknXjrhVi08tC7Eh6:22 a=SUtkaYZUAAAA:8 a=p-HHp99oOsaFbEul1xgA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX56yT87ZxDZnD
 82KbbCSC8cI0imfukkeXSESh2i1X249YEm7umDyGYDiUEAMpQkBJ595YgDXC1lu51OxyxcEFmKc
 CfQ8QCig8lss8jmVpR87q9nKb58IHRiq3+T8K0rs6M80LkRqAjdoiBYfJKFlaeHyKU2gX/J1gS6
 MYWwEnlveVrPyvtZiR5bF2EulAuQ8lchpIniMMyrD3dNeXq/thDcbvAkrmdeos+gS0hSg7NvIup
 8kjdYk4oLTd/QPv7Wbm6xkL36R6JPaxFNd+lwEAr/JH3KKoESWPSIv13Ef0+rZ2xo9agGcMpxzD
 Qwp2sC1vvVWVFiHriFqI2Dm4pw3Ie2VU7+/v4wCpL8wD3e1SgtvBNcpSRrD6SQ=
X-Proofpoint-GUID: 0J0w_lfqmXI3I1bOtIAhvtg4bNmiw7hw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfXys1M+iFp6aDA
 uAcq2NTGfxOS4z2rKbMyRzJWAFm4Cp4yRyZBbDQGMs2MvnjKdUGIynWcR98x9Pd0VAXny1OPSdh
 7k2/MYpVyga7IqMVXnIHJaH5cH9I5ak=
X-Proofpoint-ORIG-GUID: 0J0w_lfqmXI3I1bOtIAhvtg4bNmiw7hw
X-JNJ: AAAAAAABxTKChZDJQte5KrPpvQahQF9xu/BfKSTd1bRLzfSSNW1DjYv75/uahPszWw6aZq
 VN4didC+3RyIJx3mt66LsGzGje42mTSjxbhJdUPe4AYpKnS3kfVM3EyQZhhUE5jlue4n4b
 lbwicTth+tLFfgP0aqmmZGSjla9kNcgxaWNLhS7jghN+Lt/AK5Nnr9udyq+bQnQnETnUzK
 f2hsBFWM4wvCWJR94NTxPMaN4We850F/ElWhChZ1TuptjQrEC1vKN8SAzu0HG+5EBZR7p6
 yPvX2XrsPJ+4oxAhGNMQTBG5zcIXZfhMjFnLbkUdX9jHtvhC9gkTc0XEJPVedELjKJkLQ6
 aIpe42EuxQvgLvC7/0cBM/BG1kvBwC48kMdZclEvydYhdedav9hJRqDDv3DFMiSsW5xdD4
 4jBHw4dZfbK1bReZpAt7Gbm6i+2E3fYn2xgANWcfCDoN7Pfg2nRrycPSG5m2v6C59QTapF
 ejIa/QP0Yb/s/bHTSVtLiJpJdb4lMRwg3H3MWUci/lJAP73Jkz3TexA2JOM4g2TcbYsGqm
 2hTPNvtLRMBKnFmzDZrmrvEKRFdjTJcGNCl43dkMB7UC5Ih0lWn0ooGyP2cPspPFGEs4DQ
 p68K1g7dzeoGTkUN0pyllRCkpAmfmAtmyfl1uiiL6vfwGuYNSla/cLp0F+s5jHLRnhZltB
 WgCZYF0ucCUM9dPj8Wg4COP758nEXJCG/0BQAWOIDg6XpeW0JTuc3VGSfy2n8WHHszWvg7
 e1ob/0bnT2kZicLL3eyhiPS+UCsqH8nF0F6H3k2CLkkJrrN87IRcKQSTw/P8f+LWv5wrBo
 6RLdRfph3Q==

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

