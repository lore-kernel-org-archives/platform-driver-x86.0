Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186775;
	b=hhAROw5+64jYQ/zV3ZFxADEQ32aV1NOnC+D6EbHwnewM2ybFq4i2TyFhUMeaUIdDybwW
	 lMtzwgd21gkpRFTSVOnEn5HpWT2PEpve56leV0dmEJdQ2g++fK26e5WosM39TDRjxkW32
	 JME5W3Py7+H7+riHhN+QGxnpRIQ5pZaHVlNIO/rkzsl0wHBSbAjIcH0Qu0qT/HRZXdav6
	 BYHU9meS8CaGqpDBZLRYqcY3ITESBfuyC4Jiu3PB9GzLAwqQFuxjn9rpimhFZrjq23dj3
	 Tnmc3JoSNxSAbgY8R59J/SEhiuOrQiJvHqFlJj8w/DmQKjKeWq9XXwwq+S4PRpNFKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186775;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jwGvTGU76cMFt4q0FGypKpIueuILB9GcLcrke9sGByI=;
	b=09UQEfT3/XHk4cNMAeVTaFQsV6GTVNzlfdFwN8Q0lpRMhDd/G3/ySi/ISVmMD2BfPPET
	 Q0htF9vUbIaJz/YO41Qs3E12Wl1xe4byE1kpzU9PCRndBHnKgiNZMA8A6dmxmGqNQzJfl
	 f3P1nX5RZNdKN/q/NcmI90cKQya4H0xhwAUngdDeTouqR9E2Sl7NpsX5FSRDykY2hggLR
	 xfSOvEWUVCTHQYHrB1omYeRtojpMthGdVimwh51lzQC8xJtTeFgcySdHFsAF8wK9pxXum
	 sEInnKqujqAye8YHnSXwLHMc9zzYY5vkXJoO5O0JCvYt6mQHAlSTu0EuDuLQkp88KFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cbjj5xpZ;
	arc=none smtp.remote-ip=185.70.43.101
Received: from mail-43101.protonmail.ch (mail-43101.protonmail.ch [185.70.43.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5DD606A322
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 04:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA5DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cbjj5xpZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796186772; x=1796445972;
	bh=jwGvTGU76cMFt4q0FGypKpIueuILB9GcLcrke9sGByI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cbjj5xpZIceiVi0ymXqrUaR/o7F6uYUyI1qIWwsBjTXbvpJeAe833cl8A4APIqDac
	 kxGzlYhSpHnaOtgvAKSz35O4XBmoNyCxKEfJJI2KgvlSFokv6n856jjI292StBP9y+
	 VHtcz9ICXS9mtWnf/VV3XtqWQ+pJLMxbnBwLsP9qVhHGk3NmVtnHzekO20gAyPUhWR
	 tz+dYZBWFaLOTLy1EfLPnGKotV+SCzWJ1thfxcUZeEzOmiMx/ztPvhW5qtGgewsao/
	 zavs1UDA55FFDxi3Bz7uVldW/cKCt2GxR/0stfIdGij2JqhcATGisIBreKoqNAr+xN
	 nUOqfxHcNgyxg==
Date: Wed, 02 Dec 2026 04:46:07 +0000
To: Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, Fuwei Xie <12313607@mail.sustech.edu.cn>
Subject: Re: [PATCH] platform/x86: huawei-wmi: Set battery charge thresholds through \SBCM
Message-ID: <rHLpQpoXra-MOXt8YTeO3MnrlzC_7i3yQsP2cpqcX9We-1ncgcBUqMZPB2rzqOtuvN9GF_qIyWdxlI27FKvwvPrXPGQ4AeTLd964KQTYmKA=@protonmail.com>
In-Reply-To: <gR5eRejUrFL8r_avvKgYV4tymr9pYj-ekkfPoBHzguyCAh2rG-LABv8fUn0FjEhllk4xzDNyBE259vwg4vEwTaM6mRM0VoBKNB2lV3c5kNU=@protonmail.com>
References: <20261112-huawei-wmi-charge-mode-v1-1-89974ab1e859@protonmail.com> <gR5eRejUrFL8r_avvKgYV4tymr9pYj-ekkfPoBHzguyCAh2rG-LABv8fUn0FjEhllk4xzDNyBE259vwg4vEwTaM6mRM0VoBKNB2lV3c5kNU=@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 3481bacfb3e32a3befd5990c1b8c0b2b48c22b9f
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Hans, Ilpo,

Another gentle ping on this patch.  It still applies cleanly to the
current for-next (6fc627bda235) and review-ilpo-next (f09fec5a32d4);
huawei-wmi.c hasn't changed since I sent it.

Fuwei's power profile  series, now at v5 [1], is meant to go on top of
it and will be rebased on it once it lands. This patch doesn't depend
on any of the series' changes, so taking it first would mean only one
rebase. Fuwei has also tested the fix, adapted to the new
huawei_wmi_cmd(), on an NbF-XX: writing 75/80 moved the EC out of
smart-charge mode and charging stopped as expected. I ran v4 of the
series plus the adapted fix on my CREM-WXX9  [2] and got the same
thresholds and EC mode.

Is there anything you'd like changed, or would you prefer a v2?

[1] https://lore.kernel.org/all/C155DF63B372E25F+20261201144116.357623-1-12=
313607@mail.sustech.edu.cn/
[2] https://lore.kernel.org/all/Lctt9fo-NsAMla3nd_ry-cvQMz3Wpihli4EPJZgRd3m=
bK7TZIOmd7Nx6H-dC9C0kT5NU0QaNOdNi8LfG7ZGDQUDT4bnteKs5ooIT_piOFYU=3D@protonm=
ail.com/=20

Thanks,
Eren
