Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454695;
	b=cQcrAevxC4K469pyQh0mvmj6RaLJrsY9nVJwsnvtSJ6C/HhHjvnYL11d5wxqzD9IzniY
	 cqA+8RdRJ537DBRoKc05ogc6T7idCsrlQJJ9dFYaVFxYk6lfLx6ymYT43SIuaP/+L54dH
	 qVI88EqmpcwRcT99TZTFU1PnukPLrJIRcW91Q6WGhW9gBlL5FO9pXlLVqi15lBoSNaI2h
	 06gGXZ6E7lH7Fw1IOu7CUDECQIS/q2TOItt6Yr6kmUCo+voOi42Yec/RZ2YKEXHmJO5Ze
	 FTv86y7bFoQNLTA4nRjjEIuM2rQfay5x0syja3kgKN3STPwLrhwCnfdPDuE/jPA6Fkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yPTyUAwP+hflNxVwcCpu8NLPCfrp5ncwqzM/Svk5dyk=;
	b=eLGsTNQ8YlTDsAIuSxz1BGoU5E3wgt2S69nWotvliYj581FZapnBsq6lWQDXgGyftuVK
	 6mvdXmHeRxt8CodgZhpBdYpRLJnQrqXzBpARSlhweqa1NcFigAVrHAR5EHkh9CNHwQoA1
	 f1vTOj/v6YFBwWWTH/G3L/PNQEfZjwjcBu0/+dgGRmLHeGYc9ucIaMqzS2D8pCHdcWpkB
	 TVOxJ2FtJ5B2s4aMlz+yhXnqRsDO6cA2vMBjEQB030z1AzkHwd+8tjg0VtCw+Kl/ZNHqG
	 EeWXP7V5/hRPPdsMOevtH9yYPPO302XIUis+rtioiFrULjvU0WFb7eAkmviqDC0XAOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=h1pNYAtg;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2A9606A685;
	Wed, 16 Dec 2026 20:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC2A9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=h1pNYAtg
Received: from pps.filterd (m0148663.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK9dVM770217;
	Wed, 16 Dec 2026 20:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=yPTyUAwP+hflN
	xVwcCpu8NLPCfrp5ncwqzM/Svk5dyk=; b=h1pNYAtgYFRpIAbVN8Cbarxriil/b
	kfjD4hdz33F2F5XoBf0dQzq3HyBE17bDlmye/CvsGHaYw4mwG0hLkeuWDhiyZQs+
	Q6++97BBkAJZ98aKfP64qwVMLX2ItT3pcmObuPKicI0fGqrFCT5CmJ0sTidX6J0B
	VlvT4FTGkvmjp6xp11FawZ+2FiJ52mUHMnY0dtOrqJZJZyCviAOGtwA0JL/PYZ4u
	HrJZDqCRXQCdc73veW3MEIB3hM0AMdAnE23nMTHKWKRL8lVp0DcOpzEoN9TCsNLN
	ePcGxIVGwCoXack7CLowXfc6yoNQQciZrEgIZxwUjDGff1ENLllLTOY7w==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jkwvmkp8w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:44 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id 52FA5800468;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id 7E63C80161A;
	Wed, 16 Dec 2026 20:55:42 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 816FA27C05C; Wed, 16 Dec 2026 14:55:41 -0600 (CST)
From: Steve Wahl <steve.wahl@hpe.com>
To: Steve Wahl <steve.wahl@hpe.com>, Dave Hansen <dave.hansen@intel.com>,
        Justin Ernst <justin.ernst@hpe.com>, Kyle Meyer <kyle.meyer@hpe.com>,
        Dimitri Sivanich <dimitri.sivanich@hpe.com>,
        Russ Anderson <russ.anderson@hpe.com>,
        Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
        Borislav Petkov <bp@alien8.de>, x86@kernel.org,
        "H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
        Hans de Goede <hansg@kernel.org>,
        =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Radu Rendec <radu@rendec.net>, Sohil Mehta <sohil.mehta@intel.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        "Ahmed S. Darwish" <darwi@linutronix.de>,
        Peter Zijlstra <peterz@infradead.org>,
        Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
        platform-driver-x86@vger.kernel.org
Subject: [PATCH 02/21] x86/platform/uv: Fix uv_sysfs reporting of cnode and nasid with disabled sockets
Date: Wed, 16 Dec 2026 14:55:22 -0600
Message-ID: <20261216205541.11290-3-steve.wahl@hpe.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216205541.11290-1-steve.wahl@hpe.com>
References: <20261216205541.11290-1-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: 1vwlSesFpVvUnDHgotq-GTQ2aZ5BLBeq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX3ypYkDv+/VwZ
 67nN0YRqHG8uVmbtGk1ihp0NuhKaSolyxuKfa42ElrpB7BPE+8O//sIPCXOzLxly5Tv1ZlYxxiD
 fy0753o+I/paKdZMXTxLwVN+u/ubLZAgNWpsSG8bTNUzbhK6riQpPDh/CmsfYKDx04L04bVWdH8
 EshVJWfgumCZX9LbqLc8IUJz3W/fIMZUcDlpRhLOEs7/iyG7vdeQw6QdUif296r5ZEpTA3i2jel
 3hBCMlijNvXJRf1xMAhJcd98OQW4dNDJhMgLY9zfRWlzrBaFf28CbysPcSw2euNanu97UjXG/G2
 CJlzSILyP/+i8DErI+A6n/K5r0FkFGY95vuNbv0JArCJhvtl27vNcs8rexl7W/1VFpRydw/fj3R
 TpqS6/L5VGhwmWI1evzsd3wRnzBGL+NAZjnUyk7T6HZImSxtuoeu/Sk5gnuyyhfOVInFQm5oHmm
 8Htd0XzJObyplp6IyEw==
X-Proofpoint-GUID: 1vwlSesFpVvUnDHgotq-GTQ2aZ5BLBeq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX6c3UYPvr1zHc
 9sK39ZYpRqWhf42GO5U4M0P8PrDJmanN28WoE5qNY0EmTQ1SaQRj4MicBZt4ycg5o7KD+342ngF
 z/iV0JIbVmTxUgqFHexgO79+2MZF8X0=
X-Authority-Analysis: v=2.4 cv=DobDa2/+ c=1 sm=1 tr=0 ts=6b22fad0 cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=6_mrDcixewTG61oOsKN3:22 a=MvuuwTCpAAAA:8 a=iY4QFk5R6ryUGH3MPrwA:9
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 malwarescore=0 spamscore=0 suspectscore=0 clxscore=1011
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160083

In the presence of deconfigured sockets, multiple matches between
obj->location and cnode_to_geoid() can occur.  Use the match that has
a non-empty answer for ordinal_to_nasid() in the pref_obj_to_cnode[]
array, to correctly show the cnode and nasid for each hub.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 drivers/platform/x86/uv_sysfs.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/uv_sysfs.c b/drivers/platform/x86/uv_sysfs.c
index a8c50b323a9e..cae71f6c4964 100644
--- a/drivers/platform/x86/uv_sysfs.c
+++ b/drivers/platform/x86/uv_sysfs.c
@@ -18,6 +18,7 @@
 #include <asm/uv/uv_geo.h>
 
 #define INVALID_CNODE -1
+#define	SOCK_EMPTY	((unsigned short)~0)
 
 struct kobject *sgi_uv_kobj;
 static struct kset *uv_pcibus_kset;
@@ -53,10 +54,14 @@ static const char *uv_type_string(void)
 
 static int ordinal_to_nasid(int ordinal)
 {
-	if (ordinal < num_cnodes && ordinal >= 0)
-		return UV_PNODE_TO_NASID(uv_blade_to_pnode(ordinal));
-	else
-		return -1;
+	int pnode;
+
+	if (ordinal < num_cnodes && ordinal >= 0) {
+		pnode = uv_blade_to_pnode(ordinal);
+		if (pnode != SOCK_EMPTY)
+			return UV_PNODE_TO_NASID(pnode);
+	}
+	return -1;
 }
 
 static union geoid_u cnode_to_geoid(int cnode)
@@ -98,8 +103,12 @@ static int cache_obj_to_cnode(struct uv_bios_hub_info *obj)
 		rack = geo_rack(geoid);
 		slot = geo_slot(geoid);
 		blade = geo_blade(geoid);
-		if (obj_rack == rack && obj_slot == slot && obj_blade == blade)
+
+		if (obj_rack == rack && obj_slot == slot && obj_blade == blade) {
 			prev_obj_to_cnode[obj->id] = cnode;
+			if (ordinal_to_nasid(cnode) != -1)
+				break;  /* use first non-empty entry */
+		}
 	}
 
 	return 0;
-- 
2.43.0

