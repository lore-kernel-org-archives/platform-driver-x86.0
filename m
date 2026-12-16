Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.143.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454606;
	b=rD7Aly22R+PU/BlDDKI/4Lb2KcubEq4d3RvAfily/MQE0lCsjC4y+0xLr5H/6h2zAEc8
	 GgPlM3p3te1Kw89tJvCcIvAhgrWU243z3KdEo7PHVJXmLYzQcEPrUmPhJnaMlJMjWR7fw
	 4Q0e9el3iea8eX3IkhWPLNWdHYVHtJI8mIr7FVc022wLK++7MLrfvQXSI6dCDIvfPmxCy
	 W9L/VY81E9oKZBXAe7Mf/+nJ0adCdfQqTDow2kA8hiNlr6/3WVWVQV2yaK168bTo3Exf4
	 NnlvBzrWuzYLnBPF7DgcL/pX6mLS9hIIe2XfFRqyFJLsdScwB6HAh0osgWbmkaA/jNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ohjenDqIs0ebDtTjA7VrAyQfw6bLe/Bl6g56Hyg8Z7M=;
	b=vdtJw3N8VeCj8eWwrHUlPuEellgyyt6t6nDl4hSK6WJZCeo93mtYHeP5IdptbBY0SoFL
	 xaguriqZ9gVvQlM7LUmQeUuwKUa1ftvEZRFksspwY1W/7nf0TTtDEhiKjuMNQAWtf8T70
	 YDlJmmu6ZjGSwOd8pqtDLfkeVJCU5El2aeRat/xLN5Su4M5tgq/kWBK5c+JV4ZTaRHx/a
	 +a8mEDZNC3lDw9rVhjCjfR7//PjIf3FS2ife0074LiKqQbddvZCtUZihbAGcnvUrDgv9j
	 4B0D9SzQljwaVLO8F0RGmgutJpWDYEamy0vAvjv/SIP9gUUib8zdOJzMtS0TbHebsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=kZKpQgMm;
	arc=none smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D0360A2631;
	Wed, 16 Dec 2026 20:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D0360A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=kZKpQgMm
Received: from pps.filterd (m0150244.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6T1u869881;
	Wed, 16 Dec 2026 20:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=ohjenDqIs0ebD
	tTjA7VrAyQfw6bLe/Bl6g56Hyg8Z7M=; b=kZKpQgMm109TbswSzQuLnjk9nd9Uy
	a1MceBsJGwk3zgF0+/QxSgzmApta1irYLaY4m22URN6zYXXAI/MGSi6hDA2CKXCb
	DN0lXzLWaydkGGZhaWT+POgwKig75bh8l/1QBQdlaMUEhGH26eC5tEtE27vio387
	0cbMYuL3KEwS+b4OWLnYXPOwvpOcyU9uWdKbitLjjDBwE/FG67pD2zqKN14A6wMY
	1Veuugpu+mYZ47d7SiAPFzurJD5DSfs2WW4GBI7zB/gWflWjQ5ZSpQuULrGvv2Ij
	P0UENfu3JzP+48WHNV15EEYLB9JzktbZK4RCOt0Bsm0j6FryQOnjrQRwg==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jkuabed49-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14885.dc01.its.hpecorp.net (unknown [10.119.18.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id 58DB6131A5;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.36])
	by p1lg14885.dc01.its.hpecorp.net (Postfix) with ESMTP id 754B3805E88;
	Wed, 16 Dec 2026 20:55:42 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 8E2D027C05D; Wed, 16 Dec 2026 14:55:41 -0600 (CST)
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
Subject: [PATCH 03/21] x86/platform/uv: Add dashboard definitions to uv_mmrs.h
Date: Wed, 16 Dec 2026 14:55:23 -0600
Message-ID: <20261216205541.11290-4-steve.wahl@hpe.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX2i8eif0YMFUK
 dJTHFbc2Kt96olhJ5X0yNfrvT1UemCf5mXELJWqb3ITS/7KlD5bkg1R5R4ofevApOG1hi1Bg+zy
 qxyzcStgFgosxuX5QdTH5xn7mny68ffY3KiEd+6UX1VDwB3gtO2DfXE7BTufuHW1NVWYnpv/KT2
 ONw16vz9ZHPHah/hpBuNltcCoiwStr/d/LL7SGixRYx6VeSim63V+Hk48PG4DZIL77bc8N3bJMF
 ZWaWCubst0HqT0fdSf0RTB0LaMgGf8axwR6u6K5UT1UVSpqKBXwTUsfP3dUhpWXOjOhDFTvNLOS
 1ioAh9foOo+mZBJcv1wrsP/+bldOF4efY6eCQOv1Lq8HHLhWM01b0DbCf2SAmM08gqEmO/UO+cy
 jmifNz3bFifiB2YOA2AjazcdXdfP52UY1xtkeww3q/L1wP/2tNlzu9B5vHHdRyPNJa4F3vfR/3o
 xnHOYfEZAsUaz/n8Bkg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX1EssIYUBnzSm
 AQx6Ib5b2JzfOj7oZlLIv+lisktwh8Qt7CnVTgMyBqtvk328Fkhq4RbjEQ7AWbhNySRxn275g4Y
 jJxxKIIsI5jgYhkkfZ1SYORiptCGuag=
X-Proofpoint-ORIG-GUID: jA2jpq_bi92V_MotsyBbf9btOoGpV97u
X-Proofpoint-GUID: jA2jpq_bi92V_MotsyBbf9btOoGpV97u
X-Authority-Analysis: v=2.4 cv=JO2uIMKb c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=k7r4yCLl9DVLXMiQTbtC:22 a=MvuuwTCpAAAA:8 a=UaAYC-1jZLnKrh_QossA:9
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1011 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

Add register definitions for access to the uv dashboards, which will
be needed for the upcoming addition of dashboard register access to
uv_sysfs.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_mmrs.h | 66 +++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/x86/include/asm/uv/uv_mmrs.h b/arch/x86/include/asm/uv/uv_mmrs.h
index bb45812889dd..7dd9e3766018 100644
--- a/arch/x86/include/asm/uv/uv_mmrs.h
+++ b/arch/x86/include/asm/uv/uv_mmrs.h
@@ -4646,6 +4646,72 @@ union uvh_scratch5_u {
 #define UV3H_SCRATCH5_ALIAS_2 0x2d0210UL
 #define UV2H_SCRATCH5_ALIAS_2 0x2d0210UL
 
+/* ========================================================================= */
+/*                       UVH_BAU_DASHBOARD_INT_CONFIG                        */
+/* ========================================================================= */
+#define UVH_BAU_DASHBOARD_INT_CONFIG (					\
+	is_uv(UV5) ? 0x62740UL :					\
+	is_uv(UV4) ? 0x62740UL :					\
+	is_uv(UV3) ? 0x62340UL :					\
+	is_uv(UV2) ? 0x62340UL :					\
+	0)
+#define UVH_BAU_DASHBOARD_INT_CONFIG_M_MASK		0x0000000000010000UL
+/* ========================================================================= */
+/*                      UVH_LB_BAU_DASHBOARD_INTERVAL                        */
+/* ========================================================================= */
+#define UVH_LB_BAU_DASHBOARD_INTERVAL (					\
+	is_uv(UV5) ? 0xc81a0UL :					\
+	is_uv(UV4) ? 0xc81a0UL :					\
+	is_uv(UV3) ? 0x3201a0UL :					\
+	is_uv(UV2) ? 0x3201a0UL :					\
+	0)
+#define UVH_LB_BAU_DASHBOARD_INTERVAL_FORCE_DUMP_TO_MEMORY_MASK 0x0000000000000001UL
+#define UVXH_LB_BAU_DASHBOARD_INTERVAL_LATENCY_STATISTICS_ENABLE_MASK 0x1000000000000000UL
+#define UVXH_LB_BAU_DASHBOARD_INTERVAL_UNIT_1_ENABLE_MASK 0x2000000000000000UL
+#define UVXH_LB_BAU_DASHBOARD_INTERVAL_UNIT_2_ENABLE_MASK 0x4000000000000000UL
+#define UVXH_LB_BAU_DASHBOARD_INTERVAL_UNIT_3_ENABLE_MASK 0x8000000000000000UL
+#define UVYH_LB_BAU_DASHBOARD_INTERVAL_ENABLE_DASHBOARD_MASK 0x8000000000000000UL
+#define UV4H_LB_BAU_DASHBOARD_INTERVAL_MIN_LATENCY_ENABLE_MASK 0x0800000000000000UL
+#define UV3H_LB_BAU_DASHBOARD_INTERVAL_MIN_LATENCY_ENABLE_MASK 0x0800000000000000UL
+/* ========================================================================= */
+/*                       UVH_LB_BAU_DASHBOARD_TARGET                         */
+/* ========================================================================= */
+#define UVH_LB_BAU_DASHBOARD_TARGET (					\
+	is_uv(UV5) ? 0xc8190UL :					\
+	is_uv(UV4) ? 0xc8190UL :					\
+	is_uv(UV3) ? 0x320190UL :					\
+	is_uv(UV2) ? 0x320190UL :					\
+	0)
 
+#define UV5H_LB_BAU_DASHBOARD_TARGET_OFFSET_51_6_MASK	0x000fffffffffffc0UL
+#define UV5H_LB_BAU_DASHBOARD_TARGET_NODE_ID_6_0_SHFT	52
+#define UV4AH_LB_BAU_DASHBOARD_TARGET_OFFSET_51_6_MASK	0x000fffffffffffc0UL
+#define UV4AH_LB_BAU_DASHBOARD_TARGET_NODE_ID_11_1_SHFT	53
+#define UV4H_LB_BAU_DASHBOARD_TARGET_OFFSET_45_6_MASK	0x00003fffffffffc0UL
+#define UV4H_LB_BAU_DASHBOARD_TARGET_NODE_ID_14_1_SHFT	49
+#define UV3H_LB_BAU_DASHBOARD_TARGET_OFFSET_42_6_MASK	0x000007ffffffffc0UL
+#define UV3H_LB_BAU_DASHBOARD_TARGET_NODE_ID_14_1_SHFT	49
+#define UV2H_LB_BAU_DASHBOARD_TARGET_OFFSET_39_6_MASK	0x000000ffffffffc0UL
+#define UV2H_LB_BAU_DASHBOARD_TARGET_NODE_ID_14_1_SHFT	49
+
+#define	UVXH_LB_BAU_DASHBOARD_INTERVAL_MIN_LATENCY_ENABLE_MASK ( \
+	is_uv(UV3) ? UV3H_LB_BAU_DASHBOARD_INTERVAL_MIN_LATENCY_ENABLE_MASK : \
+	UV4H_LB_BAU_DASHBOARD_INTERVAL_MIN_LATENCY_ENABLE_MASK)
+
+#define UVH_LB_BAU_DASHBOARD_TARGET_NODE_ID_SHFT (			\
+	is_uv(UV5) ? UV5H_LB_BAU_DASHBOARD_TARGET_NODE_ID_6_0_SHFT :	\
+	is_uv(UV4A) ? UV4AH_LB_BAU_DASHBOARD_TARGET_NODE_ID_11_1_SHFT :	\
+	is_uv(UV4) ? UV4H_LB_BAU_DASHBOARD_TARGET_NODE_ID_14_1_SHFT :	\
+	is_uv(UV3) ? UV3H_LB_BAU_DASHBOARD_TARGET_NODE_ID_14_1_SHFT :	\
+	is_uv(UV2) ? UV2H_LB_BAU_DASHBOARD_TARGET_NODE_ID_14_1_SHFT :	\
+	0)
+
+#define UVH_LB_BAU_DASHBOARD_TARGET_OFFSET_MASK (			\
+	is_uv(UV5) ? UV5H_LB_BAU_DASHBOARD_TARGET_OFFSET_51_6_MASK :	\
+	is_uv(UV4A) ? UV4AH_LB_BAU_DASHBOARD_TARGET_OFFSET_51_6_MASK :	\
+	is_uv(UV4) ? UV4H_LB_BAU_DASHBOARD_TARGET_OFFSET_45_6_MASK :	\
+	is_uv(UV3) ? UV3H_LB_BAU_DASHBOARD_TARGET_OFFSET_42_6_MASK :	\
+	is_uv(UV2) ? UV2H_LB_BAU_DASHBOARD_TARGET_OFFSET_39_6_MASK :	\
+	0)
 
 #endif /* _ASM_X86_UV_UV_MMRS_H */
-- 
2.43.0

