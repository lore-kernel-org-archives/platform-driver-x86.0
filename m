Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454601;
	b=tSmdgGxLoAM2hjwPrJvdI7KRt2eKYTAMo4ETXgzxphyIVh22fV3Xi9lPLPuUjrZu885m
	 ypXcevCUIQfZgq6e3MheJB+pTGXzufDrrBR7BcDwU+Jz7Hhf9nfgp+UR6c09Hz7gzIkuC
	 XzqEVKsKrcnfhtNiDT1F+GazecrffwObI+FwLRjo7FO/aV+hTM8isvTt52r5xW6G/oY2g
	 rOuq3DLqMau4OBVWqO7ierT4vn2jKXfkhFJK1E0Fl2kEl4z0AJgz3Dw9Zjh1VKyV1Wjpj
	 MI6Nrmuvby+g0SQiKdK0xl02QcXosfXvZir36gGilD8ZfQWoU8YKpBjLYDVxpe0fcqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5RurcVxQ+zIv93jt2nuZSKVqMxjW4CLCRDy4cuoH9s4=;
	b=WPY0G5dlusDcXm5pDGNAdwL8G5cK/7Ipjxelt8WaCXkZM2Ssk2ErrvITAPcWKbnBYMQ2
	 YRMuS/EL2YYb10uAuQu9UNmwhUc7KBhs/CmB87x+AgrVXPlusctXQF8vjEXWr3kAzgms/
	 gyswwTfWw7aaG/3tIqa+1ihTtUiqJTfOInWNS+OMXCn3R7McnfxepIVeMjsqPTC3iq0BD
	 AhoW+m86MfW5cQZQw0yX4G8lyCArr+H2CtTaTfO9wwejZ7zbfcwq62XYj/iuW7JriFKOT
	 bUvZdcJZqlRWaWx43WvbNqRFXcXvRjucquBCprT9WkpCtcYMhmWpC1uaWslW+Q/jNXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=LXWhZ+eJ;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D888606A682;
	Wed, 16 Dec 2026 20:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D888606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=LXWhZ+eJ
Received: from pps.filterd (m0150241.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK9oAE108010;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=5RurcVxQ+zIv9
	3jt2nuZSKVqMxjW4CLCRDy4cuoH9s4=; b=LXWhZ+eJRIC2T0o4QnoOHepiezw0s
	NJORSV71e0pWyMev3kNKCkvYzicjW0sxK9isR0/lDUYiiACGeND53W4EoDCR8198
	VeW4abG/goT9Lk8Wx+8K/NbP9nlSx9DqCr8V5tH+fqIIFwcLBft/LCS/g6Z8uGX8
	TaNaPww9NTWTGmfEVVQop+TXLpKUYy1F7KbAXJYleQjIxvfAkMupTd5o1C6Iozx3
	ye5jfxsg1ae2F8IRJflWgaH9Ff6rOb+AiPioJog6gxb4tQT5pBOyxGIlCiMv+Y1t
	DWHsICutNGIME3gYQgEh49w7/gNFutg8krlj8vy/De8R3/YFpjGR7YVuA==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jkxq7tv0s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id 31B81131B8;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.36])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id C7C6F800E8A;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id C95EB27C060; Wed, 16 Dec 2026 14:55:41 -0600 (CST)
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
Subject: [PATCH 06/21] x86/platform/uv: Remove the unused UV irq_domain
Date: Wed, 16 Dec 2026 14:55:26 -0600
Message-ID: <20261216205541.11290-7-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: 8Bj0PUmyACyApuQOoKRK_nrtgAIV8qVo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX7g4M39DVbar4
 VYT7rTJYYf8RWI+VV2XXPYDKppBwKYx/bJQiZTtkeydabiAPuthWwXKHPAgmo1yoiMRovZtINSU
 bQm3NP/uvl0ix4MyHMJhuAT5Ez4o50CH9KBDAKE0FQPP3/FOo87B6Lnh+JcIFeCbyo7UIpzk+bN
 9HiG5ZRB+JiYi+1gQksbpH1f0AP09UnH9ulM/G2oqp6vFaqo5yaToLDEOLBNf01AQwlRmn/aknF
 Nd8p8GsikUYfjuxDaiqTQrmLTe231qLww1TYZaiuaUyC1/QC3eDMZszkhYvgpgKkfInV6Nz3lJy
 8BwpMFyBbyq++IwQP8rTjPA1RFa8eQOZ22P999yhlnAYLo7xguCuGm1rymMbS9gbqS4Otq+f2DL
 huluQPjpiwrSrlDrsF9m1SU8tULnn0g5NFVUZUFRNEGAGuLpT9wY6Hg8gZlnssyvA/PD4XcYs2D
 xCSimsFDNGi7CoKzgDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX+RZepLB8hnGD
 ut3I7nqw+g1Ptk1I+7r0S/lzD/BZLLpfym/mMRP7t/uoMOJ+tvfoNwKu45EHSqqpg+lGs1uWrKP
 TtWa8eLFdIfGk57+xIp/lYlsgaCdMt0=
X-Authority-Analysis: v=2.4 cv=QLj91QLL c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=_ZmgHqWwjZUDpi_pur5s:22 a=MvuuwTCpAAAA:8 a=hHNxN0BshTbUNayrK-8A:9
X-Proofpoint-GUID: 8Bj0PUmyACyApuQOoKRK_nrtgAIV8qVo
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 priorityscore=1501 spamscore=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

uv_irq.c implements a small irq_domain that sits on top of the x86 vector
domain and, on allocation, programs a UV hub MMR so that the hub sends an
MSI to a chosen CPU.  It has exactly two entry points, uv_setup_irq() and
uv_teardown_irq(), and both were built for the SGI XPC/XPNET and GRU
drivers.

Those drivers are gone:

  commit dbf69afe320e ("misc: sgi-xp: Remove SGI XP drivers")
  commit 85de4712bccf ("misc: sgi-gru: Remove SGI GRU driver")

Nothing in the tree has called uv_setup_irq() or uv_teardown_irq() since,
so the whole file is dead code: the irq_chip, the domain ops, the
lazily-created domain and the MMR programming helper are all only reachable
through those two functions.

Delete uv_irq.c and <asm/uv/uv_irq.h>, and with them the last users of the
X86_IRQ_ALLOC_TYPE_UV allocation type and of struct uv_alloc_info.  That
leaves struct irq_alloc_info's union with a single member, so fold it into
a plain struct member; the access syntax at the remaining ioapic users does
not change.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/hw_irq.h    |  15 +--
 arch/x86/include/asm/uv/uv_irq.h |  37 ------
 arch/x86/platform/uv/Makefile    |   2 +-
 arch/x86/platform/uv/uv_irq.c    | 210 -------------------------------
 4 files changed, 2 insertions(+), 262 deletions(-)
 delete mode 100644 arch/x86/include/asm/uv/uv_irq.h
 delete mode 100644 arch/x86/platform/uv/uv_irq.c

diff --git a/arch/x86/include/asm/hw_irq.h b/arch/x86/include/asm/hw_irq.h
index 47727d0b540b..682bf5e99a47 100644
--- a/arch/x86/include/asm/hw_irq.h
+++ b/arch/x86/include/asm/hw_irq.h
@@ -38,7 +38,6 @@ enum irq_alloc_type {
 	X86_IRQ_ALLOC_TYPE_PCI_MSIX,
 	X86_IRQ_ALLOC_TYPE_DMAR,
 	X86_IRQ_ALLOC_TYPE_AMDVI,
-	X86_IRQ_ALLOC_TYPE_UV,
 };
 
 struct ioapic_alloc_info {
@@ -49,14 +48,6 @@ struct ioapic_alloc_info {
 	u32		valid		: 1;
 };
 
-struct uv_alloc_info {
-	int		limit;
-	int		blade;
-	unsigned long	offset;
-	char		*name;
-
-};
-
 /**
  * irq_alloc_info - X86 specific interrupt allocation info
  * @type:	X86 specific allocation type
@@ -68,7 +59,6 @@ struct uv_alloc_info {
  * @data:	Allocation specific data
  *
  * @ioapic:	IOAPIC specific allocation data
- * @uv:		UV specific allocation data
 */
 struct irq_alloc_info {
 	enum irq_alloc_type	type;
@@ -79,10 +69,7 @@ struct irq_alloc_info {
 	struct msi_desc		*desc;
 	void			*data;
 
-	union {
-		struct ioapic_alloc_info	ioapic;
-		struct uv_alloc_info		uv;
-	};
+	struct ioapic_alloc_info	ioapic;
 };
 
 struct irq_cfg {
diff --git a/arch/x86/include/asm/uv/uv_irq.h b/arch/x86/include/asm/uv/uv_irq.h
deleted file mode 100644
index 1876b5edd142..000000000000
--- a/arch/x86/include/asm/uv/uv_irq.h
+++ /dev/null
@@ -1,37 +0,0 @@
-/*
- * This file is subject to the terms and conditions of the GNU General Public
- * License.  See the file "COPYING" in the main directory of this archive
- * for more details.
- *
- * SGI UV IRQ definitions
- *
- * Copyright (C) 2008 Silicon Graphics, Inc. All rights reserved.
- */
-
-#ifndef _ASM_X86_UV_UV_IRQ_H
-#define _ASM_X86_UV_UV_IRQ_H
-
-/* If a generic version of this structure gets defined, eliminate this one. */
-struct uv_IO_APIC_route_entry {
-	__u64	vector		:  8,
-		delivery_mode	:  3,
-		dest_mode	:  1,
-		delivery_status	:  1,
-		polarity	:  1,
-		__reserved_1	:  1,
-		trigger		:  1,
-		mask		:  1,
-		__reserved_2	: 15,
-		dest		: 32;
-};
-
-enum {
-	UV_AFFINITY_ALL,
-	UV_AFFINITY_NODE,
-	UV_AFFINITY_CPU
-};
-
-extern int uv_setup_irq(char *, int, int, unsigned long, int);
-extern void uv_teardown_irq(unsigned int);
-
-#endif /* _ASM_X86_UV_UV_IRQ_H */
diff --git a/arch/x86/platform/uv/Makefile b/arch/x86/platform/uv/Makefile
index 1441dda8edf7..9a52605296f3 100644
--- a/arch/x86/platform/uv/Makefile
+++ b/arch/x86/platform/uv/Makefile
@@ -1,2 +1,2 @@
 # SPDX-License-Identifier: GPL-2.0-only
-obj-$(CONFIG_X86_UV)		+= bios_uv.o uv_irq.o uv_time.o uv_nmi.o
+obj-$(CONFIG_X86_UV)		+= bios_uv.o uv_time.o uv_nmi.o
diff --git a/arch/x86/platform/uv/uv_irq.c b/arch/x86/platform/uv/uv_irq.c
deleted file mode 100644
index 9bcfb00fcf55..000000000000
--- a/arch/x86/platform/uv/uv_irq.c
+++ /dev/null
@@ -1,210 +0,0 @@
-/*
- * This file is subject to the terms and conditions of the GNU General Public
- * License.  See the file "COPYING" in the main directory of this archive
- * for more details.
- *
- * SGI UV IRQ functions
- *
- * Copyright (C) 2008 Silicon Graphics, Inc. All rights reserved.
- */
-
-#include <linux/rbtree.h>
-#include <linux/slab.h>
-#include <linux/irq.h>
-
-#include <asm/irqdomain.h>
-#include <asm/apic.h>
-#include <asm/uv/uv_irq.h>
-#include <asm/uv/uv_hub.h>
-
-/* MMR offset and pnode of hub sourcing interrupts for a given irq */
-struct uv_irq_2_mmr_pnode {
-	unsigned long		offset;
-	int			pnode;
-};
-
-static void uv_program_mmr(struct irq_cfg *cfg, struct uv_irq_2_mmr_pnode *info)
-{
-	unsigned long mmr_value;
-	struct uv_IO_APIC_route_entry *entry;
-
-	BUILD_BUG_ON(sizeof(struct uv_IO_APIC_route_entry) !=
-		     sizeof(unsigned long));
-
-	mmr_value = 0;
-	entry = (struct uv_IO_APIC_route_entry *)&mmr_value;
-	entry->vector		= cfg->vector;
-	entry->delivery_mode	= APIC_DELIVERY_MODE_FIXED;
-	entry->dest_mode	= apic->dest_mode_logical;
-	entry->polarity		= 0;
-	entry->trigger		= 0;
-	entry->mask		= 0;
-	entry->dest		= cfg->dest_apicid;
-
-	uv_write_global_mmr64(info->pnode, info->offset, mmr_value);
-}
-
-static void uv_noop(struct irq_data *data) { }
-
-static int
-uv_set_irq_affinity(struct irq_data *data, const struct cpumask *mask,
-		    bool force)
-{
-	struct irq_data *parent = data->parent_data;
-	struct irq_cfg *cfg = irqd_cfg(data);
-	int ret;
-
-	ret = parent->chip->irq_set_affinity(parent, mask, force);
-	if (ret >= 0) {
-		uv_program_mmr(cfg, data->chip_data);
-		vector_schedule_cleanup(cfg);
-	}
-
-	return ret;
-}
-
-static struct irq_chip uv_irq_chip = {
-	.name			= "UV-CORE",
-	.irq_mask		= uv_noop,
-	.irq_unmask		= uv_noop,
-	.irq_eoi		= apic_ack_irq,
-	.irq_set_affinity	= uv_set_irq_affinity,
-};
-
-static int uv_domain_alloc(struct irq_domain *domain, unsigned int virq,
-			   unsigned int nr_irqs, void *arg)
-{
-	struct uv_irq_2_mmr_pnode *chip_data;
-	struct irq_alloc_info *info = arg;
-	struct irq_data *irq_data = irq_domain_get_irq_data(domain, virq);
-	int ret;
-
-	if (nr_irqs > 1 || !info || info->type != X86_IRQ_ALLOC_TYPE_UV)
-		return -EINVAL;
-
-	chip_data = kmalloc_node(sizeof(*chip_data), GFP_KERNEL,
-				 irq_data_get_node(irq_data));
-	if (!chip_data)
-		return -ENOMEM;
-
-	ret = irq_domain_alloc_irqs_parent(domain, virq, nr_irqs, arg);
-	if (ret >= 0) {
-		if (info->uv.limit == UV_AFFINITY_CPU)
-			irq_set_status_flags(virq, IRQ_NO_BALANCING);
-
-		chip_data->pnode = uv_blade_to_pnode(info->uv.blade);
-		chip_data->offset = info->uv.offset;
-		irq_domain_set_info(domain, virq, virq, &uv_irq_chip, chip_data,
-				    handle_percpu_irq, NULL, info->uv.name);
-	} else {
-		kfree(chip_data);
-	}
-
-	return ret;
-}
-
-static void uv_domain_free(struct irq_domain *domain, unsigned int virq,
-			   unsigned int nr_irqs)
-{
-	struct irq_data *irq_data = irq_domain_get_irq_data(domain, virq);
-
-	BUG_ON(nr_irqs != 1);
-	kfree(irq_data->chip_data);
-	irq_clear_status_flags(virq, IRQ_NO_BALANCING);
-	irq_domain_free_irqs_top(domain, virq, nr_irqs);
-}
-
-/*
- * Re-target the irq to the specified CPU and enable the specified MMR located
- * on the specified blade to allow the sending of MSIs to the specified CPU.
- */
-static int uv_domain_activate(struct irq_domain *domain,
-			      struct irq_data *irq_data, bool reserve)
-{
-	uv_program_mmr(irqd_cfg(irq_data), irq_data->chip_data);
-	return 0;
-}
-
-/*
- * Disable the specified MMR located on the specified blade so that MSIs are
- * longer allowed to be sent.
- */
-static void uv_domain_deactivate(struct irq_domain *domain,
-				 struct irq_data *irq_data)
-{
-	unsigned long mmr_value;
-	struct uv_IO_APIC_route_entry *entry;
-
-	mmr_value = 0;
-	entry = (struct uv_IO_APIC_route_entry *)&mmr_value;
-	entry->mask = 1;
-	uv_program_mmr(irqd_cfg(irq_data), irq_data->chip_data);
-}
-
-static const struct irq_domain_ops uv_domain_ops = {
-	.alloc		= uv_domain_alloc,
-	.free		= uv_domain_free,
-	.activate	= uv_domain_activate,
-	.deactivate	= uv_domain_deactivate,
-};
-
-static struct irq_domain *uv_get_irq_domain(void)
-{
-	static struct irq_domain *uv_domain;
-	static DEFINE_MUTEX(uv_lock);
-	struct fwnode_handle *fn;
-
-	mutex_lock(&uv_lock);
-	if (uv_domain)
-		goto out;
-
-	fn = irq_domain_alloc_named_fwnode("UV-CORE");
-	if (!fn)
-		goto out;
-
-	uv_domain = irq_domain_create_hierarchy(x86_vector_domain, 0, 0, fn,
-						&uv_domain_ops, NULL);
-	if (!uv_domain)
-		irq_domain_free_fwnode(fn);
-out:
-	mutex_unlock(&uv_lock);
-
-	return uv_domain;
-}
-
-/*
- * Set up a mapping of an available irq and vector, and enable the specified
- * MMR that defines the MSI that is to be sent to the specified CPU when an
- * interrupt is raised.
- */
-int uv_setup_irq(char *irq_name, int cpu, int mmr_blade,
-		 unsigned long mmr_offset, int limit)
-{
-	struct irq_alloc_info info;
-	struct irq_domain *domain = uv_get_irq_domain();
-
-	if (!domain)
-		return -ENOMEM;
-
-	init_irq_alloc_info(&info, cpumask_of(cpu));
-	info.type = X86_IRQ_ALLOC_TYPE_UV;
-	info.uv.limit = limit;
-	info.uv.blade = mmr_blade;
-	info.uv.offset = mmr_offset;
-	info.uv.name = irq_name;
-
-	return irq_domain_alloc_irqs(domain, 1,
-				     uv_blade_to_memory_nid(mmr_blade), &info);
-}
-
-/*
- * Tear down a mapping of an irq and vector, and disable the specified MMR that
- * defined the MSI that was to be sent to the specified CPU when an interrupt
- * was raised.
- *
- * Set mmr_blade and mmr_offset to what was passed in on uv_setup_irq().
- */
-void uv_teardown_irq(unsigned int irq)
-{
-	irq_domain_free_irqs(irq, 1);
-}
-- 
2.43.0

