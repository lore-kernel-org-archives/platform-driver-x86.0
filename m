Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454606;
	b=QrOuAcnocQg1MsWhrn+2x8pctoDTRV8DLuE24wDmElvvbOy5AFPxWw5md5fgUyrSoKgg
	 Q5LMmr4wkv67qpbfFDPT0dYzne3Zd2kRtFfYb3w6CAcBoKHRVBKV5dZAw9mtZIqELqRVN
	 IsXf5C3OrnmPRJfyAVSGjSv1dGONP9KHE1WqlAnznNySKBykSGcmkD50wjFXjZN/F6eDy
	 DoT1uDe9N3VfkPIr9Yp/fOxaK85Q/hYJOaUhnbyaLEuG0uEOlicy0CSZGYYVlxrM9y/yf
	 8qsnJY4OErEiWg0SmLtF4BXDdidcyx0diBvvzpXVqvknT3KUT/58IQ5AHjnvHc5+Q5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H2qw99lMqMX1Y/n2Xj+DzVTuSj6mA+EZ9kRa5ZbxGN8=;
	b=N1wNP9YPKmPdGTwQ31IY37PHmRlOGGmffklwtI/a2H4BmvL4C0oHZipaLdaNGa8FblCQ
	 /Isg1M+rGUgiemRioqH4auDyHbfV64v8eHPXfHQJuZehEbkcLNLQybzyTfNsavx2452II
	 OWDX1Jgmjhrc/IhZHiNQoodU7fdAThnzSrjjLhEOR41XSR4QxiDa1KgpyfoIekWgfvkkN
	 Ri4trZuhajPQAFJiwMJ83jYQtH5kI7dLHwo8gmEuh0qiTi/Y+BkiU30iCB4fAgm2cYQDs
	 1caJcYiNpaN/1+vxSedTl1QT1yU3zjpfMhzloW0qqIBYOBECL2XAw2/gXm+YYaRRmWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=oV4nwjvk;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3D0606A687;
	Wed, 16 Dec 2026 20:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF3D0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=oV4nwjvk
Received: from pps.filterd (m0134420.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK8lOq1468502;
	Wed, 16 Dec 2026 20:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=H2qw99lMqMX1Y
	/n2Xj+DzVTuSj6mA+EZ9kRa5ZbxGN8=; b=oV4nwjvkRxFW45ql3aoKNX5W95Ye9
	wnofCo5mVOBBXYHlnn0vuqaQudJ75zwdxLIwiO78wxVpIxV3DZ+B0MxomehRRBiJ
	7Fcj0nro7Pted0Bi4yw7MsjOpfs0JL+gJ+qkPoI/Xsjxeim2ywfzI8wQUHeE3Vyj
	+TbTM/yVUh3XrCa3kzQOrqKm3RWNhAmp3vSgK7ERaKA0UtHoa1NVGfHZT6aAKFaa
	gPkbC4BBbPw1gpeynIagfnAwJU0m/hxtofHFMD5kbLojNTUMxglTcI1g0vmsNcLC
	R7ZXle4pdYiBWwBHWnulEcOtZmieCOgjdChxOtlwKxBMGBR8hl8v2b9Vw==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jkwtxupj4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:46 +0000 (GMT)
Received: from p1lg14886.dc01.its.hpecorp.net (unknown [10.119.18.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id 0382913142;
	Wed, 16 Dec 2026 20:55:46 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.39])
	by p1lg14886.dc01.its.hpecorp.net (Postfix) with ESMTP id A359D80162A;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 8501327C06D; Wed, 16 Dec 2026 14:55:42 -0600 (CST)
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
Subject: [PATCH 19/21] x86/platform/uv: Remove unused GEO_MAX_LEN
Date: Wed, 16 Dec 2026 14:55:39 -0600
Message-ID: <20261216205541.11290-20-steve.wahl@hpe.com>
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
X-Proofpoint-ORIG-GUID: BLUTbCD_FLc2lDZu1FFQM6NmhyIhX1Lt
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b22fad2 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=RtSn8ETxjE2H05FtM2s8:22 a=MvuuwTCpAAAA:8 a=k9uP02TtcqP8CXBqVNwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX51AA8PVCZwTo
 LSAbK7JX19/4+YYpal7QSb2kmDlxJLk4eEYo9lDWT9qdu25kLH2g5dfY5/d2uhr8oeiW0u9lnVL
 fw8/Y+hRDzdwkhMfhc19IrxzmQgjbpixbdCBiI5mwJwziAfiwuN0gjx/VGVU9K/9vJkAj6GtdLd
 YlTRNYHL1TdYqcLUT/a4eh5H4qm31L6GCW3Jr9fTbaxOJXbkwYlYP/O3ruo6oT3UaQwwlHyi650
 M1QPb0VYLlpH8AGm+JffIJLNwbVe/BdU9t3Kk4oe16GWdN5MtREu/bN17poWGpzbkA6imQxFZ12
 e180+oVvMTe8yidLsUJao4GalLcQGC2sryqCn2myE29nHRlCkl8w2tvWYzMv6u86RkwBThllGCK
 yhpJwCXQYsNhKz4BXtUkW975AXNXYaxs7VdvU6mrjCL0WeeF4pCvGl3x3YIFtOZ8tT/+6QPI28O
 Xe8JAQB5HtxfJ9E32Lw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXzLxYmihHI19B
 GOzpjEtF+j1IoUmDoKAWwdg48OktCy/qz904x2Y7hF/zPlKuGnTPQPq9asEHOL13iEzSR+avPb0
 okHRRm0PYSzMFilTQq4oAVCKgy2laVI=
X-Proofpoint-GUID: BLUTbCD_FLc2lDZu1FFQM6NmhyIhX1Lt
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

GEO_MAX_LEN was the size of the buffer needed to format a geoid_u into a
human readable location string.  No such formatting code has existed in the
tree since the ia64 sn2 platform was removed, and the x86 uv_sysfs driver
builds its location strings from geo_rack()/geo_slot()/geo_blade() without
needing a fixed bound.

The GEO_TYPE_* values and the geoid_u substructures are left alone: they
describe the layout the UV BIOS fills in via uv_bios_get_geoinfo(), so they
are an interface description rather than dead code.

No functional change intended.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_geo.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/x86/include/asm/uv/uv_geo.h b/arch/x86/include/asm/uv/uv_geo.h
index 027a9258dbca..6c00c69b0603 100644
--- a/arch/x86/include/asm/uv/uv_geo.h
+++ b/arch/x86/include/asm/uv/uv_geo.h
@@ -70,8 +70,6 @@ union geoid_u {
 
 /* Defined constants */
 
-#define GEO_MAX_LEN	48
-
 #define GEO_TYPE_INVALID	0
 #define GEO_TYPE_MODULE		1
 #define GEO_TYPE_NODE		2
-- 
2.43.0

