Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653258;
	b=lDtLEomyFM+3RRyI7Kbo6rQ7xLmZf7oGKW9H4MqTXbg8mz+q3wINNnPKjcn5XsYZZA84
	 DHnyhP8bkWDfrpSaxJzeVRlMdULOPCReCQ+h/8LWjzE+evwuz0JL9q841AZH0hz8AvK8r
	 +gWn/5sTGKQbnJgQ89dnzBNX6Pzoczh8O3rUTWH9e4z7Ic+eCRJjqIyWSM/GZIcPbe7Ly
	 tAUhV1h2LY+SCmegmJYvrHcQvsX6JrWaHJtJcl9X7pRIhvRgFIjyrMNMrqYTjF7+vbh1j
	 2HsLKiV2xzQXQqSEv1pEzjVsmT1VAY4iXh5mA2HTOfeD/Np1Bkf7hhVezHaaXECN3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653258;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-JNJ;
	bh=cxqU4NMAbq4yoH0V7xGcvuLxILLgUPj+JOjeClsAfMo=;
	b=n6+DWipzo/XOhvy8vAT1+0iTV4EC7ywVNBWkcW/3Y+w5EGu97b78x9NynhfjJrVhTkeM
	 h7mDdj0EAyc8C2zSzukc7Va37bcDCgr6IRPAYUfBPPNkySTZxTTUMbM+sMbWL8wqDgcqU
	 ud8fCe98IMC+sRAugH3iHvW6ZaxaW0BjByVkEhGdNYjrs9Elvza+jCOgf/o4JsMHNlje4
	 sD8d3OEtCdppWJ8ncM0mkoRimFvQBd7Rdix9v7wVIlv/IYOo8WqX0QekFlZbO7OllcKrW
	 /uLIMncagE8hXRQysf8RYTJ79iopP8E2N0+9SsPlYvOVIkozzq8V82YrJKbJXyXjp1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=U+zXpZX3;
	arc=none smtp.remote-ip=57.103.89.167
Received: from outbound.ci.icloud.com (ci-2005d-snip4-6.eps.apple.com [57.103.89.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D982F606A69D
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D982F606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=U+zXpZX3
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPS id 03E3E1801C40;
	Wed, 30 Dec 2026 17:54:14 +0000 (UTC)
X-ICL-RepId: 01a2c816-9d0d-7528-b9af-6e7740d281ff
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798653257; x=1830189257; bh=cxqU4NMAbq4yoH0V7xGcvuLxILLgUPj+JOjeClsAfMo=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=U+zXpZX3TUTk1WYkCrFSALjloXsnx35q0n8Ev5+YlQY1f1NycIJ90B7Ry+lhjq/fF5WHmudnBksbNY+VsZZvq4e5dh/SDpvIiX5N9zyz1d6kqPdBb/pYOsNPb7LbxuJkPtIjpOxbJwaIk2cUzcF0de5qMhUONBbwKI2ZGysvBlnb+kWwb3lcKquZ7biWZIAtnXYP53e0TcRJ/9dZ9DPQdbOWVlBkqE0PljunN7T9iirwyJhx+q7Lvr4llQNXMwHYNHrih1j2O3YSAnzLQqwuJFkDv82v8TDva19E13Zs5JzV0oz8hRWze6Sworx1cdStu0IEhhF+8Ar7/54eS3lCug==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPSA id 046791801C4F;
	Wed, 30 Dec 2026 17:54:11 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 4/7] platform/x86: hp-bioscfg: Fix integer VALUE string leak
Date: Wed, 30 Dec 2026 23:23:44 +0530
Message-ID: <20261230175347.19935-5-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX0mMuM7/Kr3j+
 2yctpHK31uSGRxwv22s03rphk/bM8rwt6923avkbcuAE8TDLRilvnLG/HPW8q8DWmkxmuMrdM/y
 5CZyOoHEfpV5lflovFK1allxnHZeB7E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX66rDfskiuPKN
 soVc2P2Eq876HsJ9PMUr4Jeseod3y8GQw5H/AZLSILRvbJFXQz6RyG3tZ8g0yot71bXpYNIhp96
 OOgAhd6KHSakR6MGG2LXg/cgQxTb2WNxh1XveqkNQ2vjYkizGDdodb/hwX7lW9CGd/p9NnzEC8J
 504d0CFx1oVMt6hmKTl/RyttcfHnQnj2Y/GfJ2Kdqkq9z9Offm6uGFzOaCxmnxkL+amm+RP6Bp1
 s25rVeKnW7DD1zgGqs+ihtuzvZctjiIzgPtNHYJTI55HIn1cWFjxI9LTKlS3lOVXTSRSxswWWhX
 MHhE4m07WtVxx91MbWIqyM5dSXvSpzcgiLz3dprvbc/QV17LUPvwjEuEL/YpsI=
X-Proofpoint-ORIG-GUID: KNqEZtc93el2Vftt7TogWWOeO5MB5dqy
X-Authority-Info-Out: v=2.4 cv=cOl1IVeN c=1 sm=1 tr=0 ts=6b354547
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22
 a=beLEQGMwZPMEN1sKVEDc:22 a=SUtkaYZUAAAA:8 a=edt6ojxBeeAiXWenwPUA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-GUID: KNqEZtc93el2Vftt7TogWWOeO5MB5dqy
X-JNJ: AAAAAAAB5flZmC6rs4VlBjTXTsuOOnBPdL+TV/svnqIrqOLsdoi1NbVo7NZlS/mDxu6eMO
 g/4fyRX8Ghwfm0IbfL5y+0fS7wn4KTJADsNuU1tM4gqc34iLiwOBuc0HkaSYJCuaanYwAQ
 4WPBqpuiNN54DpBdVJNQphiPbh/GbhVx2eSNM/M92HAQWii2c4m/u9W9fWSRqWKCBkfLXd
 KXj8NJoH4vUR5+Qfa3udeN2wO84Wh+YFbGmLwDdQ7YeTFoeIFxyB5EzhePZ3YIf4MBycXM
 5tZk6PTQ+XyCENfb1fTEbSAnzPxIZjyMKWFo5+TzpZGPgufXMeBqELwiTrVTy28Sd8ZDWd
 HP3+cFGms2BfyyEPo1GxZ94NhnP90sfn6cmKHVChJqt4aa2wtX8qf9Uf6aVvHKHy8gU4zw
 1Ch+k4bJmo+jrXy5a0M4q9OPYbrQO8s6t2hZ02w1pt6wAuxRo7+B9x4GK1bp5IwOXFgc5m
 KsyfdnVbCifsitMvEFoDgtt0m+iBz/+SH+zk8k7yltss69Xv/TfZ0xfpvxMYAjfdg/4q01
 eyKR0GXI2PZ15nZM6GLEp5p9jE3fcEo2hJEU49tU+fP2xL1JJaTJ246BLF45aqdT4QMWaI
 QZMbPk1GMZl4FPgq0mplL6w8WKLetH6diWkCiDA7KF2lX05yPLSlma9zR61cCY7YSpzg+k
 vCKmIGurWvFQ6lGuG0sSc2o45d4E+pmOzdN8E3clj0JXq7U1qcJ54bgEaGgm3K20IHWMfq
 NT68od01s2KdNA7i9dkdc1jYOpAnJjn7kf9iM=

When kstrtoint() rejects the decoded VALUE string in
hp_populate_integer_elements_from_package(), continue skips the loop's
cleanup and leaks str_value. Break out of the switch so the shared
kfree() runs.

Fixes: 6f2c06d5a467 ("platform/x86: hp-bioscfg: int-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/int-attributes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
index 9ce5320..15a940c 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
@@ -185,7 +185,7 @@ static int hp_populate_integer_elements_from_package(union acpi_object *integer_
 		case VALUE:
 			ret = kstrtoint(str_value, 10, &int_value);
 			if (ret)
-				continue;
+				break;
 
 			integer_data->current_value = int_value;
 			break;
-- 
2.56.1

