Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659524;
	b=w91YYGcTguCUm5g7d17DRBhu72gBzQdZC2cYLClT+IXMhTEXWhTiT3e88t0tyjGo5kGQ
	 SoyIOdnhC6b5yocnPFyGpUE7azmTuCmARBnRisleZRUtyxnyeFU4DDL2sjGlLxBS9H4l2
	 dIq2AslIl5wqbqNc9yPC6l3t+eJaRNXwZrHuO4MR3Y5b4+yxr0mLBur9H+WFx1hjoovPl
	 RpWmtgeAEHrVR26dSl9BV4eZwCo14GMcdsb0HoiwKsZYpFkVIL3nsyanoBcRd9xnfjxA5
	 LwfPSIeFYkh8mX3SFW4N+tmHqYeKj6VP5jfsVfDc3fw/wkMuTgD609pOBYa/8qnJ+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659524;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=hVStbG1mCnWc5bAcohA2ebItDzf6/4JvOvHMs+X9hyM=;
	b=niXpStSHCvx6/IL+RqPt7in88hf8XkRfLMjZuGnBzQA34mMSEWJYpmLaU3/ppx64aXmL
	 q2j1fobUiULDZpf7yZG19OpmqmyBsV2zj1qXWugrQf4h/fqmTdwOLbRYOA4STB2b59kyJ
	 wwG23PD+lKZO6S9KeABElvoh4hhW4J9ksatNFTU2ldCfz2TxPgwZRN9GOnCfffp6CEfyZ
	 r7uJFnaE2BcF5Jpu+3X8728L5qDolYHxczr+ra4yxhYFFhmBnRwMyLnKU1FixqKU9Pb8u
	 WkP1h5v+JE7GqX/QAudfPQDVyN5IrAsMeEdfDsUXyNpClQm1NaEFVDscvA9n7d3YyqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=MIqlCFY4;
	arc=none smtp.remote-ip=57.103.79.60
Received: from outbound.st.icloud.com (st-2005d-snip4-7.eps.apple.com [57.103.79.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B107606A68D
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 19:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B107606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=MIqlCFY4
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-8 (Postfix) with ESMTPS id A8B3618003A3;
	Wed, 30 Dec 2026 19:38:40 +0000 (UTC)
X-ICL-RepId: 01a2c876-386a-7530-be26-6df00200d9cb
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798659522; x=1830195522; bh=hVStbG1mCnWc5bAcohA2ebItDzf6/4JvOvHMs+X9hyM=; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version:x-icloud-hme; b=MIqlCFY4y2Q4FRe1r849/+WG41Exi3R3qXEWs3bALWJNY94l3qBgUnY/pcUqRQfyoy7GKzUGaqIe7lz8QHoAijyjd8bucu9jBaGJgYGyZqgBmzyQA7lSKYmMlnc9LWD2FWxSKPTicwRc6MrDXgwur9YOMYxP9QtovRXk/anTN+IHDGsvBZ7MM0AjCh+D60y4uj+nqkpXFqjJbqHba7NlNEaqpyMUiKIYqFmwbp2RhYRb9iF0OaYwNzzwElSFFzASSKJoFjKEy7iRBraNr2FFT51aQl+wZXG69U2lG84NHK+V39uwQ0+f6KUCVB+QZ54bzSe7M0cxLXqjpbJFvvEe7g==
mail-alias-created-date: 1729973774170
Received: from [192.168.29.197] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-8 (Postfix) with ESMTPSA id E14BD18001AD;
	Wed, 30 Dec 2026 19:38:37 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Muhammad Bilal <meatuni001@gmail.com>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 6/7] platform/x86: hp-bioscfg: Tolerate string in
 password size element
Date: Thu, 31 Dec 2026 01:08:37 +0530
Message-ID: <179865951747.67580.11639250829287347740@ciderboi.xyz>
In-Reply-To:
 <CADqcGBm6rBTPZ-8xh_1-E2idSB4Ue6-uY_rA0gCBhaE5nsdXWQ@mail.gmail.com>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230175347.19935-1-me@ciderboi.xyz>
 <20261230175347.19935-7-me@ciderboi.xyz>
 <CADqcGBm6rBTPZ-8xh_1-E2idSB4Ue6-uY_rA0gCBhaE5nsdXWQ@mail.gmail.com>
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
X-Authority-Info-Out: v=2.4 cv=JYkpPkKV c=1 sm=1 tr=0 ts=6b355dc1
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=c8vfPlyRl1mTKFn8zNL0:22 a=6evCNmm64C19iywaAURd:22 a=MW9ofFJgGcog6k1uie4A:9
 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NiBTYWx0ZWRfX/UevN8TxUs0U
 3mgC6ULS6S7pkHkf+vFRs8FXRwlKJTMV+92/S+ZRq4iLmClc0KVC8CuF8A75LLklI5WxFCTe80q
 7gXKzLeBqJ3fDkjz9EYXDzCHxpavyhk=
X-Proofpoint-ORIG-GUID: fPkkfagroKqp-maaDJK3chpmstf1WbNs
X-Proofpoint-GUID: fPkkfagroKqp-maaDJK3chpmstf1WbNs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NiBTYWx0ZWRfX1fj/BOROhqtL
 AcIggZ3dogdTTXla14dUZ0sIm7/XGK6jjWbgzeuiquuXq8SwRyWpaIkT5MIMGXb1jN34xuK5/lt
 DRKPWcuKaknhxbEZ3h1yBMxg6iGVkeEOOD1O24WW9J7JV0Sxyfu+0d2xpKrt6E2cuwA4bf+dsHc
 eU9inlP34Cwi7MgWQk/QzshO4RohPWCxKUj43NAqtfm1EdU9oWk0IvGlSse2NwuKagprDap//nH
 8b6hvAQBWCLfjJIhtoFPTg3eYIaMqOvxr4pUpAGRG+nLvgfW5EzZrlwfSd3TvIi6wRLcs+2vquC
 FoS5QJUoW6e1rpXm1ouvd54PXi0IRdmsRxILt9qMg9fZ17XSRkghGKNL9qNUQY=
X-JNJ: AAAAAAABsUwcStPglXBsgvavYnuu6G22B7ifIlcXtu2R62uuiYfnOfn2Mhf1PG8WYf3JEH
 P/HRgsIUJwqC0cke09lmH6gA6+EUq3AGAMReYhljhQyWfD6R1o27UHOJHTtbPRrAW9E4YF
 6kPUus8NCCA4nvR8MMfRcqwIukxZcsp/1LgTfsKMqy3Na0GqKY2vjRf47rNmf1MxlR+rmt
 0sGMXu/QQrKoUY43+TDsVkWYJrqjRr5e56Jsuy5QEVu0ErhafvYHfM9CFNq/dEuhYZeII6
 4mdHcDW7rOv/2Qod9rJzuQPofJ4drmERnZ3cy3cWad1bC9aQF4xJhsvkyQni0BUPIM4J7P
 B1mAnRRqFYG5eSLIELtRUIsJg+3jcw1g9iLOAmr+5nYMAIW75gb2j0RFdEaLj8R+G0tbHh
 qyj0e4JIYeInuLsOf0RvKftDQ00O7tF4q3F6zXaxHUt2smMjs7uTmm4XF68AIvZmjWBMhJ
 9n1t6iBvabErHxYf3jSTe1KaqFXSYbTj1CiwTiRKYAdnGdwmqsw+egRqmDqFYX4yaxi/J+
 Hksp0uaF1RxsmvnLOAfVvuszgCQaqy2G4uS665F0WbErV+wJcrvotdZ+O6BhhDDkf3WESk
 DdiogkeFnQazEJyX9cJzVUGx8PZLWw60ckvoA8r9br4vGQJIqmD9qATxmw69GOISBGqnaW
 uDUeIpgbg7DD9zTQy4eBXswJ+86KXzGjuC53T1ItCvw8ZXFOK5i9MwfaKpxr+xOxT4NSMK
 0OzH3vPOr2uDrTH2cOtnJQz9S8JTH1QD6qE7C+1giOSQC3XiEOimwsdSVBC8Jz7kLGJtEz
 f17IlaWhpF+PHwSO

On Wed, Dec 30, 2026 at 11:54:01PM +0500, Muhammad Bilal wrote:
> Why drop the string? Firmware says utf-16 but encodings ends up empty.
> Can it be stored as the only encoding?

Yes. The F.30 WQBF package puts "utf-16" in the PSWD_SIZE slot,
followed by an empty string in the PSWD_ENCODINGS slot and PSWD_IS_SET
after it. I will store "utf-16" as the single encoding (encodings_size =
1, encodings[0] = "utf-16") while keeping the empty PSWD_ENCODINGS
element and PSWD_IS_SET aligned, and verify on F.30.

Thanks,
Nitya
