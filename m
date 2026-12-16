Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454601;
	b=xR4jaoaLArEnqb9Rdm99Fh3kwX6HzaJLCKpexWq4TQeB0KPhLs8oxi1GrZDClz2M9ZSH
	 dmCtH+EZ450ZPTH/ZGkVjUP/IshpiPECIYWUKQY9lngzavCJ9BUuJFzrPZZWAY9VJcGKb
	 wY5dX6QkNstDwzoXAB3Bq3JQ+cgkBac0vWw5sC3lCSY5c2oKvgbb18u+xb6WmBK6FiMpL
	 D5Pq2tZLve+reQTDJxeGqRsZvrdfmZwKW/pr4Ga7w8MDOAOFmQSxQxEuVDJBF4rP78cdr
	 oUyzWaswIeBgtcz4ZQ8n9vXb97XgFAtTOzaSiM7iwp2lHdWNW7AsFuwAIrekF8TG/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6ABzm5hcJ7BZkd4K8JcEC/FMFvcNNsJ/3iQtS85Qwqk=;
	b=nvl5f5O0NtLhT4LncqMOgYb0k0b2nK+ah4pZTBkq1V5qxO5vbslhxAydz4mY1pZYl/Ga
	 aG7m5g3m2ZJChK61JKzX0R7prVau72Hnlykhl4m3jpPB89qac7oYQTwtBLDplwj2W19np
	 nugqrtGS5bDYhj0G6KMBpGwU250BsG6PZDGkg9wyJeBOH9yJ8Dj2wx75shXOgKDVJ10/K
	 AVuBCe5Rfd6QFCNQ55F6oa5+t3GRr/aVIvMq8f4r1xX8bOpVNtuiZl5MoQXawe2nJ5nIN
	 L+ij5fayv/S/LaVIRaBSVgtpcHJs3z9QjgY//ja+7X4oGkCBqFlF2bbXXoxXA21cTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=I4xoiBZz;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4359606A691;
	Wed, 16 Dec 2026 20:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4359606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=I4xoiBZz
Received: from pps.filterd (m0148663.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK9mg0770407;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=6ABzm5hcJ7BZk
	d4K8JcEC/FMFvcNNsJ/3iQtS85Qwqk=; b=I4xoiBZzp9x9pgBsJXiHZNaKFrgAA
	EwgrtNANK18Ni5yTiTO6yeURUwL7rD3uGZR01cju5a70vHH52iTGj3+VvniOBzLO
	DpVYiuPdXEOeZnn9YYueUzKn0b7u5hmnHj7PaahdbBD6NwHoZjUusN3D5BtvBF5M
	n/CbRFRFv/2SgpDUDBr8m4IbfwHY1GgdMcliKDlH+m7j/CqMDegMg2ZlZkl+YQlD
	rxx4hvfJl9JpZoiJU+9Oc8mQROqIkEAMr5p0CwgyJ5BZd8ii8BQQq8+0Z7M2y3cV
	al9fPxf3wgmxhpjlQBhbXo2RwYnKtXjfoql02aHRAncs9Z5o9DoysAmag==
Received: from p1lg14879.it.hpe.com (p1lg14879.it.hpe.com [16.230.97.200])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jkwvmkp92-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14885.dc01.its.hpecorp.net (unknown [10.119.18.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14879.it.hpe.com (Postfix) with ESMTPS id 87AAA131A7;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.36])
	by p1lg14885.dc01.its.hpecorp.net (Postfix) with ESMTP id D875880618D;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 45C3F27C068; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 14/21] x86/platform/uv: Remove unused hub class predicates
Date: Wed, 16 Dec 2026 14:55:34 -0600
Message-ID: <20261216205541.11290-15-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: ZcJH5sDyhDb9uhxVxLuSyO7qpqH16WcP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX2rYPz8n2hiDQ
 P9uzj/1CqCgiQjOOTG+HykJLeZPPogy3uzDNeRxR5y5YD+Cx2xoWlNBawv8jaOYncHaz1wE5m08
 zz6ciRU9XqzrZgrUJGCPe5+yaZj2OCZ3WwUfGqmWujY7YubrGVzDH/7zjD9KG4W6HIFNq3nk2UL
 pEFd+7jIrHexLDt8PGZDMlO8Yzt9QLyvehRa6GJMzi0/8I7MdJTq9xW8BbXCKmZ59e9cf7BchWP
 Hn0o8P0E5/717yjvIbQuUaOmZEWnxR+ZIW54azW3yHmQE0xkZ9eiBYFjiTPT7bgdr9CRPUWGm2u
 bEo178otdljv9FhXO12D4NFit9Jh8W7wbtkCoIYmHZIPPBTG469H6joLjBuoJps4VtXJKMpUUMu
 qiwuke4JEsukbhnzLq0O6eTMvg2wOSh7bDRq3hMklE0+74vlZ3D10tmhf9hRFEtdAWbiMWXy3x6
 PbfpEWEfevS6aezExWw==
X-Proofpoint-GUID: ZcJH5sDyhDb9uhxVxLuSyO7qpqH16WcP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX1g++ZKy6jo0Z
 n7z9ZCZOtmaZwA2WN5TtDNJ0WmxMa0rmLCO9sBA5dPU/BOs4XnVXZ8b+S2ZupHlGGyZzFStJFhQ
 uTifDMTroYETdIBF1x4TF0cddFJp4vg=
X-Authority-Analysis: v=2.4 cv=DobDa2/+ c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=5jkVtQsCUlC8zk5UhkBgHg==:117 a=5jkVtQsCUlC8zk5UhkBgHg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=6_mrDcixewTG61oOsKN3:22 a=MvuuwTCpAAAA:8 a=1jKt2kkMPH9vqXBwBTsA:9
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 malwarescore=0 spamscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160083

is_uv_hub() ("is this any UV hub at all"), is_uvx_hub() (UV2/3/4) and
is_uvy_hub() (UV5 and later) have no callers.  Code that cares tests
for a specific hub generation with is_uv2_hub() .. is_uv5_hub(), or
asks is_uv_system()/is_uv_hubbed() about the platform rather than the
hub.

is_uv1_hub() is stranger still.  UV1 support was removed in

  commit 9b9ee172410d ("x86/platform/uv: Remove support for uv1 platform from uv_hub")

which deleted it, and then

  commit 647128f1536e ("x86/platform/uv: Update UV MMRs for UV5")

reintroduced it hardcoded to return 0 while reworking the MMR
accessors. It has had no callers either way.

Remove all four.  is_uv() itself and the UVX/UVY/UV_ANY masks stay -
they are used directly by x2apic_uv_x.c and by the MMR accessors in
uv_mmrs.h.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 181e560744e5..4aa1175a1bea 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -205,7 +205,6 @@ static inline __init void uv_hub_type_set(int uvmask)
 #define UV5_HUB_REVISION_BASE		9
 
 static inline int is_uv(int uvmask) { return uv_hub_type() & uvmask; }
-static inline int is_uv1_hub(void) { return 0; }
 static inline int is_uv2_hub(void) { return is_uv(UV2); }
 static inline int is_uv3_hub(void) { return is_uv(UV3); }
 static inline int is_uv4a_hub(void) { return is_uv(UV4A); }
@@ -219,15 +218,6 @@ static inline int is_uv5_hub(void) { return is_uv(UV5); }
  * then test if is UV4.
  */
 
-/* UVX class: UV2,3,4 */
-static inline int is_uvx_hub(void) { return is_uv(UVX); }
-
-/* UVY class: UV5,..? */
-static inline int is_uvy_hub(void) { return is_uv(UVY); }
-
-/* Any UV Hubbed System */
-static inline int is_uv_hub(void) { return is_uv(UV_ANY); }
-
 union uvh_apicid {
     unsigned long       v;
     struct uvh_apicid_s {
-- 
2.43.0

