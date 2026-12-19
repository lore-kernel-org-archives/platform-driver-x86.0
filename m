Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797717435;
	b=wAPyOWLo5XFfov4r5f45C2C8M5xXJqTs5lExDj7jcmfekSX8qHjHe70eE4vqY70ngStR
	 f27FN8RAzQqHEUBit7m8etS/8+wlHb1EnnYoWqwsTHBWBdlE/B8YeKrSej5IF2BsexDpO
	 ldCnOkCckCymuaTSwByR7wQkzLN0+43+pCA9WmDFQjpLPfhST4DccBVW4xN9efPglMabK
	 1QcPiXM292Z36fhleaQGu4CY8abs2gXDMgrN1za474jqHZmU5pXa6sGzreqlpdYgIHBVi
	 HG+WWOBT2h6Do7Yvz5DhK2yXD35wzbB6S2TbM+xKxRERCIWZcMbL0U7LeulkJB7ShNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717435;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=mMhiv228h3Ucpm5m4gpKlIB3KRkc5ZwUZNahWBJbSk0=;
	b=okLxDfIrcrAg33cpuGw0TmxsGturLnFdplTJEsY9WeFeKeZe40Rjs0tsUWHz3Prs3Suw
	 DP9SOsMFDmM8eiHPKA8pWirLaiHLbN4n8Bn4lDh9gZ8WgevRS3cgUQlyaZS0z2i/GqEos
	 aMjqQ6Z0DQT7Abdw6cvk21l4V8Gf9so6ctnZ/mjQZl8NlwGUBFNw0iJIcz5kfOOpBQpU2
	 hxOXWnAfqL6mQl83vm1PXSVjCjavswDAQtpnMTJTEo2JDk8bR5T6j9ScR9WIK39sClNpq
	 NcZTf0icWk4nS85yVgMXocNKP85fwgdLJReFD0cpJr854HWTwZ87ey5dx70Qgbg27uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=grZ6wdnJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.13
Received: from sender5-op-o13.zoho.com (sender5-op-o13.zoho.com [165.173.182.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E029606A32F;
	Sat, 19 Dec 2026 21:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E029606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=grZ6wdnJ
ARC-Seal: i=1; a=rsa-sha256; t=1797717419; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=WcwAGC9xisQnDwqsU0LrAXVXiQwsjHFAlBeV+17UQ0CShBbNqofnW9KxIeR4xifB0FnHzvQZanwmdGCOjCzU85uL197vwZz4KUp9nm7Nv5h4PSVNyVibP+fAgeomy/mAT/AS1Af3Ww2knY+WNFs7Iv0lA8KI/4bADTXCzx6nFRg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797717419; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=mMhiv228h3Ucpm5m4gpKlIB3KRkc5ZwUZNahWBJbSk0=; 
	b=BHzgP3x3sXK0SRe4oo7HTHgururRzIojIWjQbRSm8NFBvmuDNqlo5d6ptNnJNKEzhXevH2UhMsZnsk/BbLp64EhMZjQTmOO9XgNyOFUGaRUE1JKn6TkP/68UT0WCeMtFHGfG4UcyoW53Pf7t2uaXNjqdvvnK3CAipHeZxow0oAE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=grZ6wdnJHMQDqaadH0GTUojqZqTCWB9/iMkCo4dA5qPjhj+I/vEHxEgCd1hUNCohxv18XmN8smhn+m2djb5pcLAPWhD5B8hfyJIC3MWeBNziJw84QJsp9DkrBhEfugw9TVQhE6ESb87nDE8DWiJNjsqznN7gePVOxT4sgSJw9zztgLGARuSoNVmH4RT6+hABo+Zqx79xAZZYbFuGTEIcD+K3f79sXzV7C/3upwfuTFRgrN14nLil1WTvlQMhwc2AtAYjFFUdiBhqjBweW8vZwnk8nwbEXu6+pyssRNT2PWgCnRahLKU+3Mfc4of0E0Hp2NvTuEwIfwMEmKvs6qU+hg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=mMhiv228h3Ucpm5m4gpKlIB3KRkc5ZwUZNahWBJbSk0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797717417336476.17300200607417;
	Sat, 19 Dec 2026 13:56:57 -0800 (PST)
Message-ID: <05b977be4ac2fc4bfc4cacd53225ea56326fc5a4.camel@rong.moe>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan
 curve support
From: Rong Zhang <i@rong.moe>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Jia Ston <ston.jia@outlook.com>, Vladyslav Karpenko	
 <karpenkovladyslav227@gmail.com>, Aditya Dash <mradityadash@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark"
 <derekjohn.clark@gmail.com>, Hans de Goede	 <hansg@kernel.org>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?=	 <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org"	
 <platform-driver-x86@vger.kernel.org>, "linux-hwmon@vger.kernel.org"	
 <linux-hwmon@vger.kernel.org>
In-Reply-To: <CANw-i3mEg8V62-M0Has5BA3c4qLY1Pbc1KYcv7=++xs-ncx0Dw@mail.gmail.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
	 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
	 <179761362567.524388.7867011146823368110@outlook.com>
	 <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
	 <CANw-i3mEg8V62-M0Has5BA3c4qLY1Pbc1KYcv7=++xs-ncx0Dw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 05:51:51 +0800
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

Hi Punnay,

On Sat, 2026-12-19 at 19:06 +0530, Punnay Sharma wrote:
> Hi Rong,
>=20
> On Sat, 2026-12-19 at 05:38 +0800, Rong Zhang wrote:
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
> OK, Sounds good. In the 35 ACPI dumps I collected, Fan_Get_Table never us=
es
> the fan or sensor ID, so I'll always send zeros for both: {0, 0}
>=20
> I still have some questions, and I think it is better to ask you:
>=20
> 1. The fans don't share one RPM range. e.g., On SMCN19WW, the
>    custom ladder of the 3rd fan goes up to 6500 RPM and that of fan 1
>    to 5200.=C2=A0
>=20

Hmm, that makes the whole thing quite tricky, sigh...

> Should the mean RPM of a level map onto the mean of the
>    fans minimum and maximum, or onto pwm1's own range?

...since you asked about pwm1, could you confirm how many models:

- support Fan Method (i.e., custom fan curve)
- support Fan Test (i.e., fanX_target we currently support)
- support Fan Full Speed
- support Method + Test: tricky if we need to align the range between
pwm1 and pwm1_auto_pointX_pwm
- support Method + Full Speed: mostly fine as pwm1_enable =3D=3D 0 does not
conflict with pwm1_auto_pointX_pwm (pwm1_enable >=3D 2)
- support Test + Full Speed: mostly fine as Test is preferred over Full
Speed
- support Method + Test + Full speed: mostly the same as Method + Test
for the same reason

>    In the two-fan tables I have, the ranges are equal,
>    so both yield the same values there.

Hmm, I wonder why they are the same. Could you dump the fan tables and
attach it in the reply? Perhaps each level maps to an internal PWM value
and thus maps to different RPMs on different fans, therefore the hwmon
PWM values (interpolated from mean RPMs) are correlate to the internal
PWM values.

>=20
> 2. Which fans should be counted in the mean?=C2=A0
>=20

[1]Any fan that:

- has a valid LENOVO_FAN_TABLE_DATA instance
- is controlled by Fan Method

> I'd leave out a fan that has no
>    pwmX because its limits are missing or bogus.=C2=A0
>=20

This depends on my first question.

> Also, there are some
> ladders that
>    are not sorted. On NXCN19WW, the custom ladder of fan 3 is 0, 3000,
>    2500, 2900, 0, 3600, 3800, 4100, 5200, 9000, so the speed drops at
>    levels 3 and 5. Should such a fan be left out, or should the whole
>    curve be hidden?=C2=A0
>=20

What about the other fans on the same model? If their speed drops at the
same levels, we can sort levels before interpolation.

I think we can collect every known model's capabilities (Fan
Test/Method/Full Speed) and Fan Table/Test Data dumps, and publish them
somewhere for reference, so that we can have an overall view.

> If fan 1 has no pwm1, the curve stays hidden in any
>    case.

Fan Method doesn't depend on Fan Test, so we don't really need to couple
them I guess?

I can think of another methodology if we want to decouple things a little
bit:

pwmX_auto_pointY_pwm: visible if fanX satisfies [1] above; read/write
values are interpolated using fanX's RPM range; writing to it
synchronizes other fans' channels
pwmX_auto_pointY_temp: visible if fanX satisfies [1] above; writing to it
synchronizes other fans' channels

In this manner it should also become scalable if future devices supports
per-fan curves.

>=20
> 3. In extreme mode, many firmware families return a fixed 1..10 table
>    from Fan_Get_Table instead of the stored one. So that this isn't shown
>    as the curve, I'd return -ENODATA=C2=A0from the auto points unless the
>    current thermal mode is custom.=C2=A0
>=20

-EBUSY is preferred when can't control of something because others are
controlling it.

> lenovo-wmi-other already gets the
>    thermal mode from lenovo-wmi-gamezone for its firmware attributes. Is
>    that OK?

Ack.

Thanks,
Rong

>=20
> Thanks,
> Punnay
