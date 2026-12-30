Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650175;
	b=0vdPGnVQGwWet2aoTsLJgMtMQQO0K/TUB3m6F1zDUkhoP77exFWs4zupqWA4vLffMcuG
	 GWxwvOKLAraSXKu3aCaIRH93G3mV0JnI70DTywJHRDaBthmKRV73hnZrmXnqR2Zjy39Nn
	 IcReTOUMjLrIoCxn6xnTi6GEANjxnhfShAWAuP8FDAAwgVzUXuplSKJra74fgT1gS1Nsz
	 8donJrEr00Buyz8CTjqh///+S0nXRgzLUQkPFblc8GMWTZPee4sln4L+z1+9EnMrPLrcg
	 R+DWX5T1sFSiQHTkYR6AFea4S816YxL+e6Ngge5Afj99xFqQj9D5VGYLEKj4shnfq3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650175;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=J2gzHI7z8qIdjS1DJW4/U6rPIycWEcXzpwkWfTY7q7A=;
	b=njRMzxon9pJ02ojDFL/AR57KRb+n15dnSloO7xTuxrGUxX/q1pj+WlKsnQRdHhTezkOb
	 5yidczB31kYXT0AhcjdgAiMa0d17ASKwkRxQyr9e3IzgRdMaRZyXn50y3O4BL3OedwLe6
	 1L7Y7sgNqIAatffbxWNQ6ExZNnvem6VUWRz/reUr7/wr7YKy9vc9WJn844VIXep3SsJc+
	 EuMZmK6t5YSsRzJbmDt4/A4jaQqGv3O3ZB6HfwVOs/ifEtRrS04YKVq/y5kmEFSZv78B4
	 XjCVHjcF8iut25pr61NQhuTrgyp4JSp7sgrZmOGSMzMFGMwfZvwx+vxbi6eB2uoloPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=Sgg93hq4;
	arc=none smtp.remote-ip=57.103.91.120
Received: from outbound.ci.icloud.com (ci-2001l-snip4-7.eps.apple.com [57.103.91.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE85606A68F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE85606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=Sgg93hq4
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-8 (Postfix) with ESMTPS id 7CD041801A4E;
	Wed, 30 Dec 2026 17:02:53 +0000 (UTC)
X-ICL-RepId: 01a2c7e7-9830-78cb-8dd9-f20cdc2a1399
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798650174; x=1830186174; bh=J2gzHI7z8qIdjS1DJW4/U6rPIycWEcXzpwkWfTY7q7A=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=Sgg93hq4XI9eXosKLRoZI4omEmHeq7YXiW9R4yLJVjSCA0QfXMTm4IHSlXZrOG7CDX+hyZrGkv12JQ3I1CRJVfn1IU8lEL758uonBfg5JLin3/RichlC9qT30/tpiEu+o7zYbTajs+PKA4ZkdKUsvK93BWRpvHPt6o6Ynez098MKr8+au0P+7Dna/61fBAcln4FkSSEVUHvpAJ1gKWcLv59d6hQ89+sq1XyYPrHe0PxMs6lnV84HkepIznhuUVOfwwPQ+ttMnih49NGC4FA8XIR8h98DYsHWWjwA9wWTr9Sc26HBunlwNwew4gfBFzGKc+YptnAWllA3PxEI0OibMQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-8 (Postfix) with ESMTPSA id D1C641800124;
	Wed, 30 Dec 2026 17:02:50 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 2/5] platform/x86: hp-bioscfg: Compare eloc in package string guards
Date: Wed, 30 Dec 2026 22:32:29 +0530
Message-ID: <20261230170232.8405-3-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX15/IKPQg0H7J
 aHg52XS5hq+/eMjIznlgD/v33boUHiOAco0uikU7UVlYbT4DQPAFYsKa03E6NrfcvxqBlG9uVMW
 MOqdTLpbgd04iguEsel4++c997oUbIY=
X-Proofpoint-GUID: gOivxxMWlSCuxzjR3XM4MAB65oXjkzzv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2BzNreQPlf9l
 xaXIgwmF2QqONUQkg0CDjMwMXMLRQ8La8DSEYtqExGZUWbGSYNRqI0fiNXdXIYURaoAoOevJzD+
 nEoVvB6jPTfLmPF02ePFypG2cGVeqGhnqhqnPM7cdJ+SorzUdraEMCzRJ4zy62Nm+jaOK/yNqvM
 03agQ5BPLt3fGLB2wKcAbciFy5lC11wxSEQVp2JXgUITrOWXMul7sVKlxlfriB0c9RsUuBDPgHa
 zsKBR2jBWUfglxXN49YS/SiUNq23VTVrWkuFUTwE4Ik6RsOXJ14z+5NSjSn163pRZ6M/obO85ad
 64gurrzAMCZt6bYh7R1MVP8YsOn18Vt5xtJ+hIqgREZl317673S0oBV8CKyE5o=
X-Proofpoint-ORIG-GUID: gOivxxMWlSCuxzjR3XM4MAB65oXjkzzv
X-Authority-Info-Out: v=2.4 cv=BLsmP1QG c=1 sm=1 tr=0 ts=6b35393d
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=RwuFXZ2R_MmAvR3-S1nW:22 a=SUtkaYZUAAAA:8 a=p-HHp99oOsaFbEul1xgA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABsjkD1g56ukjtPp5NJHnfRLFSHQeKhjMHrpMtjpy0KPi1enjIGEbRKWruCtn+6w
 VKGrYpL93z7xBHmj0oTC2Anf768p4E0fPXUVPjoPKk99xR0o8X+rbME1A9VfndUKSXYrpz
 7arAr6+/4a3+tzinr1094JjRnMfwAqbda3x05w78YtJ521D4wWjKtAe0prfnTNGr5SlcbT
 DVs0zk8zjqoEYw/CRb0c2h4nIwP1PdpVTxFBGfo9zWGk8KDCfKVEUhCA84im0vcTsffY6N
 XG9cs2xv1zPwyZYlkTEJLOcZYV+vF8gS2v/leuDkGXzaIJ894UJwKgn35YyJYpjXsw9RUj
 gPbgyRHsY19klzQ6OFVk7XIveKb4blIB0BBAeM2MuXZLcbgqdv21NQL9ejUJ+4jQScj2u3
 oyqoI749NORLc+TgWD7Dk8iQY0lI+NT9eHPN/rl5RYNNi/iUIkrwvhMA+KURtTiVeGyKUB
 sH7tvPDuGqT1C7bCCd/8+S85dEVCLmKmsFeKswmyLmHYSH9mF0uKvdPVn+NEWLtRaKOU5M
 FlPi0ywBQG2Aswi2qNME0/h1wRQUYA3st2MbL7mMIrufciBx4/yTjoz1d+i2QBZSIa161+
 6HNJs1Wvz63FVHRRfj4u+rk7ZodqsawQi9PmbXzQjae3iV7Qj87z+kxSgS2q+zS14g2Xg8
 tFXsUjEOkoYzbwzUyK4Um1uRAFFhnKSmsGsRrTXB8dxG9vKYJdWwS6yWVwM2+QU0d0dAwY
 oYQAGKPmcnHBDTBX+4+Yk6FWrOkHtMVhEeHWAlFFEK5diA10axFPpQI92eHNDbru7SPBq2
 3NybLpb74lE=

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

