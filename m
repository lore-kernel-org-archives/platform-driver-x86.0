Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653247;
	b=daYzq9QfD/uPM+BwcHey8bkfCvcXQhHut1HAYcvk99I/DCTcBTVnQCuov3LvJPbzOzvE
	 ag+/ii0ehYS59AVRvho89Qtq2h67ZqLyxbTycRvdxjeqQIXjSfeNPo4XArfhaEobOjS/K
	 Tou/vTwukIFlkzgrY1L0zrXkUGsdoZjRCvilWJnxu1gDmvd3ltH/iDKI+2n/bI/sGtUIw
	 Xv6PC+ghKB1jzHBZx71sURgMqwtPPptyopVFarvk6FU1piiemp0JLWzvgNc8gg4ORW0B6
	 b1/2HDViNRQVg5/nuJtYWfxZtBT3PUe9QPsfkwWqbo+b6bY1bFNF7ZfBqWoSuzQepUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653247;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ;
	bh=pMnuJRfI+if+CGRujyG9BGLsqUvyUxAIvhR39Y7YEcc=;
	b=NpWU2lJ7LWwVZGSdpnesa+O5Skm+7/Fsimx5wjGti/SETXuD4EFMvDnRFOlbsQoVXQNT
	 fGWuY/9LiE11lUHuggxk93cycv6+BgUOZiekyANO/8GWnH9cWQYEJtiZfNNuC5VOIpjuv
	 3segFxn2H9LcqNegzDoS7NY5wMsPhN8a4S3ER0ZkVIUjYU8F7PmIHi/04J2r7LfBox/XD
	 GolTIvdsuw4DwBuoxm/wKbrvJX5XJa/iGRbBvddeq5xWuuJDFQeW1qpzn/DLYGTaf1NFX
	 cEMWF9ceV7gMKBlxK8SdOUztmlk4oUYIKtlUZmrxcWTU9y89WunLcLhGBihENyBlTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=ZrACh8WW;
	arc=none smtp.remote-ip=57.103.89.136
Received: from outbound.ci.icloud.com (ci-2005a-snip4-5.eps.apple.com [57.103.89.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FF9606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=ZrACh8WW
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPS id E87511800764;
	Wed, 30 Dec 2026 17:54:02 +0000 (UTC)
X-ICL-RepId: 01a2c816-6dcd-7ae9-97e3-d3f40c1b5ada
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798653245; x=1830189245; bh=pMnuJRfI+if+CGRujyG9BGLsqUvyUxAIvhR39Y7YEcc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=ZrACh8WWbLMFhUX4SMlhA6XqGMJvl9gsP1bdZjok3LOrjwJyU2KVj3lAQdQJSrmpXSfzL8rt9ZgvDOZe3yrlXJ4HV/SFXHMNcw/moHhJlUiabUIqX5H2KpbIZB08P6LvwZqeiKJXdaiT4ndyZVglbjuRqCIWvLENx9Qi6YI3oc34c1Hjhk4hwD1FFLHNeEVptupwqUvU14ghORQ09kvCyLX0dGXYNNKfdbzahMi6jCMjjFqYaNdCTKKO8jiuxlgVxHZInJckDevA3T/7zsxUAstRlnzBQOjDPs9/1s2cRQT40mFbxiRi4Ldrm3GL4AUJAYi8uNv/DPhG15onBJzwlg==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-2 (Postfix) with ESMTPSA id CB707180076E;
	Wed, 30 Dec 2026 17:53:59 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 0/7] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 23:23:40 +0530
Message-ID: <20261230175347.19935-1-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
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
X-Proofpoint-ORIG-GUID: jN2fiZmoxzgw_n_2BoyWbZh9jviipp35
X-Proofpoint-GUID: jN2fiZmoxzgw_n_2BoyWbZh9jviipp35
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfX/Kzu1mNtpW04
 +lMRwXcmlTNzULr1PV6nFVm/0PdpLLIoYTMRO3gP/Eu0JAhTsB6QLEADaszlKGdzLj4GKIe515O
 af3iDafQfjCklqarw2UE7nqxxYzbQWVKXEng/V5/y7jB1ceLGklopd9zIf/GMdW0Xmrho8UJtMw
 SLZPyoq5OjQaHml/+LxADJdDyWJ1AYACjZlwAuEzlGCEJoBfscL6epVDs5CxMWQ+tT8G8eV5HlL
 BFqsvEvUK/m4P7mGcrryI0K15yPZZtr7o3N4SeUGSKgJy71XFUOg04AVbm20AYdzEs0zAWcos2H
 TlY07686SQeRylOdZs4VkE6Pzl/uQ4YWkIBXi0GJhtPpyoifYa13C8gut+49XA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2OSBTYWx0ZWRfXyHz6a0+J+pnW
 gjkxI8thoN+gaaIgT6u/VCgsBcPf2Eh49kVVHUn2heU+iLEx/ox51AooVchvwsbVpKNm3N/jQ0+
 iX9+PT0dEi7Ts0r17pk+iNFmhZqqZCI=
X-Authority-Info-Out: v=2.4 cv=F8TC5ahN c=1 sm=1 tr=0 ts=6b35453b
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22
 a=LsmjfFaKHZ60jPCTNvPr:22 a=wLjSDjfcUUSs_fZ_g2kA:9
X-JNJ: AAAAAAABh+2V66P02+gOfd5WOXYXrCHwcQuA0EwvLg/uO1Gyodn15saXN6EaDCBaIE6Z0p
 9H3fKbuMmM4bE385z5nLUCRiQWJmSsMkLK6cp5ZVd4/onv5Q+VRcErF1+uRGwd5pwucM3x
 RXRBhLEWmjODLr01cgBwvXrDvh85UcnZPOXCB0YOpXlPlBO0lN9XjLNVm0sD+uGT5uFnX6
 9gWDBozsbU9uFrWzmDt8eab7v5uvxm6k604f8L0bJir2xaPgL0Ph554+hjdeLTpMQjNmh6
 RIMAjpwRo4GkCoq57NrBMz1ejt5EnEfu49TuaJ2/CuHS8YhmJqHpp9ePLdP7qqNao78fPO
 I/PHpE+0u9omAf1eceGpNpzbUgaNDw2BcTfQ/f467g9o+aj0nHBYoDh9uOmByEwqtU8wuV
 WQW42xBU9YRovsh5sKeA2G8uZ2xiYgJGqx4vLfGJ9C0uvtuJM6DJpPxrLf0SXe41fisrZw
 tWi0z3P9JFVFz+TZdHDk6Dg9pFjcWujvC+sWYFk68ZNh3Lb0nfnBXpkxRPdSTJvFY6M9On
 hFS3jvIJ8aqhwokASnhEAqdAojDegzAhwlgcTv4xoypGfvSw+jTrbAzoO3+XBkjgSmlDxo
 i4xHqrTK08HoAVDT8eIHuMIor/ODdrmPiCT3Lohpt+nxSc9rdTXA2YteHeA/LSJVoRxYiq
 VfuDi6RiZe1PH/o5ir3bVFUL0uzsciw83QVKBLxPqY5RpKsYLm+zW/fkTNjqMPOWW+LEcT
 0vIbNcLJyYc+4txyjCm1eMmgOkOUpZvLXRiOBulI31+m65b/tvEZnDdie0Fr8N36XnFBZ9
 uv3Kn7ZRGChvx0yq7duHxDBZgonnwjW/u7rM0Vb19FQaE+BCM9vukzBYYD85BIbaMJFopA
 cAKqaZDMtpOydgfl0dxI/BcJ0EG7sfDXf6QJoaZFuTlfyPDVe7PR4KyZKlhzn2RrubQ1gB
 2aa/A5Ldeu0WJV9IZFohpxM6u3yypjdyxWFSGI/IgiOD4FISGGgUMUZNX7HcT3GXvcuiZ4
 iIp19kQrGVz1lsR4n+tajt+fMILh8p6wdXiLrJCZFJTX8WtVPYtvCsPtGPCJWiuwA509nj
 MQn4UubWZ/NLxXfg1IyT2GykT9hm5M48UiB5ZYX8TutI7wXnCJi7+i8bvd3q2LETOuwGGd
 l5+7yOYrC0b6f5IoYelsANfEODNo8wtXc7unN3nag0OiDYqAp/X6cni6bEv+OnIJKEw5LT
 o1IXBO7cMAMqCOYfBCaMrsWa/ugAoA9hEn1LZaU65rDq00YjjUWfxEU=

v10: Sashiko v9 Low findings fixed.

- 6/7: skip string conversion for a string in the PSWD_SIZE slot so
  -ENOMEM/-EINVAL cannot bypass the zero-encoding fallback and eloc
  alignment.
- 7/7: reset a stale non-ENOMEM ret before continuing ordered-list
  parsing so exit_list cannot return an old error and drop the attribute.

Nitya Naman (7):
  platform/x86: hp-bioscfg: Skip unparseable enumeration elements
  platform/x86: hp-bioscfg: Compare eloc in package string guards
  platform/x86: hp-bioscfg: Check element types in multi-element string
    fields
  platform/x86: hp-bioscfg: Fix integer VALUE string leak
  platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
  platform/x86: hp-bioscfg: Tolerate string in password size element
  platform/x86: hp-bioscfg: Propagate package attribute parsing errors

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 188 ++++++++++++++++--
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   4 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  66 +++---
 .../x86/hp/hp-bioscfg/int-attributes.c        |  29 ++-
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  49 +++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  90 +++++++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  28 +--
 7 files changed, 348 insertions(+), 106 deletions(-)

-- 
2.56.1

