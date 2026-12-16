Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454603;
	b=Ts4b7GCK2bTGovt+MxevRbQ7d51euK0mt5EY1YRyC65WYyEgg0IUVEBuX4mqU6DBmzHr
	 3Xk/rp9iq2Ar7GB7SaCFFMTiY+GKTbMImZLspP9lTKo+xjYvrJZa0N6qcvCkgeDqvyE/A
	 H+sAYa82RsbiSV2ddEL+3t93IvT6si52TUR30c5rVefULWGgf6wZPG4h+jSbttNiT4Gdk
	 2meRPKGSGQGMDgRSyEPKJR/ntX6UTqEhRbGZlCB/5OmuhbSAV2lpz6mWVN6gDBrcoxc6C
	 qKJ2kLz5V1+JdWtaYWjaWGWSqtiwZPyW78DcKDdUFMncb3yxcDuGCq9xfewt8y1ieAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=afrF4gL7id1VNP+nkmtQdoYdjeXlHn/WCFKYVziieW0=;
	b=lUd06w0Kr0WKc9cN8IVFONnqPtI5OJvNLp6b9Is5lyqA96DwzsNhhzLxfw0NIAVD1kxs
	 jvyRWFIbJVTydOuuqCHH61BMPKjSVyjBqLxC2KjAH5C7DvyrVuqZq6+c5RTNcykbXflIH
	 c6JqYi4l5BLdxVqgBPsIUey2NHMsNZdxg1+lO8ZH/trjN6i4VTr2B+MXh6E8/ubFKPYcJ
	 GbiU0WwhvjNeQXQTuHH/6tWwua9xsQPwvVfwo8TlAuTGOyRFgXb/qJ79rPyfguMqnoEZH
	 BWQs5Ad3nKX3HG+OB7Jgpku5yk2vNRx1kRV5AWUk3NHxVimVxEjMnxlrn9kTPJR4rFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=K3vfClgf;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74739606A33E;
	Wed, 16 Dec 2026 20:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74739606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=K3vfClgf
Received: from pps.filterd (m0134421.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK9Kir1471817;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=afrF4gL7id1VN
	P+nkmtQdoYdjeXlHn/WCFKYVziieW0=; b=K3vfClgfmGkiCxlxtI4SwaIwc++S7
	d3mbflfe2I1QzZQwN2sa8Kn/9ZqoRuTaBdbFTNciM+99YjqdCoKXoigHBwTPF9LH
	MkDYvyYGUq4cfywN27+YDsBXLelvGxoUOoQ5sBvSkHj8ZDi3OTd5mN46TnTy/RkN
	xKLqursoSUuXxDcOdbiXB0MsUTZwalGgLpHb2Fg1xAxGtFQy/O23j4QitJx95bgA
	KwOpXLvspb/JhKgy4JCU5EloqDUUEEANi+9Yp+rWdSbSrTxZ7HwTy2qVON/MbiGv
	6REqQWBtucyHTEiS6RGIStKoWF80EvNcOcIey5lmB8f0xAwSm9myjKnZA==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jkxdyb4my-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:46 +0000 (GMT)
Received: from p1lg14885.dc01.its.hpecorp.net (unknown [10.119.18.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id 1CBEB13146;
	Wed, 16 Dec 2026 20:55:46 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.36])
	by p1lg14885.dc01.its.hpecorp.net (Postfix) with ESMTP id A78AA805E8E;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 617F827C06A; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 16/21] x86/platform/uv: Remove the write-only coherency_domain_number
Date: Wed, 16 Dec 2026 14:55:36 -0600
Message-ID: <20261216205541.11290-17-steve.wahl@hpe.com>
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
 a=ay80y3fxfMS_JZZz1qJy:22 a=MvuuwTCpAAAA:8 a=2DCbtjarNRLxkAmFPvUA:9
X-Proofpoint-GUID: ot5UFc5feCFWFsS1hwqJF3OLR9jpoDGO
X-Proofpoint-ORIG-GUID: ot5UFc5feCFWFsS1hwqJF3OLR9jpoDGO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX8b0zMFUjiTJN
 5rWk4mnf7VTxQGM8qUbIkqTO3jGJp3j7nxu/jcUd1tzlda5sDNqJT6X+KT2HGNheqmHagEdONFs
 WFbS8GmhBcWTaXhNx9NeLYGKlxupkses61SvmDWE0PuDq59yiN4T9sr7eE9l88gKDMO7WdqrXte
 tDrX1BwNU6Az7uOs2RTrrl/PJIAUEBPqTLhWG3PANNpw5Nx5bb8lELDSR7ydcZ7bWiOkNld26Mv
 QwX+0j1M09BmORirpo3v0xPOf/maNw2RV86KyhBomZurufQvWRQ41NJh6h0CmiCHplMUpdDox2Y
 yWTIiy1SIqn5KHVLkUWY+lTJ10U2FlrpDaJ1wt+jYQYgFgGjhMwNEgUF6l3RyhYlomxFqAtRo0e
 PG+LAPaMoRT0Q61Qgd06A/euqDsoWKnTb2uNZftm4/7qy0e81QIoPPO16g6ZCyr0DteH51MwKIO
 4nn1I+06VCXZNXrMtpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX6ufOuxkqZCfy
 vpbxa/9QPhlA1pQd4AZPe2/vLTMgxEq33AGrc5oRJPIH3a3IV7cMyekafk+tT04KT5gUijhV8V/
 NeA5eY1a8RQIUQaEUTDxkEzbQDHyAZM=
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 suspectscore=0
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

uv_hub_info_s::coherency_domain_number is assigned once, from
sn_coherency_id, and never read.  Its only consumer used to be the sgi-xp
code, which needed the partition's coherency domain to build NumaLink
addresses; that driver was removed in

  commit dbf69afe320e ("misc: sgi-xp: Remove SGI XP drivers")

sn_coherency_id itself stays: it still backs the "coherence_id" sysfs
attribute in the uv_sysfs driver.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h   | 1 -
 arch/x86/kernel/apic/x2apic_uv_x.c | 1 -
 2 files changed, 2 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 7fa9e63fa5a9..60608aa4aabd 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -146,7 +146,6 @@ struct uv_hub_info_s {
 	unsigned long		lowmem_remap_base;
 	unsigned short		pnode;
 	unsigned short		pnode_mask;
-	unsigned short		coherency_domain_number;
 	unsigned short		numa_blade_id;
 	unsigned short		nr_possible_cpus;
 	unsigned short		*node_to_socket;
diff --git a/arch/x86/kernel/apic/x2apic_uv_x.c b/arch/x86/kernel/apic/x2apic_uv_x.c
index e9d8d25575b7..7ffe902f1d51 100644
--- a/arch/x86/kernel/apic/x2apic_uv_x.c
+++ b/arch/x86/kernel/apic/x2apic_uv_x.c
@@ -1617,7 +1617,6 @@ static void __init uv_system_init_hub(void)
 	pr_info("UV: Found %d hubs, %d nodes, %d CPUs\n", uv_num_possible_blades(), num_possible_nodes(), num_possible_cpus());
 
 	uv_bios_get_sn_info(0, &uv_type, &sn_partition_id, &sn_coherency_id, &sn_region_size, &system_serial_number);
-	hub_info.coherency_domain_number = sn_coherency_id;
 	uv_rtc_init();
 
 	/*
-- 
2.43.0

