Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454603;
	b=Nw9A86QnADkhWddqlrTafubjvfy4XRZMFwLtRYK9oWQ0SqtjwSuknNuOzBDdOmq6blR5
	 m1Z/8B0iX0x4fWrQ4zH2E2z0CErAkBZdO6uvEqYOgXmSruVDBjDwJbBm/ZVBmpWB3VUhH
	 uvafzcvURT2oIsDkLlvQLXLbzwEEjpHibdjWUeLtoima6fNH1jC+v6gpzmhUe1ELUSxLM
	 Bm2JQxUvBbVApy7qJ+7q/mChWxSbnEv7EyhKux/RDh/yGZ7J6i3+QYLek2CXqJl37wJMC
	 XSMKq3co6Vv0BqSB+SiFeK9khv2q0HeCy/16TB8Dr422QeOzgsdEdGyrtCNsl1xCVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nJqVCWxDMUh4Z9B+Do63rb9TQSNcFPbAclEaERM2RsA=;
	b=k1KQK9Z7CJw1r8p+104R1pR8MY5ek/bv817/k/ddoqo2T1EwdumN+emy2rS8J/qrTUci
	 fOVvo9bC3MTDpjzOVjy3CprKIjuhGGe+kUtETjTLFPsnTLeWlJd7mnd+PHgGSB7FocGLA
	 fMjafngEeP8c8z4zKr1CWNJZeSgwzCGSvNhw97Y9elztFbRopwHhTR1taz1vxJJv5bcTr
	 RYbaVGks7MUbrfTLAS30OBUH3mKaPQ9y1KFdOSDZE2bD2s/Vf7RWKDgiozSkoiXfxj6/y
	 oF+oHddcTaZ+h2x5FzfHpLYvi7lMvQPdwaLkzm8aW5l4R04Vl25sGDLiQ6c9ZhfSCaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=e3N05vh8;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5002D606A693;
	Wed, 16 Dec 2026 20:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5002D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=e3N05vh8
Received: from pps.filterd (m0134420.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK8tH81468778;
	Wed, 16 Dec 2026 20:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pps0720; bh=nJqVCWxDMUh4Z9B+Do63rb9TQSNcFPbAclEaE
	RM2RsA=; b=e3N05vh8fe28X6yjVGph5+xsOtZGgiIHt1Zy5SXn8jISmYBz9Mj1d
	KdAMcAJOwT1xIguvRbGexv7WADLEi0CxHAY4+7HXs9K9EAG5OCKQFdfMyF7Ck93u
	K08cBtG/LoTrnEurycb6i9imdo2FJtaa9LMIWKn2rC8NDHiwzePRoPxtSbH8QNZ2
	ijDJjJfJ4aBDWaoLUjRXykbfkuNfQtgzKBLDlj5a1ZXw0Y2lCdypiOnrWWsOcBme
	igGPtq5JNHNyruh2ManyVCiUS22PJUqKfZM1cusJOH+yUufwT6gCsKl/2PdUEvL4
	zr7EsdFi3cD4h5CIblN4OZMTHUSBEkxmw==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jkwtxuphv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:44 +0000 (GMT)
Received: from p1lg14885.dc01.its.hpecorp.net (unknown [10.119.18.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id 5AEA780046A;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14885.dc01.its.hpecorp.net (Postfix) with ESMTP id 750F38058DA;
	Wed, 16 Dec 2026 20:55:42 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 57AEC27C05A; Wed, 16 Dec 2026 14:55:41 -0600 (CST)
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
Subject: [PATCH 00/19] Add UV performance counters and remove UV dead code
Date: Wed, 16 Dec 2026 14:55:20 -0600
Message-ID: <20261216205541.11290-1-steve.wahl@hpe.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: XGk-Wg0KysZCWGF_lDehQ5mrpQPkad1A
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b22fad0 cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=RtSn8ETxjE2H05FtM2s8:22 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8
 a=Pisdwdko5jVJV12YNzQA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX5g0BJtZi41lS
 BfJt5YJr1CZyfbcYsm9fy5czg/oawJl90iB6R1jwKlubEwiqIUaCkYtM/CLky585hEaCsv538Ru
 a3jBaC1KnwcqPUxP+lv1goUj2poGNrJw1a9m/JxoWklppfQu90f8V6BR/VvPut34WB/KqBGwar1
 CrZvDEhLOtKu4bY8UBRVGNWf19Jtj9/GYOSpmILhfG5Tmv4hKPIDe6m2dErIzUeRJk0Et5vnyHK
 6oJmc8r4hGc+BGimLs8jSaQfxdiUVKGGojXXZFt93bwZX3Ixtw8ASx1vOYOTNZCIyDJPxhwkAtI
 JiPbumSsG3pDR09Oq5mfMzFzVIp71Q+LVFJtBoqNcTbZJVrRpmIkwkkr0gnCOGhGIQWI2suvFxU
 hl2fJI5mLLEzQv8DYJwOY9Ncf2aTTprRpMk7xa77iJIPC5QTxtH0DG6Ew2EU9A2fCLI+YEVTYw8
 fBXKlPz3ve4Hn5VetAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX4pbZXOSDMbBr
 Ey6Azq2J1NUWp/s5xQ4KrvyznzuKvllpjcpQ4UrbSd/C2itGDCHbychuPU4TFJ4erjSUIMcP1VZ
 gh/eUzyLSwN87btfCfQ92xjLmZy03A0=
X-Proofpoint-GUID: XGk-Wg0KysZCWGF_lDehQ5mrpQPkad1A
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 bulkscore=0 spamscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160083

In
https://lore.kernel.org/d49f2e1a-1f19-49e8-a2a0-98b839274b69@intel.com,
Dave Hansen proposed removing a bunch of dead code from the UV portion
of the tree, code that no longer was referenced after removal of the
HPE GRU and XP drivers.

However, HPE had an out-of-tree driver that used some of the code that
would have been removed.  This driver provides access to performance
counters on the UV Hubs. 

This series of patches first folds that out-of-tree driver's
functionality into the uv_sysfs driver, and then does the remaining
code removal for parts that remain unreferenced.

Regarding the formerly out-of-tree driver, the names of the sysfs
files have been changed to fit with current uv_sysfs naming, but the
heart of these functions has changed little from the out-of-tree
driver; there's a lot of code here, but a large portion of it has seen
considerable testing over the years.

Patches 1 and 2 correct some small things to prepare for the uv_sysfs
changes.  Patch 3 adds a few more register definitions to uv_mmrs.h
that are needed for the uv_sysfs changes.  And then patch 4 adds the
performance counter access to uv_sysfs.

Patches 5 through 19 proceed to remove the remaining, still dead code
that Dave Hansen had pointed out.  Dave's original patch series was
generated with an LLM.  But I have inspected them all and modified
some of them.

Patch 20 updates copyright dates, and patch 21 fixes a problem with
changes to struct uv_hub_info_s being hidden from KABI checks when
loading modules.

I had originally intended to offer two separate patch series, one with
the uv_sysfs changes, and one with the dead code removal.  The two
parts do not touch the same code, but they come close enough that
context lines in the diffs are affected, preventing me from creating
two separate patch series that both apply cleanly.  So I have combined
them into a single series.  

Steve Wahl (21):
  x86/platform/uv: Fix uv_gpa_to_gnode() for UV5
  x86/platform/uv: Fix uv_sysfs reporting of cnode and nasid with
    disabled sockets
  x86/platform/uv: Add dashboard definitions to uv_mmrs.h
  x86/platform/uv: Add dashboard access to the uv_sysfs driver
  x86/platform/uv: Remove unused exports
  x86/platform/uv: Remove the unused UV irq_domain
  x86/platform/uv: Remove unused UV BIOS calls
  x86/platform/uv: Remove the unused GPA conversion helpers
  x86/platform/uv: Remove leftover SCIR definitions
  x86/platform/uv: Remove unused global MMR accessors
  x86/platform/uv: Remove GRU mapping leftovers
  x86/platform/uv: Remove the unused online-cpu count and uv_cpu_init()
  x86/platform/uv: Remove unused hub topology helpers
  x86/platform/uv: Remove unused hub class predicates
  x86/platform/uv: Remove the unused n_val field
  x86/platform/uv: Remove the write-only coherency_domain_number
  x86/platform/uv: Stop fetching the unused BIOS SN info fields
  x86/platform/uv: Drop now-unnecessary includes from uv_hub.h
  x86/platform/uv: Remove unused GEO_MAX_LEN
  x86/platform/uv: Update Copyrights to conform to HPE standards
  x86/platform/uv: use the correct type for __uv_hub_info_list

 .../ABI/testing/sysfs-firmware-sgi_uv         |  41 ++
 arch/x86/include/asm/hw_irq.h                 |  15 +-
 arch/x86/include/asm/uv/bios.h                |  16 +-
 arch/x86/include/asm/uv/uv.h                  |   2 -
 arch/x86/include/asm/uv/uv_geo.h              |   5 +-
 arch/x86/include/asm/uv/uv_hub.h              | 202 +--------
 arch/x86/include/asm/uv/uv_irq.h              |  37 --
 arch/x86/include/asm/uv/uv_mmrs.h             |  68 ++-
 arch/x86/kernel/apic/x2apic_uv_x.c            | 100 +---
 arch/x86/kernel/cpu/common.c                  |   4 -
 arch/x86/platform/uv/Makefile                 |   2 +-
 arch/x86/platform/uv/bios_uv.c                |  50 +-
 arch/x86/platform/uv/uv_irq.c                 | 213 ---------
 drivers/platform/x86/uv_sysfs.c               | 429 +++++++++++++++++-
 14 files changed, 554 insertions(+), 630 deletions(-)
 delete mode 100644 arch/x86/include/asm/uv/uv_irq.h
 delete mode 100644 arch/x86/platform/uv/uv_irq.c

-- 
2.43.0

