Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454606;
	b=lPXGL+5aEhOx/1RKOJ1dP7Jh9JK6UM1ZPtS4q3FSea8m3rNE/VsI7fqnZ3Wvh1mI5Try
	 1Hx4JcDRuTjDI4arNfhpo5Ls8FjsUf9ZmG2ycTV76L9nRPvXXss9D7OUNJHwB8A0LL95i
	 qjWkELxHYff37Ujr8a7pK6RuSWQ462ZLhxEo5Kws8dD7tdk+vq6ncgAY8rjKakaZtfOhl
	 G4HCwJiue7GaQ7rbPfPvOmCe8i8LRQUwgdvb2aczBC2N8S3ntvt1rBLkOJCcmRjeN3uW8
	 mAzj0rxM4u1X0QhJ+Ba06UcxrWqsOaBSeUNtn5+7/Gtl4684LriCHXdjIgqgjpN++UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=st+iRW9ORPOPNgIAw8CtT2Y+W4ytx78hpSycy+yME7k=;
	b=oOItI1+1HBl7h0ydWUYMo+21t2tJg0AUrlmUBnMVNQAKxRvPCDhIJLSKIlqVjnEbaEXf
	 UbGDXFbZzHi+zZ91R0rMNfjYVncdGRU9VsvLwU+hCm4MgwIOveYSlERZatGy7XKNqDyIS
	 qmRTQCgCKii4eUrBotehUYnL6gW+awWgQbXGM3eb4N9BfmlS2LWO2crP8SFO0cB/efONY
	 CPxutGjrTM/mWDSUfKHUKmadIMe2XcKJTGu6yMjfGVyMAkbzg2X04PJorg2or2g9Vn6oR
	 MS5uRyhhE04mFsPaWxbxiV7taJG8IQ+kf/0SkmtNeJQIBX67Cl0UvWrecIyKYq+IwwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b="FCFMg/UI";
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DD7606A69B;
	Wed, 16 Dec 2026 20:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DD7606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=FCFMg/UI
Received: from pps.filterd (m0134421.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK9Dmk1471578;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=st+iRW9ORPOPN
	gIAw8CtT2Y+W4ytx78hpSycy+yME7k=; b=FCFMg/UI9FuyvJLlYSWDzxNKI0emt
	cC16qouj5H+w0Q88gpEuwC5DDIoIPn9T7pCg2/AGLTeSscWcJWc1IMk/BhYXCcym
	1WIpAgXzrVmZ2uDOkSIFDXdyfNPBAw4i5GACvPRaUhlrrvzgC2h+u0gljTY/fivE
	AlEkDEmDWnCD5XiA+0j3u/cKWBlySut+RFVzfInKW7k7vACTwPys6CC08yInna4F
	Pb5H7dPJcZyjl5LgMZMWqwPJldmsW2b5GUp6ldQGGBUEx7k8iKs9dI2S9zwmBbvz
	Pjbd1wyPX3l0WsUyjDU8MbK1GeYrB+CRiyIwFdlNubeA6n9kxdaKwy75Q==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jkxdyb4mw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:46 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id EB33E131A7;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id A3335801627;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 4DE7E27C069; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 15/21] x86/platform/uv: Remove the unused n_val field
Date: Wed, 16 Dec 2026 14:55:35 -0600
Message-ID: <20261216205541.11290-16-steve.wahl@hpe.com>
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
X-Authority-Analysis: v=2.4 cv=Dc6COftW c=1 sm=1 tr=0 ts=6b22fad2 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=ay80y3fxfMS_JZZz1qJy:22 a=MvuuwTCpAAAA:8 a=DsjHJ9zEVdzYxQDGpIoA:9
X-Proofpoint-GUID: d4J4wStH7fn44lGktO7xud9mBubbNHvy
X-Proofpoint-ORIG-GUID: d4J4wStH7fn44lGktO7xud9mBubbNHvy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX6E8FrMbl+XLD
 rdG5S0KAA5Wy/hopF9dljuJSwkRJl6Arv6/ZH7By/bTnMISrhus4ih78ZTtIKY88YAV8IvfI4NG
 2rkkB30+yzy1LR/bdtM4i/nmiKvL/NtgpTGh0/u7KzVLv9vXu5kQqrDIGMaVBdCdvuvgrvGWSNy
 hxIrOnvjwaAAztPsuL7pcx4nK5QynVj4qYVC0bn5teM3QdjKpD7lLN7E68mBEXty+qfBRkFEGwk
 SAYKA7JMoYtza1m1uVFQ9i+7RnWpU2lRmbyx3YEsdRsaNo5kZQ3GpKXcPDqqeHgVDqRKnrizFct
 NzpQ2cAPC9n34kaZTRa34qH0W9OJrC/CHHcAjiWB/ErSyUtyGDkqT5ZlrUyc9l/HNzzeROr7mid
 JZ3rvA4DzaJP9iZmhSn5aRCTzxVSjGrlOqzRJsd6PzkaHp+lPRC80ajyTQNsepwbiMDimxx8oTb
 3OhCJHYq4eTPzR5RzEQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX8OVdtXCPFLDY
 X0+vP4VKNZpZ43W6KzqZyDxSSQb2AuGLUUKYSXLBuPqghVa1EnHyOIQNUjNlJpdHhQvj1I/dPYy
 VPPK3OX19SERLMIrlEslwAhds9PfBls=
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 suspectscore=0
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

Remove unused n_val from struct uv_hub_info_s.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h   | 1 -
 arch/x86/kernel/apic/x2apic_uv_x.c | 4 ++--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 4aa1175a1bea..7fa9e63fa5a9 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -134,7 +134,6 @@ struct uv_hub_info_s {
 	unsigned short		min_socket;
 	unsigned short		min_pnode;
 	unsigned char		m_val;
-	unsigned char		n_val;
 	unsigned char		gr_table_len;
 	unsigned char		apic_pnode_shift;
 	unsigned char		gpa_shift;
diff --git a/arch/x86/kernel/apic/x2apic_uv_x.c b/arch/x86/kernel/apic/x2apic_uv_x.c
index 46a841471ba0..e9d8d25575b7 100644
--- a/arch/x86/kernel/apic/x2apic_uv_x.c
+++ b/arch/x86/kernel/apic/x2apic_uv_x.c
@@ -1131,7 +1131,6 @@ static void __init uv_init_hub_info(struct uv_hub_info_s *hi)
 		(1UL << uv_cpuid.gpa_shift) - 1;
 
 	hi->m_val		= mn.m_val;
-	hi->n_val		= mn.n_val;
 	hi->m_shift		= mn.m_shift;
 	hi->n_lshift		= mn.n_lshift ? mn.n_lshift : 0;
 	hi->hub_revision	= uv_hub_info->hub_revision;
@@ -1169,7 +1168,8 @@ static void __init uv_init_hub_info(struct uv_hub_info_s *hi)
 	hi->apic_pnode_shift = uv_cpuid.socketid_shift;
 
 	/* Show system specific info: */
-	pr_info("UV: N:%d M:%d m_shift:%d n_lshift:%d\n", hi->n_val, hi->m_val, hi->m_shift, hi->n_lshift);
+	pr_info("UV: N:%d M:%d m_shift:%d n_lshift:%d\n",
+		mn.n_val, mn.m_val, mn.m_shift, mn.n_lshift);
 	pr_info("UV: gpa_mask/shift:0x%lx/%d pnode_mask:0x%x apic_pns:%d\n", hi->gpa_mask, hi->gpa_shift, hi->pnode_mask, hi->apic_pnode_shift);
 	pr_info("UV: mmr_base/shift:0x%lx/%ld\n", hi->global_mmr_base, hi->global_mmr_shift);
 	pr_info("UV: gnode_upper:0x%lx gnode_extra:0x%x\n", hi->gnode_upper, hi->gnode_extra);
-- 
2.43.0

