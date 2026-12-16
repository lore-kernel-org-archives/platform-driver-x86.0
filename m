Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454602;
	b=VB3Mxoewli0h5xKPSowmKrX6/nGogBBU3iYoam9hRaJEdNUusDrPxrht7McolvNc942s
	 TRcYifndvS80HV6TSqqL7VqEE0UOMv/tYpoq8nLfv6ftH/IDse9q5ipBj8yIz3uqxsRdz
	 53FFIcLWf4ah+OnpQq/w5a4mLk4aDU06d0Utl+8oRjAxtBLumD4MGlL+2e1/5c+asqIHR
	 7Y6BOo+iFcDbBTiq6BpyEAOC8JL8xkUD4B7hbI5tPtQvigelI2GDCZmwzJq+2VFK1+/JI
	 lgc4M6ZUQh7ULyWj8ghSpcVsLRUUBGdVYpkMPxwawfFg+hWI3rrA/cdOM4gNoXPXv2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gkwrnbe/vEuDSWkX63TUOXYmd3p1hoVMoN6McQ7KWNI=;
	b=KxL5OdyIMYjkDaq/8PJDm6bkwVzGc3vXKF7uYEi3FCJvcrxkpESyi9ztCd74SHTGF0yo
	 70qcbYeJ4Vea0v+LII6VA39Wu0JQMtaPxPS7H3t3Ygj3+Bwz4exblJALWgPl0pY82ijv7
	 0TT80qoHR6/9SSSGPxG4e0rpfxb3885YzjepSd48MNhHAJbrdV7p1iX1dkOEuz/no3B1I
	 WKloMPqxjFetd4x9in6Y/K0ntGrUmGUDMFSLZHHUYq4FKG9UbPezLlKOb8g+VU9MbDN72
	 1fIw7Q9tqXDjzcSZqVldNQISusohA5dHS4QyrbfIru8IIPixE/mA+FUz8XtzhwNXbMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=pnYgsDlv;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E680606A683;
	Wed, 16 Dec 2026 20:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E680606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=pnYgsDlv
Received: from pps.filterd (m0134422.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGKCOaK2876398;
	Wed, 16 Dec 2026 20:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=gkwrnbe/vEuDS
	WkX63TUOXYmd3p1hoVMoN6McQ7KWNI=; b=pnYgsDlvTjj88QTsXOgPwEIktazo3
	7M/sLWj5QwzbbeHwOl2XpUUOxkuyNS9j6jHkXzWtjjRDmBjatkNKKHxICXQjSduP
	tWi7mp9ojpn0ecbmTqq5EGgTEeNYmMrn7kIHyQcsukESnyhBXiAwF+UeyEnmP4mJ
	0/Qj8CJivoaEafZquXXg9g3GVHt1sgOuowg2zz2g16TzsmahojMwgGdPR+X3h+5i
	98Spps6il/eEqa4PcZPlj7Jk9Nk/luSeZ7v98r5Q0zVvjS6+1YxIcwbkVdWStZgc
	hr7VcMKRfTjv2Hh97msWa7BUBYmTaA85V57ANgEQfaymDNlQcQB8frVXQ==
Received: from p1lg14881.it.hpe.com (p1lg14881.it.hpe.com [16.230.97.202])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jm1fs8ggd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14881.it.hpe.com (Postfix) with ESMTPS id 169BD805EA3;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id C774780A824;
	Wed, 16 Dec 2026 20:55:44 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id E1C8327C062; Wed, 16 Dec 2026 14:55:41 -0600 (CST)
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
Subject: [PATCH 08/21] x86/platform/uv: Remove the unused GPA conversion helpers
Date: Wed, 16 Dec 2026 14:55:28 -0600
Message-ID: <20261216205541.11290-9-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: YgLDr7xy9x2VTy5McfAwy8b2RvKj7_GJ
X-Authority-Analysis: v=2.4 cv=JdkpPkKV c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=FAnPgvRYq/vnBSvlTDCQOQ==:117 a=FAnPgvRYq/vnBSvlTDCQOQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=ModqzXLkJJ0tFyq98apW:22 a=MvuuwTCpAAAA:8 a=lYOFtf_nkNG2lCpIqpUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX4JTP5y7MM9d0
 rULOpZModlxWF39uxjJbLRIJOMM7loPzbcNcTQh/c1F12ex8rsUg7w5kHH1Kb6iB6UK0mGThKOh
 DRtsEf7ecRSPr7hbg7sN3CcM2UPf5AM=
X-Proofpoint-GUID: YgLDr7xy9x2VTy5McfAwy8b2RvKj7_GJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXzf12gNlToLJJ
 SuX3GvPPByK/37LsXWqjp40V/zCMtE0++LQNMcd27GNc25RwvSchEEFRNsHEjuxXo0XgoHdAzKC
 tXcdcHtGdJZ5jmTHZC2QWxITehORla+8ZZBYxXk9UuOMJdWnoa75TPfifZrrE1/Hv0Dc7vBGpRw
 tgqGc8RGkXoEHCEfWG8zhWQz0r/Bi5SAlpBX2yZskZ2zJ+5yeerMMyT3szxuCF0ntrAjCEFem+o
 TxjqWXB6vocmjoZMnEMP8aBHNB/EsObX0CcIcvksxoJMULAvuhdhp4mpiDK91IXcsHJL9VFnVxh
 /umtnKJG+BkdXeSROSN0CX40XVcdQPdRRmf4R/wmGw7cyKQaA7bP+W+Qp/+lmrZp9fyaRAJnx43
 /ALMq2h33GeKYqEZqvNn63nfDRh8cDDln/+FwcvTEX4OPAH7MsSI4GyZ2z6vYzW4SnEUHKJiw77
 j6K6kMCGHFii/n1+qOA==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

A UV "global physical address" is a socket physical address with the owning
node's NASID bits pasted on top, so that the GRU could reach memory on
another blade over NumaLink.  <asm/uv/uv_hub.h> carries a full set of
inline helpers to convert in both directions:

  uv_gpa(), uv_gpa_nasid(), uv_soc_phys_ram_to_gpa(),
  uv_soc_phys_ram_to_nasid(), uv_gpa_to_soc_phys_ram(), uv_gpa_to_gnode(),
  uv_gpa_to_pnode(), uv_gpa_to_offset(), uv_gpa_in_mmr_space(),
  uv_gpa_shift(), uv_pnode_offset_to_vaddr()

plus uv_gam_range()/uv_gam_range_base() which walk the GAM range table to
find the node owning an address.

The GRU driver and the XP/XPC/XPNET stack on top of it were the main users:

  commit dbf69afe320e ("misc: sgi-xp: Remove SGI XP drivers")
  commit 85de4712bccf ("misc: sgi-gru: Remove SGI GRU driver")

The only remaining use of a GPA is in accessing the dashboard
registers from uv_sysfs.

Remove other gpa code that is no longer used: uv_gpa_shift(),
uv_gpa_nasid(), uv_gpa_in_mmr_space(), uv_gpa_to_pnode(), and
uv_pnode_offset_to_vaddr().

The GAM range table itself stays: x2apic_uv_x.c still parses it out of the
UV systab to work out the NASID/PNODE layout, so struct uv_gam_range_s,
uv_hub_info->gr_table and UV_GAM_RANGE_SHFT all keep their users.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h | 54 --------------------------------
 1 file changed, 54 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index da149dd1012f..935d9dfc8b3d 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -373,20 +373,6 @@ union uvh_apicid {
 #define for_each_possible_blade(bid)		\
 	for ((bid) = 0; (bid) < uv_num_possible_blades(); (bid)++)
 
-/*
- * Macros for converting between kernel virtual addresses, socket local physical
- * addresses, and UV global physical addresses.
- *	Note: use the standard __pa() & __va() macros for converting
- *	      between socket virtual and socket physical addresses.
- */
-
-/* global bits offset - number of local address bits in gpa for this UV arch */
-static inline unsigned int uv_gpa_shift(void)
-{
-	return uv_hub_info->gpa_shift;
-}
-#define	_uv_gpa_shift
-
 /* Find node that has the address range that contains global address  */
 static inline struct uv_gam_range_s *uv_gam_range(unsigned long pa)
 {
@@ -421,13 +407,6 @@ static inline unsigned long uv_soc_phys_ram_to_nasid(unsigned long paddr)
 {
 	return uv_gam_range(paddr)->nasid;
 }
-#define	_uv_soc_phys_ram_to_nasid
-
-/* socket virtual --> UV global NASID (UV4+) */
-static inline unsigned long uv_gpa_nasid(void *v)
-{
-	return uv_soc_phys_ram_to_nasid(__pa(v));
-}
 
 /* socket phys RAM --> UV global physical address */
 static inline unsigned long uv_soc_phys_ram_to_gpa(unsigned long paddr)
@@ -456,13 +435,6 @@ static inline unsigned long uv_gpa(void *v)
 	return uv_soc_phys_ram_to_gpa(__pa(v));
 }
 
-/* Top two bits indicate the requested address is in MMR space.  */
-static inline int
-uv_gpa_in_mmr_space(unsigned long gpa)
-{
-	return (gpa >> 62) == 0x3UL;
-}
-
 /* UV global physical address --> socket phys RAM */
 static inline unsigned long uv_gpa_to_soc_phys_ram(unsigned long gpa)
 {
@@ -492,12 +464,6 @@ static inline unsigned long uv_gpa_to_gnode(unsigned long gpa)
 	return uv_gam_range(gpa)->nasid >> uv_hub_info->nasid_shift;
 }
 
-/* gpa -> pnode */
-static inline int uv_gpa_to_pnode(unsigned long gpa)
-{
-	return uv_gpa_to_gnode(gpa) & uv_hub_info->pnode_mask;
-}
-
 /* gpa -> node offset */
 static inline unsigned long uv_gpa_to_offset(unsigned long gpa)
 {
@@ -527,26 +493,6 @@ static inline int uv_pnode_to_socket(int pnode)
 	return p2s ? p2s[pnode - uv_hub_info->min_pnode] : pnode;
 }
 
-/* pnode, offset --> socket virtual */
-static inline void *uv_pnode_offset_to_vaddr(int pnode, unsigned long offset)
-{
-	unsigned int m_val = uv_hub_info->m_val;
-	unsigned long base;
-	unsigned short sockid;
-
-	if (m_val)
-		return __va(((unsigned long)pnode << m_val) | offset);
-
-	sockid = uv_pnode_to_socket(pnode);
-
-	/* limit address of previous socket is our base, except node 0 is 0 */
-	if (sockid == 0)
-		return __va((unsigned long)offset);
-
-	base = (unsigned long)(uv_hub_info->gr_table[sockid - 1].limit);
-	return __va(base << UV_GAM_RANGE_SHFT | offset);
-}
-
 /* Extract/Convert a PNODE from an APICID (full apicid, not processor subset) */
 static inline int uv_apicid_to_pnode(int apicid)
 {
-- 
2.43.0

