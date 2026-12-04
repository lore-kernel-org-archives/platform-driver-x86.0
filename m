Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405276;
	b=YzMSIRfo0bG4IOFLnqYHS/c3BlX/2cEZ7bOgUiiHjkoiCpvW1Ic/1BNz+ZfcO+Qxk4DH
	 Nbi3f5QaSQz+lNyfdeCf8oNH+eoZikJttNCD227Re9yTxPwjiXVrzviF6AqupfxIROo+I
	 qZWrn6lpZUjNLoZP7vIv8fSI3URa4Sc0bSfV2PDOYLBPXY8llJduPZSOZY22K7gk//NBf
	 ZZdPc3cK4N6ab7FpuM/NuNIL8VAgbVZZ621KWIjcYN55qXE2tUim7T77O8AGQy+wVEkNC
	 9OrD1Bz0WTx7slc2ScUSf5acDQffQpc7XEOj5CcEfiZBWuxaObZ17gz+J6aDK0t51VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405276;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=3JT4dCtJuMq+V3zuqoksJxz2yumOObvlVBBgmGwUabw=;
	b=1KTdnWJyrfIwdTiuhpkGOx3hcfgZTARTWKsc3XB6JxAJZj2VhGmg5neCH288cWz36JKg
	 Rgbxr6fenxlqJAsz3gEqWuD5S8FSVsyxJgDfv8kTkz4hujUYXfED+Jn35YcqTZyGg+rGQ
	 LkE6S4EZ6ydeiuRKIRlwvmPFvF4eH8h7C90HJ5ii1RE0b033sdnIvLfin7KC0hotZiR2H
	 qdNQ69vCmI1aeWOPbwTji34JLw0BnIIE0wQERZvHMYMoFXo+eiZj1aLYzt92Cg0N+K95u
	 hHmfR0lrMEV5cpFvJb1+VPPA5bpa7HeRZvsKvmhoA43sJXZzR1UcgHjbo8hyeexBm5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=gTm95qwM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E+p87kgK;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6934E606A697
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 17:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6934E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=gTm95qwM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E+p87kgK
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A2D371400126
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 12:27:52 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 12:27:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796405271;
	 x=1796491671; bh=3JT4dCtJuMq+V3zuqoksJxz2yumOObvlVBBgmGwUabw=; b=
	gTm95qwMDjjRnmjIl3M91W9wFd4DBMVyomb79VUwfe0gEcPkWQ6XX9sfiIshwUH9
	bJFpQkOsqJueaPMn2jnRoBnPSs2Q4mXUE0HeAmIpuMjQAa6u1PrwoZKMU5qybT36
	8F3aDehI5JK4UGBP50MDCea19KjkG0N6z26TzeDuEGJ9j3UVDmVI1VOFgycPqU2S
	nzHiMbhXP0FeeLEmkFAbqoIuHXnxPSzABiJ7zrro/cCWh8q7RRj0w5eAiuj1IY96
	Xm2WKuC7DTbcoo5ipH7lGZmdPtdHEDUDFFpcgxUG7Z7L5QpNgPNWhZPQI/MXMP0B
	s1y6ZAialXL/9kq62j8FRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796405271; x=
	1796491671; bh=3JT4dCtJuMq+V3zuqoksJxz2yumOObvlVBBgmGwUabw=; b=E
	+p87kgKewa3mnHWte5nsakDg5GdEIW20a96sTTr/We0hOQw8bHf8qlz9+eFklXNT
	Uyi6ACVb2y/+c1J/Tsqj/GHPQ6eh3zggBRgYc1ZP4NQyQrnl3djebbJ82OS6pajs
	UuVxKDm7zdKqgtaD23mi4k1DNRqkLpXWStZJWG94161XcycY3mwAuDEokMnOA2cg
	TRlraMDySLaa0TUG400O4LiSabi2Ulq2HHvYdqg5Kjp8PQ8A99ebKcOo7VOdIPoT
	7XD3OU5eBVJUY9EZ47VRs2sAB1FK/amq8e5ZuGQhvinew+o8ldGFLnnAScPL/VMk
	sUnVs+XmafDBIW1jLff0g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796405271; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:JgF7b2YVNmEJnklA4Xk0+60pOtQqCTjK4FXIMJ0Pknu3+9A
	TUuhVZcI7eP8Uc7qHKIon4cGM+L04/N4/PLG40L5rxqxQ6gij7k9ETlNEkETirO+
	sI7r6mJZnTt+XA/ZdXt152j1chvi5fTOyj6brbC8Z04NDmoMZ8bBZqjoJP1A1WY4
	BoyhyzSvnLd4HQr0iGqKYRJhyRvCUXAR4nfoih21+/kqC+2yv8zuus2BaBOcDCrc
	6w2cCXetl6LNltZzAbXdP3g1dDPM0CqphHJMbHNmPpXw2weWXt6xOvmPvtOmUkvv
	/Mc0g6RUn207MgO0WoAu6EDgGXVN5czdJCl1WTg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IjfPCGNfmBOdnzOKEhyZ5DxpXSQrVH4/9ewkoeM1c+o=:SeJV+4t/dOYbv64JcP1IvPhyv+D7gPuSrvurKWkauLU=;
X-ME-Sender: <xms:F_gSa2UHzpmGy5ivi0b0cmVJpTBN7MOnAICO6MLxB8wylNuSfeNmgQ>
    <xme:F_gSa9a3CNplGR1akdkA88B0PSV_1LyxYT7XdEr3IAszFzU5xn4QssnArt7g-h0C8
    7lWMug1HLoT-a03aTpDGYBbwxhYNpEecYU-GbJyngkrXIJ8hQ2I7Fg>
X-ME-Proxy-Cause: dmFkZTFKNANmOaHo6rqAhdWh7kQpbmeAae7DgMoijNSGHoPuuQ5IFKw8JaLXDFPVoKxoz5
    QwGqRxC6fKIE+A3EEP+3zTXQm/NemSfhF4AyWibtsJCudD9BFCHMiAnHRs8bQ+SjrNxoZn
    EtTqPbd1EEfmeyNOrgXSg/LRcFJ12gHzUZNzEGU1Si7msS33tttwmah880oVe/umYX6oxl
    H+77EVpyaFFHgh12R4JwKJuaijYFCriIzsaZPfnUlHRhbL7sJ24Ge2XaQdOD2YWNXsNw9E
    Do42Xgp1mm7UuOy7ocFEB6TwAcRNQMhMBS/jF9+U3oozaM2w0qLqooAAKKPQXCzKm+f0kS
    lJnc2NubTd5tEWw2malCXCJ8H0m5xyQ/vkTI0W4Dibv7pBgdLBlneIMt6HIdGZCXYdsLd2
    Gqft3fHej87oXXrrt5UcNhgr5nulmLsLpQj9pjvOZADKgoArmrmMF62Fiq6pmKPbCOsKtW
    Az1ylBs8O//R5jrkYF88L7r1PkcxuZIi692hu7KxMS0N2ljOuvjE0z1bK8UxPyZIke/RKu
    2BKKXhivWZyzyoyhtd/ayxD+u4iSInrYWeUYJUmwzP7/unP7C0ktM//A87rSUHW4Oy7tEW
    oLBLZDj8s0OtAethUs1fA0xf0w3r7XdVBH6KYLJhuk5sY3dvSUA02k4eMgJg
X-ME-Proxy: <xmx:F_gSa14ZyW7rLggWCztUZqF-AjT94zRHGAbXxsmiR5lIi_OaesPn7g>
    <xmx:F_gSa1JF4L3Vpcem0gtKdN8FU7fGL_9CTzAmQA4S2Seb-6SHM8AiOw>
    <xmx:F_gSa-sLoUU05pXk73qmxi2ZZlMn2x4bb3DC0pU2vBxbo1x50rCjVg>
    <xmx:F_gSa0KjmquycUYgoA3LTX_9H-EPdTIwB9wWfscJpD6OC9C1l5z0gQ>
    <xmx:F_gSa6wMXy7lnA1qSKLvVTb-Bh6awoo0sccRLyyHH6i5tuWinAaXO3PB>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8563E2C00085; Fri,  4 Dec 2026 12:27:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AUK7wyvxIXg-
Date: Fri, 04 Dec 2026 12:27:31 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <aab2b94e-e018-419b-b347-50cdcbe09373@app.fastmail.com>
In-Reply-To: <d35f3aee18f90425014faef5ed2631734178e138.camel@rong.moe>
References: <mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-9-mpearson-lenovo@squebb.ca>
 <88914ac8c8bd4469ab2e1f13205c62d969dc26b8.camel@rong.moe>
 <9ee2aa49-ca99-4508-b016-6af733930682@app.fastmail.com>
 <d35f3aee18f90425014faef5ed2631734178e138.camel@rong.moe>
Subject: Re: [PATCH 08/13] platform/x86: lenovo: Move TLMI helper functions into
 wmi-helpers
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 12:19 PM, Rong Zhang wrote:
> Hi Mark,
>
> On Fri, 2026-12-04 at 10:50 -0500, Mark Pearson wrote:
>> 
>> On Fri, Dec 4, 2026, at 8:49 AM, Rong Zhang wrote:
>> > Hi Mark,
>> > 
>> > On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
>> > > The tlmi_populate_string_buffer and tlmi_request are going to be
>> > > needed in the upcoming tlmi-auth module, as well as the current
>> > > tlmi-config module.
>> > > 
>> > > As we can't have circular dependencies they need to move out of
>> > > tlmi-config.
>> > > 
>> > > The wmi-helpers module already provides helper functions for the
>> > > Lenovo Legion platforms, and seems a logical place for these to
>> > > move too.
>> > > 
>> > > Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
>> > > ---
>> > >  drivers/platform/x86/lenovo/Kconfig       |  1 +
>> > >  drivers/platform/x86/lenovo/tlmi-config.c | 59 +-------------------
>> > >  drivers/platform/x86/lenovo/wmi-helpers.c | 65 ++++++++++++++++++++++-
>> > >  drivers/platform/x86/lenovo/wmi-helpers.h |  5 ++
>> > >  4 files changed, 72 insertions(+), 58 deletions(-)
>> > > 
>> > > diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
>> > > index 16569406c946..c59461cf5f4a 100644
>> > > --- a/drivers/platform/x86/lenovo/Kconfig
>> > > +++ b/drivers/platform/x86/lenovo/Kconfig
>> > > @@ -218,6 +218,7 @@ config THINKPAD_LMI
>> > >  	depends on ACPI_WMI
>> > >  	depends on DMI
>> > >  	select FW_ATTR_CLASS
>> > > +	select LENOVO_WMI_HELPERS
>> > 
>> > Ba aware of
>> > https://msgid.link/f8815e94ddc161495ca80b04d7e3388549edafeb.camel@rong.moe
>> > if you'd need to rebase on top of David's series.
>> > 
>> Ack - I figured the review process was going to be a rough ride for this series. I'm sure I'll be rebasing a few times before we're done.
>> I actually wonder if I'll need to move this whole driver....
>
> It's up to Lenovo's production plan.
>
> If any ARM64 devices will use the thinklmi interface in the future, I'd
> suggest that we should move it. Otherwise we should leave them as they
> as.
>
It's likely....

Mark
