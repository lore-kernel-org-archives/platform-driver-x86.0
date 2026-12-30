Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642775;
	b=LpawOgEDkdNoz4s96cY6SBJ07kUSPoXungmD74M/dI0YdPI/q7dFYNWiD4CaCWkZNMPE
	 lswgB7qbuFsvIlXMpyO+Rqcobnn29iLCMI7O5dju17CHEef2AyoEQD/dL9vXNOVkAzVD2
	 XVTZT2jVJheY2djs67THtuOAblI9Z2j+/ZNu6oc69wui3K34fZQ1w/dU27oof2b4RLj+O
	 bluOzLriaXKNaiCRx/hl//3A/s5+sFwgr9QckrSZt/C+S1ybaSuA+eHeZEbhcNsm+j6lH
	 lCepuUOFy23DH/ptPGrVx0MXzZGjRvaNXQBxjqccGIJV7jDKZypi/3E1XJ5oRz1BgkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642775;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=Vg3XDLO/l+ct484MVvDT+MkPGuMy7s0Z4QdMz0m2vjg=;
	b=bYsgilRgGvL/FlfXllmWlU8D2+kqdrp2D+lDayL//4ZAo0PUhZ/U1trhLlV8J4w9jawq
	 XuVqdExkyf4UcSwdyVTr74bnuo/6PdKkfnDT4/MVgC5uoPMeSxyUmayBTXK7LSuWHKEz6
	 X2QdO1T5K6qOhNKQ3DFLpKyKPEItzPY+uwUIRTParS73lyAadcWf+E168bQ/YqR4Xq+i5
	 kSC9HLDyXt5ZRvNe7FgnwZVoLuZjt+XYWRafNUi4O4+0SA3IleaBf7SzdflJfDihu0BXC
	 wGj5JFQYRLFeOE/Kb7J83C0U4WJfMkf7mg99D/5F3mA5jKa5Pyw5E0GlkCgzdL4KxDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=JbjR5yPd;
	arc=none smtp.remote-ip=57.103.88.197
Received: from outbound.ci.icloud.com (ci-2002g-snip4-6.eps.apple.com [57.103.88.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B347606A698
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 14:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B347606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=JbjR5yPd
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-6 (Postfix) with ESMTPS id E87BD18003AF;
	Wed, 30 Dec 2026 14:59:31 +0000 (UTC)
X-ICL-RepId: 01a2c776-a78f-7d3b-80fb-92393b60805b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798642773; x=1830178773; bh=Vg3XDLO/l+ct484MVvDT+MkPGuMy7s0Z4QdMz0m2vjg=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=JbjR5yPdz2epPt4HBswSKRJiYqhzOO57Xhej1wrcJ2a9hLyIdqwquDK0EQnTpxGrP9PIf75Sj8WaDp0lXb1ubOpazzNZw+Fyf8NQlDaCdNPONqXpKrYPkeEjjLXvkTNI6PPzHgnbuST4Jglpgk/nXbnbIH11bbNuc3MHhZRrFaJW/R9j2ielF1vwa5icons2Zhds1vSt9MEbNTQQMMKhl5uqfu/Lkt26x3Yuq6TeS/oCiEKCrOujyPhnxJWuRS04p2a6AtsBtdqkZmH0H5YxjdHG/wyKktopPfFD+nbi1KZcZfjgaeMT+n3VuiNRkRYg+M6YooGTvOa18zqJ7K24DQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-6 (Postfix) with ESMTPSA id B43C4180038F;
	Wed, 30 Dec 2026 14:59:28 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] platform/x86: hp-bioscfg: Skip unparseable enumeration elements
Date: Wed, 30 Dec 2026 20:29:11 +0530
Message-ID: <20261230145912.4969-2-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230145912.4969-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230145912.4969-1-me@ciderboi.xyz>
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
X-Proofpoint-GUID: 92yjQJfvCIlbPLQQVwCVVvyrXwDJUqZc
X-Authority-Info-Out: v=2.4 cv=aev0Dhot c=1 sm=1 tr=0 ts=6b351c54
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=yaxh6YJ_awPas7vOTcGR:22 a=SUtkaYZUAAAA:8 a=vHGXpFcy9dIMDY-HiycA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1NyBTYWx0ZWRfXwAbGMbpOWswM
 A1GqEq24D7r/PmFn9N2oB8Q4cDKTUtWW+TEd6w9b7bxnK/a2fJypB8pnIVP3lotXgDPX1Vah/ie
 ltx3Fg9hcZDgh3WujvumbDGVveaziU0cn/38oYddPnBKRpUqEfacH7XTDA2xmTfBwNFA/RlZL+Y
 LXM84Lci/ROues9mQo6s94wjuozL+loa2MfSgdEEVi8DJX5mSRJeb2oWRb7MuGDN2jh9iWqU2G6
 oUJp8XKgojgBq39wZbcoD0PkHG10TFaRb4IbrMQqQT7q2dZBJnfgfQz9esFA5D3kvkhrMHuQXuY
 JWxqm8dfWkF5Fa8MRtC+bCy1/V71HtGar4iaIdaiWP5sA4jRQVxeBzgVSlgomw=
X-Proofpoint-ORIG-GUID: 92yjQJfvCIlbPLQQVwCVVvyrXwDJUqZc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1NyBTYWx0ZWRfX3MQMXDATDR1q
 G1dNdkU/buttgHIjExAB0loySRbpYsjlFtwmKEAvwRev7bF/B38Y5Ezxm8JI6HUtV8YzeJ2hgNp
 1eG4WQRlCGnipiqtiX7bkXfIYTonH6E=
X-JNJ: AAAAAAABSJpWnKjn6urmZeMj9NzGiiwFwl0MRmQuT0jdooJ456mLY3kiprLP9FPIM0fWSs
 hmR9p8d2a4hofFCHCYuf+QH76wBXK1EP7I6Au0/Kh5avol1RPczNeH3DEmqRWRF3z5iBsu
 zQ+wuu5NyZ4dQudxZ7SY14pYApeMdLAZXbrfkMUINZF6DlCEBbLOHTzX8JHPCcRUl+GChl
 nPWtq0jOpzKSU5G9GcQx/0r2v/j/+T+ftmKDU8Y3e5BGmFBjwg+ezzf+qbLiWzYSxwgoP/
 UMkbBTMcTK0q0LiZaK2h4wnVmNHYN+26blPZjc4pQI6AF88g4ANvGk7m+eT4wuSzmUyvCj
 1EL/vCc5bgJb0Warw3op/mhSw5fNmr43OzjawTkVexFUwUPrxGCbzHeWuvBjUq9YqvFbn/
 ExFkql1iyvPGhPvsbbUoOjkyzb180417VWRvzg0zqd2s2cUXshPRfOBvg4C0a7BGlVMHAT
 seOkOLcNttNxXNh/MxZsbNN24/DzGXWx+6osTBxhA80VffarCuQ3PukhgdDgnRoGpc1reL
 hIODbdsJh1Te011e8CxyQtoO7S1+3kNuUweTdinwAnOO0ILRoig+ZlgNN/HHeumPP02ZhP
 YdE4gSjGh3VzzyYkjuEWy0/Ycjz368vI1GmSncVNqw3jahY0QgtVKjUH67ucpjz3xZHPI8
 Y3gNNgem0cBIuURhYXV1FHlEy6sd3XDXHFVOBFX3w/eu/PmhJ9Ey2G6C2/46aASRcHNefr
 6eR8r2Gmfj8DNGMariDnhfC0MEqAZt3xa4asA0cKs07Cd+heXLKQJ6aGgo5F2FRIiWldu7
 xk4=

Enumeration packages from HP firmware can contain empty or malformed
strings in optional fields. For example, unused possible-value slots are
returned as zero-length strings once ACPICA accepts the firmware's
zero-length CreateField calls, and hp_convert_hexstr_to_str() rejects
zero-length input.

The enumeration parser currently aborts the whole package on the first
failed conversion, and its string guard compares element indices even
when a zero prerequisites_size shifts the semantic element position.
Compare eloc instead of elem, skip unparseable entries, and compact the
valid possible values while storing their real count. This also prevents
sysfs from exposing empty possible values and validate_enumeration_input()
from accepting empty writes.

Fixes: 6b2770bfd6f9 ("platform/x86: hp-bioscfg: enum-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 .../x86/hp/hp-bioscfg/enum-attributes.c       | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
index cc18cd7..8e0cd2d 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/enum-attributes.c
@@ -130,6 +130,7 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 	char *str_value = NULL;
 	int value_len;
 	u32 size = 0;
+	u32 out_values = 0;
 	u32 int_value = 0;
 	int elem = 0;
 	int pos_values;
@@ -144,12 +145,15 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
 		switch (enum_obj[elem].type) {
 		case ACPI_TYPE_STRING:
-			if (PREREQUISITES != elem && ENUM_POSSIBLE_VALUES != elem) {
+			if (eloc != PREREQUISITES && eloc != ENUM_POSSIBLE_VALUES) {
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
@@ -211,31 +215,35 @@ static int hp_populate_enumeration_elements_from_package(union acpi_object *enum
 
 		case ENUM_POSSIBLE_VALUES:
 			size = enum_data->possible_values_size;
+			out_values = 0;
 
 			for (pos_values = 0; pos_values < size && pos_values < MAX_VALUES_SIZE;
 			     pos_values++) {
 				if (elem + pos_values >= enum_obj_count) {
 					pr_err("Error enum-objects package is too small\n");
+					enum_data->possible_values_size = out_values;
 					return -EINVAL;
 				}
 
 				ret = hp_convert_hexstr_to_str(enum_obj[elem + pos_values].string.pointer,
 							       enum_obj[elem + pos_values].string.length,
 							       &str_value, &value_len);
+				if (ret) {
+					kfree(str_value);
+					str_value = NULL;
+					continue;
+				}
 
-				if (ret)
-					return -EINVAL;
-
-				/*
-				 * ignore strings when possible values size
-				 * is greater than MAX_VALUES_SIZE
-				 */
-				if (size < MAX_VALUES_SIZE)
-					strscpy(enum_data->possible_values[pos_values], str_value);
+				if (str_value && str_value[0]) {
+					strscpy(enum_data->possible_values[out_values],
+						str_value);
+					out_values++;
+				}
 
 				kfree(str_value);
 				str_value = NULL;
 			}
+			enum_data->possible_values_size = out_values;
 			if (size)
 				elem += (size < MAX_VALUES_SIZE ? size : MAX_VALUES_SIZE) - 1;
 			break;
-- 
2.56.1

