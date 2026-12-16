Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454602;
	b=AVVXjMpgGiW9+VCOHlni4ExeENyetQ5jqia7ghf2kgA/pNudYhjKH/bGxvzwC4dF46t0
	 W2VJWBA0gqar5K37y/KCgqLxU9GOh5h5c0Pma+BeNV69GoHT0oDEuFgwuB8Zrgd3ZpO+i
	 KO6Xr4OE2f1hgYfC0qB+ifzmkqQ8ZdELfzs3dQ4OzIQEO5MTxtkcgt8XGw+QKhwCYoMSI
	 q6HudjCZodya1Xk0/MQSZSKYLWedjLcbReDBlAsiNOc07gpKUo/ZzD6q8JX1IudxFh4DW
	 KWgRa9H010ywzCJAMAwc4XGoSSTr/v0erAMFn6Es5wQ5wLeRoyRml5AM3x25yY9ppzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RPS8m7f9f4O4qMCk4Rz3cirnDXY/aKZZXeO/YHgj8RM=;
	b=ZtnDHW6vEqqJjKK/A6rw6JVMemtIx/ne2Z4fR5TNXaLlm0IjAnft4P232sMVG7qDxiEf
	 ZBqPURT6Q5vQf/2MFedAqKAtxU1nxBtfX2VjzdbBYFPvGzOJZd9RwsjwvJkJRvxwpNgHe
	 xzgRkft0/txirhs0hjF0F9deO7pnD/7oRqT16wtYQGTVgPMXmY64JY4tUNqqdBHdCMINS
	 Lhc/tQWdl/sG2duWQ33vAV/iXmNcm5mo62FjGNu4i6wrn4+QLU1H/b+ilfnnqVtnbiskb
	 gXAzEIZDKrkXIaFe+1Z68r/S+JVvmM8Pi2q1FgrZOyYx7Hw2wGj2trdHZnSJDME+8Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=KZKoxkZx;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C717F606A68F;
	Wed, 16 Dec 2026 20:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C717F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=KZKoxkZx
Received: from pps.filterd (m0134422.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGKCRDo2876717;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=RPS8m7f9f4O4q
	MCk4Rz3cirnDXY/aKZZXeO/YHgj8RM=; b=KZKoxkZxpCL6VCqhrcTZjVYIn+37R
	6u21bKG81jDxo4kKWWf78rKo+T/CI4EteIBs6aMhG6XywzHBI+wJ2ZrnlCJQIkK3
	KadX2jsVrs8JuZ0hCCfeMGRtVEd4Rh9U84fuZqrBg352t8HXjiFAWGqcJfuDu38P
	G7ixr1FuO0eXIvcBbJHQJcbRG2nyEjJLxH5VBHtpGqK0pNpSqFVtjIcV7W8kL2zz
	E+AeUq8s8IlQuV6orgdxtdas+pNklw/7IZwINWYstYtp3Vu51Zsi393Vy16jjpOd
	3bo13wmSkzBxRbBbbxmhCPbytGGPEIOlBLUB3jlX5qgKKurUvAsCE0EOw==
Received: from p1lg14879.it.hpe.com (p1lg14879.it.hpe.com [16.230.97.200])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jm1fs8ggf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14885.dc01.its.hpecorp.net (unknown [10.119.18.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14879.it.hpe.com (Postfix) with ESMTPS id 5B8DD131BC;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.36])
	by p1lg14885.dc01.its.hpecorp.net (Postfix) with ESMTP id CB9AC805EA6;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 146EB27C065; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 11/21] x86/platform/uv: Remove GRU mapping leftovers
Date: Wed, 16 Dec 2026 14:55:31 -0600
Message-ID: <20261216205541.11290-12-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: lzvLwi2lLCt9l-wK3ect0D-msneQsvTN
X-Authority-Analysis: v=2.4 cv=JdkpPkKV c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=5jkVtQsCUlC8zk5UhkBgHg==:117 a=5jkVtQsCUlC8zk5UhkBgHg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=ModqzXLkJJ0tFyq98apW:22 a=MvuuwTCpAAAA:8 a=9x72bjD0NIQPQCd1CHUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX2tekSmKS0x41
 d+3GOecm/qTmIX0pgVkLCa4RH2Vy5CRRM+syalkEwAXnPazux6atD/QOvJlXrJaVmECwBjyu4Bu
 eqfQNslIKSDMStZ5/b+PXriRz34PbMs=
X-Proofpoint-GUID: lzvLwi2lLCt9l-wK3ect0D-msneQsvTN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX3E/gUZYGDudX
 koAhT2ocXSyDEYydRruJBwDnnSifTp/uEbkkR+eVJk+BZJbV99rOv0PVN8vYRdIiPSkf3VVof9v
 uQ6hpkLrPIjiYx/XKzFqgICcfuZDpUyVeSdOPjZyS8A49IcxmTv78sgilxMinvGDk5G4MaODjzQ
 4U59sTwT6Vz/+Yo4JKGMKwZyTzBd7QIZihD2CuS1VNqEcM4wvu+Wv5qD5N75rk0drwXyX6ngXqG
 cxLyC4SNeKfKpWWxME0e4pYLdiuM+usNb8XR/8HCTHhG/wUBCVWROEp2TUW+YlwyUiRXmcDOXF+
 wDFUlrJvsNT86y6N234JMYehyY8F4tNGJGmAsrqGEpadlmmwKu2+G7P+mPbyWH43B6sN69tYrAk
 vn4Q2vPPeDmySnlTSAVKEuvMpl0n4iPupcVcQob13KXgbBuvkJ7j65yVGIvcTCSlyiU4cRxM0Fd
 s3EeN3vJlu6cukupDQQ==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 clxscore=1011 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

UV boot still goes out of its way to accommodate the GRU (Global Reference
Unit), the hub's memory-access engine:

 - map_gru_high() reads the GRU overlay config MMR and creates a write-back
   identity mapping of the GRU's per-pnode MMIO window,
 - it records the window in gru_start_paddr/gru_end_paddr so that
   uv_is_untracked_pat_range(), installed as x86_platform's
   ->is_untracked_pat_range, can tell PAT to ignore the range,
 - and uv_setup_hub_info() stashes the GRU base/shift from the GAM
   parameters table in uv_hub_info for the driver to find.

The driver that used all of this is gone:

  commit 85de4712bccf ("misc: sgi-gru: Remove SGI GRU driver")

Nothing maps or touches GRU space anymore, so the mapping and the PAT
exclusion have no effect on anything the kernel does; they just cost a
chunk of the identity map and an indirect call in the PAT paths.  Remove
them, which also drops the hub_info fields and UV_GLOBAL_GRU_MMR_BASE.

With the GRU gone map_high() only ever maps uncached, so fold the map_type
argument away.

x86_platform.is_untracked_pat_range falls back to the default is_ISA_range,
which is what the UV version did for everything but the GRU window.  The
GAM parameters table still reports the GRU base and shift and
decode_gam_params() still prints them; only the kernel's copy goes away.

No functional change intended beyond no longer creating a mapping that had
no users.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h   |  4 --
 arch/x86/kernel/apic/x2apic_uv_x.c | 70 +++---------------------------
 2 files changed, 6 insertions(+), 68 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 432eb16821a9..801a507d6edf 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -168,8 +168,6 @@ struct uv_hub_info_s {
 	unsigned long		gnode_upper;
 	unsigned long		lowmem_remap_top;
 	unsigned long		lowmem_remap_base;
-	unsigned long		global_gru_base;
-	unsigned long		global_gru_shift;
 	unsigned short		pnode;
 	unsigned short		pnode_mask;
 	unsigned short		coherency_domain_number;
@@ -331,8 +329,6 @@ union uvh_apicid {
 
 #define UV_GLOBAL_MMR64_BASE		(uv_hub_info->global_mmr_base)
 
-#define UV_GLOBAL_GRU_MMR_BASE		0x4000000
-
 #define _UV_GLOBAL_MMR64_PNODE_SHIFT	26
 #define UV_GLOBAL_MMR64_PNODE_SHIFT	(uv_hub_info->global_mmr_shift)
 
diff --git a/arch/x86/kernel/apic/x2apic_uv_x.c b/arch/x86/kernel/apic/x2apic_uv_x.c
index 42568ceec481..22dc31b29dc6 100644
--- a/arch/x86/kernel/apic/x2apic_uv_x.c
+++ b/arch/x86/kernel/apic/x2apic_uv_x.c
@@ -30,7 +30,6 @@
 static enum uv_system_type	uv_system_type;
 static int			uv_hubbed_system;
 static int			uv_hubless_system;
-static u64			gru_start_paddr, gru_end_paddr;
 static union uvh_apicid		uvh_apicid;
 static int			uv_node_id;
 
@@ -83,19 +82,6 @@ static unsigned long __init uv_early_read_mmr(unsigned long addr)
 	return val;
 }
 
-static inline bool is_GRU_range(u64 start, u64 end)
-{
-	if (!gru_start_paddr)
-		return false;
-
-	return start >= gru_start_paddr && end <= gru_end_paddr;
-}
-
-static bool uv_is_untracked_pat_range(u64 start, u64 end)
-{
-	return is_ISA_range(start, end) || is_GRU_range(start, end);
-}
-
 static void __init early_get_pnodeid(void)
 {
 	int pnode;
@@ -439,7 +425,6 @@ static int __init uv_set_system_type(char *_oem_id, char *_oem_table_id)
 	early_set_apic_mode();
 	early_get_pnodeid();
 	early_get_apic_socketid_shift();
-	x86_platform.is_untracked_pat_range = uv_is_untracked_pat_range;
 	x86_platform.nmi_init = uv_nmi_init;
 	uv_tsc_check_sync();
 
@@ -820,10 +805,7 @@ static __init void get_lowmem_redirect(unsigned long *base, unsigned long *size)
 	*base = *size = 0;
 }
 
-enum map_type {map_wb, map_uc};
-static const char * const mt[] = { "WB", "UC" };
-
-static __init void map_high(char *id, unsigned long base, int pshift, int bshift, int max_pnode, enum map_type map_type)
+static __init void map_high(char *id, unsigned long base, int pshift, int bshift, int max_pnode)
 {
 	unsigned long bytes, paddr;
 
@@ -833,43 +815,10 @@ static __init void map_high(char *id, unsigned long base, int pshift, int bshift
 		pr_info("UV: Map %s_HI base address NULL\n", id);
 		return;
 	}
-	if (map_type == map_uc)
-		init_extra_mapping_uc(paddr, bytes);
-	else
-		init_extra_mapping_wb(paddr, bytes);
-
-	pr_info("UV: Map %s_HI 0x%lx - 0x%lx %s (%d segments)\n",
-		id, paddr, paddr + bytes, mt[map_type], max_pnode + 1);
-}
-
-static __init void map_gru_high(int max_pnode)
-{
-	union uvh_rh_gam_gru_overlay_config_u gru;
-	unsigned long mask, base;
-	int shift;
-
-	if (UVH_RH_GAM_GRU_OVERLAY_CONFIG) {
-		gru.v = uv_read_local_mmr(UVH_RH_GAM_GRU_OVERLAY_CONFIG);
-		shift = UVH_RH_GAM_GRU_OVERLAY_CONFIG_BASE_SHFT;
-		mask = UVH_RH_GAM_GRU_OVERLAY_CONFIG_BASE_MASK;
-	} else if (UVH_RH10_GAM_GRU_OVERLAY_CONFIG) {
-		gru.v = uv_read_local_mmr(UVH_RH10_GAM_GRU_OVERLAY_CONFIG);
-		shift = UVH_RH10_GAM_GRU_OVERLAY_CONFIG_BASE_SHFT;
-		mask = UVH_RH10_GAM_GRU_OVERLAY_CONFIG_BASE_MASK;
-	} else {
-		pr_err("UV: GRU unavailable (no MMR)\n");
-		return;
-	}
+	init_extra_mapping_uc(paddr, bytes);
 
-	if (!gru.s.enable) {
-		pr_info("UV: GRU disabled (by BIOS)\n");
-		return;
-	}
-
-	base = (gru.v & mask) >> shift;
-	map_high("GRU", base, shift, shift, max_pnode, map_wb);
-	gru_start_paddr = ((u64)base << shift);
-	gru_end_paddr = gru_start_paddr + (1UL << shift) * (max_pnode + 1);
+	pr_info("UV: Map %s_HI 0x%lx - 0x%lx UC (%d segments)\n",
+		id, paddr, paddr + bytes, max_pnode + 1);
 }
 
 static __init void map_mmr_high(int max_pnode)
@@ -899,7 +848,7 @@ static __init void map_mmr_high(int max_pnode)
 	}
 
 	if (enable)
-		map_high("MMR", base, shift, shift, max_pnode, map_uc);
+		map_high("MMR", base, shift, shift, max_pnode);
 	else
 		pr_info("UV: MMR disabled\n");
 }
@@ -1024,7 +973,7 @@ static void __init calc_mmioh_map(enum mmioh_arch index,
 		id, base, shift, m_io, max_io, max_pnode);
 
 	if (max_io >= 0 && !mapped)
-		map_high(id, base, shift, m_io, max_io, map_uc);
+		map_high(id, base, shift, m_io, max_io);
 }
 
 static __init void map_mmioh_high(int min_pnode, int max_pnode)
@@ -1219,8 +1168,6 @@ static void __init uv_init_hub_info(struct uv_hub_info_s *hi)
 	if (uv_gp_table) {
 		hi->global_mmr_base	= uv_gp_table->mmr_base;
 		hi->global_mmr_shift	= uv_gp_table->mmr_shift;
-		hi->global_gru_base	= uv_gp_table->gru_base;
-		hi->global_gru_shift	= uv_gp_table->gru_shift;
 		hi->gpa_shift		= uv_gp_table->gpa_shift;
 		hi->gpa_mask		= (1UL << hi->gpa_shift) - 1;
 	} else {
@@ -1238,10 +1185,6 @@ static void __init uv_init_hub_info(struct uv_hub_info_s *hi)
 	pr_info("UV: N:%d M:%d m_shift:%d n_lshift:%d\n", hi->n_val, hi->m_val, hi->m_shift, hi->n_lshift);
 	pr_info("UV: gpa_mask/shift:0x%lx/%d pnode_mask:0x%x apic_pns:%d\n", hi->gpa_mask, hi->gpa_shift, hi->pnode_mask, hi->apic_pnode_shift);
 	pr_info("UV: mmr_base/shift:0x%lx/%ld\n", hi->global_mmr_base, hi->global_mmr_shift);
-	if (hi->global_gru_base)
-		pr_info("UV: gru_base/shift:0x%lx/%ld\n",
-			hi->global_gru_base, hi->global_gru_shift);
-
 	pr_info("UV: gnode_upper:0x%lx gnode_extra:0x%x\n", hi->gnode_upper, hi->gnode_extra);
 }
 
@@ -1799,7 +1742,6 @@ static void __init uv_system_init_hub(void)
 	}
 
 	pr_info("UV: min_pnode:%02x max_pnode:%02x\n", min_pnode, max_pnode);
-	map_gru_high(max_pnode);
 	map_mmr_high(max_pnode);
 	map_mmioh_high(min_pnode, max_pnode);
 
-- 
2.43.0

