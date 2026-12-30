Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650169;
	b=nzR+qpXm7jOgX6MCLb4GFk229bhY/CrcQieJDmKWeDPkzrfHTdKvP9fR20aCsZZf35R2
	 /zPEKkauEgsTJAQ8ic//9Eyz3xSMvgLef4HXAHZ7na77RpxavZhg2zYXXJcUMtmRXNVyU
	 o0scRrt2GxAX7iMZD0NDVItj6uXUaoUnhKFr19ewqLGVExpZ8a8IRbO+H3qCmQrvtdvU+
	 9kdgWs22H9fZE7ne6TfNXYIsli24A2lBSLOVMsHzWANGyfUvGHUDolMTlgsMxce0jff10
	 1j1WmeTarwhXuBNw1MrRfkhAfi8cH62++RGHp8OZwt4Fgz5iCTx4+vPzeOPStjWt/Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650169;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-JNJ;
	bh=g/7qIobTFWCmQ0gonCLgDw+xT0B3UJjWhYjJW8lzk6c=;
	b=h8CvAiQrhgyicxkJR5Ssy+39eR7tFg9UxFUhMJDyS0/b1MHlkkLULQ46jX0HfwDV0Imm
	 mDqiRBSR0fLysquFaMLT/ORfc/5dI5cVx5ixbV2glgDWVgKh9drLSKjrpJMwo1Jhi+nxh
	 26GgrpM6ymsxsU0nq903dL3amLM4ZICloB/mnLN5DPNEj6ugm03ZHKS/qTUTBvbyv+4V6
	 ziPUmsgtBlcd6+d+EOZfhmI+zwLWxaCxJmn5HLR46La34AjAbmBG8D7Aazf9S+TcvJleI
	 CAdTOh0L2V12PypH71CU44SLzjC+IDyCvXuv6al47b00Dn6G7NTabuQIV0oOX65e37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=p+1reRaK;
	arc=none smtp.remote-ip=57.103.91.53
Received: from outbound.ci.icloud.com (ci-2001d-snip4-11.eps.apple.com [57.103.91.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77216606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77216606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=p+1reRaK
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-8 (Postfix) with ESMTPS id 2B9E9180010F;
	Wed, 30 Dec 2026 17:02:47 +0000 (UTC)
X-ICL-RepId: 01a2c7e7-7f80-751f-8e41-8eeb4a060be4
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798650167; x=1830186167; bh=g/7qIobTFWCmQ0gonCLgDw+xT0B3UJjWhYjJW8lzk6c=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=p+1reRaKAFaz5UroWvGW9C5ofuak8nHCFzMqwXTV40k8+N0X2K7w/HsECnjlLbUlMHHD8bI6qHWiGwt7XFCw7XYUrgdZ8ldVP8hJAy8Nm1+ugylWdboh4XfBp1kB9PcnW4e6qFlfOCdGbf5VtL1rf3CGnCBLpshw85x/e7gwT34Bgl1D9kiDvZVcspRQfFo56Gbhc6ZEoEoqku9HDYtaMEu7/PhYqK511fLYiwntkx0twTKmKYFVWmTkJtsOV5UvNe3MeEq5bEXgRlMogAXRSPOLq6RVw1Yu+JtFa1O6OhSxeqMFD0z5I7JLV13Vdp79PM72b6SMfZqJaDjhGt/8oQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-8 (Postfix) with ESMTPSA id 7CE05180351F;
	Wed, 30 Dec 2026 17:02:44 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 0/5] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 22:32:27 +0530
Message-ID: <20261230170232.8405-1-me@ciderboi.xyz>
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
X-Proofpoint-ORIG-GUID: WVivx-Vdtkqyg87pzh7CjGbhjXZaArx2
X-Proofpoint-GUID: WVivx-Vdtkqyg87pzh7CjGbhjXZaArx2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX4TDDjKYa1PkS
 8GSzRlGgmI69nWIMBDYIcbYzyMYYuaKvNaQI09MEHCF2OulxvDfX5CwAJkPpocaScq+Zjd1KWoH
 I3/AnQCm741Ot9o95+R2knWp0itOIsA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX+ejE/WUaqDeu
 EPv1jjlbL5iYgBEoKY6xP2M4nwTzxR8jMRDnTdwZZ4YOg24pTc5igaXveDYF0MUuBjCe5HCJ0VJ
 8cIwB5FavZs9EKmD9ogGeXTsiAxwrW8XgkmM/gtjqIeaMqaZxGSlxm66N+HBA8kzyeze3pbgVS1
 zFcaiDpezP4qDU2mEcwHSElY0yGG3pi9EkrZ8/DqqeD2OEcyq0KeQzaw3WN3h2aqbPQ0Qc+O6WR
 59vqWX90rTxZKxAIFU98z4hYsp/owadQ+A5r/vgzpND/rVXFeIfFNsna0SM6thvAd3X5OJzr20c
 h4uMYxx4prnCJgYqg+BT795kyAsJvvjTwOIcW3qFGLykA6/vloVNIRSojtTt+0=
X-Authority-Info-Out: v=2.4 cv=AOfP0WMl c=1 sm=1 tr=0 ts=6b353937
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22
 a=6uOZW5gG_GFTgJ11RZm6:22 a=Dic9aeqFGkbUvOKGieEA:9
X-JNJ: AAAAAAABGB9zuIPaZSFU+MWzjCIuoiUuBE+QZ9racZ+P56TX7UBSUx++5oZwBizzidzdw1
 5C5rLPY7X+FMBrB83JXbxilILoePoQfrpBVC3x4M+I8R2MrefPqKv1cvg3Sq7V3gHWkKbA
 GN2K4owt1OjdeCfFOSNDcsTbeJFeI4NDFBTlmk+x5PBIg3wBYf9Y4QbMubuowIo667ji5U
 w7oKUf9huZhfBkzt4ZuRtMiWHAPiDEzRwf0fE3d+wM0KVW83DAvSMZ8ImvZjbi5LbIKu+p
 c3T/4cht+6L1I35n2jQQQAhyr+qFRCn0jdQTOBmqAr9kpuGQT8M92+No06D2UZKvfp2Trj
 emBOzSKN8m/mS/or91XMBbkNg62cn6UBnn0E5AOQ2vvwy+1VCiL23k13VsicZcgXOJaqU6
 8oqYngjCNbPDvCvMqOgUCLFztGgusOtAughVpsp/MHp9voz8j4kOLoV4I/18T5Qk90Wtik
 TTb3f2TDMSSXPX6ZJ4MJ7ujpCDYxnpDJoXd7ks9kTeUaK8jDYP+5lIxyuBONcy7QoY7e2w
 M35dlHB+BR8kKnojsrW0z0jKPDQMAuilud4YR83vk0UqPjuSI6WCziqTsw4CXZlPo0peHF
 ZCWYsZlFf39znPkTsth9uLALAQHo2jt3E9jB78NKvYk6o/pRYcrt8CgfF8IdNfmUqYDE6s
 rRkSteu5YEZaHn1V9sx0T765qXDHYEnONPFeXIh5c18gRoqxngWpIEdT7A6JS/Wa9dd3dS
 MpsR1GMEijB/9BEhP1N1phBkgD968EHRHuHO9gktPSMNZFgvsIgzYt5jxuusmSRUHwReeE
 DhUEwa7E8KC42Awz/wLeYvMRQfK8P+VWvfmizWvPNxZJfupWGtjD5fR6y6z0oaGT5sjK7u
 daxOMxlW5W670ZEKMVGyEX1I0xf0FqswI/qhNMv9kNlztjKZp5N5JKBor7R1QEeZ0P6ZZp
 6rsqkXW7VCUm5L5gZWzTYKyU81qCy6YtUfnZ0FPwdIuBkUBrNSbGXfEGPTBPZoWoM7rBIb
 8Xkjo80WHxQKMZyWZ4TPRZVrjKrSZdAQak46fG0MGHVgwpx0xZo/zXgIrbuVKpp30y8T/9
 aFC5+vleAZX8+NH4AYx6CzBbRnp5AcsdBG/LMHaQ/ASHIKXBWCWZ7957NBKdP7x4yM/yrO
 Sjz7h68ave8gR3qYizorhVe3YtGZkQYTt+d+slKe149KZ0052QJnTql5hf8msupcHS8xiA
 BV6Y7ARBtmwSVPMCWErWsVDiFG4F4LrA1hPmQXe2FmVtW1WzONpu

v8: Sashiko v7 findings fixed.

- 1/5: propagate -ENOMEM from enumeration decoding instead of skipping.
- 3/5: PSWD_ENCODINGS skips non-string elements without dropping later
  entries, compacts valid encodings and stores the real count; fix the
  bioscfg.c Fixes tag to 0e0619a13da7.
- 5/5: clear ordered_list->elements_size before exit_list on error or
  empty elements string, and propagate -ENOMEM from the wrapper in
  enumeration/password parsing.

Nitya Naman (5):
  platform/x86: hp-bioscfg: Skip unparseable enumeration elements
  platform/x86: hp-bioscfg: Compare eloc in package string guards
  platform/x86: hp-bioscfg: Check element types in multi-element string
    fields
  platform/x86: hp-bioscfg: Fix integer VALUE string leak
  platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 125 +++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   4 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  57 +++++---
 .../x86/hp/hp-bioscfg/int-attributes.c        |  16 +--
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  29 ++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  46 +++++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  15 +--
 7 files changed, 208 insertions(+), 84 deletions(-)

-- 
2.56.1

