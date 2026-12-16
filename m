Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.143.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454695;
	b=Oa4DJhbh1MQHuFi7BDhUJNykAMFlbKKCIUeQZ965MTq+JC//UhDiPyXfIfZ+9u6LL87H
	 b5KFJx6ML9wvNZZRNRyl1We9hhJhauSd1h98p+KnXYUwGE+g+USscgxUy6yH01rm7OZhI
	 e08SGVHeY32fEs4BZC1gHfk785rrj3BAa5ajT2w6VIfUGT4rdRlRezQS0oj5dlWNZ3+Fy
	 3tucckmKy/dNv8s9YZ3r4a6Yocee5JtgkKfuICTHrN+bGHVObHaXPBTfVjY/epeulG10C
	 E8nuQnYz85P9J4MV1NMWiMPYNcXVNJujCBET4OWJrP05AqeNnm9q14WGF0Q9fMBizLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tuF5oZDJGXYrJ6cYUsuXJy3owdn9SazxuQykzILkiMc=;
	b=W9QtG2H6Vv4jNxdyhmzSKhLABZXxcfpEuKoRBhEP8Tb0iqHbER4tUpWGWF+gMg6cdQna
	 ALPYMt4PVHZHt/gbL3jKT7O+AMar9l4pOjjt33EtAl5GpuA9RDoMKfxTFs5L1ONvi8yrl
	 kmc6Xl2P0FwB/zY4K/1QUX2HF0/T2r0uO2EIToWbKAhV12ilQB3PbdPgcp0oKhYJW/g5L
	 u0SSqSmIeDj43U06hp7RwoShRDtJSTvObUGVYUDdfJEwV3HsVE4K8KyuptNN4lOlRy6h5
	 fJTrF+W7kV4KuI47Cg11RD5OGR3hxqvWD7w2vrwWULL8D9vJ+qwgs+dki+hbKyxFEeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=kexWxUge;
	arc=none smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8E0606A68C;
	Wed, 16 Dec 2026 20:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8E0606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=kexWxUge
Received: from pps.filterd (m0134424.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK64AA919671;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=tuF5oZDJGXYrJ
	6cYUsuXJy3owdn9SazxuQykzILkiMc=; b=kexWxUgeGURHI0SgBqk4DYKzEObpx
	Z0g90MeLhShZ04p7aFuBqaC/ub6UtAbK5v56iPbCqoRrGHkB4+lGBQNJF50kRpo9
	iWO2z/RkuJJuceG117TBBx9I+BogcBG1D8GS14X1NicIqeSEyhgwQ8s/x9GE5045
	ej5y8qssvkqiyUCFroYj+zd59WHuTx7qHyeMj5J5x2Y4ljmGxyU5wuaFpI/eWeiy
	/UL/bFpt9StkL92oQSFGaYZq4imDdiFirG6NqXM7F6tCINaOPykTDhEJS5/G56+W
	xQ8ddDH7LzZCrUtkCEoVDSg0wJE4EuTqpL3W5DmkUxCMo5pHoPj9yJkXw==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jm12wruhh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14885.dc01.its.hpecorp.net (unknown [10.119.18.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id 4ADFA131BE;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14885.dc01.its.hpecorp.net (Postfix) with ESMTP id C63F0805E88;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 0C45027C064; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 10/21] x86/platform/uv: Remove unused global MMR accessors
Date: Wed, 16 Dec 2026 14:55:30 -0600
Message-ID: <20261216205541.11290-11-steve.wahl@hpe.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX6VRnT2B4tn3+
 iUA4RcSP0JlZCModPmi6UuCXYJ8g3S/8Leu/6FQOnFgeouUGf7wmyAIx73Atl1de3z0HBoalI5T
 ABHQZQELkqkaP33hs4wh3RjtcrJBRYw=
X-Authority-Analysis: v=2.4 cv=TfYDJhQh c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=3haJ9R1Aw3gUfsUHDaCR:22 a=MvuuwTCpAAAA:8 a=yclkPpD-f26-M4JwP8AA:9
X-Proofpoint-GUID: 5u6WFdFUQtlMTpx6GnEekZWE5kAn-sPL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX9boLvARsx8fo
 B1boz5aI9wRIZuhtGNGZ1aa9eHH5uCOaF57IrJN86PcOY0+OJ9Uhhvq7eT2oOwVPkCEFAMXFGQK
 SqjDCdvoLKn46blX2FLV/d3SQytBE07EQoON1aeOBv7EAffVI1jdGnHqzCNJnZea5V6847P3i1t
 922X9QwQ8PeMA0NakZj6PVkvSN6oB9dk3xSgZGlSSrKaDz+vpmKKIg2Aji4Ge5AEc+0siFcgEn/
 tOsEPrMnUmreZaadlRG51RmoBrsLag0hO3Knt6Fc/ntBbUOENJ6wZIJXlr5YvG7LkgcbgLJTutU
 Z8dtkDBUnMyZF67uLPTR4xKYWo2JGJ5v4RTN0SkBSii8+czWEmdhQeis/5sZZCyDBpJs0Yst6DU
 jikB2kku4JFdbRSzUPa8Jebb4Sei3RncEDcJkkdIktyuUtxmLAJuMMK1FhqgCWuVQK3YIM65hcW
 Kv85DKxWC88E7iiT37A==
X-Proofpoint-ORIG-GUID: 5u6WFdFUQtlMTpx6GnEekZWE5kAn-sPL
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 bulkscore=0 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

UV hub MMRs can be reached two ways: through the 64-bit global MMR window
at the top of physical memory, or - on UV2/UV3 only - through a 32MB
low-memory MMR32 window which is faster but does not expose every register.
The MMR32 accessors, uv_read_global_mmr32() and uv_write_global_mmr32(),
were used by the GRU driver and have had no callers since

  commit 85de4712bccf ("misc: sgi-gru: Remove SGI GRU driver")

so uv_global_mmr32_address() and the UV_GLOBAL_MMR32_PNODE_BITS()/_SHIFT
address arithmetic that only it used go with them.

uv_read_global_mmr8()/uv_write_global_mmr8() are byte-wide accessors for
the 64-bit window and have no callers either.

Remove the five accessors and the two address macros.  UV_GLOBAL_MMR32_BASE
and UV_GLOBAL_MMR32_SIZE stay: map_low_mmrs() still creates the uncached
mapping of the window at boot.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h | 33 --------------------------------
 1 file changed, 33 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 9f9d8683f9d1..432eb16821a9 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -333,12 +333,9 @@ union uvh_apicid {
 
 #define UV_GLOBAL_GRU_MMR_BASE		0x4000000
 
-#define UV_GLOBAL_MMR32_PNODE_SHIFT	15
 #define _UV_GLOBAL_MMR64_PNODE_SHIFT	26
 #define UV_GLOBAL_MMR64_PNODE_SHIFT	(uv_hub_info->global_mmr_shift)
 
-#define UV_GLOBAL_MMR32_PNODE_BITS(p)	((p) << (UV_GLOBAL_MMR32_PNODE_SHIFT))
-
 #define UV_GLOBAL_MMR64_PNODE_BITS(p)					\
 	(((unsigned long)(p)) << UV_GLOBAL_MMR64_PNODE_SHIFT)
 
@@ -478,26 +475,6 @@ static inline int uv_apicid_to_pnode(int apicid)
 	return s2pn ? s2pn[pnode - uv_hub_info->min_socket] : pnode;
 }
 
-/*
- * Access global MMRs using the low memory MMR32 space. This region supports
- * faster MMR access but not all MMRs are accessible in this space.
- */
-static inline unsigned long *uv_global_mmr32_address(int pnode, unsigned long offset)
-{
-	return __va(UV_GLOBAL_MMR32_BASE |
-		       UV_GLOBAL_MMR32_PNODE_BITS(pnode) | offset);
-}
-
-static inline void uv_write_global_mmr32(int pnode, unsigned long offset, unsigned long val)
-{
-	writeq(val, uv_global_mmr32_address(pnode, offset));
-}
-
-static inline unsigned long uv_read_global_mmr32(int pnode, unsigned long offset)
-{
-	return readq(uv_global_mmr32_address(pnode, offset));
-}
-
 /*
  * Access Global MMR space using the MMR space located at the top of physical
  * memory.
@@ -518,16 +495,6 @@ static inline unsigned long uv_read_global_mmr64(int pnode, unsigned long offset
 	return readq(uv_global_mmr64_address(pnode, offset));
 }
 
-static inline void uv_write_global_mmr8(int pnode, unsigned long offset, unsigned char val)
-{
-	writeb(val, uv_global_mmr64_address(pnode, offset));
-}
-
-static inline unsigned char uv_read_global_mmr8(int pnode, unsigned long offset)
-{
-	return readb(uv_global_mmr64_address(pnode, offset));
-}
-
 /*
  * Access hub local MMRs. Faster than using global space but only local MMRs
  * are accessible.
-- 
2.43.0

