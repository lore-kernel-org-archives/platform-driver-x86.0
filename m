Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634848;
	b=I51hxg7g5SPe/jSOvWba1xWubU+58LTDcBuXan2+rlYLNSMctbD8IiKlJi7XaYFYxW7X
	 uY5H9FHDAbRraEdFpv6HLpkY/+Oe1pVsGH2J2pHmy/tmlCu70wGnmQZClm8MRGfTyfFpe
	 t477XUf1tAOawV0LZrXLjggDMStB1hHUxdp6Ft1vFgz5GlVWQsAmPzVdvzYNfSw3U5XzA
	 wvvrMItOnCgv3/lwm8kEZ3b3Sc8wdt65AJW1iKgVQIHgBQmHlVWb17SY2sfEopZFJ1+Fu
	 8dsQua1hIrF9TiDc7pQYk9Lh7rkohzywnPIzlLj13ZUIXrvAvm30gKxwzjPjH61mJEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634848;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ;
	bh=wRaweJ7IljEcI6RQS31POZ9UbHfuXuWHV51GSVYboZ8=;
	b=L2n0a8q9G0o/4XjUtuPD/MgT59808ChRS6JYTEjgm6IudG6nb5uGCPqgZQRigmUiV/YJ
	 ttcR5rxwBpc1a53gCpRl05OhIkHGZfNAFPZWVrx62zRys+g/TQGcxyhJV6UbvKg6RG+en
	 bpofa0B6EZfJCLHzoxUXQ/IEYnOXtPD9uDIhgFOrFmE/yaaTGnWRW/1ADVBk8R7ed/mIU
	 rDjoK/cCwIjjhMCfz9aRnyPBVxmA4Rm1jI1y9xuKkAF7uVCZombvfsMf0Q2UyNVGKGphp
	 nbNQIprhbMX47QpTS4KLUXyiSsah2dEBbPyqJwq5Sv00oAtJtN1sav5vz6FaOA3v+9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=CufTH9Pb;
	arc=none smtp.remote-ip=57.103.68.56
Received: from outbound.mr.icloud.com (mr-2001f-snip4-3.eps.apple.com [57.103.68.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19A9606A682
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 12:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19A9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=CufTH9Pb
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-10-percent-1 (Postfix) with ESMTPS id A14F71800093;
	Wed, 30 Dec 2026 12:47:26 +0000 (UTC)
X-ICL-RepId: 01a2c6fd-b9a7-7697-b0f6-75f4af5801d8
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798634847; x=1830170847; bh=wRaweJ7IljEcI6RQS31POZ9UbHfuXuWHV51GSVYboZ8=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=CufTH9Pb2DYYGOeXv8l8l5Hp9ehIjVxmcmvZoiS9VVPkcGFQQnBLC90XlLFcYmnIOsT8rTlivkPxFLz72Im7uhVX9sZ0pHNwEuDHnt4yAI7jb4DOAlF0B6U9z3g4bt0sIDRHxjwUibqlr0hM9VMntzkc8ipSBlh6+hASw7hARj9fKExjZIHJ34O/RJMLhmMdG/FveS7nc8cHQdBPBY/S0HsXh9A8qZZvFg6xL53Ds/zCeS1oi9zTaVgYsRoOvuQYKje2lR8dFWIXlCDKWyTW9Uc3yB9scybhIrDS6mkBWtHG075s/wO4OKqpBHwYpZZM5+GOsVTnQtcw+r/vWcSTxg==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-10-percent-1 (Postfix) with ESMTPSA id 3E9BB18003C2;
	Wed, 30 Dec 2026 12:47:23 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] platform/x86: hp-bioscfg: Skip unparseable enumeration elements
Date: Wed, 30 Dec 2026 18:17:08 +0530
Message-ID: <20261230124709.4511-2-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230124709.4511-1-me@ciderboi.xyz>
References: <b32ccb65-28a4-d497-f07a-a8bbfc00cd75@linux.intel.com>
 <20261230124709.4511-1-me@ciderboi.xyz>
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
X-Proofpoint-GUID: IgB5llDzfDy_VH44vVlYhnR3_0QeUAqW
X-Proofpoint-ORIG-GUID: IgB5llDzfDy_VH44vVlYhnR3_0QeUAqW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0OCBTYWx0ZWRfXzYngNpvsYMLE
 WWIHjNC9t23stnbIjriCpN88IB0R8u3rHHUghcuiltnrMhFov+/pGSlVvlJjFv9P9ESmFl+Xy5d
 EIKIbibyu29m719dIVI5P9jSFUuP4zh2oNhKTV5Y29KjivfbcOzTMiRDeUV2KwrpHVIny8MZ7ou
 M6pn9iaaCy21jf7nfMkNNNt725gA0KhStejrBPmigjo1z7XxTeU+vGuEPjbz9QIah8/USKvXDLY
 PP/HJAerqFVJpRb2FWtkWnPun6cFUIcaeRLixwKZ2X4kNAXQktC+93OnEeiYyErnCVmlDr4LSHo
 94T0qAi1Bv0dLXGngum9byOQWrmmz7Otwtaz7LnuIHs2kay/p4s5/6hrA2UYzY=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0OCBTYWx0ZWRfXwQogXfJG9Wri
 gsi1Zk9j7NKp3zqCaf8tnM2oIve3rZDZHvpSfVgWuijI7nuxvq1CzbKkVOvgpIIkicUZP3i5MlA
 LOXhW3T46sFB2/1vztwdFTOiC8ieO3w=
X-Authority-Info-Out: v=2.4 cv=Zsh4uN7G c=1 sm=1 tr=0 ts=6b34fd5e
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22
 a=RKZYdrCfCo-aMvuV6FxS:22 a=SUtkaYZUAAAA:8 a=trgd3t8ebyzTw2ONK9gA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAAB0BDu5vUTau/VBWcq/a5TXJeM4lRE0F1iw3mWwFSERBamcdeYFFZsN5GNXDnMzB
 n7B1l6sjnMMyuGQrhnlYCe2n4u0UmOYVI+ho4Nskj8iUT1xTNbCN7MGiqilMJvdJje7g36
 39VhtWPxCvx6foCYrwNWoX7HjcRXXpEC2JsLQfYKTVqfEOSNeaNC2XB2LEz5I+WvjcPnO1
 6BId0ej10Pz7fgglgqRed7e9ZbWqydXMRiB25jkOFRXnxqw3tArUlIMc2iAXu32nZOhxdG
 6CcWACyBUspt/aNKhb0cmhUGF02B8owNUEZXD3VmLW3Bpo6RwGUI+P4PTnRewsssFQeDn8
 d1ri9UNhOXsmR7C5X9vcUHTWb2dW4lWxwVmWDxZ+2v2HJMhhB/CvpnwpkQVB62lg7YEDqq
 l3/Z722lt3vXciIlDj2V7Gv/wk6hZIEdP1yC7qhc9ZOc2wy0tNXUlx0a2B0KHnFyFTjxbu
 vUhKbIa5Fq9G//c5pDpYr4jVowSAaP/jLAo4mp2znQIO7Unaw2gCq+X1lxoM9G/wnXOg1K
 e3XAFa5MvH3azD+EDwzTQKWZyuEzWATSVG6EM//BK2gn7JeeDuu84xdywLPEvZeaTwYs+i
 x7p3ZaMYA3WLDxXCqF3Qu0fqAWNXuQfwx/dcTF9Wv0bk1CCGNKF4LbwhX4q/Z7nNZl+WGq
 MA4JUdr/Z23cwBL8pkuaHuR/ydSoeNb/t4OK008GRMrVc9fbpEbpBK6O3VaI3g4PlW1bJt
 hif+QUto++rLrAsWT4B3z+w107iRN0WuqjUzLnYZAAAYaND1zR3nJWHB3/Zb0ys2B9FK3E
 nYiwcr1tu5IpxSio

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

