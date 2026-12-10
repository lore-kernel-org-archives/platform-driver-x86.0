Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796877565;
	b=H69RSBbDIVvZvF+/RuLKYjByTLxspay7aVMp325AbRx98xJPD61r9fJKL1+tHtfA8rDH
	 9/lgu1PHrsc6RRUxJTII8eisJ72kywTuAEWhFCLUT2RIW5obNvgHFgj6fNsLnGc3qQAsa
	 PWV+Pre1ZpVBsFBS+nJdSF6ELVItaVtwkJbRlJiTwHKG4yD/2bhsowFdBfmdwbyi6LGBO
	 rJbLhbJWm2YdtBS0ALrBjzo1Xwy8ETLmd0w/Qujb/T3avFr6sHc1D5hEUNOO+eufi+dT1
	 89eDhtRxxGxtyjhHkW4zV4xTg4js9FtFzOrgEAW3T4x1S9CgINFp1M8IIVYCASmFqUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ldz+uUnORleholiz5NuG4bhd9GAFvM84z4SofFkPKqk=;
	b=GqAk6RYntyVkXtUY+T2WCmcvvrssYv7MjyuT15EwVw8BslckWEGMD7c3qi16APFabldp
	 N7suUEXnH7YjUvRr2EEfOndkzlGbsm20gjH8252vFVEN/n3Z2WwrwtSLk/JA0UgWi/fjn
	 f4Bu9jGZwS33xMlYuee4L9yrfu+stPbeKVsbC86qH/OO/WdanaoRdsVbbu7ytL5tbcZUY
	 U1KeahEWjagwJOxfMSTlKzDsOcTwc5PImfJIIhdoAz+w8L/1DxLKNjmAWddL9tT5y5BkC
	 iuQ6zkJd0TH+9eUqR23f77e4idnoHE80UX4rS1MS1L7wat/Qel4waalVycME9AEZC1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgYMGLsN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19F9606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 04:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgYMGLsN
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso2339661fa.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 20:39:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796877563; cv=none;
        d=google.com; s=arc-20260327;
        b=QAEgoaUIl0k6vH5lxth4l1Ak2g6YMcAqikG5l25/ordKCzmP3jm1QBz/9U9MbpT5YM
         S58fShb5sixai5DgfQCT/6rwD8LmBt9cSwLg11SQJqrOI9GJ6cThwGDmtvGvOZ3sYmUh
         uSWBgjyB4D6ALsTjo/b+t4GEPNoxtvFgsUUB10MJan6bOmIzkhy1rqwuFbvizG1w/pXc
         iF39jZ6h18LPNhl2R8aJz4NjedB3BjMKJymBPadgvstCpsKs1g3t5rf51u0O43Qvcnn6
         LHh2Tfi7BnsELFe8DyO56mNu5sdNOzCYgJTZhH1YD36aNqLrx5VT+mD7E8KYm06yaso6
         Z7LA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ldz+uUnORleholiz5NuG4bhd9GAFvM84z4SofFkPKqk=;
        fh=j0bQSRAub494j5gnDOdmA9CheO3vZQorbxvYfT0yFqY=;
        b=BTvHcdsi/YS1LjG9olkz0WmfZRAf/1UtB7Kn0Up48EQ33XAwcLclHsGwTqaWEO1AeX
         uhryeGrVa+PDVqGe1Y7NPtPw4CFDvYxNQYZ5a1glhDtpehL4iEe04atX8oa/NO4ojIMv
         qL3YUqAn3k8nToLh7WXf1eEXgQsRONFnyP6Ti5V2wcWiPRUFyIA/7f2bSi++5qCby8X/
         t2CcBBSJCOae0TfHuhwhTiatHFd8vWxmgRyyoq0NmqzkuCI1iFeMhHTVrPNafklQdyQm
         hsTwx/bjeOY9JeHRIsjZDTlGm2lGfjcJAp/dMsT3SrgL11wrXbdG7V0glSkLMGpfliPI
         rEYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877563; x=1797482363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ldz+uUnORleholiz5NuG4bhd9GAFvM84z4SofFkPKqk=;
        b=JgYMGLsNxH7Yk4aXXbNQcAvu6ixvTo7zgxgLey3kF1LSqbxk9Eeoho7dz/Asw99g1h
         JJ+TziP/X3hWlSTBlVwgsME6TvPVMMtiyeQd9MZhk5srFwbgfzGilC7VErX499uNO6Iz
         fljemFRRuHaWjSzywfVBN6TJjfgW6yL+kIWLBn8jK5jKtXWCer3jTtO4jxSbALyRmSY4
         o0pNX2EhDYrxyxU97Jr3kcfaXk9a5SeHcIaDGNNpO87F9gi24FSORTm1fM2dHvovPMAW
         NtdETtcfBUummGmHv34ThQ1w4FmULlOE2gkKPX4Lwaf8pyCZWU/X0KAotnEM2LtZ5E7k
         0jNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877563; x=1797482363;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ldz+uUnORleholiz5NuG4bhd9GAFvM84z4SofFkPKqk=;
        b=vjPf9YJ8rnKcY++a1C6UtWKXUZVoG5L3w/NVWJEW+WSY3oaQ+GZfrjFmbT0JyQmXNP
         Y5dHEBB2/07evY2JK31LaIXnttCaAXOUYdWkweYgqDz2Qz193Vo6TDCZ4cOOHjQBihmw
         QKWDkfdR19xDi6WInyHUpnQOjFx7imZ0S3YW8pdxflRJkkHY64MfjEE4vl1alkBaOJeB
         sXoarvTt0ndck1d1DeIPatrmsFDRe8dfdrCIXXQyMGf7o+ntWxMqAvjyRY1zWxWtyKJW
         aXDtEvDWTBtzD5nhmKi8mJyQEmhxBbM9Oeo1iifJfj79cVbDA/bpCQLKrUcYsAUt19jh
         JBmQ==
X-Forwarded-Encrypted: i=1; AL+hErG0p/59TrKVJLfuCmkrXzvq6/n2w7sku6Ph5CltB1En12ph9a2ie/ERdeN5zsMp8mRjYAOzupRlosz/JdiJiaohe+hw@vger.kernel.org
X-Gm-Message-State: AB4q+uHlgBvdsFwacKcwYxI6rEDgbLQEm3gFuK9funG8um340hP3HC5P
	Jxj5s7+e/lijapuBNut6QMTQ5Kdx/sb5VOQXxOEHes/BmcuWqnKz7LfXb7TL+7JZkPgbyCxEUnS
	4ZU50nsHoyvv8XuOTor8Zn8+JhiALSKc=
X-Gm-Gg: AZFdTZfIfB4XhnZfppXjK2t+/f0c3ogEDZRa6Knz/l/BnlkVjh+PSxq+MVmgRC4EEcd
	bTeD1KJaCHYAT+fXzl7YilLp8eNrRmoHxfRONQK1pph7ogBTToj1+qBvqxv1V0w1m+GKcxCCngR
	FAGwXvvCy11eII6xF69ec+RPwIIuXZORSTDEhWMiJ5qDa5KuaPK1Z+fHilPMRqS2ixMaXpDe40d
	Gv+WK7ogTzlY2HrXFQMqOVL3IrldQ9clF6NkSunpykRUlwkUh709EUh03p/1KMvqKE+xGLy30Zz
	gA6LfK2h+bcRMImR9T0VuKBlR277KyAbyxphNcJaWwEnkkrVRliwt2xBtQxxEI67rHPBZVR5JvP
	5ohCNgcrfUQD0nsFR35xChGScghfU7OFdj0AT
X-Received: by 2002:a05:651c:41c1:b0:3ae:68:d085 with SMTP id
 38308e7fff4ca-3b04481950cmr10850931fa.18.1796877562643; Wed, 09 Dec 2026
 20:39:22 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209111747.564-1-yogeshgaur.83@gmail.com> <axmIMb4GDtMBYlLx@archlinux>
In-Reply-To: <axmIMb4GDtMBYlLx@archlinux>
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
Date: Thu, 10 Dec 2026 10:09:11 +0530
X-Gm-Features: Aa3M54q_j6hokTDhM9w_dOL7TLoZ9Y7DT_k8Swv7n73olqfRlrf4TmypIn7WE54
Message-ID: <CAG6enPx0VtOPgYSZQs_7iKtCbYVvShrJEcvTp__MHjcLpexmEA@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add thermal profile support for
 OMEN MAX 16-ah1xxx (8E9A)
To: Krishna Chomal <krishna.chomal108@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 9, 2026 at 10:33=E2=80=AFPM Krishna Chomal
<krishna.chomal108@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 04:47:46PM +0530, Yogesh Gaur wrote:
> > Board 8E9A is missing from hp_wmi_feature_boards, so no platform_profil=
e
> > is registered and the GPU stays capped at about 110 W.
> >
> > Add it with the OMEN v1 no-EC thermal profile, like 8D41 and 8D87. Leav=
e
> > the fan profile unset, as this board's fan table layout is not supporte=
d.
>
> Hi Yogesh,
>
> Thanks for sending the patch. From what I can find, it looks like fan
> control is supported on this board, can you share your acpidump? I am
> curious to know why it is blocked.
>
Thanks for looking at this. I don't have this laptop and no dump is
attached by the reporter in the Launchpad bug
https:/bugs.launchpad.net/bugs/2190872.

The fan profile was left out because of what the reporter found in the
firmware, the GC2F table on 8E9A describes three fans and builds its
rows from CPUF, GPUF, PCHF and NOZS. Looks different from the two-fan
layout the victus_s fan table parser expects, so I kept the fan
profile unset rather than risk wrong fan control. If fan control works
with the existing parser on this board, would switch to
omen_v1_no_ec_board_params in v2.

Requested the reporter on Launchpad for an acpidump and fan table
output, will follow-up once have the requested data.

Thanks
Yogesh


> Thanks
>
> > Closes: https://bugs.launchpad.net/bugs/2190872
> > Assisted-by: LLM
> > Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>
> > ---
> >  drivers/platform/x86/hp/hp-wmi.c | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp=
/hp-wmi.c
> > index 0069af86800e..2a91fff91f1c 100644
> > --- a/drivers/platform/x86/hp/hp-wmi.c
> > +++ b/drivers/platform/x86/hp/hp-wmi.c
> > @@ -183,6 +183,11 @@ static const struct hp_wmi_board_params omen_v1_no=
_ec_board_params =3D {
> >       .fan_profile            =3D &victus_s_fan_profile_params,
> >  };
> >
> > +/* Thermal profile only: the fan table layout is not supported yet */
> > +static const struct hp_wmi_board_params omen_v1_no_ec_no_fan_board_par=
ams =3D {
> > +     .thermal_profile        =3D &omen_v1_no_ec_thermal_params,
> > +};
> > +
> >  static const struct hp_wmi_board_params *active_board_params;
> >
> >  static const struct thermal_profile_params *hp_wmi_thermal_profile(voi=
d)
> > @@ -373,6 +378,10 @@ static const struct dmi_system_id hp_wmi_feature_b=
oards[] __initconst =3D {
> >               .matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8E41") },
> >               .driver_data =3D (void *)&omen_v1_legacy_board_params,
> >       },
> > +     {
> > +             .matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8E9A") },
> > +             .driver_data =3D (void *)&omen_v1_no_ec_no_fan_board_para=
ms,
> > +     },
> >       {
> >               .matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },
> >               .driver_data =3D (void *)&omen_v1_legacy_board_params,
> > --
> > 2.53.0
> >
