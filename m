Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454605;
	b=f3woSQyk3/VI4yZhAZcQaYuj7AohniqlCh9CTqARfN8YGN2bXjTHuPCcaF7x8tE18F0F
	 q+mZc8Zkian5mVIP6b9N+M8lx8DfXI75AGhIVK4Xd0nX5GQkNt/CcU9UesazFx/WCWhFE
	 HoXaa4ufWm1Hx+9/GFDdLB4wc6Ej/Tmc0GYOFKxaqic0uIvsFxKJEv9fUQ3VuY72xshqY
	 WpGySaXNuT76xxUASlNvHeZyxaoWLd4ut8aJPeBMIqKhZHXDEQUiw2fhhvHYmRt8RGYiY
	 qfLTk5j95vRs30+AzP+K0O5O2mCicXX2Ei08VWN/k+Rdq7RYLVe1fl8/gOG9yrJDVjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454605;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sq5zsv8C9zdl5tL6+FzsdX2/yF6Qq8cNWSTacPz44UU=;
	b=vjqEYVGk9aqq/ns8NossUlo2mB7SOWkVGmbARkFY7e5TjRqcPNxC00gOfk3bPogB1zRN
	 tg2tIRvMtyfDWwevU9/iFqr+AbLhPFBoRGDGie6LlXDJXsDNe2oRBj62a+u/Osupy1sC/
	 h7IPWpRbbW1KCwnVlVXzbFsaZes7Ow+BOHzNsvMWrAyvvgJ6drA1yYgEvWu+2pjI+Gjs+
	 DLwLayCIQyGs1UY4LoVHKZqODtxZtXjNdOFzruP6VZ6h2oWslBBXH3kZwcx7jdmn1t1ds
	 a1R8MWgmzHQGfnVzHqBT/WokFjrBbdpv08u28LreGlGwfpuxMWuhDb5l90Wui+NrLrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=HIFMw7IU;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5076260A2602;
	Wed, 16 Dec 2026 20:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5076260A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=HIFMw7IU
Received: from pps.filterd (m0134420.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGKVtaB1525083;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=sq5zsv8C9zdl5
	tL6+FzsdX2/yF6Qq8cNWSTacPz44UU=; b=HIFMw7IUkVwtz0XvZ+m/P9AqKjUX5
	qoRBZGIUv6oUOa5+qxyhzXVefCF0+3EV37mAdtP4+BUu9HRgQ3sqpbYa31fx4w34
	JjzfQCDbKLSyYykWe9XdjxuekcZkdlv58AgS6EJ1p3Bk95eG89h152FXfrBgKKgt
	G64DybQ+TMEp/ikqquaJhseEW46i53/kqAygt0WvguMz4M5jJ0E7t8lMsYbE9QYe
	mj62Fx/fGMv/cM190W7W0nHm1RhE9xz5+Gc7OX8u2W+IeHXV+DBOU1MkQmK9DNA/
	IO1MTKH406SO3xLSHul42fWpsJDrYsL3NnqWTnCWiL6Rdn1aYX4DM6jlw==
Received: from p1lg14881.it.hpe.com (p1lg14881.it.hpe.com [16.230.97.202])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jkwtxupj5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:46 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14881.it.hpe.com (Postfix) with ESMTPS id 0A207805E97;
	Wed, 16 Dec 2026 20:55:46 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id A445C800E8A;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 7C04B27C06C; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 18/21] x86/platform/uv: Drop now-unnecessary includes from uv_hub.h
Date: Wed, 16 Dec 2026 14:55:38 -0600
Message-ID: <20261216205541.11290-19-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: zPdo_eoCOwgeqzTH6mC0xUPfOCEXCpM4
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b22fad2 cx=c_pps
 a=FAnPgvRYq/vnBSvlTDCQOQ==:117 a=FAnPgvRYq/vnBSvlTDCQOQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=RtSn8ETxjE2H05FtM2s8:22 a=MvuuwTCpAAAA:8 a=jrrEgDnDrPH3FouBlnMA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX80aDbHphtwtZ
 X8vL3tfl0qtQIa404H+oruAYHXk83ima5OWvVvqD0pvT2IzXCcVZlJNOJjnvaTLQtjaxHGKCPKR
 KUjP5+Hw1vIsHw82pbdRwlV+a3uUmVOcuH+obzn1SavNLBw9BtnC7ENdFrzmqUxhIAS5jyhT1Wq
 KK7Rk+9Oo9Na/PWafAGWYm7o2diBREQLDBPZXc211iNXKhaTrHinCMuPXmDNajjDV7dw91TJU36
 DAL0USq0EwzjKNJ6IXGA2qWhcyJB66aE5iEZgrckbU4JF9JtgejBEem2HiboYDhwKI5akLZd8Gu
 U1U64qF0D055AZSfFRwaZDHo58xgbsLENV2+o4tliq6RDAPqRJ50mQ9ckhp1HXEhelrnQcOdrqb
 hATw92wyDacWnfj/Ztm1Y3gFdGC/gHD2f/I6AmaJxQM69zi25nxoDcHdR9QB+RlV+N3Tpe9blyR
 TPgkdsBWGKmImybeqcA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXxvKhE2dikW+q
 ycEHppNRJ57fNNS59QjUJ9m6avt8GTAPBPJr8CiXztp9D/farN6CRpmJ+KHSQZjK+OYPWshuc0N
 y0jqJJhzYGxLafT3538agncmo+ABchQ=
X-Proofpoint-GUID: zPdo_eoCOwgeqzTH6mC0xUPfOCEXCpM4
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1011 bulkscore=0 spamscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160083

Three of uv_hub.h's includes have outlived whatever needed them:

  - <asm/irq_vectors.h> and <asm/io_apic.h> were added for NMI_VECTOR and
    dest_Fixed/dest_NMI by commit 02dd0a0613e0 ("x86, UV: Set
    DELIVERY_MODE=4 for vector=NMI_VECTOR in uv_hub_send_ipi()").
    uv_hub_send_ipi() itself was folded away by commit 8e7755458025
    ("x86/platform/uv: Simplify uv_send_IPI_one()") and nothing in the
    header has used those symbols since.

  - <linux/timer.h> was added by commit c08b6acc9b99 ("x86, uv: fix compile
    error in uv_hub.h") to paper over UV drivers that used timers without
    including linux/timer.h themselves.  The header has no timer of its
    own any more either, now that the SCIR heartbeat state is gone.

All six files that include uv_hub.h still build.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 60608aa4aabd..5a9fd27faeb8 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -15,7 +15,6 @@
 #ifdef CONFIG_X86_64
 #include <linux/numa.h>
 #include <linux/percpu.h>
-#include <linux/timer.h>
 #include <linux/io.h>
 #include <linux/topology.h>
 #include <asm/types.h>
@@ -23,8 +22,6 @@
 #include <asm/uv/uv.h>
 #include <asm/uv/uv_mmrs.h>
 #include <asm/uv/bios.h>
-#include <asm/irq_vectors.h>
-#include <asm/io_apic.h>
 
 
 /*
-- 
2.43.0

