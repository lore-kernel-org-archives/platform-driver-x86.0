Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349880;
	b=Et9DPs8YI5H0hPRCn2q0wFE1zAGxq5Gf8Kv5hkIloJRdOhUe8Ng+l/gZep2s7010vCgU
	 5cQ/eFxBxAjGIa08GeidIhVN19xVXfjd8PA/ZZ6xIdcQQHs+VgN4pCI2xu8phcY/6pc1W
	 PXDwe2nd7ShP7cgtw44xzfvnt7x0CH8U8GdF+vZfXYczQqWAp/W0a1uZ4Iw2ZJ5Z9wuXE
	 0+OJv+Z27S2pR8eARFBkS5j18FW4RaBszMBQx6HdVTakaKvG/PfBzJDN/N5uHqWPRDd2a
	 jITx+cfdi2BmT0jA0pGwMTaqbJwBCuPSV5q68bnN+Q5KB7HDpjcoqOKyUvOScpVXhVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
	b=p3ePv4WJuacqycgMmSoq3/vCzV1vamrkjl1hCG+VHMX1OfGj6JdXgTX8F+vF9rdcHU31
	 7pVeJER2uYJ5hoc52RL0Qplab57vZ55GlqbtVk9cjktTkqWPHgg1olGkWvBvMY4bnFWaG
	 uDdpLSFTVQ0v2M1j5qG0P981AxTBqR5zSUY9JcaST/8VECY+CoKgLKhHQdj6bQ4O48bIX
	 F/pnFjABbBEgBuRgJqFiD/sUDYV/VXufctAqmubgO0wqu9Z9ypqMTlC12KEsLufU/EohO
	 m8diLm3OK7rtX9aNp3sE75BVEpuHuc1ZbXPcnxjlPhfwaXKFqZSB60QGpL9FegmORcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dke+lFBp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E333606A33A
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 02:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E333606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dke+lFBp
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so318457b3a.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 18:04:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796349879; cv=none;
        d=google.com; s=arc-20260327;
        b=I2sUPz+HzO2Jsiq0/aNfwPoe3kW/JNCvkV6i5alY+S8PWysuTtITpssTV9zozOH70t
         0vcQ7s2U3v+5Ih/SnSOC0UiCly5mnXh+/CvGEXugcZjZKBhE9YD5+jowx37Neswuyf5G
         yPBo0AM6tnoP5eDme7N4dh7q0q2RzEvyC5JqDaGmLkuzv55F1TYTdVRmcNYO2ThGaoqB
         8QmMPO5fhUa5XPohrFTJPIzHXbYQQOcd1yEoZfxCaVf4t9eW7MScO1RDcxEb6Rf8LVZ7
         +dzGlyltYBZXPuyqdRhWuz4CdlgWqngJ2QDPWIcHnVK46AHt5rNyOI3OvQZHks7zoz6e
         XgVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        fh=4rD7zD31IZ8oQZZspLxKMJ6flcDU7kUDqrnZ/lkIKJI=;
        b=D0abdgJxwtdYbfRGZBwwxH8TLZupk6Qd+KRKBtD68OFNA/eXPwkc9tRZeyOLmt496N
         qPTK3C/WxfOOviX/39Aww8kiEGUaTbNub2Tdl2A28cIVJ5AByyYLbgsF2L9CAHynOLrg
         jxHRUzs3+99cvu//8JFNgmxq3xe0i+aDiOH3A8dRV8/8pc0ovrfRCrwZ5MEs2wM7y9tv
         w3QkQqQl7CCUkGen09bX59oLORW2SBir3kHlTRILmnUc6UuHpf60p1eXU7iktcmp1feI
         8F5+wqWu2Y16MBSroka5DBbNW2571uHyiMLsb/YPhXwNEdWUmh2TVpICzjcILBqo3Dp6
         Ghdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349879; x=1796954679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        b=Dke+lFBpJqQn8Y+lfn+qyTWcI63WHTtCnFrHN4jgrPOPQvn+kxClgIzd9deeUTCBCO
         AY8bYh/mjSB3KG8Vg5M0uxHt512mC5nhDEIVBk88hOqPynwr6/Qk4uqINaorxXxWzTjO
         95g+fBgYPaMN/iY8249/1BzY+PI7AwEFgQQBJxsKY1MVtVLAnSUC1f+Q12ioZf+TP6SK
         wvuMKQrMGdEx+OyVnZKghan4jr3jx1bvyfl0mPnppTt5ugfddI8/cKSzWwZhEON4cZOy
         eOVjFAy2RSDsWk7NdaoExjG2uUdTaTRne34+R7zxZG/edfV6JncBv5BFT9rIv9+iN670
         AzRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349879; x=1796954679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        b=jqxotK6EZnW7Eb7XpbzTzKNJbkElOwSRbGZms11riBRXU5qXvBvxvhpdGoUqJgLN6j
         CjW+N7orZwa2OEV0dupjtil0baHo1aJ0lLu+p7U/BzlRIYH1eujnJvU7/p7DYoV5EtcU
         0DTsV0DLbTfZ/EAnGpptH95vrat3kHaCXnKRUt76YP2ABhnf66un9VxLc30SFk0M1xWj
         hSRAcWZrNL6a0BWnX7Fz16LiMIBOp/DJIxjLyN+Qw2cgYlcW+lluIYUVZqXYQ2tezU5u
         MLZO7B+v7YptqRPphsddygZWkUHfvPqRwR75AT42ef6kEH+88Fr2WzE+/BgFQhLAf8Fb
         lxNA==
X-Forwarded-Encrypted: i=1; AL+hErF5HqhvPZYgrm7r0OxaEI9RxdzAyGHQqNIV40i7C8dPzJMR0sL0aUZ0H2aRot1j9Sj2fwmcnysR6PQLsQkp4NqrNH40@vger.kernel.org
X-Gm-Message-State: APuU4Z9lOWlye7A9niGVVKrJXUG+msaLhXLXZs9Q8VkIJmcrhkKq38Jc
	jUglAv1sctJX4ltuevKMhTUomY2lw9YMPvcn5snzLrhJmk02NiWRfU4gyF+9yTZIstgY2HJLM7u
	S3Fjcm5Puc+sTWd2q5MTYve0jG8+gzFcnayJQ
X-Gm-Gg: AZFdTZfbh82leo9rsrbPnl+qBBZcgoZCXldHEKw9Wz5bvH3dkeVf2eXDSRlL8ZyPvg2
	vnueX77yFBZK6+bkOaLcJ5bYqohibx0ycHQMxnEXynFIh7Hye15ZRGaQF0HZrHsvRZ5DnN94o7c
	yHm17Kzq4PZ0XwlEI+RGGJI5wKfvpDtqrrEogaHxGj0Ac+tBP4OTfFY7mEq79rsyOe/iXbs2CAB
	wIpKyfd0JUUMmpODgxFHI8BKHxCXov1yGsqvpvqTHxgfSx2BT2ua1dFjEs1zXUBlRH5UU/qJEsh
	nVrHTV8XFqliK/GhlOST/v2L3xFWM395ZCmFlg2BVDfTZjeAZjUDCUOaWalpJAoYt8SJjuaals5
	ta0j6OdPlkH8ppPpRKBUkdmGYxk6Jx1+7XwYtxs8=
X-Received: by 2002:a05:6a00:950c:b0:8a0:1c79:b442 with SMTP id
 d2e1a72fcca58-8de2752b9dbmr763325b3a.0.1796349879389; Thu, 03 Dec 2026
 18:04:39 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20250511204427.327558-1-lkml@antheas.dev> <20260803221614.59324-1-derekjohn.clark@gmail.com>
 <20260803221614.59324-2-derekjohn.clark@gmail.com> <f8b2c85a-2800-c9a3-4e56-7af4c53823e5@linux.intel.com>
 <58a9c644-98c2-47ee-b083-0d5b19fa5053@roeck-us.net> <CAGwozwGdwhE6Sm6oa2uxx_sHfFNQ6fHYnAhYHkEPQcp_Yb=Z6w@mail.gmail.com>
 <CAGwozwFUTagam+dr0SXyziAMz1MJKcYMYUgrogFcmvEaE1X0UQ@mail.gmail.com>
 <CAFqHKTmQ2R-UAP9rAZzoxe=p-T1_JKPU1NaQ2ijrVg0RXZEHUA@mail.gmail.com>
 <CAGwozwGUAEb4Q9pfd_+aXMw2P3qY376F+usPHdUFO5Q6mV_ATQ@mail.gmail.com>
 <baf91d42-13dd-41eb-88d7-d6311ee0d9f9@amd.com> <CAGwozwF00=zMvJKrjMG7mO18zRqSVF_Pz4DDf+og0giC5oSRcA@mail.gmail.com>
In-Reply-To: <CAGwozwF00=zMvJKrjMG7mO18zRqSVF_Pz4DDf+og0giC5oSRcA@mail.gmail.com>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Thu, 3 Dec 2026 18:04:28 -0800
X-Gm-Features: Aa3M54rrUfoMDhMgP04cVSa7uZfNTtVUeHwTlWjiOnGXbmFw4DATopiU7gsPmUM
Message-ID: <CAFqHKTm=iJrLzHVUma1djb2W6AUF+B_1oNK16GdmM5nJN4-haw@mail.gmail.com>
Subject: Re: [PATCH 1/6] platform/x86: msi-wmi-platform: Move guard out of
 switch in platform_write()
To: Antheas Kapenekakis <lkml@antheas.dev>
Cc: Mario Limonciello <mario.limonciello@amd.com>, Guenter Roeck <linux@roeck-us.net>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	W_Armin@gmx.de, corbet@lwn.net, jdelvare@suse.com, kuurtb@gmail.com, 
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 9:44=E2=80=AFAM Antheas Kapenekakis <lkml@antheas.d=
ev> wrote:
>
> <snip>
> > > SimpleDeckyTDP uses a combination of RyzenAdj for AMD and RAPL for
> > > Intel. When set to 7W, users report 25W power consumption when using
> > > the kernel driver and 15W when using simpledeckytdp on A8. 15W is the
> > > correct value for a 7W envelope on an X840u APU.
> > >
> > > STAPM should not be required to use or deviate from STT. Both of them
> > > should have equivalent behavior and match ryzenadj as the underlying
> > > DPTC hooks are the same, ryzenadj just accesses the mailbox directly.
> > > Using STAPM is a workaround for buggy vendor firmware that does not
> > > control boost values correctly (SPPT/FPPT) and is what the first
> > > generation Lenovo Legion Go did as well before they fixed it.
> > >
> > > STAPM as a workaround works because it uses timers to control boost
> > > values, so they decay after 2-3 minutes to the steady state TDP set b=
y
> > > the firmware. STT boosts for as long as the device thermal envelope
> > > allows. STAPM is deprecated by AMD, only STT should be used going
> > > forward. +CC Mario
> >
> > It's up to the OEM to decide whether they have programmed their firmwar=
e
> > to to use STT or STAPM.  They should not be used at the same time.
>
> On BIOS configuration, not on runtime! The patches here based on RE
> configure STAPM on custom mode on demand. I did not even know this was
> possible.

Antheas,

The DLL is a bit opaque, but from my reading of it the expectation for
1T8K is that STAPM (They call it AMDSTAMP) will be off for all custom
writing. That is what my A8 patch reflects in this sub-series. When
setPowerLimitAMD is called it checks Should_ResetAMDSTAMP, and if true
it sets Is_On to false and clears the bool. This is human readable in
ILSpy on the API_UserScenario DLL that comes with m center if you want
to check my understanding. Another read on it would be good to clear
this up.

Thanks,
Derek

> The purpose is to make the "custom slider" behave. Lenovo did the same
> thing on the original Legion Go because they were not setting boost
> values, and STAPM decays to the correct value eventually. Should we
> bake this in the driver?
>
> > If their BIOS/EC is using one and reverse engineered software is using
> > the other, you will expect problems.
>
> Correctly implemented ACPI should 1-1 match both modes, so we do not
> care what the manufacturer did. Caring means their boost values are
> not being properly set.
>
> Antheas
>
> > >
> > > This points to a BIOS firmware issue. You should consider getting in
> > > touch with your MSI contact for feedback and to plan a fix. I do not
> > > have an MSI contact. And yes, I am not happy my users have to rely on
> > > third party unvetted plugins for basic power controls.
> > >
>
