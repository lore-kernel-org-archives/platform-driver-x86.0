Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454601;
	b=rHMlZ+BqSUENJyI/8wXHXhVUtZ7CtuGePw0ZG7mNQUmyfr++8epUTasKU1pR2ZmlXAEz
	 KPDBElSkUJoAR5yf+CcAy345QmA5D7k9ToOev5u0dlx78CczRJ7m5oh2svFzJxre0ntaw
	 9fFk+tj9v0UUxwytPZDo0UamlQNzT/rbhgJaKjzixX1ivxnezcF6ai/kz+BFvZUVmSxUy
	 R6/6wX6YxG3YVY3OOZ1jPa5EqAplHoq5YWSRnBsAcw3fm8/S2tdwOqivMojIQUgxs2I7E
	 Qzd4eYZ59sodKNmQIT9dfSAtTPbvO3D/caQmQ97/q8UgBtHqkvR2OB/QDGd/RHRdMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5p7ich2wjeZN6TuKuoxE9oD8uDYlAszrtwdqE0DnzvQ=;
	b=iDVWCNicdboPK96GWNF8oRF85CZILolUFxMI1qdlEKnKeLcmd3jUFTE//voUVY1WFi5b
	 J6Cf2eIL6q9v+qhjuRmHE9LvwL32f9eHKnGKevdaG4fSLxEzCABCUu7VXh1uaQtn10jPJ
	 /xFpadzIvfkXZoXADd4hkzoEjPKTFZz9bGeiScKo3bfGoFaXI2UH3oPz+FwhBEq9AYBjn
	 tmxYPDhwB6n4tV1Twxs/0oKDTpgAG7HlCZGS5K8dvOrxxuCoFcaIsedMGVflbpowAE3UA
	 E9EVd63zRr6p6KpC4/uh3uZqc6hCGspeOVOItngK2LFCXtRVduXXYiKUjXZloSIv+cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=V3SIZ4Tq;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A058C606A68C;
	Wed, 16 Dec 2026 20:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A058C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=V3SIZ4Tq
Received: from pps.filterd (m0134420.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK8hm41468197;
	Wed, 16 Dec 2026 20:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=5p7ich2wjeZN6
	TuKuoxE9oD8uDYlAszrtwdqE0DnzvQ=; b=V3SIZ4TqAv9So0okyuTKjIKJCYDr9
	4Ji6DHmxj8ttdiTnq25KBKJhWrLGTqaRPqG2k1XQzd3GyXWgDaPk41OYaodn7+9M
	G3P3vSVn3q2XvOLainScXpChgnv7neVG8gLg/gy+QMDfpLaYsXbQF7Qu7OBBPuKv
	XYACN38wJ+M2YiwL25r/onibDlDaMx4hlbyFMANuGa1lJEV7q7i9mm30Ak/ZmbsA
	85YXeYNCfbEJTw6jGaWtPABo01G40iAYv62o9l2OCIIYqgAa/6sZTT049g7/1nR3
	GxZoRnrvzccpjX+oguV0vpXOoy9qby5ceLBHawytbZGz3U4FSe6F/Cvjg==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jkwtxuphx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id 24A32131AD;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.36])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id C0C1F801630;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id D37D227C061; Wed, 16 Dec 2026 14:55:41 -0600 (CST)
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
Subject: [PATCH 07/21] x86/platform/uv: Remove unused UV BIOS calls
Date: Wed, 16 Dec 2026 14:55:27 -0600
Message-ID: <20261216205541.11290-8-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: t4tETbVkO_Qi4dLdvCyo6CAp_gSaVB39
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=RtSn8ETxjE2H05FtM2s8:22 a=MvuuwTCpAAAA:8 a=oCkIKhUt_CoPUvb1MscA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX8i0lC9ymz/vo
 6HgN95xjFGfbQY8WPl2c9imanMTy89Dp7uFVwkwQnoBUER9ZiFYNPpofmuRSMxLhHpa3tA5TE07
 2+jYeDBFPZqt03FQA7n39/zs/dP5kyvHp0uugEM52mI73tH3Zm+oiwh3LZFFEQvz61g6fA/Ytwb
 HF8LSLLxsEzVVbf7yoACCBXQOWxp1QODuDeHG62rKRmoS7s8aJDXUglsdfvKNTziwG/pfoSotfy
 3I36TE4UT4E4sZZL+glZTpQpCIWpBNH9oGm4PSwCEOMvP0PfL+GykDCA1cZmsKnYGdzhplxVG/v
 dPnIF5FuhqWfq1gnL93bcF1KTFr2Uc5mA4BewNSVVyBbu00AV37bA6o+oZH+tUE5en5IuubeuB3
 Dyx5Bv1xD3EuryMLKhOLBq+CncnE6rx3dlafzGyDu4nCbTjQsV6Ve3y0Ys1JCvvuuDY48zJ+3XS
 FrUgHXuu7iPa/iOrlwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXxkc9TMKAaNfB
 uu8ZFKm5Cc0peYAQMU2mmwdtq/V2exY7FJt0GNRpHBN2d8DOMLsZCJH6jbV2A9ctxj6Nx2N24ig
 S5b3/YfXAQeb1wtG34Sc16b2VE0zvsY=
X-Proofpoint-GUID: t4tETbVkO_Qi4dLdvCyo6CAp_gSaVB39
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 bulkscore=0 spamscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160083

Four of the UV BIOS call wrappers exist solely for the SGI XP and GRU
drivers:

 - uv_bios_mq_watchlist_alloc() and uv_bios_mq_watchlist_free() managed the
   hub watchlist entries that XPC used to get notified about message queue
   activity.
 - uv_bios_change_memprotect() opened up a memory range for remote AMO or
   read/write access, which is how XPC published its message queues to the
   other partitions.
 - uv_bios_reserved_page_pa() looked up the physical address of a
   partition's BIOS reserved page, which XPC used to find its peers.

The drivers were removed by:

  commit dbf69afe320e ("misc: sgi-xp: Remove SGI XP drivers")
  commit 85de4712bccf ("misc: sgi-gru: Remove SGI GRU driver")

and there are no other callers, so none of these four can be reached
anymore.

Delete them and their declarations, along with enum uv_memprotect which
only existed to type uv_bios_change_memprotect()'s third argument.

The now-unused enum uv_bios_cmd values are deliberately left alone: those
numbers are the BIOS call ABI, so removing the middle of the enum would
silently renumber UV_BIOS_SET_LEGACY_VGA_TARGET.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/bios.h | 11 ----------
 arch/x86/platform/uv/bios_uv.c | 40 ----------------------------------
 2 files changed, 51 deletions(-)

diff --git a/arch/x86/include/asm/uv/bios.h b/arch/x86/include/asm/uv/bios.h
index d0b62e255290..5a7ea1dd195c 100644
--- a/arch/x86/include/asm/uv/bios.h
+++ b/arch/x86/include/asm/uv/bios.h
@@ -169,19 +169,8 @@ union partition_info_u {
 	};
 };
 
-enum uv_memprotect {
-	UV_MEMPROT_RESTRICT_ACCESS,
-	UV_MEMPROT_ALLOW_AMO,
-	UV_MEMPROT_ALLOW_RW
-};
-
 extern s64 uv_bios_get_sn_info(int, int *, long *, long *, long *, long *);
 extern s64 uv_bios_freq_base(u64, u64 *);
-extern int uv_bios_mq_watchlist_alloc(unsigned long, unsigned int,
-					unsigned long *);
-extern int uv_bios_mq_watchlist_free(int, int);
-extern s64 uv_bios_change_memprotect(u64, u64, enum uv_memprotect);
-extern s64 uv_bios_reserved_page_pa(u64, u64 *, u64 *, u64 *);
 extern int uv_bios_set_legacy_vga_target(bool decode, int domain, int bus);
 
 extern s64 uv_bios_get_master_nasid(u64 sz, u64 *nasid);
diff --git a/arch/x86/platform/uv/bios_uv.c b/arch/x86/platform/uv/bios_uv.c
index ea157fc62755..f4ffeee0c2a8 100644
--- a/arch/x86/platform/uv/bios_uv.c
+++ b/arch/x86/platform/uv/bios_uv.c
@@ -104,46 +104,6 @@ s64 uv_bios_get_sn_info(int fc, int *uvtype, long *partid, long *coher,
 	return ret;
 }
 
-int
-uv_bios_mq_watchlist_alloc(unsigned long addr, unsigned int mq_size,
-			   unsigned long *intr_mmr_offset)
-{
-	u64 watchlist;
-	s64 ret;
-
-	/*
-	 * bios returns watchlist number or negative error number.
-	 */
-	ret = (int)uv_bios_call_irqsave(UV_BIOS_WATCHLIST_ALLOC, addr,
-			mq_size, (u64)intr_mmr_offset,
-			(u64)&watchlist, 0);
-	if (ret < BIOS_STATUS_SUCCESS)
-		return ret;
-
-	return watchlist;
-}
-
-int
-uv_bios_mq_watchlist_free(int blade, int watchlist_num)
-{
-	return (int)uv_bios_call_irqsave(UV_BIOS_WATCHLIST_FREE,
-				blade, watchlist_num, 0, 0, 0);
-}
-
-s64
-uv_bios_change_memprotect(u64 paddr, u64 len, enum uv_memprotect perms)
-{
-	return uv_bios_call_irqsave(UV_BIOS_MEMPROTECT, paddr, len,
-					perms, 0, 0);
-}
-
-s64
-uv_bios_reserved_page_pa(u64 buf, u64 *cookie, u64 *addr, u64 *len)
-{
-	return uv_bios_call_irqsave(UV_BIOS_GET_PARTITION_ADDR, (u64)cookie,
-				    (u64)addr, buf, (u64)len, 0);
-}
-
 s64 uv_bios_freq_base(u64 clock_type, u64 *ticks_per_second)
 {
 	return uv_bios_call(UV_BIOS_FREQ_BASE, clock_type,
-- 
2.43.0

