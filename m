Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454606;
	b=mf2ocaRVlhqaQzTlJ9xofkaFT3lqVGBqTWZeU1NQMFY11fdiLOLkTanJzVVyav2EU0U0
	 irmr60X1s4bx23QfzV5BithdFOM9qwKlXkc1j3rcWag87maAZ0+dPobjSu9xs8cettW9/
	 OZkmjcZ96WN3Txb8JQpaplASYlVT6z5oHx1LTFd2YIrfkNfMqMrhzMJ50UcLOPzm7/PDb
	 MPAHPNp4OQjQceHwvPigc06pHDhO0BbOHZTjs+8D8l8r9Utm1qRGxCCYWYJxzDJWDuT8M
	 tcYnhSN14o4UoTsVc3rwkoZCSVnWDVo6hj9SzqWOUyPX8bjkM5dhsKXhO3Bd5XUppHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vACWvFMchhkxb2N4+GLJ16b/rf1EcACW8jO5vkpzjHs=;
	b=fywB+ds7jMgWKRLFKMmjYgsJGLMan4yWVlzQBn8ON5PigPrUqjQpXyLrOC9UEdbbcOiy
	 6Vnv0qSnhxWTwH2hKkIRst1moJmKKnD4ycLUkbUiac4OJXENaprFaVSgew23CdqsWNio2
	 hQGINSvNQQrdIzCu+xTZJ7P84q0OE1W60TUCTjDLbiukYGklNDGVwEO++WaEAXqyJZG+f
	 ZEmFzfjBdUkSejtcmdNXKycvkhqD9ZVr77W0UNY70YdLLWO5TKRGnL/HVYTonYoWdyMLz
	 9UUtCtVkRky3uU7ADWNUYopMgmJ3qTF5OXjQZswLADlm5cTp44/VClCknp/lGrTyiCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=RPNBi7VS;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33DA606A339;
	Wed, 16 Dec 2026 20:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C33DA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=RPNBi7VS
Received: from pps.filterd (m0148663.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK9ewH770267;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=vACWvFMchhkxb
	2N4+GLJ16b/rf1EcACW8jO5vkpzjHs=; b=RPNBi7VS9Brg1GvjJ5uvbfSRFLifs
	pYvGqs7hfEs/IJPyBYJFF1hc4EjrTVXz8NoU/kagSUzSkBaJ4EoEVKd8oLvBYkfR
	G8IrNzybEKcyoOyiHzmxnIOSQbg7vlrDwdqkJWagcLuJ48CJdADWvKfPFpcfphUC
	9pEBvi1lNxFpwzNoWo3BLW86VaFOwiwI6wWTBHaOpOPYke37wPKluNqY4AplE73p
	DCjobN8B44fRyPl7Y5LP4ZFMBCdS34FKV1jMMvy72KlPOWi1pAq0+lH+9uz2YbAd
	XIcYTFhobEG8sao1mCjmqXtM/qfG3scuczPSV2iOAMdx3xzaU1DTiUEYA==
Received: from p1lg14879.it.hpe.com (p1lg14879.it.hpe.com [16.230.97.200])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jkwvmkp93-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:46 +0000 (GMT)
Received: from p1lg14885.dc01.its.hpecorp.net (unknown [10.119.18.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14879.it.hpe.com (Postfix) with ESMTPS id 960A5131BB;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14885.dc01.its.hpecorp.net (Postfix) with ESMTP id C3677804BC3;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id B0D2D27C05F; Wed, 16 Dec 2026 14:55:41 -0600 (CST)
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
Subject: [PATCH 05/21] x86/platform/uv: Remove unused exports
Date: Wed, 16 Dec 2026 14:55:25 -0600
Message-ID: <20261216205541.11290-6-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: 6f2FoG4IKEuPPgkYxtQj_bI3dnGNJ95p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXzdFMoapuw3uG
 Q3vcnfFTcC+iF5UYMtlr+/RXe+rmqh+8jBbAufd2+LAk3QgRALcbNraS0/x7vN4TXZCC7WHyAZL
 WXk0/qpYVu2swdkCRAr+ZEZLyToyYvGGv9s/ZLdvyhhtZnd4Sr0+Y3K2CkLwJHF9L8k7ms+55O/
 jioOtSoAQlHqoHy2JYccRaCR8oQYC6eDx9+U94gvHMtp5+VRYZahaN56Ah4cQrT1OGIJfqHnq6s
 4D69fqWywUG9016+bk0P/4VZl9Dhb6hs3RCvkYS4+8uNufJvXSeU8NMHWqe/eT8Shf9EyfpdkPf
 rKkaIT5y+LmfKACv3FzB+0gXI9J4U1/j4YZchQ2wxdzI5cuID7HbhOJaWIksCAyND2+HlRkrNLF
 GX0j8+pY/loo9/DwbuEULqc1L6CxKpWDXViU/9ItSI0hw+AOsQ4z9eftwljPlcpUYXqKZ4eIzgX
 SGoPIFuenTxbu3+CPPw==
X-Proofpoint-GUID: 6f2FoG4IKEuPPgkYxtQj_bI3dnGNJ95p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX3MjR30HiMEoc
 lx59qdo0YtrFRbWx6U+Cml0SayEbwpNJFw7GdGSF5zP6e1yPWq0mPi5Dvf9denFXCBOn48ElF7Q
 D6LR+8Y6roFbg5PrwVL5Ljfzs73J900=
X-Authority-Analysis: v=2.4 cv=DobDa2/+ c=1 sm=1 tr=0 ts=6b22fad2 cx=c_pps
 a=5jkVtQsCUlC8zk5UhkBgHg==:117 a=5jkVtQsCUlC8zk5UhkBgHg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=6_mrDcixewTG61oOsKN3:22 a=MvuuwTCpAAAA:8 a=-rlCrXu35nK94wXL7LcA:9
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

The SGI UV BIOS message-queue watchlist, memory-protection and
reserved-page calls, along with uv_setup_irq()/uv_teardown_irq(),
existed purely to serve the sgi-xp and sgi-gru drivers.  Those drivers
were removed by:

  commit dbf69afe320eb ("misc: sgi-xp: Remove SGI XP drivers")
  commit 85de4712bccfa ("misc: sgi-gru: Remove SGI GRU driver")

which took the last callers with them.  Six functions are now exported
with no caller anywhere in the tree - not even inside the files that
define them.

Remove the exports.  The functions themselves are left in place for
now since they are still declared in the UV BIOS/IRQ headers, but they
are dead code and will be removed by a later patch in this series.

uv_irq.c loses its last export, so drop the now-unnecessary
<linux/export.h> include too.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/platform/uv/bios_uv.c | 4 ----
 arch/x86/platform/uv/uv_irq.c  | 3 ---
 2 files changed, 7 deletions(-)

diff --git a/arch/x86/platform/uv/bios_uv.c b/arch/x86/platform/uv/bios_uv.c
index bf31af3d32d6..ea157fc62755 100644
--- a/arch/x86/platform/uv/bios_uv.c
+++ b/arch/x86/platform/uv/bios_uv.c
@@ -122,7 +122,6 @@ uv_bios_mq_watchlist_alloc(unsigned long addr, unsigned int mq_size,
 
 	return watchlist;
 }
-EXPORT_SYMBOL_GPL(uv_bios_mq_watchlist_alloc);
 
 int
 uv_bios_mq_watchlist_free(int blade, int watchlist_num)
@@ -130,7 +129,6 @@ uv_bios_mq_watchlist_free(int blade, int watchlist_num)
 	return (int)uv_bios_call_irqsave(UV_BIOS_WATCHLIST_FREE,
 				blade, watchlist_num, 0, 0, 0);
 }
-EXPORT_SYMBOL_GPL(uv_bios_mq_watchlist_free);
 
 s64
 uv_bios_change_memprotect(u64 paddr, u64 len, enum uv_memprotect perms)
@@ -138,7 +136,6 @@ uv_bios_change_memprotect(u64 paddr, u64 len, enum uv_memprotect perms)
 	return uv_bios_call_irqsave(UV_BIOS_MEMPROTECT, paddr, len,
 					perms, 0, 0);
 }
-EXPORT_SYMBOL_GPL(uv_bios_change_memprotect);
 
 s64
 uv_bios_reserved_page_pa(u64 buf, u64 *cookie, u64 *addr, u64 *len)
@@ -146,7 +143,6 @@ uv_bios_reserved_page_pa(u64 buf, u64 *cookie, u64 *addr, u64 *len)
 	return uv_bios_call_irqsave(UV_BIOS_GET_PARTITION_ADDR, (u64)cookie,
 				    (u64)addr, buf, (u64)len, 0);
 }
-EXPORT_SYMBOL_GPL(uv_bios_reserved_page_pa);
 
 s64 uv_bios_freq_base(u64 clock_type, u64 *ticks_per_second)
 {
diff --git a/arch/x86/platform/uv/uv_irq.c b/arch/x86/platform/uv/uv_irq.c
index 4f200ac96ce0..9bcfb00fcf55 100644
--- a/arch/x86/platform/uv/uv_irq.c
+++ b/arch/x86/platform/uv/uv_irq.c
@@ -8,7 +8,6 @@
  * Copyright (C) 2008 Silicon Graphics, Inc. All rights reserved.
  */
 
-#include <linux/export.h>
 #include <linux/rbtree.h>
 #include <linux/slab.h>
 #include <linux/irq.h>
@@ -197,7 +196,6 @@ int uv_setup_irq(char *irq_name, int cpu, int mmr_blade,
 	return irq_domain_alloc_irqs(domain, 1,
 				     uv_blade_to_memory_nid(mmr_blade), &info);
 }
-EXPORT_SYMBOL_GPL(uv_setup_irq);
 
 /*
  * Tear down a mapping of an irq and vector, and disable the specified MMR that
@@ -210,4 +208,3 @@ void uv_teardown_irq(unsigned int irq)
 {
 	irq_domain_free_irqs(irq, 1);
 }
-EXPORT_SYMBOL_GPL(uv_teardown_irq);
-- 
2.43.0

