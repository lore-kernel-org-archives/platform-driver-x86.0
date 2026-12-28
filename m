Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.87.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460614;
	b=0BK59SPtdb4ay6rwPhct8yEPMKE93w3PCmvUWt05faSK7v65RoINLfM3AmMNUSN2A+hM
	 5eXKXPgYiasFbbQFGpc5vrJga1y8BKlkge0hOtIJGIUq199QqNd37//mr7i8PAEm9Cxhc
	 YbTVzo+wO2T7v40PfA2plAtBQjh0v9UVNul46CiaGXRPG6iDustpMCa31VRoT69Fp9zNW
	 Wx8wWrTTksI7loccICZlRGpS0L91gNJK7WTS5QCaNM7eokhVwYDKP9jx3DjuV8OQVZ2wl
	 tYq1wcQlZQMdibw3UNOtTIXe462NVjeReh+CJ8uEJR9PSLMzSUAawFp+CbAAV8umS3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460614;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-JNJ;
	bh=dUe3GnpmoiHWBrmUEDmUoPsYpItG7FF1E8YiwS9ICtE=;
	b=4d8BS6B6W+8OD/pvNJdB1gWdbZr8ZrO93onoj0zeiM9Gn0dtIgI+I3WgKWTVnC1whQIg
	 yyKg8tGOGskNjoVCmCtJKvP8j4rwv/UT4LhwtYuONlNjKrOaWIirBn+d9ovWZKJzPqrY2
	 qPeTgiAnsro4rDG92oFpux7Hj4XjLUjcSwZTBptf+sSdr9NvupVlUX/QXPQerDy0gACq1
	 Q7uA8+cNGKfarmI+PP1n32Gi67rnqkQScgQnU0fN0xsY5PX3TKIQpIgWWAOA5GLWVoYvC
	 DwEw8459Udbx86QpWgl77B/02dB4Y+zSPSJXKyNFNydsvVT9xvmadACO8JTeaZP3TpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=U7XXeD7R;
	arc=none smtp.remote-ip=57.103.87.220
Received: from outbound.qs.icloud.com (qs-2002i-snip4-10.eps.apple.com [57.103.87.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D90D606A682
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 12:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D90D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=U7XXeD7R
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-10 (Postfix) with ESMTPS id 8DE163000241;
	Mon, 28 Dec 2026 12:23:32 +0000 (UTC)
X-ICL-RepId: 01a2bc9b-1fa4-7754-aa20-38b83f78e73f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798460613; x=1829996613; bh=dUe3GnpmoiHWBrmUEDmUoPsYpItG7FF1E8YiwS9ICtE=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=U7XXeD7R5LDgl7Ujomkp4bWXiqSS6Ti4iCSRAtY+lYTO4g5ans/8B/i8em9auEbakCLdzEKut/nPZGcWlPsMRBcJwSvzSal6YEjQY0o9ztslXwC4ZTjB5IpM/7Gn1kxLyAFinr+kO/fz8olRjOALLrRFtqQ9qNRGgFodYqdT5vBB2Wqpg8GG5hrvU8MPDfCx2Vmy8F+EiCHZPKGgUNACP1o8h12f4BxzkEs5Wds3LgIuVj/Mg4V69tUiRBT1dzIMePhjfnN6bOJZ9aLqLzKLcAhhVXxN42W0ZYi52YUFrgmI0SlqAbp03iBXNIV4dkRKMq8+qn4qSBdCHf4jjbVMNg==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-10 (Postfix) with ESMTPSA id 6834B3000180;
	Mon, 28 Dec 2026 12:23:30 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: hp-wmi: Add charge control for HP OmniBook X Flip 14
Date: Mon, 28 Dec 2026 17:53:18 +0530
Message-ID: <20261228122318.21303-1-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-ORIG-GUID: DryiXn--A7zHg9xEecsdTEeLiJ3mLfsJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0OCBTYWx0ZWRfX3ECFWilcoE5p
 xfhTfSUGspiFovIx9stxZvF1BuhHi7D82fN+ki8El6BqZLwrZ1PzqbRQYl12ZK2Q2pZLiAG2fi6
 4t0LHsscoCjmGdkcuTcEt1nvCiZ1laM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0OCBTYWx0ZWRfXx3GKcVh1VtUj
 dG4rrILN8wE2rUBmxmA6VsdK9LgeXKSIrMrcSHnG7oJTWSWR5n6gxeKWeN00eyTD1DhkJOwcW3W
 MCtTj8EyLs35Nhz0IC/j6dwG6wDMsS78zV33C4gTDDRIGzepYJLjWkeNb+BDoX9t8WC5RS62/oW
 kEl7AUOqALCvYf+yRTbadZspMCV9Z/3RR9eBl75ToMgh4s5ramPZmhIzMClrTdhUvRSKNwyPZVK
 G3YxqSES7+jSUgqJVpEELoo0wnUARL+C/OdIRBhG81iynXOcIGrXI3qI/x3Gbu+fVICMSr6+7xr
 /mOnWoIZe3ZIARS4BiDnI0TgtFj+c/smlsSnaC6p+cqQDmom+vf4aYmpa3s82Q=
X-Authority-Info-Out: v=2.4 cv=IOGXmQvG c=1 sm=1 tr=0 ts=6b3254c4
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22
 a=Da-wPGOzCPo0rgK0bsWi:22 a=SUtkaYZUAAAA:8 a=HtSi8fs8lJQR972C3-0A:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-GUID: DryiXn--A7zHg9xEecsdTEeLiJ3mLfsJ
X-JNJ: AAAAAAABpY6cVg5KpLjeRBLANgPbyf9Qaf4Im47v33AAzWihhHsBPzvklEoQQMbJAjwZY2
 yhkuAfCy+dRD5NBOV/A+0XEDo6W2YsdVBj6SPIXSpZiEFnpKnLLjG/daXoZhq0x46OzPXe
 iZGbn+vU0Emewpqy/7xTkbSOZNmcsPhqWGhGapS/0woSOkl7ZRLzhtF7CbAyMBvibxruWt
 vPnPsLIAlidwi853J5DYiF8q4HmfO30+jYFVTaxIdZdY4fcex7MrkduMX9TVRGSws44DXR
 DUMgiU2FInKS1FqBIrLT37gau3hchANVyfH4RvfjAWtGhleXzrfuwCzC4a4HXSA3ceOMPy
 QXxgIT87hUQIBhU3qF2EPzb0d2mOOtxUEvQHoG42WEgq5cZ4xzM77fJZ49cGGd+T75USRY
 a4hbj3+bCpzOlS7a92HjNqJSYYWGBs/WTpAhMWblY453oGftFljO8NkSPoeFpae9+bEzPa
 OUXo3m0jFPJskkwTJee+dnwHXii7RElqcCm+05/ser4GgfLeR6kd7sMiqk52za+kOsCH2S
 g4a6YVfftVc0jnqsNpr0a01PVIHUpM6qzV77AtrheF/mlVnFUri6xASYoJPxjf1QJHw/WB
 A4SXBbNvRQvyuIFp1IW+8LdPQkg2qUHNbx2b8SSH20+V5Wlg+RwbSJ4DfDbaB+GT4A5EbO
 N4i5tzfbnJ+Lp0a4ppPkp1e5jzg15JNK2nqhS5iULGFrF8P1srjCTyMI6P0uD5yywkSOcE
 2kyhgZ9mueTWXF1aIaoM5mvHMSJH0HjUEWjb0A4eE1garW1q327uqGmjWIfiq/le+/hmCb
 3XYvhNiyXcSFQPY1+O3H4lvDrHNemDcsyEXdII3WzaqOjCYPkgjHj23rxnwXdaMQ/geEXy
 zS1GiKAi3NgyKHHV4Lletagc54Vujl+qd0t4mAJJWN5GikKy222Uy7HovxnipxZxacvYy+
 fGuis6n2gPoQo/wa+JKCKRXM6YHWGKaFih1p8bDKamUzcxovbsneod77UegXtFPvFcT+ok
 SpkNKVTXDN0zQZfuf3Xk508U8xGf3QxhgV+f01Nk10IdQ3R4QMCgF5eGIunFed73TLwX8o
 Ks14HTZBplHrCMUsQksBrmBNTTeQgCH74bNUbxYKRE7y3C91iBXz88uu3F8ERYxJqlBJqJ
 P3si2mQ9TssOEEc34NlQscZT5TrK/k+J0Ud+1RYjaGdygpo0JydtGLjNigWsDIWYtO472m
 Fl+dmRQTGJnr0Q==

The HP OmniBook X Flip 14-fm0xxx (board 8D9F) exposes the same battery
charge mode interface through the HP WMI BIOS GUID (command 0x2b,
GBCO/SBCO) as the boards already in hp_wmi_charge_control_quirks: GBCO
returns the charge mode in the low byte and SBCO takes the mode in bits
15:8.

On 8D9F, GBCO reads 0x00 (auto); writing 0x05 (inhibit) reads back as
0x04 and writing 0x00 restores auto. Add the board to the quirk list so
hp-wmi registers charge_behaviour on the battery.

Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-wmi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 2c242b1..8a85b70 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -715,6 +715,13 @@ static const struct dmi_system_id hp_wmi_charge_control_quirks[] __initconst = {
 			DMI_MATCH(DMI_BOARD_NAME, "8E3B"),
 		},
 	},
+	{
+		/* HP OmniBook X Flip 14-fm0xxx */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8D9F"),
+		},
+	},
 	{}
 };
 #endif
-- 
2.56.1

