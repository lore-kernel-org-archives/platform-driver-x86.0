Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636062;
	b=pFARitjKG2qWMM2JHew/7NbYQOWCX0Mcb0DbjP1oAWsinMCa3l3AmKDZLI4oXEqZEE1w
	 0iUbFuo0m4klOsR8jdK2VOGWgdFxqqKPKBvxhs1UDBnd4FxdUJbOMnTf8+bZH+Iyprcg+
	 t7GaKqZ4SVZD4NCIx4vjjGADzz26lrPWSppQfxjVc88p6+AHOwJET2croBwbGkXk50qin
	 Kr/246o5mX6Xb056g20qs16TEznzpsStNzrbFM7ATywbucRqbs1nekpahemVFKP+AuR0z
	 9aKtrW9xvC7iOUjmkVXIh0wYD3Hpz4Y2xXMQFMKhOnqOG5MJjXFJDnhtlgpHY9hDYeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636062;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=IHGdfGb+oyYATydkMmAx+if+uluVTTMydvMVOg9dI4Y=;
	b=XmUZg55zYEDR/4tLYgCw4w5PuXA/9vszUZLmya8ZBlU64qIHDnM2AB+3t65F34oVJDeL
	 QoxrpXrsoatRstk3Ybkrns+xTsFftxBxrdGpm9qhsLFj/kOoRSLZhhUGdp0ZtE1oWkN5Q
	 F/sq9a/TGiJykDkwgEK1mIx4T68myd/vN7i3c4uyulHo1C6gSNCr4Ds/wB8Udf8ijPnq7
	 YAjXII99CCXsP0PA89sj5/agnl4A3Mxq/zkbNQCiw0Per609F/Xg3AB3DA9+Uq2tPbXzD
	 vhXcrKZzSzGAA6DkmTMSNg3fM5IFKrHZw9aaHZeGc3zkXtUP0Nc17/e0A61pB3nNeGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=Yw5kZdER;
	arc=none smtp.remote-ip=57.103.77.201
Received: from outbound.st.icloud.com (st-2003e-snip4-11.eps.apple.com [57.103.77.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A99E606A335
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 13:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A99E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=Yw5kZdER
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPS id F3ADD18002BB;
	Wed, 30 Dec 2026 13:07:39 +0000 (UTC)
X-ICL-RepId: 01a2c710-3d28-74cd-8aa9-d341d9567c6e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798636060; x=1830172060; bh=IHGdfGb+oyYATydkMmAx+if+uluVTTMydvMVOg9dI4Y=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=Yw5kZdERQ2BrOZ7vnxqyPJNGSZxexJ5/KjCDo+5br8S7j+Daqqr5lumswZZskaHRyilHwIOPFwWwnrY2KUYHppu9lNG9ZBPQpj9yStmQe1u2w0Zob4ql8c8YLUrLj7PQPgq0RJPb8V5ag8DaWREDUgdfOwHfXjltZUQXj1t6wXpWKB8s87CMHLTVYlBOe9IbgHa0wjndbGKaEpD/gbllfUUvJCq6MhxlwJJDmdMwY2LKj06ZZGgBw0Q1vyI1bvxyWuwmpVBdFk6qa56zbBorbDD+q/7V0vDEEgOXEnhG9z1sdG4piIUzel38pVWrpMFJDA1KnCfvN9BDCO2T/x0Olw==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPSA id E3AFF18000B5;
	Wed, 30 Dec 2026 13:07:36 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 18:37:21 +0530
Message-ID: <20261230130723.7088-1-me@ciderboi.xyz>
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
X-Proofpoint-GUID: 4nsa90HbJFVpcmJUtCIAHkrmYy6apYXm
X-Authority-Info-Out: v=2.4 cv=aev0Dhot c=1 sm=1 tr=0 ts=6b35021c
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=yaxh6YJ_awPas7vOTcGR:22 a=hOPg-ZHV_WUMHFWa1fIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX/YTJvuG52Rpo
 GF63lURJLEepbs861QCtZJFR43oiYkDL9+JppPfnake0zx4uGF34y5EhlCO6qt4P5LYeL8W7URZ
 R4P241sHI2XnQSiQvGeEXg+S0HXFhySgXIWQRIikUT45xBajZpfQLl4qx++scqEbqkyLQWqpcqU
 R24hu79cww3wNelhrwKgvSB/ADHnp5ItruWnX3SacH7mXTJsNYVrMSiTpECTQAh10eJ5khRzdkG
 bLMs7RluMAjNsEtAVcK1YX93W1incY8hJPkfHERCgVjzkfqZOYq7Aj/QubTTkmvA78jwX8WlGlf
 z4GxMPCBBxO4+/0rddntv5DbgDiKFrj4ufYcWputNlDUb/bzTgPy0fOvDD7fp0=
X-Proofpoint-ORIG-GUID: 4nsa90HbJFVpcmJUtCIAHkrmYy6apYXm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1MCBTYWx0ZWRfX58uXq8g9Yi7P
 KUZKZ1pDeVbxPbY/Xn/i66NXKPekV7OOzEqM0PfrPUz02GNgszvns536T7XmxXhqG/OAGcDlWkU
 y++Q5w9SsHvcPlPwjcix3a/yd5oIUjU=
X-JNJ: AAAAAAAB28TbmKm6sFZ9nqUBdrnogBmDPTaiIkoOPs+4rFe/2XB5CtfOl5S6Ck4CON/npl
 bIezFju1/CyonPZzeiZpQ9Yfg3KhB5SgGWrXOMDP8DyROJ2HGeKLsqd0aHk2PfWmw/Kw6h
 weKFFRumPKefZ9UT1K8UFEd7tpa/9G0GiK3Xwq0cBFsdTjFphWgolB/CgapH3OCdF2bi5g
 s36w2WmE8Xf5r42Yc9MI9oXzBwx8kNRYfYNdR8UHcJg5txVmUeNxYqB3ActJKYihx+1P7s
 b/r5NK8IdcTGrrQYeYbH2mkzcgCLRHV4IDkd5BgUEtGye3Quud93D86D6dx3BpN0YgTWoj
 llr5VAGPL269KmrBBDk85xmc0ZXhidxD7zuHcMeykp5Ug59bJZ07tkZU/Cce4MWanFDV91
 3FZ3Nec2KoiPHMpYXCqeT6P/j1MU3BVW2/18t2i/vwNP4a1ev61DO0RfYsWEtSK1Tl3mrD
 esNDlmSnG9kp/aZo8LSu7ElQQfBJfvewljwk+xHQUacZHIMXqpT8ozT3k9fuufYF0kNOLV
 omr3HesnE5OP9YqyICBMoiwzb2qWHtXEPx39J6Wpa41jTBwYmHAMBlfLXr95/gmxYzHbK4
 BSORVgJ4hRwy1seteqLruGNFjspv+Ml6F8K8NcnhlO+dhXVgqee20ClPWLZRC3q3RDkci2
 sLbwCg22BA5o0A2jC8tpIxnhPa+RB6b/LAzWmwMhyyYt3Oc5dV9j9XTTQlmuLGOfFbkx4x
 IGvEjH8lZXve+vOnykUPjUZan1a3uUaFDyHBxwDpEPxMKG39KIXJ+D4eAQglW0ATXXYBA2
 Wsy4KG+X7WLb8Mq22KxY0eh4Ut3A3e+FfDyqUs/v19/+Sk4TvCcDDRqSWzTsubiIHHO//f
 hVyvmOdqk2kAhtYHFwkFn/agBhIqyLjBrTfEghS7CaD1Is9fzsCE/jnFO2MvOfNSa4lYuF
 K/+1yaizfQzIhhisB8FqWZThf2XyHwIKSadgTyQ7wH4LqvNlh1n3uVya/UXj80uzUilXMW
 UCiu1efNV6L/dxny4/SDrTmbsrPwsMe6bqVckHJ0hv+UI0gJ7+vWp/pHEZFJCCbbZtXwpy
 2b9CgXMRtUxDYPCNVZfxIOElL0zVNe9sX5B2y+d7Lu2Gst97sQTa4xzWRKXyE/pAWjlvYi
 RAVYfsfhmHUDDbAfIK+XUWUn7gyiHtIPef7A6V7ZVVYDIGY7z3A/55DKKBgILo1b+Iu5Xq
 0hfGPZmUeJc4kzdZ8sYSqYSFzeQ6m+lTm6rm1+bLyF9erR7A7fk=

ERR_PTR: done, hp_convert_acpi_string() returns char * or ERR_PTR().

On other devices: hp_convert_hexstr_to_str() is unchanged and always
tried first. The plain copy only happens when it returns -EINVAL/-EFAULT,
so any payload that decoded before takes the exact same path. This
matches ACPICA: implicit buffer-to-string conversion produces
space-separated 0xNN tokens (exconvrt.c), while ToString() copies raw
buffer bytes (exoparg2.c, AML_TO_STRING_OP). The attribute-type/element-
index ifs from v2 are gone; the wrapper is used for package string fields
that can contain either encoding.

Nitya Naman (2):
  platform/x86: hp-bioscfg: Skip unparseable enumeration elements
  platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 57 ++++++++++++++-----
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  1 +
 .../x86/hp/hp-bioscfg/enum-attributes.c       | 18 +++---
 .../x86/hp/hp-bioscfg/string-attributes.c     | 11 ++--
 4 files changed, 60 insertions(+), 27 deletions(-)

-- 
2.56.1

