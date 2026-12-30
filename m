Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650183;
	b=CTCnrREET4Qc7TVh/KPkJaLlYjoPDEHYlEOEqXAn2G8AVcOEi7zAr+kvON9ABvp/Nyk1
	 gf6WnwSlnmNpyPT05NPG5saxopd2g+ti3lsruzbhc2pBbb73Px7PDwmC6rYJ8RTPVTh+Q
	 vOd8OsaxbzgA3hrqahbtCZ73nrvTSHXcq7bttr2/XfGukjr5vJCDjQYJrBShYSIgbn8rb
	 42/GuHW/EmCB83XTGvbnYM8NhLNInfKD1Ytxr8jzuPDdKmiQN3v1TW0W46EYxqGXqa0/w
	 vY4MePRApJBoV/JnnQwS04HGZoYNHoxQlA8lvVUr5iU9u+bvrtVe4wxcJ27bv1KVLng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650183;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=cxqU4NMAbq4yoH0V7xGcvuLxILLgUPj+JOjeClsAfMo=;
	b=zCzWAzDLojPYBYus3IxO9JzDjfI0rplJTf1eTdH4Zy9DN0P2szmF711hDUAoRrn2Kd0m
	 dvORYUH1eEjg09qQckF+7plwwMaetbmtytTY2JkD93QB6jLON2bMAYtxRx0D24QfvMuMv
	 8NcS9GMB5nJyf/KCQkJ+tpejDzObRhJniFliv5MliIGTN7AsRJNo2BoJk0QrUO3Lbv5ti
	 GE4P/FC+iBatnwxYXwSL675U2MEWoGdYIu4X9GlQpN+RQHwf5Gd0Cd2nGJErU9HvSNxem
	 +XUi1Cp7PgV+vKqrBpF909oK+kdT86l+fElxk+4wDemFyptOIrKxq70lgPYbhEu18rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=jP2QfcCL;
	arc=none smtp.remote-ip=57.103.91.83
Received: from outbound.ci.icloud.com (ci-2001i-snip4-11.eps.apple.com [57.103.91.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FDD606A68E
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FDD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=jP2QfcCL
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-8 (Postfix) with ESMTPS id A0CE7180015B;
	Wed, 30 Dec 2026 17:02:59 +0000 (UTC)
X-ICL-RepId: 01a2c7e7-b011-719d-9ebb-f04e1bc9fbf1
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798650181; x=1830186181; bh=cxqU4NMAbq4yoH0V7xGcvuLxILLgUPj+JOjeClsAfMo=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=jP2QfcCLxpYp7KTKjz9yxqcZfEkR+Hf1X0NQG1Q9x0ajjAytPRMvv2HOl1sp75R5cLfrINRM1dWdn8tYH5MDtwJe/Z9h7EOuUTo5vwpGsCdwiRChI8nkksr3KbxEmVYekgIHxO8frl3B5UocDjDwvLow+muZl9UL+nMxNMyzTaO294vC+iK8tCKmvoDWB5Zud3pMAXgOAOzJv8+w6Negh3/gWw/SM58JLqwW04NgbPn1huTz3/4WIVxEEvMyZH5lHNUeiNzBTSLygZavVBArQVI/6NlHy0MadSZt14p6Dsh0PxkXSlBWazsDJ6hZUy2RaJXV6nnB7PVkz3rMGQcnvA==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-8 (Postfix) with ESMTPSA id E28421800126;
	Wed, 30 Dec 2026 17:02:56 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 4/5] platform/x86: hp-bioscfg: Fix integer VALUE string leak
Date: Wed, 30 Dec 2026 22:32:31 +0530
Message-ID: <20261230170232.8405-5-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230170232.8405-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230170232.8405-1-me@ciderboi.xyz>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX0gp8d3HHQRPh
 ihTSSK+j6qMaa+s91+8ne8aHOBpR7RPu4BjciI5M9o+WovjmTPt3lbNvciHwQytkIzf11WwPa0l
 5hI7MvRSpPt8nrBRtFLACP7nCK3veHWxALrT/6SIQfMSxfyKp5MZ+0tiewaJWwIx3RdQuSc3bfA
 T7C/O9QQALVoVvz5ZIUlt9SKmR2B0ngQwn1NT5mXqkGi0/GP9mXPnSdh8V1uGbZ0PEMU8eHphZk
 OFBSTEZ3NuxDE+wR0clVbwRhICOEvmyMx6GBgxaks1b6O78Qz1qH4pbhwtxbpF24jVSkfMD0W6m
 d1RpJyPK76GZp0nsvZK66aVaevr1UVBYSbynrjTVh1GsaPDpAz8MpQVtNbiQ0M=
X-Proofpoint-GUID: 6arv7tlD_NHOfUH05p9KisDs5F-SWidW
X-Authority-Info-Out: v=2.4 cv=UfrE26SN c=1 sm=1 tr=0 ts=6b353944
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22
 a=xMDwETJtoVPTnyRVXtnQ:22 a=SUtkaYZUAAAA:8 a=edt6ojxBeeAiXWenwPUA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-ORIG-GUID: 6arv7tlD_NHOfUH05p9KisDs5F-SWidW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXwWJMfOi19QPQ
 eLNX7QdPser1XimyinvxpTHBeX5wj6YcFMzWt7BHaaXfi83jT6NNcHSmBth3KQiEgscsUAzhMvw
 +DpuDqQsA5ZLH8geR0m+tWjI16N2Hfo=
X-JNJ: AAAAAAABPoZt3sKr7pRqby32mH4swJXT+4Rr2wrcwtC7w5k4WpJZHHBO2yny9YhTI7k2Jw
 u53kk3epy0xWSHMGDxQ22ar3g1srfdTViopgQEGq2+mYTrdqKkeSKS2FFIbK88av59PDDv
 up9iJ8p9BAdTT3h0NzoNamR3MDb6Pd//XrKuJHMOcqNK59Ebea6xizpX/yGVlp/OxegPMa
 d/+1GyB3vpr3dY+hP+wUjT75SuoAuXWz/WC6cd7fa+mjYrgRV9lieT1+gdG+kr7dYYQkUk
 cElQBkuhYTHyTuolwzgVYi+Ix1lLzMlrFE2UFuKESRFiL1MuHhfZzu45WG9LcCURCyoAwU
 7fBWe457/ChlbYFz6CITuq1FtfCmU7kbOF5+GmGlunuQt/DVWeTo2Vn9fK/x6Fq7uM50mp
 Js8lYdB9sR9dVtc3EmrNn1MnikQIeO2VO4uOblNRKlkTvZebjU0XTjtT0ERWuj4jnGI52+
 qK0he+glqfZbS0rAicoq1clYboCCJ5UlczJ6Gp5+skDbaLjmL9aAfu1fJ15imQiZ85WDOn
 ulpPKz+xPUSKSOqIhJqf6nYRGRDOqoNSjkZdKD05FiJynlbRIPKwiljwg7u+FPgi8N6Zy1
 QV++VSrK7r1vkZ0jVcTVhOaUDPykrjOqLmHFGTInc91H0eN8TQ9/kJNosG1Inp/3rtLIX+
 9p4HJmi3x6hhcFfB39T44V+EzyA8sWs7XHFpQMjNPqjaAAlh1PKZHipXq3hik/iGVEjpf2
 R90nfEEQMHKXAAKpEz7ZEaAujFsjtUemMHXmLFumqgrwnKX56+LDreIntoz8AFt042RnMi
 ZJNLisa/C1s=

When kstrtoint() rejects the decoded VALUE string in
hp_populate_integer_elements_from_package(), continue skips the loop's
cleanup and leaks str_value. Break out of the switch so the shared
kfree() runs.

Fixes: 6f2c06d5a467 ("platform/x86: hp-bioscfg: int-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/int-attributes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
index 9ce5320..15a940c 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
@@ -185,7 +185,7 @@ static int hp_populate_integer_elements_from_package(union acpi_object *integer_
 		case VALUE:
 			ret = kstrtoint(str_value, 10, &int_value);
 			if (ret)
-				continue;
+				break;
 
 			integer_data->current_value = int_value;
 			break;
-- 
2.56.1

