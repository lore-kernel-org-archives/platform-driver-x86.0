Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.143.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454607;
	b=O+xw16qFe8+dS4Y2fyXpEM96/ARjItMFJ0H731tQblEj52f+8awW6zgIogmYmeJWLnIC
	 orDgBQ5IH2GqyGkSetxaeGeexgDoM5157qu9TUC3kRzAe5jOWtUHqHcl3xpwUGFlo6nnq
	 P0wtX/Yo8hkHYxuio+qy21ibZff14jXCSeHHQh0dpUu+/PUVCKy/zWheMqCk2sI86lCiZ
	 DO67ylhzwliiFz0m2XXsApBbOOTvXRMKx183ob5HX6Okn+Z5VdjWVv9LupHWWlxZcShoZ
	 v6UDR2FRXPy54BM8ADWrXpmsr8DjCEYOpml7xB2+Eod8fzMIiezkK1Y/IcpuXoDJmEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WyqIfmrlGEt4idJKeqXh/I9la0saeGJaTXxoVDYFqj4=;
	b=QJ8+UcSKbZIliZBWgbTLUt9HdK0F7PpHhGlT8ZfOAt1ixNJD7UB82G6CxzA3DXNr2bVl
	 ZqT0dPxB9Zhl2YPBSzB+wPySrSMhvZDNdkZr94dnAqTwjoE9RsVRQ+T2kO3YmcaCTU4x5
	 BQgbOzaPTie1C8x3clX+hMXQuX31vsnRK9ULPh3c+2RxBMIQkhxFNWlAivLZJjxtQhhD3
	 fUzFL3GpTDkmhDTA69wcDw+m6RV4fHvObzcOoFw9rTVoGbou6hvWCbTrZ7059nJ9L0Zvw
	 /cFOy7d2VW7rVA1OUs7fJELNHfL5vZcUhWU+JjymJjWhxcjHzCRjdZBlHwEoOvwqiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=BmV0mtVp;
	arc=none smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D6560A2633;
	Wed, 16 Dec 2026 20:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D6560A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=BmV0mtVp
Received: from pps.filterd (m0150245.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGKp2V71157513;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=WyqIfmrlGEt4i
	dJKeqXh/I9la0saeGJaTXxoVDYFqj4=; b=BmV0mtVp/RHkydYoc6nt2qU8Vg1WB
	Cp93w5zEcdRQAJqZ53kGTHBF6JcIIFMEL+5WinnrfoF09a97vEgxRUd1Wr9trRM9
	dXIwkAYLXpOQ0wKhWm1NSakcZQos4NjTVB4glYLiJS5ICLTYO6e3sQXLqpSYB6y7
	E8j1pqPnjBPdeiA2o4FMpU1QH8wrGsUeVoZH1r6odfqx7UmiynefBqTK0BJST4xt
	POyT+J6lPjKUz2mRb2DCycWPO8b1WLEgf2OFP1XmtfHa/D6xUkDlV3VtY0ETbMxs
	JvNl+uy3u5z1teZ3MemBZaGP+Uyz3m3bHNzyjHeNQ2fVedrLASnZ4OoPg==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jm21tg1jm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id 3071A131B6;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id C4A5F80A815;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 3082727C067; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 13/21] x86/platform/uv: Remove unused hub topology helpers
Date: Wed, 16 Dec 2026 14:55:33 -0600
Message-ID: <20261216205541.11290-14-steve.wahl@hpe.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXxPxdHzEhItDS
 jHsEWGecvbeCTl6vL92vFaN86+gXu9BFKcdieuuJz/iporcEyewPPH56yN6Wn88ORT5ZsJvopGM
 U1M2SBxpjdX+nkDeHbML7oxo2dXhv4rFiu133jlX/voGnMfox8KvcxJ62Nsdbth4nPKBpG4oR4s
 /Lx+ybkXwkH42wQ13UJ1vj2fyP+6nDBUbxHO2mbE21E9wuzHcwT+UtAP5KQh0UGeRDBce/aZhtX
 0PlJrHY3IHUEOTCus/0q2ZsCCdPNX0gOPZVT2GIfE+fF5IY3ao2KjMnWlSJ7ic0z3J9qinoRUHi
 cSwcM1diVHs63r74g+hdqA7EmWF+jukPTv6M8Iq+kuS9wMgCzbF+wLsS180N+GQ9ZGQVO/P0XoJ
 XkBOIUtg9cbli8q8iau65xuALT7hU9Xqp/PgdpL90B27WAVDNybrQMFna2XLc4fkDDSqbgBgHh2
 BYbQ7QNpejC43gCjjxg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX2C2MaEVS7zUJ
 Ut02+BZgWARdFIhn+HjwPV0/Crr4khBRrcVImH2Q8DTi2/U202ZFVqDn9P6+LNoGHQ81U7NjBVq
 2s2IhIVl1cO9D6p1pxSg+FP7DXjEX1o=
X-Proofpoint-ORIG-GUID: WXtt-ZhRan1loupBIwzXGtDGsimcWYxu
X-Proofpoint-GUID: WXtt-ZhRan1loupBIwzXGtDGsimcWYxu
X-Authority-Analysis: v=2.4 cv=es9KXYpX c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=6XKncaru_qjgLvANlS_8:22 a=MvuuwTCpAAAA:8 a=hHHiVOAG1ta4uApURi4A:9
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015
 phishscore=0 impostorscore=0 malwarescore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

More <asm/uv/uv_hub.h> surface that lost its users along with the SGI XP
and GRU drivers:

 - uv_numa_blade_id() - the blade the current cpu is on.  Callers that
   still need this ask for a specific cpu with uv_cpu_to_blade_id().
 - uv_node_to_pnode() - the PNODE behind a Linux node number.
 - uv_blade_to_memory_nid() - the node id of a blade's local memory, and
   with it uv_hub_info->memory_nid, which was only ever set so that this
   could report it.
 - UV_APIC_PNODE_SHIFT - a hardcoded APICID pnode shift.  The real shift
   comes from CPUID and lives in uv_hub_info->apic_pnode_shift.
 - UV_MAX_NUMALINK_BLADES, UV_MAX_SSI_BLADES and UV_MAX_NASID_VALUE -
   fabric sizing limits nothing checks against.  uv_num_possible_blades()
   reports the actual count.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h   | 43 ------------------------------
 arch/x86/kernel/apic/x2apic_uv_x.c |  4 ---
 2 files changed, 47 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 422e6ad01ffb..181e560744e5 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -107,29 +107,6 @@
  *	      processor APICID register.
  */
 
-/*
- * Maximum number of bricks in all partitions and in all coherency domains.
- * This is the total number of bricks accessible in the numalink fabric. It
- * includes all C & M bricks. Routers are NOT included.
- *
- * This value is also the value of the maximum number of non-router NASIDs
- * in the numalink fabric.
- *
- * NOTE: a brick may contain 1 or 2 OS nodes. Don't get these confused.
- */
-#define UV_MAX_NUMALINK_BLADES	16384
-
-/*
- * Maximum number of C/Mbricks within a software SSI (hardware may support
- * more).
- */
-#define UV_MAX_SSI_BLADES	256
-
-/*
- * The largest possible NASID of a C or M brick (+ 2)
- */
-#define UV_MAX_NASID_VALUE	(UV_MAX_NUMALINK_BLADES * 2)
-
 /* GAM (globally addressed memory) range table */
 struct uv_gam_range_s {
 	u32	limit;		/* PA bits 56:26 (GAM_RANGE_SHFT) */
@@ -173,7 +150,6 @@ struct uv_hub_info_s {
 	unsigned short		coherency_domain_number;
 	unsigned short		numa_blade_id;
 	unsigned short		nr_possible_cpus;
-	short			memory_nid;
 	unsigned short		*node_to_socket;
 };
 
@@ -335,7 +311,6 @@ union uvh_apicid {
 	(((unsigned long)(p)) << UV_GLOBAL_MMR64_PNODE_SHIFT)
 
 #define UVH_APICID		0x002D0E00L
-#define UV_APIC_PNODE_SHIFT	6
 
 /* Loop through all installed blades */
 #define for_each_possible_blade(bid)		\
@@ -527,12 +502,6 @@ static inline int uv_blade_to_node(int blade)
 	return uv_socket_to_node(blade);
 }
 
-/* Blade number of current cpu. Numbered 0 .. <#blades -1> */
-static inline int uv_numa_blade_id(void)
-{
-	return uv_hub_info->numa_blade_id;
-}
-
 /*
  * Convert linux node number to the UV blade number.
  * .. Currently for UV2 thru UV4 the node and the blade are identical.
@@ -559,12 +528,6 @@ static inline int uv_blade_to_pnode(int bid)
 	return s2p ? s2p[bid] : bid;
 }
 
-/* Nid of memory node on blade. -1 if no blade-local memory */
-static inline int uv_blade_to_memory_nid(int bid)
-{
-	return uv_hub_info_list(uv_blade_to_node(bid))->memory_nid;
-}
-
 /* Determine the number of possible cpus on a blade */
 static inline int uv_blade_nr_possible_cpus(int bid)
 {
@@ -577,12 +540,6 @@ static inline int uv_cpu_to_pnode(int cpu)
 	return uv_cpu_hub_info(cpu)->pnode;
 }
 
-/* Convert a linux node number to the PNODE of the blade */
-static inline int uv_node_to_pnode(int nid)
-{
-	return uv_hub_info_list(nid)->pnode;
-}
-
 /* Maximum possible number of blades */
 extern short uv_possible_blades;
 static inline int uv_num_possible_blades(void)
diff --git a/arch/x86/kernel/apic/x2apic_uv_x.c b/arch/x86/kernel/apic/x2apic_uv_x.c
index 2d7a05683ef7..46a841471ba0 100644
--- a/arch/x86/kernel/apic/x2apic_uv_x.c
+++ b/arch/x86/kernel/apic/x2apic_uv_x.c
@@ -1672,7 +1672,6 @@ static void __init uv_system_init_hub(void)
 			new_hub->pnode = 0xffff;
 
 		new_hub->numa_blade_id = bid;
-		new_hub->memory_nid = NUMA_NO_NODE;
 		new_hub->nr_possible_cpus = 0;
 	}
 
@@ -1706,9 +1705,6 @@ static void __init uv_system_init_hub(void)
 
 		uv_cpu_info_per(cpu)->p_uv_hub_info = uv_hub_info_list_blade[bid];
 		uv_cpu_info_per(cpu)->blade_cpu_id = uv_cpu_hub_info(cpu)->nr_possible_cpus++;
-		if (uv_cpu_hub_info(cpu)->memory_nid == NUMA_NO_NODE)
-			uv_cpu_hub_info(cpu)->memory_nid = cpu_to_node(cpu);
-
 		if (uv_cpu_hub_info(cpu)->pnode == 0xffff)
 			uv_cpu_hub_info(cpu)->pnode = pnode;
 	}
-- 
2.43.0

