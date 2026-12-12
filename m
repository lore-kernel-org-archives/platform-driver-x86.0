Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089610;
	b=LlMmsj+ZhY0PIRTSNHW2BO80b7K+ewWp1GDs+NShqDwRwfaL1O58nH3d9ydDm/pTaZXP
	 Vviei2jvDOcFYDTcDmCHivo+lwirj3hdk04UcJAyMDWyUYUyWZZkWa8salrIRxKcES4k7
	 YKJyGLzI1wzmPcqC90OJJHh7iMZS0XLXY1gNPhXGeynnzTjGbUiZSi/UKUD0V4jnaKI9V
	 BuozCwkPgSVx4WwtIhBLpakcOPgnZxkUGTOwGVA5TYd3ROern+iAoOyUEOHw8wz9uTxiJ
	 13HPBv9PSD9krCV5iR2kzzs8jUeT1k6dLUXj0u/BWV+4ccrbn/eTw160nsbz6/T6kWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089610;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=Zt7RrRWrZaxNW+tGtSRG8QOUV7c0QrTAFVuvZU2gG7Q=;
	b=O8L7GpXMYxUkE3fcGtKL6oCXlBMibKy5/N1W60GxKPXx9F+DvZEaOeSwukev6Zaztb0S
	 RUrxJHWIBoL7+lXKNdMsj/M/MdhuyH3GWwYaZPDTSOEf1P0B0AuLZ6pYLvAmM7neqKO2B
	 LJXqUodNHmkNxgfJDk10iuccE6A/G9UmJB8ks+r+MkgaGcmv98QuwHv3PvHYIIpW3ufhn
	 Atm2Dh4CsnnX1fCwHktO6ADLRGQeeK7DKaQKcKBOk4rBXslskGzJiTd/qBT2ZAGxXPzjo
	 2Z6fCgL/MBDIw/gptejsnBy9vDLB2xLwCoUvC7tKFTBJPgs1RDqarBK1h7lYh3Q9uSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=BTa9sM9Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5476F606A31D;
	Sat, 12 Dec 2026 15:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5476F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=BTa9sM9Z
ARC-Seal: i=1; a=rsa-sha256; t=1797089601; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GqwympZ/Og51qgGroCwFMGXvAIPlBomQ0W3HXpBLihnkdhHGs5CqD0CdfvaRQm62/CGHZIoB1sfAdo35OWLgOrEwyTIXxl5Po2VDJDeulplzNku24UNunJSuCzXRk8CUtKWyNp+LOfFVH4MUX7UMdru02oU5iP9kmetE/3hkABI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797089601; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Zt7RrRWrZaxNW+tGtSRG8QOUV7c0QrTAFVuvZU2gG7Q=; 
	b=QO8kZoWLoP1mqoQqhsYrOmbGeNBuLzxQ/cNIyVtDzf83RT5joaBjSnCL2x5puB5Wpm2LOFXzLqP5U3rsQC2DG6rv6v8nunHduWVmXD15KocXDfp8tpya7k/nUs56GYGQUvGt//abElfHaUHp+jMepcbjKKmN/W/K8l/ddU27rXA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=BTa9sM9ZtAYCCFJCsJU6kHthCxVGgdS6Wjc+sLa6UJRTuhruWUnPjKrF1M6OcosUrRgtdkytkdGdrf0WuIPYnVSCvlsHO7oRvmAAxjJdxrl9v2kGmFLd9JG46wFJIVQgiLXRFR5Zbvpd8ubSp/DP35Kqk1g4sJEpWYedE+O7NWkD5Sd+plcpT88e858VLX2/NSkLdyqiPrH/I/cmMcG8cKfTwo88/Ca2cyqIbUeIDGZoxb54s9gX/Npl7SX1Ws8cPtd8zrS5kAnZRGVwspKgpCMzcqisnGAt97rvh60CpA9sWv3JzR8GapWOVogpVawP/xGjEUqQEU5ZaPkFyafU7w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=Zt7RrRWrZaxNW+tGtSRG8QOUV7c0QrTAFVuvZU2gG7Q=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797089599297954.2017373165498;
	Sat, 12 Dec 2026 07:33:19 -0800 (PST)
Message-ID: <b3fa51502c3a784ddba580142fd0d07ad2d4cd5f.camel@rong.moe>
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Don't hide zero-valued
 attributes
From: Rong Zhang <i@rong.moe>
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Ilpo =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans
 de Goede <hansg@kernel.org>, "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson	 <mpearson-lenovo@squebb.ca>, Kurt Borja <kuurtb@gmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261212152502.2137333-1-karpenkovladyslav227@gmail.com>
References: <20261211141448.761440-1-karpenkovladyslav227@gmail.com>
	 <33b2845f1d3179b041402e8c17c471013e9c4fcd.camel@rong.moe>
	 <1e59239389b5280e1b413b2d51fcc209e1b789e7.camel@rong.moe>
	 <20261212152502.2137333-1-karpenkovladyslav227@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 12 Dec 2026 23:28:10 +0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Vladyslav,

On Sat, 2026-12-12 at 16:25 +0100, Vladyslav Karpenko wrote:
> On Sat, 2026-12-12 at 19:27 +0800, Rong Zhang wrote:
> > I am working on solving
> > https://bugzilla.kernel.org/show_bug.cgi?id=3D221347
> >=20
> > Thus, I will integrate your patches (this and the RO probe one) into my
> > series with my proposed fix.
>=20
> Sounds good, thanks for the reviews and for picking both patches up.
> I'll hold off on sending separate v2s (I already have both updated
> locally, including the separate U32_MAX patch, if you'd like them).

Since you've updated them, please send them to me on-list or off-list, in
whatever way you like.

Thanks,
Rong

> Happy to test your series on my LOQ 16IRH8 (82XW) once you post it.
>=20
> Thanks,
> Vladyslav
