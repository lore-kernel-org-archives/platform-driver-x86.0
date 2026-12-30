Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659521;
	b=Y8aqgfxZn57VJo4vWhpjx6bEC2+uD4RJLi6VSG8xb3ZgegnhKQSRj2ISkD7yHR+fB+Bq
	 m0IOYjaJHb3aGdHXPaQR6xaw+90EM7+FW6/+S9T0dFm8CS9Nd+n1RzbmHg9wUFLvG8qFf
	 G/A2O9S4FQcoBCkMyc+xvp+DEzdeGXJypPTbvbF4m63xTDAfjwn0KgOGARsg4nfuJoaP7
	 PmBFLVc6cmW9qVIGdT7Ffs4Sd+YlQN7ALL3Ojx/Hsrsx8iTaY12Lxj38kPgtRvS4iM8Rs
	 DMc4OzYf17hNDINPdhuU0KyeteQca58VX2gpGT2wdDvCyIYYT2c+/XlkeFwpTS9TuuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659521;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=u1HqfGyNLjCSEJ4cL05ZQQUO6G4hKI3vZaQXNt8f6iQ=;
	b=LHTqbmFujF9QXW77O22+fGjoMaej3n2GyNByW17OxP3lXi06FeN7leCYI6kAt2SysM6d
	 XE+JtczsM86sjY+5r+WLwyt5LPeshauJRKZFZ8IE/8DTKxRtHE84A4wmt93qUnyx1etls
	 VG+1tA9jCO23BwpcAy1tHSGojokHVPeGogKA0a648vJzwNQnhaTk/DAJmcCymjuAzAfIb
	 SJPKFwM+JY7w0V5YK+TYzYfurlMGOLPEroygUrD5CJoePWp69rFqsSC6azRY5RtAIFt3y
	 qOCw+mFL72CH6S7yYoD0Pb3ExzMx8gRvXucKoKFFAff4bQbF7ItHdLSWEvdH3OD88BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=ZfgAclCR;
	arc=none smtp.remote-ip=57.103.79.7
Received: from outbound.st.icloud.com (st-2005a-snip4-4.eps.apple.com [57.103.79.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045AE606A683
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 19:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045AE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=ZfgAclCR
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-8 (Postfix) with ESMTPS id E231618001EB;
	Wed, 30 Dec 2026 19:38:37 +0000 (UTC)
X-ICL-RepId: 01a2c876-2d86-7b13-bfaf-f72d4fbd032f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798659520; x=1830195520; bh=u1HqfGyNLjCSEJ4cL05ZQQUO6G4hKI3vZaQXNt8f6iQ=; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version:x-icloud-hme; b=ZfgAclCRz8WggM61BelnQ9dvHUozlc9kTaHHQ5lgsfOuKRsAayvgJIlBmt7BgC3B2f3pYjiBNtlyc73LOiTFGeNJ2YsCb7J3ctrcwSmIkqzYPawjHErksDffZQhtQSMkR6eOdu3kxd1j+Z/Mm42Xojw0jB3NyK99qPGL7bBRoPw8pGyiSQwfBj9g8spcYQTpVwMGGR0XTjXHsgt9ixcXwXGfRQlVnsxrXQk0n9jfMSkIFVmcxO0wo776mqUC3hMJaR2mXyHGTikGuncP/hebOS2a9tIwO8gylseJxRL7w8Su2T4n+kNQAzYxkF0/ySjkC6fPtNYNlxtKpPsgFtuTyQ==
mail-alias-created-date: 1729973774170
Received: from [192.168.29.197] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-8 (Postfix) with ESMTPSA id 2A2CA18001E3;
	Wed, 30 Dec 2026 19:38:34 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Muhammad Bilal <meatuni001@gmail.com>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 7/7] platform/x86: hp-bioscfg: Propagate package
 attribute parsing errors
Date: Thu, 31 Dec 2026 01:08:34 +0530
Message-ID: <179865951472.67580.3511907571894273140@ciderboi.xyz>
In-Reply-To:
 <CADqcGB=OKaAPNW+cpqNxaVdNr9VpH3QAuWbhxujcY9ogq50fgg@mail.gmail.com>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230175347.19935-1-me@ciderboi.xyz>
 <20261230175347.19935-8-me@ciderboi.xyz>
 <CADqcGB=OKaAPNW+cpqNxaVdNr9VpH3QAuWbhxujcY9ogq50fgg@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: D0IRSbJGm_m7du7CJG9BFUdWE09lUOCs
X-Proofpoint-GUID: D0IRSbJGm_m7du7CJG9BFUdWE09lUOCs
X-Authority-Info-Out: v=2.4 cv=HqHjiETS c=1 sm=1 tr=0 ts=6b355dbe
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=th0q2FIQvm5gKUiVmdG8:22 a=AOZNT5iQPN0OHKWjVlYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NiBTYWx0ZWRfX8/0UzBok8rcu
 fBBx9XLt+2Da040P6o5W7nDFik8VwguGPI9ei1058NB3EDCKT1RpgtGqlwH7rJMAPKeoiGmKCup
 +xJuD+gsJx+MxWhBePRYmwhyS91Q1VwPte1FWJRSJH/KZriMaTbB1dqIidqZrVmrQURsfogAOtR
 n/hLggUCMj8KQ/wKqGmgYXF0kmYz/mpfNbsl82G0RL3aPoQO7KsGYeCZ356ASuxffU9rrFPuymY
 h6pdy3cuiqS1SC9v/wdOisIoOsxgTBkJ+M0a17vuftbFBBqN1hf2UG5017uhM8W8RDYnbtRhV9S
 TH/Dc0fK18RCg2w2BQlUDl0ztRYbShmuxR2mEYgfReeFpDAcEavGRqj94UgReU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NiBTYWx0ZWRfX9OaKW/QHtS/H
 vGlimgKvHwsrrNqjLhPx0yHaTQKDvmd9sl7yphPiQqE7RdMBRpI7Dy84g7btN5tqHvNEsYUn38+
 EzYO+ewPnao4p0ZoFvQEqgptv00yLpI=
X-JNJ: AAAAAAABLIFjzDPAEEd38ZZkCMN1qHxz9buGsAMEya3hoUzehsiZ+DE/zhRaW3sL/gBUJC
 b/tZyFdEnWttsyEfwFFF/4HJqgK5w/37Uk6DJA/qMB3/DYr99L1Q129r0eTIbXvX9cA5Lk
 dKBOGlvSlTC+ulFRhLivXBwuI8B8Hk4Tsz5Cbg5PXaZo4Wbw+6W6za8sFHMSWRP3iocbJ4
 vQOlriOqu0ufwjYSkgv/ENYBHY13RPc5nubKAYHSNJZyBCXoC5G+MDRPkUTBN7y1AMN7Fq
 WW1Uxto0mVBOG3GhPm/l1PsGJkoSnR9oNYW4lu40jvNyyMsFw66CR7Mb5BKxzDSrBcykms
 xmVrLJb4YakgNiF3SZz5YkAECQustfaNMvim16M1LVHCsKMhQ9X+MMqw/ztz/QqqZyAqIp
 /U2kdOMgYMG5IG9TN926aE2XJh6o7ttooZrpg5O3aA8QCQHHNDgywtwDnEq9Uc7WSGhFxZ
 3UmVlr1U8MgRfcbUCxlFUBa/R4NpK6iudRv92jz5q5K+5si6ObAIAxuXjegsjGKZIQ3BVA
 KHliUQYLtwX8BicfCpMzfryjNn0jBlPpuO3bJYo0QUszdUJXKm6snWdSEZAiC6p2GpH7iH
 TS1T55LJASsL9Z7cLBvMcUI4/5crn3xyS0FlibWMyiid7JyWIV4i9lo/OH6deGpdFm3w3s
 QyhP9ILHUEUeI3paeGNhlwT4NM8Fs/b8FXpXSJ/d9KWuV9pwQSZkIdMWsBLF8wlmA8A+bn
 FcfHFu6kIvCpBkqqD6fLXkGuPZvCqvcgbhjnaspo8rMgF5GETX9l5u0NSb4Jy2jqwcSycg
 90PNilZEJk5fjNz8HXQShEKuVxAMjv0ICCrNZTMfdd9UyNI7sjvLUc+vIRzA+4NJ8ZtDbn
 V4R93yyG461tPL2EUIkMuXlDiUvllXr+rrCjbXRUK/2nq3H1/zNbmHrOZkm9bn9keYbAmM
 C7z9vVitRrgvzcC1qpJxe/g6QrMkwLmqW/eaj+M84ksLgbkWqPagPPna47xLgE4Faf+noN
 hDT1DyR2GHhDS6E0HRO0sPgpe0IpRN18avlONgrRSM005QG8PTD7835OPvIQcKSSp17gVC
 LkapFlvaUWjQ4cHWCto71gZQBk0J7ckCJATDK9vS5g1pD/hy2Db95/VHX2Nco5ICdm4iZH
 PXzifWCxID0c3yOKfHtHOtVAGrTBw1b/9azoVD2jZ7QFQ29KEjX4Tqvb3EeXz3WVWHgC+O
 7mTk+LPrvHagRVvfb9wHdWAd

On Wed, Dec 30, 2026 at 11:53:28PM +0500, Muhammad Bilal wrote:
> This drops attributes that are registered today. Any -EIO/-EINVAL from
> the parsers now removes the whole attribute, which goes against
> b0e2af3ec94e and 40e10e6cc8f7.
>
> Only fail on -ENOMEM, keep what was parsed otherwise.
>
> The kobject cleanup should be its own patch.

Agreed. I will rework this to propagate only -ENOMEM and keep the
existing partial-parse behavior for -EINVAL/-EIO, and split the kobject
cleanup into a separate patch.

Thanks,
Nitya
