Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454606;
	b=Oma0jxSqWzAsv/fEjq5keFisuDvJEW4gDtLugdOYtsa7GDmGH/GCCoRPF7Q6sD1YjfaW
	 4IE8zLQYiOi7NxvzrXgWQTyDKB2hVqRNnBnFWrQak9nWR8Wjs9YjSM+0m7CgPGjdedymv
	 Q/ckw/IjOa+k7v63fly8hbeMZXkzKOATF/LCsQz9S0gGHOL5yresHQ9UbwCSzqS88KjG3
	 nJLyV/+WyNm5VE3zIA9McDxUBUacnDz19vjTFGY0LwLVtq4g14/yBeEqqMazFUyIX0WYT
	 zs+ijKVLI+n3h9UcWGUpuRC2g+eyjvu845O8oax+cIR8ARh0fCXQwsd8mW8PJmceXKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-HPE-SCL:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=buATrxA1E2z7K+dmAK13PXv6HhD+JXM09CiSHqxqzoU=;
	b=YfEEh++8CbhkEkJAHoEeHwtBOkNJ1U3rmnBXSAAjkQU0HyOXsEHH65oAAWPAjs1Xx2Qg
	 w3hZZUY9NsChztFX3MFNyIlVpwUDI80ybb1+Ts52gTTh0jZFUWjtIMXk5auW3j+/HR8hf
	 mCias+VJJ0xR2rnoVPiV1wC8s3iy6RoHtVNtDKn8FT3dfiXvUaVSb2N8jp5InAgs4y7pA
	 CINdphDGTAL5Ih310U3sagoYuiPeH65i2BC/Fqt962eM5Slj81G5XFSjDaz/jEmuItrVD
	 +8MlXEU915gk7T8Eg069zdsPLJOqZ8lpM4ApDxeFZAkuYhwyKLtYxWijHW7e8BrAczQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=EFQQgKvZ;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5494960A262D;
	Wed, 16 Dec 2026 20:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5494960A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=EFQQgKvZ
Received: from pps.filterd (m0150241.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK9kND107554;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=buATrxA1E2z7K
	+dmAK13PXv6HhD+JXM09CiSHqxqzoU=; b=EFQQgKvZyL8JgS5fLYOKyh3YuSRYN
	DXOFSvzzffde2jNN5s179a23AAj4R1Fw0TQUftPwJoOrEUlwpJEVDOQgQT/hZBx8
	hdD8B1OmTFC4RxvLtGCdD3PJSlxssY6xCM8NSU04G12n+MHNKt0jUQhPq564Nlks
	ImqjdJ5QPyJR6vjIyi3xm8oO/Gf5st9yZWYpVep+YPMQLOD8H8R0KqfceY0SQfl4
	HOaFmv2H1mJLFtk8O8lWv4xxHsesyt7yIpIdaAsauTjDXpoIr0t/rMweKSMjXMpK
	hk+iiziPh8oG7y+hsR8Awo9oPBMzcpgzhkJwdki9ygsFvx7zJDvcLBiaw==
Received: from p1lg14879.it.hpe.com (p1lg14879.it.hpe.com [16.230.97.200])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jkxq7tv0w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:46 +0000 (GMT)
Received: from p1lg14885.dc01.its.hpecorp.net (unknown [10.119.18.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14879.it.hpe.com (Postfix) with ESMTPS id 099D7131AF;
	Wed, 16 Dec 2026 20:55:46 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14885.dc01.its.hpecorp.net (Postfix) with ESMTP id A57A1805E88;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 9A99927C06E; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 20/21] x86/platform/uv: Update Copyrights to conform to HPE standards
Date: Wed, 16 Dec 2026 14:55:40 -0600
Message-ID: <20261216205541.11290-21-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: ym3a63KxJNxf2sgN2p-zg2fFM4k1kidc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX5E+b/eHwOehq
 5VXZINqlqUrX7O7glyeLY16omb5UmM+XQJGrKSR+F7PeruB8XPQrwktO7h3kAEZbd7+xwsdlSO/
 Hy/c/8NZM2XilMdopxYiRYJXvm71EpQnhQfOOQ7mb9B8X2XN/5jFCGTEOfL+/Lb/baomJ/T7g62
 uf41lyd31gjmkBZia4DnAWA89l1tSmmiEk3PuHKPuI6etMI5X8pTiZtzF6O+WnsJAePZFlemeRB
 drouzAZOqQFdEuh8i6QloArCRtyX3Tdp/zPNYsu5r7w67CUtAJvVQTyuAFIHEZDGBYYloR3qFvC
 a8T0ALC+fMp/YRBAsiUvVDdEoM2qQ0WToUed6aEYGl2wzfN12BXCYZO/uF56RuXv8SO3jbb24i8
 zHbDWwp/r0pElipJB67pmhLGIWH/h2toAnVkPHPc+EHMbAzs++ZKNslwJ9gtlt8gvbLTHOPTVO4
 HqUI6oUaZ8+sB6OAvww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX4MtWEsbBDdHS
 LJJxAoSLw7noowhZIeCf/eEyoO4FFj/PPoacoEA+GsoBY/SkoIbjn9iSwiTeZQjdcN07tzjZ6Pg
 udF9DTYrppOeRMpKYXBL23f0ucJF+es=
X-Authority-Analysis: v=2.4 cv=QLj91QLL c=1 sm=1 tr=0 ts=6b22fad2 cx=c_pps
 a=5jkVtQsCUlC8zk5UhkBgHg==:117 a=5jkVtQsCUlC8zk5UhkBgHg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=_ZmgHqWwjZUDpi_pur5s:22 a=MvuuwTCpAAAA:8 a=eJfxgxciAAAA:8
 a=WCdoXba0BYoDRujqPosA:9 a=xM9caqqi1sUkTy8OJ5Uh:22
X-Proofpoint-GUID: ym3a63KxJNxf2sgN2p-zg2fFM4k1kidc
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 priorityscore=1501 spamscore=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

Update copyright year in those files which have changed in this series.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/bios.h     | 2 +-
 arch/x86/include/asm/uv/uv_geo.h   | 3 ++-
 arch/x86/include/asm/uv/uv_hub.h   | 2 +-
 arch/x86/include/asm/uv/uv_mmrs.h  | 2 +-
 arch/x86/kernel/apic/x2apic_uv_x.c | 2 +-
 arch/x86/platform/uv/bios_uv.c     | 2 +-
 drivers/platform/x86/uv_sysfs.c    | 2 +-
 7 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/arch/x86/include/asm/uv/bios.h b/arch/x86/include/asm/uv/bios.h
index 91b20e10434d..c7425ecd7be9 100644
--- a/arch/x86/include/asm/uv/bios.h
+++ b/arch/x86/include/asm/uv/bios.h
@@ -5,7 +5,7 @@
 /*
  * UV BIOS layer definitions.
  *
- * (C) Copyright 2020 Hewlett Packard Enterprise Development LP
+ * (C) Copyright 2020,2026 Hewlett Packard Enterprise Development LP
  * Copyright (C) 2007-2017 Silicon Graphics, Inc. All rights reserved.
  * Copyright (c) Russ Anderson <rja@sgi.com>
  */
diff --git a/arch/x86/include/asm/uv/uv_geo.h b/arch/x86/include/asm/uv/uv_geo.h
index 6c00c69b0603..0ba8fb086432 100644
--- a/arch/x86/include/asm/uv/uv_geo.h
+++ b/arch/x86/include/asm/uv/uv_geo.h
@@ -4,7 +4,8 @@
  * License.  See the file "COPYING" in the main directory of this archive
  * for more details.
  *
- * Copyright (C) 2020 Hewlett Packard Enterprise Development LP. All rights reserved.
+ * Copyright (C) 2020,2026 Hewlett Packard Enterprise Development LP.
+ * All rights reserved.
  */
 
 #ifndef _ASM_UV_GEO_H
diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 5a9fd27faeb8..7757437a3029 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -5,7 +5,7 @@
  *
  * SGI UV architectural definitions
  *
- * (C) Copyright 2020 Hewlett Packard Enterprise Development LP
+ * (C) Copyright 2020,2026 Hewlett Packard Enterprise Development LP
  * Copyright (C) 2007-2014 Silicon Graphics, Inc. All rights reserved.
  */
 
diff --git a/arch/x86/include/asm/uv/uv_mmrs.h b/arch/x86/include/asm/uv/uv_mmrs.h
index 7dd9e3766018..2d6e61f0a66d 100644
--- a/arch/x86/include/asm/uv/uv_mmrs.h
+++ b/arch/x86/include/asm/uv/uv_mmrs.h
@@ -5,7 +5,7 @@
  *
  * HPE UV MMR definitions
  *
- * (C) Copyright 2020 Hewlett Packard Enterprise Development LP
+ * (C) Copyright 2020,2026 Hewlett Packard Enterprise Development LP
  * Copyright (C) 2007-2016 Silicon Graphics, Inc. All rights reserved.
  */
 
diff --git a/arch/x86/kernel/apic/x2apic_uv_x.c b/arch/x86/kernel/apic/x2apic_uv_x.c
index 068c6b794cdd..dd108c62e387 100644
--- a/arch/x86/kernel/apic/x2apic_uv_x.c
+++ b/arch/x86/kernel/apic/x2apic_uv_x.c
@@ -5,7 +5,7 @@
  *
  * SGI UV APIC functions (note: not an Intel compatible APIC)
  *
- * (C) Copyright 2020 Hewlett Packard Enterprise Development LP
+ * (C) Copyright 2020,2026 Hewlett Packard Enterprise Development LP
  * Copyright (C) 2007-2014 Silicon Graphics, Inc. All rights reserved.
  */
 #include <linux/crash_dump.h>
diff --git a/arch/x86/platform/uv/bios_uv.c b/arch/x86/platform/uv/bios_uv.c
index ee952428becd..492747515822 100644
--- a/arch/x86/platform/uv/bios_uv.c
+++ b/arch/x86/platform/uv/bios_uv.c
@@ -2,7 +2,7 @@
 /*
  * BIOS run time interface routines.
  *
- * (C) Copyright 2020 Hewlett Packard Enterprise Development LP
+ * (C) Copyright 2020,2026 Hewlett Packard Enterprise Development LP
  * Copyright (C) 2007-2017 Silicon Graphics, Inc. All rights reserved.
  * Copyright (c) Russ Anderson <rja@sgi.com>
  */
diff --git a/drivers/platform/x86/uv_sysfs.c b/drivers/platform/x86/uv_sysfs.c
index 180daaf5b751..721c069351a9 100644
--- a/drivers/platform/x86/uv_sysfs.c
+++ b/drivers/platform/x86/uv_sysfs.c
@@ -2,7 +2,7 @@
 /*
  * This file supports the /sys/firmware/sgi_uv topology tree on HPE UV.
  *
- *  Copyright (c) 2020 Hewlett Packard Enterprise.  All Rights Reserved.
+ *  Copyright (c) 2020,2026 Hewlett Packard Enterprise.  All Rights Reserved.
  *  Copyright (c) Justin Ernst
  */
 
-- 
2.43.0

