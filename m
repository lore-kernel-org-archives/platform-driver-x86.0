Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454605;
	b=tunLKB48Npuge00UzdJoK6LcgXhW3sSWwluY9Rh7E8o0OQ2gUEDdheAJd8T0b+DmIgsT
	 KqUhjM/+DE2829toi2yO24jvxaKzGzjpvUE7LUo8IVmHWCaDsjKtvvtlbTr5fEvqPnVQm
	 3Q8DNgsZQARl4YrDpRJDEoAyDt3Nmj07ZAt5PA8gREhu23UUHWIczHbarlMU6FafsbWP2
	 9HcVpnX1oKwRlSCiLTvNYtTTk7/K/1tdnEdgGkoC8mg1OGgabdd2v6IPEAy+VYjxqERN2
	 Yl71JLgtjEV1qfU1fWMi+YKvCfdRSCcV0vk6putDHOJKYVHpLuEIvpQ5zH3ypJ7Kslw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454605;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YgJwwd5PpmIZX/tfi95qT7lw3hgOOffh27t5J6CGEX0=;
	b=ohYRgcIrKmLJTnugxVdkZpNSDM/gwV9ls6nWItlP1e0dUcw1DU+hEE3hNaVozVC15+j/
	 LW29LLULEPH5bqGlfCbkkRFgdCqgqw7Hky3RV9Aw91MFS1AwFTrFFdQdbfMb4EiSMmoyn
	 knVNesjWfDWZFYXQm53Jps5DGkTq8hljEcuANi97XbpVzf9HvkQAM+hs9nj3tOm3jh0PL
	 LdHXYNLOih7CeZVBaRu8gzsRdvILFFYHO63rtb7OHO245lwCJpeb79698GJiBhZv4PeWI
	 m/uZ8omAzfdcWvLiX+cT+FC2JuqqzOhPti+VERY6PYRCNaBhAc6051wCA20L/3WtGCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=QNUldjYg;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5078060A2603;
	Wed, 16 Dec 2026 20:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5078060A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=QNUldjYg
Received: from pps.filterd (m0134421.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK974v1471283;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=YgJwwd5PpmIZX
	/tfi95qT7lw3hgOOffh27t5J6CGEX0=; b=QNUldjYgKyeq5TZJ/f7uB2+KK+RrD
	mr0Xut9lxgEneHkJRqkO2sIqLs6hwYbnu2N0siSqiwelc/i0FugzHrTADBJT4FJb
	jPzK8StqN60zpJkL4SFxsSHNlHnXYboDiwOoWt/r/H/7bPO/ud5Ky1lCEQC/pP+/
	ljJ1MTTvfMoGqXcNfd3fDGpduib1JghpM1oCI8t1N0rXATv6e1SXSBiHKjMOcALZ
	WRP3Q1/1uCDeF5gCQvDhzs2VHJmOhyrT0d8rZwIapzFwoHJZ9UdREx3pel0N5D2t
	N5HIJ8JXeabWoe5/rH4+V0LT5ZRB/biW8ej4YQpWegOhz5kD4dTWgLIRw==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jkxdyb4mx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:46 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id 0F169131AD;
	Wed, 16 Dec 2026 20:55:46 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.36])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id A1D5080161C;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 69A6A27C06B; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 17/21] x86/platform/uv: Stop fetching the unused BIOS SN info fields
Date: Wed, 16 Dec 2026 14:55:37 -0600
Message-ID: <20261216205541.11290-18-steve.wahl@hpe.com>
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
 a=ay80y3fxfMS_JZZz1qJy:22 a=MvuuwTCpAAAA:8 a=tZrxEnXhikp_yY71CwAA:9
X-Proofpoint-GUID: 7l5HbBHfGGL5adNhzxOQJno54r7xg4Gw
X-Proofpoint-ORIG-GUID: 7l5HbBHfGGL5adNhzxOQJno54r7xg4Gw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX0Tm6tFJjJnuc
 3A6/85qJqFISppksCKayxQS1NG6U2xsfGlzNkWja7M3WMLHm83/5JmH7CRL8oVrAxoU5XzaQ9KA
 hGzVBuP5Uq5dlPmPh+klMP69NI1ECiFWjEfeAZA4SopehehRQrA/ccW+lTZd1Z4paRLc6CsLP3W
 2ebIfbqaFbeyoxS+aPGqX2gvQpe0Zo1g4ut/FGGw68DI14MFAyEPYKoNo1AqR3TBoYKYGICGeub
 GsFysH63wEJFkEOshCl6J1vn1ru8Sl5oSdZB4h2UO/syI302VzVyzGmHDtngdCSTKSS+O25Azbr
 r61iL9f1FbEO56CpSHfRgPFzkvAEzhdluchZhN9sNQHMO65pYqek42GhgnsVA1g6bhr18ajlSaA
 WlgFv36Fidi5orHURcbohEVTsHt2F84Tsr3FACCYG0kzZcK1RVQv39JrXJpzK042/9ofKN99qM8
 nj8J2U/ew7oePwE3jjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX1gbUG2PVMnHE
 5KvEzFomfwp2oWVIaH7DhYIBD5dCVjb+7wvX1KWHxCx+gznlW4UaFdW2ZIEHieiGQOvrMRLm7ug
 oBj0kQhrzaKHRg3rzZbNWWLeTCsz2tI=
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 suspectscore=0
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

uv_bios_get_sn_info() returns six pieces of information about the
partition.  Three of them - uv_type, sn_region_size and
system_serial_number - are stored in globals that nothing ever reads:

  - uv_type held the hub version from the BIOS partition info.  Despite
    the name it has nothing to do with the "uv_type" sysfs file, which is
    served by uv_type_string() out of the UV archtype string.

  - sn_region_size and system_serial_number were read by the sgi-xp
    drivers, removed by commit dbf69afe320e ("misc: sgi-xp: Remove SGI XP
    drivers").

uv_bios_get_sn_info() already tests each output pointer for NULL, so pass
NULL for the three unwanted ones and delete the globals, their declarations
and the now-pointless sn_region_size export.

sn_partition_id and sn_coherency_id stay: both are read by the uv_sysfs
driver.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/bios.h     | 3 ---
 arch/x86/kernel/apic/x2apic_uv_x.c | 2 +-
 arch/x86/platform/uv/bios_uv.c     | 4 ----
 3 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/arch/x86/include/asm/uv/bios.h b/arch/x86/include/asm/uv/bios.h
index 5a7ea1dd195c..91b20e10434d 100644
--- a/arch/x86/include/asm/uv/bios.h
+++ b/arch/x86/include/asm/uv/bios.h
@@ -186,11 +186,8 @@ extern int uv_bios_init(void);
 extern unsigned long get_uv_systab_phys(bool msg);
 
 extern unsigned long sn_rtc_cycles_per_second;
-extern int uv_type;
 extern long sn_partition_id;
 extern long sn_coherency_id;
-extern long sn_region_size;
-extern long system_serial_number;
 extern ssize_t uv_get_archtype(char *buf, int len);
 extern int uv_get_hubless_system(void);
 
diff --git a/arch/x86/kernel/apic/x2apic_uv_x.c b/arch/x86/kernel/apic/x2apic_uv_x.c
index 7ffe902f1d51..068c6b794cdd 100644
--- a/arch/x86/kernel/apic/x2apic_uv_x.c
+++ b/arch/x86/kernel/apic/x2apic_uv_x.c
@@ -1616,7 +1616,7 @@ static void __init uv_system_init_hub(void)
 	/* uv_num_possible_blades() is really the hub count: */
 	pr_info("UV: Found %d hubs, %d nodes, %d CPUs\n", uv_num_possible_blades(), num_possible_nodes(), num_possible_cpus());
 
-	uv_bios_get_sn_info(0, &uv_type, &sn_partition_id, &sn_coherency_id, &sn_region_size, &system_serial_number);
+	uv_bios_get_sn_info(0, NULL, &sn_partition_id, &sn_coherency_id, NULL, NULL);
 	uv_rtc_init();
 
 	/*
diff --git a/arch/x86/platform/uv/bios_uv.c b/arch/x86/platform/uv/bios_uv.c
index f4ffeee0c2a8..ee952428becd 100644
--- a/arch/x86/platform/uv/bios_uv.c
+++ b/arch/x86/platform/uv/bios_uv.c
@@ -73,10 +73,6 @@ long sn_partition_id;
 EXPORT_SYMBOL_GPL(sn_partition_id);
 long sn_coherency_id;
 EXPORT_SYMBOL_GPL(sn_coherency_id);
-long sn_region_size;
-EXPORT_SYMBOL_GPL(sn_region_size);
-long system_serial_number;
-int uv_type;
 
 s64 uv_bios_get_sn_info(int fc, int *uvtype, long *partid, long *coher,
 		long *region, long *ssn)
-- 
2.43.0

