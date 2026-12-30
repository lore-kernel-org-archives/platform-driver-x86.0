Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636066;
	b=cz6b9tzylL3O5kLKY+K7/4USYSsW4X8aZf2AZJM7PGuyuLaVgJtz8obLX8p/UYx3WDmj
	 tNJ4JuQo/czDeNE8vb173G6Byuu7Az022nh6cyiKBU6b3MDHw7Enj5+1DTBMIV0kk3K2T
	 jYhdXDip+fSHd5v62kcTO0cOygIRbcUANwjyqwpftt8HnAhNxfyB5A2XrOGFp0VqWD+YI
	 iCmkjrNBE8IiLj5Z3pFyXUao8GL2wll3l90wy6pQzl3kBZ8H+e3eXlJMUSiRWHllsgPnH
	 wSqgsPBWwdw/z65TW9E7djK0Ta4VezNawWAaiVIr76OaLNTM/FbI/yukfEnbRTZP82w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636066;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=wRaweJ7IljEcI6RQS31POZ9UbHfuXuWHV51GSVYboZ8=;
	b=Q9RcFjCnS1prX1h6Is87If4KTvB/2QtrKDjwr4smcJGpwmO9IkRPxq7NpAG4pdL46668
	 /fDBDCShiC4uWCHkcvlf3u1J/eZyKyWWRt5+wATIKBJchheEX9CuRU9ADFjMByY6Cdjpt
	 UuyEBbgBZ4TN66TQKh/WhiEhPK1mlC0rxwHRO4UarDlq05DVecyihgJgzZYgdj67VkbIe
	 b8UGvouoVrg5Ra34ofQZEJ+N8zIWdZSJfVuBejvfl22879b3WwjDSpGq5H789BNh4y5/P
	 UxwKu4rJa9lV63dIBpa4NSFtQnIQDBEOXimq4CIwTIjlUbCc975IeFXXv54CcK72Hsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=F6tJ3o0w;
	arc=none smtp.remote-ip=57.103.77.248
Received: from outbound.st.icloud.com (st-2003h-snip4-7.eps.apple.com [57.103.77.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CEE606A682
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 13:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CEE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=F6tJ3o0w
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPS id 63C591800146;
	Wed, 30 Dec 2026 13:07:43 +0000 (UTC)
X-ICL-RepId: 01a2c710-4a49-7110-87c0-131d8994d1f9
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798636065; x=1830172065; bh=wRaweJ7IljEcI6RQS31POZ9UbHfuXuWHV51GSVYboZ8=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=F6tJ3o0wCPV8AUPPKgjkF/U55Z+HYQOBnsX7TcuOZ38G4tM+DVELh4mJWPIhd1dGt+5SSt2RLeC+lxXXKHN7Hb2baz5+61Z0HJx1qDgrNaOU0dlYqI56UkbbK5eQE8BJvMRiWzK7sBZxQ8Xd7RGZp4L4Ohc51yWrVq+HR9pmIc93uBlmh14wCHY34vGwSYF8C/udA9Gr03A4OF8XL5rOemZq5V86NQTDc1gFLbbpFTJyTDg+1NYLmHo97rB6Zmule0U/TISeKIGtwIpQakU7u0mbkyxFzInO5zEERlTyL6d6pdo9xSr8uzBhoZBO9ASRBRShaEVVL72MgvbELJulaA==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPSA id 337061800564;
	Wed, 30 Dec 2026 13:07:39 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] platform/x86: hp-bioscfg: Skip unparseable enumeration elements
Date: Wed, 30 Dec 2026 18:37:22 +0530
Message-ID: <20261230130723.7088-2-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230130723.7088-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230130723.7088-1-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX+eMZ5CybmCqk
 t6kK4M6QEY642Bz6zCFuTixi6DOBZGcQItu5KsfcmpZi/4MT9gA8PAyE3BlFUGPhmbI7FF83ucD
 EJvfHnKDQ7bXKNxTTT0p+p5uvF5W6K0=
X-Proofpoint-GUID: Df5S6rwXbZiaErTI9s7WJXynzBFtfnzU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX6AUYc8DD1But
 Fvllkk9c+mrBnDvMeJiOVLhmxZBZiMx9mHHEkVavcYk3mbfbwPQDcXkOdpvjV+lfqYibHhIIRzA
 Cojq7j8CFaaasr2T28fKdTYV0gER/QmptkiIhKIMtixAEGCfRtuf4TNjfsU/lUz0b8en5s6gRVc
 puzINV+MSnn7jkzFAK4sN9VhSxgpufKmHllIg+BHC9+3EdqZ3jLJgvXtxWvYLIHc7G70HPmOgoT
 ccX2MqpThcLulrDjg4YbAMO7x+ZLHc1mm6eQ6C8yORpUlB7sWzNb77ANq+LxrNNHWhVKJo2aDvW
 175tNtM4mr6SHGPo2BZsIRZh8RVZrh719Vc6itkMulLjc3ICRj5wr0pPJU3nrQ=
X-Proofpoint-ORIG-GUID: Df5S6rwXbZiaErTI9s7WJXynzBFtfnzU
X-Authority-Info-Out: v=2.4 cv=S41MU4sP c=1 sm=1 tr=0 ts=6b350220
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22
 a=Py0cjDSlq9HQa8Ap8FQ1:22 a=SUtkaYZUAAAA:8 a=trgd3t8ebyzTw2ONK9gA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABsmcIVFSHbaWLEWZpqzn0xKs2Rb395+hwA9ioTPjlSvPyau71sysBYtfs+0pw5U
 htt/rEA+u3rZ+06rCyGIbC6jIYvchB7I66Re/Hm0p4SVdwPbUxymqozWnbIf959fD13w5G
 uJVOIbfxmIUCxYHOH6URgkQgteRfRRhMtYggYKs7H5PoQ37ZH/TARvvy+9YBziNu5pvPR9
 S1LBA+Q0J35N9UVIHGgf90P9Aq98uySfMLvrityjSfi6s/LQIVpHYEW0LPrQ8pruIaCWwq
 xpTDo2fNfYu8LhFC52MwRAUoah47KedTjb85In235Z2fQpiVHIFnsU8jqXro9sDmQpL4Sn
 Em+9S+c2WR1itPToNMScmykM2s7YG8OkikhZedEdGvvJgdMujzFw3p2XF1Ra5KPda3fNXG
 CKm7QBeW3kJskMzWgyfX7cqRvjv1yuSjALD3Wru6OygzjnF1ceMBwUidO+sNocxUZYErE7
 J83kTkLwAq91bCJtoKlJigYkDWiBSK9Fq0GRFKydZZQFmHToLCALoubXqphCK/DuqjAtFi
 11rgr34FAPnYBpKnzXgal6pf27GBnZeM6dWVz7OPgBsQeHKtn+ZEGxNJIDh6xSXRbhpq/I
 0JrbZ0nQD7yfq1PbV2ITGWfQH9TODIvo6PBNzU8kW/apLrUTtXZlMKrUQjMuTLOnN8tRiY
 ex75eE8Yu6PERUsQk6nvYY78CJN1qXTk1QfBSys1e0p63h+D73zl6b1Hy+x0+XIEa7gEDR
 bs7uFDwiygB/sSxBfkzBZAMIP9rqaAx4bM7t7Rr/pf26VE/vJWm3QajYwgn4JE16N5XOr1
 K4s3H5OtdQ==

Some firmware enumeration packages contain empty or malformed strings in
optional fields. For example, unused possible-value slots are returned as
zero-length strings once ACPICA accepts the firmware's zero-length
CreateField calls, and hp_convert_hexstr_to_str() rejects zero-length
input.

The enumeration parser currently returns -EINVAL as soon as any string
fails conversion, aborting the rest of the package. The other attribute
parsers already skip failed conversions. Do the same for enumeration
strings and possible values so empty optional entries are left blank
while the remaining elements are still parsed.

Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 .../platform/x86/hp/hp-bioscfg/enum-attributes.c   | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index cc18cd7..ac944c1 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
@@ -148,8 +148,11 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 				ret = hp_convert_hexstr_to_str(enum_obj[elem].string.pointer,
 							       enum_obj[elem].string.length,
 							       &str_value, &value_len);
-				if (ret)
-					return -EINVAL;
+				if (ret) {
+					kfree(str_value);
+					str_value = NULL;
+					continue;
+				}
 			}
 			break;
 		case ACPI_TYPE_INTEGER:
@@ -223,8 +226,11 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 							       enum_obj[elem + pos_values].string.length,
 							       &str_value, &value_len);
 
-				if (ret)
-					return -EINVAL;
+				if (ret) {
+					kfree(str_value);
+					str_value = NULL;
+					continue;
+				}
 
 				/*
 				 * ignore strings when possible values size
-- 
2.56.1

