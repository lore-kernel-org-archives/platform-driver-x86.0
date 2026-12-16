Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454601;
	b=aBpw+begUwlD54k163L6VUZwztEa3NIXoRy02VnA28E8UJPfHR/BAdG6Md95XeBk2Gm8
	 YeBgkSI5wxaNw/8YP2eKEdGMfUmwtghul0Z+DwRi23h7dAJIpZ503sL4BcTn9bhYyvFIe
	 GRQY1hs4rBR/13Ztw/s8n8zWtj7RwqDKBKVNoOjR0Q7cWncYP5Yrko4dBWxRKQ4CaAVzm
	 i0vwdFJkc8OPozOzJFiG31AYMm5mHLdBb7KV/8skJDbWhsnM6AYSVu/+xFC3btRtMD7Ns
	 foQo0zATF/35V2MVGP6l1OexXk7o6nVoVERDwVKzaxftT0wt+eBga38wC7H8dH3eZLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TTuXbHKZ0tjZXb+oSkm5fkKD+oaVvtqAM6n1qajjORo=;
	b=BT37BkejeSIBC41gyor2LyhvYnTnnZ1BzyqqLIBOi/4WquxPcT2wm90iHgnlUH5xfk7l
	 mqyUVzHFFaxt7F72070r3fFRFkF2gjjnth65GP4rW9OGpc+wh32/uHjEuQuQIQA6izyFa
	 RjGIz4VB1UH++lwqZHO87prsQfv35JSwq0QflAUyt+oTEjRDl/3iurr2krk7M0KzKcw8y
	 YO1O5qFZgSGo/KB71Zl1ccA6LPyxdpTtwpKpl8WvtI+K/6zZvDo/0jmCi0IQ4nvn8jhqm
	 caqooiDAD4FCvl7bJxHEZwCdwUJ6rwFXUTRwXZrxQMKSc+zpLPiBqL4MUEgj4Hrrk9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=GA18csrB;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F15D606A68A;
	Wed, 16 Dec 2026 20:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F15D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=GA18csrB
Received: from pps.filterd (m0150242.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK9vl43889120;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=TTuXbHKZ0tjZX
	b+oSkm5fkKD+oaVvtqAM6n1qajjORo=; b=GA18csrB2lSMPezg35C+K8nYhdlaP
	Xhrcjs5jK6YapLYhFpm3izZprDdJtMTX6fPHM/2CVRb3sEZlVuxEKVW1c9gSsIB8
	b1mXFLrWBXWYc5zF0gTH2QHNa9kq+kESAO95yq/59MZ+U3n+LqsnsFQGMrG6OVlr
	tk9mbbp9ecyJsH41kT92DaPY/5liWZ+DwZvQiPrHRb4OLL8umODUQyRiVSFkM3Hp
	3BbRzszTjX+pyL5Dnwno81FxuTbNe/J1m0bDRXQS2kmLW9dO5+ulO/d5iydZ7+vB
	RqqvvxbjaKO8mqKVT3PT256Su8XH3HdbIeC44e0fsEh+JuR1ij5nneBBg==
Received: from p1lg14881.it.hpe.com (p1lg14881.it.hpe.com [16.230.97.202])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jkwybuh92-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:46 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14881.it.hpe.com (Postfix) with ESMTPS id 0F201805EA0;
	Wed, 16 Dec 2026 20:55:46 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.36])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id A7421800EA9;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id A39BE27C06F; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 21/21] x86/platform/uv: use the correct type for __uv_hub_info_list
Date: Wed, 16 Dec 2026 14:55:41 -0600
Message-ID: <20261216205541.11290-22-steve.wahl@hpe.com>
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
X-Proofpoint-GUID: 0zaVM2z4ybABJ6bu26pjVVU3n8WEO_v9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX1If7fwvkTyqf
 SnUeK83lETS4KNkeRp3Wgx6AEMi9Vm9k0dwJ/NZ7eaCnqzsf0aMuQEBUzZcTQnyQAdgwCUrUUEy
 /lk+3ByoeIkc1REJ268ENC+eajGw8jI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX1qDpYXgx/j71
 QXTiFBiM8IdmfYqAqnseLOUmTqaPr+FBFeVpG6o2eWRt6siyRYvho/Q1LHEpg9vHpM3GlQP+U7K
 obq2bX+tO4Sqw1QVGmMw8pgw3gf2ddggmpTemUD2hne1npbizCszJ00Y1gCNrBOvKdYqBfVik7Z
 9qLbdsIodrdghPUwBizc/uRU2hnNVhTSLw6/337XP60igs5DPGAnNthHpi0uoiBmYMZh+GPgGG9
 R+hcMpXcOE+fuUDZ+NdbHIALu4tqSjtb1X1Dmk7clsRwOeIdI6FXJsl0tkDQ62ng7zxH2B43wI+
 vUWwlnOSORPZMKZJ83ErQSGB5l/SmFte78X1P8qKQ9eI6Ij0ALV31cyEbhTe8kazixxeyoIwVdU
 QE34FnQdtvXOvGRVbzh++xR547J/LGTWdNJafdME8ZQpEDfldGIePKNm62+qsdd9dGWb+iCpUNK
 OqZq9kJDUCtblEiwFCw==
X-Authority-Analysis: v=2.4 cv=aLplOr9m c=1 sm=1 tr=0 ts=6b22fad2 cx=c_pps
 a=FAnPgvRYq/vnBSvlTDCQOQ==:117 a=FAnPgvRYq/vnBSvlTDCQOQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=J0OTuHAx6l5K1fCpvPfz:22 a=MvuuwTCpAAAA:8 a=HyJI2mZXoCQf-ZvF4KsA:9
X-Proofpoint-ORIG-GUID: 0zaVM2z4ybABJ6bu26pjVVU3n8WEO_v9
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 adultscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

The array of pointers kept in __uv_hub_info_list actually point to
uv_hub_info_s structures.  And the same is true of the p_uv_hub_info
member of struct uv_cpu_info_s.  Declaring them as void pointers hides
them from the KABI checking for loading modules.  A change to
uv_hub_info_s is not checked for in module loading, because it is a
void pointer that is passed.  In this manner, it is possible to load a
module that was compiled with an earlier different definition of
struct uv_hub_info_s and run with it, even though structure offsets
are now incorrect and can cause untold problems.

Use the correct type, so that KABI checking functions as it should.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h   | 8 ++++----
 arch/x86/kernel/apic/x2apic_uv_x.c | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 7757437a3029..5eb0c9ff1edc 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -150,7 +150,7 @@ struct uv_hub_info_s {
 
 /* CPU specific info with a pointer to the hub common info struct */
 struct uv_cpu_info_s {
-	void			*p_uv_hub_info;
+	struct uv_hub_info_s	*p_uv_hub_info;
 	unsigned char		blade_cpu_id;
 	void			*reserved;
 };
@@ -160,15 +160,15 @@ DECLARE_PER_CPU(struct uv_cpu_info_s, __uv_cpu_info);
 #define uv_cpu_info_per(cpu)	(&per_cpu(__uv_cpu_info, cpu))
 
 /* Node specific hub common info struct */
-extern void **__uv_hub_info_list;
+extern struct uv_hub_info_s **__uv_hub_info_list;
 static inline struct uv_hub_info_s *uv_hub_info_list(int node)
 {
-	return (struct uv_hub_info_s *)__uv_hub_info_list[node];
+	return __uv_hub_info_list[node];
 }
 
 static inline struct uv_hub_info_s *_uv_hub_info(void)
 {
-	return (struct uv_hub_info_s *)uv_cpu_info->p_uv_hub_info;
+	return uv_cpu_info->p_uv_hub_info;
 }
 #define	uv_hub_info	_uv_hub_info()
 
diff --git a/arch/x86/kernel/apic/x2apic_uv_x.c b/arch/x86/kernel/apic/x2apic_uv_x.c
index dd108c62e387..024a6879f44e 100644
--- a/arch/x86/kernel/apic/x2apic_uv_x.c
+++ b/arch/x86/kernel/apic/x2apic_uv_x.c
@@ -485,7 +485,7 @@ static int is_uv_hubless(int uvtype)
 	return (uv_hubless_system & uvtype);
 }
 
-void **__uv_hub_info_list;
+struct uv_hub_info_s **__uv_hub_info_list;
 EXPORT_SYMBOL_GPL(__uv_hub_info_list);
 
 DEFINE_PER_CPU(struct uv_cpu_info_s, __uv_cpu_info);
-- 
2.43.0

