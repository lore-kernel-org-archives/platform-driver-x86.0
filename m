Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797718986;
	b=MnLYxCZVP5EJeGqHf9wfR5ZwctGgwZ4Gnqd8bzYPcOGhymAYm6Q6QC1KUZbENeGFSOnQ
	 bzZQOR1vHczAJNZlB9dIdqG0AaphWJJag2ZPFbJODN/Hdt3Ycv+9a2r+x6CY31BKwgb42
	 o6DcLocyH/uDqtZ/lFRqeQ+X7g0daE3qH6V2BeC+68g8kHikHW12oGFjPcXSMWco03pZK
	 l231rYR1S1L3eae02yIovymcK8yvYJ7w4jrEcA9oM0DQqlLxX3ymrlWYGvHK1uskKa2k6
	 1fq39WDAyNNufU9ohyWCdtjL36bJIUtH/OA6JHPKDQQxGxH2PM5RQ8mN0l5iDCl1uaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718986;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=R6764Luv59KZa5nhnveKuhC4ZViviJY84Bv3pFhx7pU=;
	b=FnZkyLhB8zXmJ0S35p8p389Bt69pADYzVq2eVaiOAzVUUO4spLhIV4mdQyvdhm+O8L7e
	 dq8Qcva7A3U0i0wdKwye9e+AYzF18nVq2WVCWfoVl1Tv61v/jTdPAUcDAS4NkMV+x0T5c
	 C8y0MYxl3N5n2BHglRpeDN77TFaSgQc6GaDtXY0i0dCi0zbeEcg5SpUddU+rREtzfLfIs
	 xa4KZVc5ZHedJnISRNAG2xVPHQy/usjMp2oIgFzT8CnSnGKoyRJUHgEJ8irJsn++AR7kg
	 gtZh0kJ9CP+tMixGvUlOgVBzGGJ99zdbHFZeSIgnFGssXgMkx99ajRfsNFezySH03tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=qN8HcQ+d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174A2606A32F;
	Sat, 19 Dec 2026 22:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174A2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=qN8HcQ+d
ARC-Seal: i=1; a=rsa-sha256; t=1797718974; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=lBApRRwr7hB/ItclgWpALM1WcPcL8FxJWuLKPIKsfU61h41XQTqfTTRl+1JJsLoRZAu9g/OoAaCnusFJCG1cH9Jqfm58OaH4YZ1jZdfDsLoiirMJ/ldjObdWy0KKeP1RvdyMeoaqfyIeyMh1oOYQ1+8f0aEIgXl67UDTyvY9IMc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797718974; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=R6764Luv59KZa5nhnveKuhC4ZViviJY84Bv3pFhx7pU=; 
	b=ID+nojmsKrBAqICt/E9OsIo5T0omKb0fD0vEj4MYfyXf2U7FCZcmOZYncKqWp7A02NjRH8Qm78LcEXZz7KhYoUZOEPVImJXYRcNivS7YTUfomlc3JgEy/aDakNtezL5PaPRgWJLTbZx+xwe3X1aIzGk8yjazmamHdlQACulKerI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=qN8HcQ+d1JiYZgTlLmsQYyaHsvZudzXDVj99jS1iwTv8HuxrmFOjgQ5bBTQUu+QMWQQBnGR3z9byJGtu0BU3gSdY2iLqQSwo+fi7FPnrhbcOJLBxMK7dmQ33JlDBbeaC3HTiHyPJWsIHCguXE2TdhyGrslV82bFRtIRG+/tyrwQhQ1jIclwLU8OGP2AsGqV1NcxWwbqL+s7OKSKRXkzdavqjcsE3SaEwhhlkAKRKnBO9d77Gt2twTqno1stpU1se6Opy58sT2ZvUw9M3fbrs1uqnXP7Qm65yfZlQNOhkJfXwb8xsWep6+ssfuSm//e4GH9xj8asZ8tTulEroZe/2rQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=R6764Luv59KZa5nhnveKuhC4ZViviJY84Bv3pFhx7pU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797718973086322.03596982024897;
	Sat, 19 Dec 2026 14:22:53 -0800 (PST)
Message-ID: <ea992220d8861a9b4cb2ea044c8bf73d4951720b.camel@rong.moe>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan
 curve support
From: Rong Zhang <i@rong.moe>
To: Jia Ston <ston.jia@outlook.com>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, Punnay Sharma	
 <punnaysharma805@gmail.com>, Aditya Dash <mradityadash@gmail.com>, Mark
 Pearson	 <mpearson-lenovo@squebb.ca>, "Derek J. Clark"
 <derekjohn.clark@gmail.com>,  Hans de Goede <hansg@kernel.org>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 "platform-driver-x86@vger.kernel.org"	
 <platform-driver-x86@vger.kernel.org>, "linux-hwmon@vger.kernel.org"	
 <linux-hwmon@vger.kernel.org>
In-Reply-To: <179766483640.696560.5163132851603718041@outlook.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
	 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
	 <179761362567.524388.7867011146823368110@outlook.com>
	 <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
	 <179766483640.696560.5163132851603718041@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 06:17:46 +0800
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

Hi Jia,

On Sat, 2026-12-19 at 07:20 +0000, Jia Ston wrote:
> Hi Rong,
>=20
> On Sat, 2026-12-19 at 05:38 +0800, Rong Zhang wrote:
> > Punnay prefers finishing a series for read-only auto point channels
> > first, [...] but I'd
> > recommend you coordinate together (not necessarily on-list) during this
> > period.
>=20
> Will do. I'll write to Punnay and Vladyslav directly.
>=20
> > How many models in total support custom fan curve? Is 24 a majority? I'=
d
> > like to see a proportion of "quirky" devices to "non-quirky" ones, so
> > that we can decide if we should invert the definition of a quirk.
>=20
> legion-laptop.c has 69 model entries. 38 of them use LENOVO_FAN_METHOD
> for the fan curve and 35 use the Other Method full-speed switch
> (0x04020000). The 24 are out of those 35.
>=20
> The other 11 are not known to be non-quirky, though. They are just not
> flagged: nobody has reported whether full speed works there outside
> custom mode. I can't name a firmware where it is confirmed to work in
> balanced or performance.
>=20
> The 24 were not all tested either. The limitation was seen on hardware
> on a few (e.g. NRCN20WW, Q7CN, QNCN), and the flag was then applied to
> firmwares whose AML looks the same.
>=20
> So custom-only looks like the normal behaviour to me, not the quirk.
>=20
> > - not enforcing the limitation to the hwmon attributes at all, as long =
as
> > the written values survive across different modes (I guess this is the
> > case?)
>=20
> What we have seen is that outside custom mode the firmware accepts and
> stores the bit, but the fans do not change. That agrees with Vladyslav's
> report on LZCN45WW. We have not tested whether a bit set in balanced
> starts to act after a later switch to custom, because our driver rejects
> that write. Vladyslav's description suggests it does.
>=20
> I would lean to not enforcing. It needs no quirk table in either
> direction, and the hwmon code stays independent of lenovo-wmi-gamezone.

Fine. I have no objection as long as you three can reach an agreement.

>=20
> > Fine. Let's consider this behavior the golden standard and define the
> > others as quirks.
>=20
> [...]
>=20
> > If the unit is unknown due to a missing or invalid LENOVO_FAN_TABLE_DAT=
A,
> > we'd need to hide auto point channels unless a quirk table entry or
> > module parameter has selected a unit.
>=20
> Agreed on both.
>=20
> > Then, will writing (1,1,1,1,1,1,1,1,1,1) trigger a thermal shutdown? If
> > not, we don't necessarily need to enforce the same constraint I guess?
> >=20
> > IOW, why LLT enforces it? If this originates from Lenovo's official
> > utilities we should mimic it, otherwise we can forget about it as long =
as
> > it does no harm.
>=20
> I don't know, on both counts.
>=20
> As far as I know nobody has tried an all-ones table, because our driver
> refuses it.=C2=A0The power-off on LPCN59WW came from an out-of-range valu=
e
> (50), not from a low one.
>=20
> LLT hardcodes the table in GodModeControllerV2.GetMinimumFanTableAsync()
> with no comment or reference, so I can't tell whether it mirrors
> Lenovo's own software. We copied it as a conservative default.
>=20
> What the table does is clear enough. Level 1 is the bottom of each fan's
> ladder, and on some firmwares that is 0 RPM (e.g. T2CN33WW). All-ones
> would hold the fans there at every temperature. The floors of 3 and 5 on
> the last two points keep them spinning at the hot end. I have not seen
> it tested whether the EC overrides a table that is too low.
>=20
> Until someone checks Legion Zone or tests this on hardware,=C2=A0
>=20

I assume you should have hardware available for testing.

> I would keep
> the floors when write support comes.

I have no objection as long as you three can reach an agreement, too.

>=20
> > Hmm, IIUC this implies that such devices do not provide per-fan control=
.
> >=20
> > In this case we should only expose pwm1_auto_point* and use it to contr=
ol
> > all fans, like Vladyslav's fan full speed patch does.
> >=20
> > We can calculate the mean of all fans' RPMs per-level and expose it to
> > pwm1_auto_pointX_pwm.
>=20
> Yes, that matches the firmware.
>=20
> One thing to keep in mind for the mean: the ladders can differ a lot
> between fans. On SMCN19WW (Legion Pro 7 16AFR10H, three fans) levels
> 1..10 span 1700..5200 RPM on fan 1, 1700..5400 on fan 2 and 1500..6500
> on the small third fan. On two-fan models the ladders are close, e.g.
> 4400/4600 RPM at level 9 and 5400/5400 at level 10 on KWCN54WW.

See my reply to Punnay, which proposed a new methodology.

>=20
> > OTOH, does any device have per-fan level tables?
>=20
> Not through LENOVO_FAN_METHOD in anything we have read. The payload has
> a fan ID byte, but the AML either ignores it or we only ever send 0, and
> there is one EC table for all fans. Per-fan speeds exist only in the
> EC RAM curve of the older pre-WMI models, which is out of scope here.

Got it.

>=20
> On the wording: fair point. I do use an AI assistant to search our
> driver notes and to help draft these mails. The numbers above are
> counted from legion-laptop.c.

I am fine with the wording as long as you, in person, have reviewed your
emails carefully. In your other email you made a correction, which
demonstrated how LLM agents are bad at counting.

Thanks,
Rong

>=20
> Thanks,
> Ston
