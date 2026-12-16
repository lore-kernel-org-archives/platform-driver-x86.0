Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454607;
	b=TY2WZ0NQcia2SQFjpZ4qPjNXEe/gLnk8eOgl/U71QWIbXHrHz9kEuPV2WCNMtYD3pM+J
	 tfhUpahsA6lBGhVo/8KNrGSx0++Isb9w0nLaLV12GyHxey/vrm6u1GdMAFcjPgQKrnIDK
	 GR5RUlrORvYW4nl8nGLNVdKgfXULRRFX+hfjj5MFnLK5U6MynADc65N/eNlWvvomf8nZv
	 t6FMzeClxXQ7YHJqX/JqBKf9rzRPZqrkg2zWtwGDjX7yZsA20Jkie/tQdz3H0YNPD8DRQ
	 PNioY9Qi74lE0/TOha5qmyTyyBuSEs85bMMtcMc/1ZjWMvoYosDRpF4A7XB9zCQt2Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rPCKDH+M3GrJbYJ4ytcBgdNF5MviM35PDS+HnZjkeF0=;
	b=yrSAsTiCbBOBKjxfpBnDnb3GozpSu9sy3Bq1R4MBMmaT75j04WpGIdhtgrf56kKX2t+3
	 8ecdCbKfNHGADLsGEDjB7NoGzbkY3g6tehCEj1gFHL/8PBXqdtS6tCSAWDoH87TUW+6oR
	 KmUK5S3MACf9m+PPsI/c3cKl2dCaYTgW55ohz+p/DJslPqhY1X2Lp25gyQ6gxyk9S81Fv
	 eJ4ao+3rDKHEfuihJfmsOEsn/jLM3KhJopbLMNv8TBfAX0EivMd1MGWd/EcM3JFNiMgdO
	 IkmmRwbbamVZtYgiV9uUg5ZSwfx75xvWQ2LilbcJwaOs2D0DtJC3TCQGE0kRGULQzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=Loef84cy;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CD1606A6A9;
	Wed, 16 Dec 2026 20:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CD1606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=Loef84cy
Received: from pps.filterd (m0150242.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK9GKP3887495;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=rPCKDH+M3GrJb
	YJ4ytcBgdNF5MviM35PDS+HnZjkeF0=; b=Loef84cysVKre3PNakfsSx0ja7fU9
	oOd1gzC/sjd/Ah7lz8bbotq1faM3rqmM1vG9YUD/UuaoMuNSd1eesPwNq5YSlG/j
	XaqcEDiN1hk18NVCFqwZWA9JLV5OWqLtAT4S5lgUeF9ZQ/X0qAYDd+HWBkWVyS0b
	BOCsFoFl5Edqn1Ds/M0WABBOmOtNa1YlwxU71b6q7f1TNgeMrR7eUi87Z3JG/80Y
	FbyT5GUZKi5lxgN8kJ5kYN8VQLqjqS5vob1VlL3Hpr1FGyrcLbLVhblpgqhn0VSw
	Is0ulqcUhfbTD5ty589eT0P01x7FS2KhLDJKsKY1J9iUH2RYcn3pi9Mjw==
Received: from p1lg14881.it.hpe.com (p1lg14881.it.hpe.com [16.230.97.202])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jkwybuh91-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14885.dc01.its.hpecorp.net (unknown [10.119.18.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14881.it.hpe.com (Postfix) with ESMTPS id 7D136805EA7;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.36])
	by p1lg14885.dc01.its.hpecorp.net (Postfix) with ESMTP id C30EC80037B;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id EB8E327C063; Wed, 16 Dec 2026 14:55:41 -0600 (CST)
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
Subject: [PATCH 09/21] x86/platform/uv: Remove leftover SCIR definitions
Date: Wed, 16 Dec 2026 14:55:29 -0600
Message-ID: <20261216205541.11290-10-steve.wahl@hpe.com>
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
X-Proofpoint-GUID: WlxNh-e8EYzDAYZL5q8FsOxh6-UJBLyw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXxBUJV5AIP/og
 P/EQSWG4hVKY0ypgytP5AVDET0S1Ga2OBCEELNGmOKQyk0zKHPxeIhh/ZZCcYfaE7PTTs28tbIq
 pWhT2a8hBVKJvbX6bb8EJc55QrseAEw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX1Sl2hKA9P9C7
 Bz/gdUBOyu7S8h9byowibM7ewTYOCuWPvpo4l/qipqu2qn6wPvEM73ouCnB5doSNgCx2/ojRnSc
 fh77xktLv2Zc7Rfhty16CuYsMpmrbPFwbaTqVdcdQBSndFOnMg4+ckEaGE9ZKaihv2YqOewX46w
 dDDMEAAPcIf3X/dcybnH9FYk0NbYJj1Wh5tWXz+3gr7xpQZYj908aTm4UhAJs8DLptzwRqvLk27
 cwF8FS/5t9gE7A4F7gTtvWWwduhbnoLwRxPOLJ/tklMYoDQBAGK3ExLqWQvZ3XKOZ3pfbVnfbUv
 ILe3lgJ2Dyf8pHrYs4aPdEOHmE9FmdCCs2KVe03ayLgA4jA4uWLEAKj1n2J6obU0gEX6PAGOl7h
 oviKITxQl4mHon7B3eEdrWckdIAY257G5n1Gj2E/+KBCQ1UPAKWdmRUh7PRUu1EmejgY0SCPoPB
 sPqtR+TUFNOqVtiXeIw==
X-Authority-Analysis: v=2.4 cv=aLplOr9m c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=FAnPgvRYq/vnBSvlTDCQOQ==:117 a=FAnPgvRYq/vnBSvlTDCQOQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=J0OTuHAx6l5K1fCpvPfz:22 a=MvuuwTCpAAAA:8 a=Ibi1mUd_AlRs7rLwDCoA:9
X-Proofpoint-ORIG-GUID: WlxNh-e8EYzDAYZL5q8FsOxh6-UJBLyw
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 adultscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

The System Controller Interface Registers were a per-cpu byte window
at the top of the UV local MMR space that the kernel used to poke with
a heartbeat and an idle/busy indicator so the system controller could
watch the OS. The kernel side of that went away five years ago in

  commit c4d98077443a ("x86/platform/uv: Remove SCIR MMR references for UV systems")

but the register layout defines - SCIR_WINDOW_COUNT,
SCIR_LOCAL_MMR_BASE, SCIR_CPU_HEARTBEAT, SCIR_CPU_ACTIVITY,
SCIR_CPU_HB_INTERVAL - and the LOCAL_BUS_BASE/LOCAL_BUS_SIZE pair they
were built from stayed behind.  Nothing references them.

The byte-wide local MMR accessors uv_read_local_mmr8() and
uv_write_local_mmr8() existed for the same purpose and have had no
callers since either; the SCIR window was the only sub-word thing in
local MMR space.

Remove all of it.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h | 34 --------------------------------
 1 file changed, 34 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index 935d9dfc8b3d..9f9d8683f9d1 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -345,30 +345,6 @@ union uvh_apicid {
 #define UVH_APICID		0x002D0E00L
 #define UV_APIC_PNODE_SHIFT	6
 
-/* Local Bus from cpu's perspective */
-#define LOCAL_BUS_BASE		0x1c00000
-#define LOCAL_BUS_SIZE		(4 * 1024 * 1024)
-
-/*
- * System Controller Interface Reg
- *
- * Note there are NO leds on a UV system.  This register is only
- * used by the system controller to monitor system-wide operation.
- * There are 64 regs per node.  With Nehalem cpus (2 cores per node,
- * 8 cpus per core, 2 threads per cpu) there are 32 cpu threads on
- * a node.
- *
- * The window is located at top of ACPI MMR space
- */
-#define SCIR_WINDOW_COUNT	64
-#define SCIR_LOCAL_MMR_BASE	(LOCAL_BUS_BASE + \
-				 LOCAL_BUS_SIZE - \
-				 SCIR_WINDOW_COUNT)
-
-#define SCIR_CPU_HEARTBEAT	0x01	/* timer interrupt */
-#define SCIR_CPU_ACTIVITY	0x02	/* not idle */
-#define SCIR_CPU_HB_INTERVAL	(HZ)	/* once per second */
-
 /* Loop through all installed blades */
 #define for_each_possible_blade(bid)		\
 	for ((bid) = 0; (bid) < uv_num_possible_blades(); (bid)++)
@@ -571,16 +547,6 @@ static inline void uv_write_local_mmr(unsigned long offset, unsigned long val)
 	writeq(val, uv_local_mmr_address(offset));
 }
 
-static inline unsigned char uv_read_local_mmr8(unsigned long offset)
-{
-	return readb(uv_local_mmr_address(offset));
-}
-
-static inline void uv_write_local_mmr8(unsigned long offset, unsigned char val)
-{
-	writeb(val, uv_local_mmr_address(offset));
-}
-
 /* Blade-local cpu number of current cpu. Numbered 0 .. <# cpus on the blade> */
 static inline int uv_blade_processor_id(void)
 {
-- 
2.43.0

