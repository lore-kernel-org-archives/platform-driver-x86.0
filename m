Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.147.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454601;
	b=v8m18rzBxhAtY3cQRiBg3QDQO61RI5nGekLhGKdR4HkNZC81lL9aKQQltRO4v73oy4Cl
	 HfsssMj7yNR2t0uW1jx2aduJC1nmWPdLINmyiQ5OtxgBdqqAREUK6SIKU/lqUqXN9ySv0
	 Fht5+55x5DwccwJkqVTrMu/Qgg1NqGEJf1TQ2YAijH0+GKW5NPi9B6vMgAajWD9qkbV2+
	 BrggQacOJmSXfWxUMF7rb+fkIXi9W+OuLNJu47Ggj0ybFAz7c2ho7aWxKV1lLqbxoeRrg
	 lGoqI2JAauHjOoy5ucfgG5NoatugnfITyoVVZTr8C6b5fCLJAZD5TnUZSFRIfqBEKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T8hv9GL1R2ljEOwMNWNX1s6ykddgcy2HN0RCq03RzmA=;
	b=P+jKhaU0+ZNw4fhB4LQUJjdovkV7SVkll+BR39GpDTecHv8ttm/2UhHgmmLyJNAuIHkb
	 LKtdif+rUL8Q1BGqVqfSnUVTY1w3TjUNjlvaHwDrJTgXepiFi7HunFQ6/msZqzaUVa/Ng
	 9O/MsDanAGr+Hf0U+2c3A8Al+8Y2SVgpfscuBniK0N3qhwjs8eulsxtuak9olojI5xIQD
	 oc+0DCVbQd75+NzDn3PflVwpPJRyHxNqqm8ee0vhY1Uc5MJdvCQoAa8EmcGPOLQHTi1R3
	 6H1+LgD21gKexErP4wI51fzhyJr4H2kvnbCOjGI82olpbJcWueLpzR1ovySNLjXad6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=jta5TQbM;
	arc=none smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB77606A68B;
	Wed, 16 Dec 2026 20:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB77606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=jta5TQbM
Received: from pps.filterd (m0134421.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK9HUU1471780;
	Wed, 16 Dec 2026 20:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pps0720; bh=T8hv9GL1R2ljE
	OwMNWNX1s6ykddgcy2HN0RCq03RzmA=; b=jta5TQbMOPO6572exX+ALkMlrW6OF
	LY6gf3oacVwVo+jGSV8M/bNDodM7hJM2SVIyavMhJpBX0Kplm6AGESGNdchD13DK
	QAAeL0yibpJK/6LWv4aYirN8JJtq7nXwivnKYGl1emYODZUg0BdrU56tRKhvGrpr
	76KicoB6qXmNp1SN4Eu9wxZ8JtCQhAzO2xaN8VTEuav/0gK6fLMbq9zWWot2Gkpt
	nuJgc4uUaCtPbD5bzQrcgvVGWZ6NrEKDOy41slsj8hQUMqcAdmJLL8KhAk+uQC7J
	jLRtkwGBU/+mRiha/fuDUOCedCRcQ97dnXvJwbxGOuS7A9AHpAemcDj/g==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jkxdyb4ms-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 20:55:45 +0000 (GMT)
Received: from p1lg14885.dc01.its.hpecorp.net (unknown [10.119.18.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id 1B2CB800467;
	Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
Received: from owl.eag.rdlabs.hpecorp.net (unknown [16.231.227.36])
	by p1lg14885.dc01.its.hpecorp.net (Postfix) with ESMTP id 75574805E8E;
	Wed, 16 Dec 2026 20:55:42 +0000 (UTC)
Received: by owl.eag.rdlabs.hpecorp.net (Postfix, from userid 200934)
	id 7140627C05B; Wed, 16 Dec 2026 14:55:41 -0600 (CST)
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
Subject: [PATCH 01/21] x86/platform/uv: Fix uv_gpa_to_gnode() for UV5
Date: Wed, 16 Dec 2026 14:55:21 -0600
Message-ID: <20261216205541.11290-2-steve.wahl@hpe.com>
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
X-Authority-Analysis: v=2.4 cv=Dc6COftW c=1 sm=1 tr=0 ts=6b22fad1 cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22
 a=ay80y3fxfMS_JZZz1qJy:22 a=MvuuwTCpAAAA:8 a=hbiaTdEJ_9HE6emry4kA:9
 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: Fly2NGXdwD115Ugrm85UTKemrkFeNKhv
X-Proofpoint-ORIG-GUID: Fly2NGXdwD115Ugrm85UTKemrkFeNKhv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX3VEKN2KmxgaR
 bpULxuepvH65JZbbFXjhXKlZD9KzaGY9GGAB9SMR71KJH8emmnGk/0GodAgXLwj9EA5mlOfq+cB
 54Myj/tEaq5uUzyPDvtkglyLfrJYPTG21n1EMQN5po4TCf7Z6amMHc53o2WBbBRoIcJTiNqI8/3
 NVEnhbWmbIE3L0v31mOfUAQ2kue19s1DoXwkRUftB9S5z2pjhIIcM/+xT4Bom2h/qri5+tbSqd2
 6MDoMUTL68tir39oLZRRFvbAyGNeIspg3/NTyaBMv8qrvAhY9j24O4X3Wy5MH8fU5CFfbc8Bg3j
 pxkYU7VJeTvQMmY+jJYPjXI7KaC3FGaqjH58CWILFIPH7KXYkDJ3w9F0kq5aWZCc6CRXEAfkdl0
 KNYKOxoCdmkJExLQWjBy8XUCPj9IGw5YQcex1DY6fqU8d+BknH9pbN2T1oVkNsAKZEoWo7T1Gyb
 SN6uY4ye0SPXwIRc3hg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXxfa3sgXgy8Wu
 5sF75TQpbKkluesvKACC6ebJXySlNVhhPjGOMJ0KaI50lRhsySp1QdXMYU7L/dcbC/R3vqTQvzT
 B0dVWTGQhBPtCYKBcwsJGch3JNiO44A=
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 adultscore=0 phishscore=0 suspectscore=0
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

In calculating the gnode, the UV5 nasid doesn't have any router bits.
So the correct shift amount is not a hard coded 1, but the value
contained in uv_hub_info->nasid_shift.

The upcoming addition of dashboard register access to uv_sysfs will
use this, so it's important to have it right.

Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
---
 arch/x86/include/asm/uv/uv_hub.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/uv/uv_hub.h b/arch/x86/include/asm/uv/uv_hub.h
index ea877fd83114..da149dd1012f 100644
--- a/arch/x86/include/asm/uv/uv_hub.h
+++ b/arch/x86/include/asm/uv/uv_hub.h
@@ -489,7 +489,7 @@ static inline unsigned long uv_gpa_to_gnode(unsigned long gpa)
 	if (n_lshift)
 		return gpa >> n_lshift;
 
-	return uv_gam_range(gpa)->nasid >> 1;
+	return uv_gam_range(gpa)->nasid >> uv_hub_info->nasid_shift;
 }
 
 /* gpa -> pnode */
-- 
2.43.0

