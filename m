Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795994086;
	b=KM0xWDDffAOruW1FL74+un4VjtsEOt7ASBeexM11PVv4oyoHJORr27NscgxebjEHpoxW
	 HQxi1osbr758W3zCsOpMIZ7+jVqP64xA5CQcxFSnVR+ZJzFmQdQaiV4Wy6LWsFNYUMRVY
	 fhowrJOSXeQzFcE9cPMMTpZQWvvROuWJ05Rb6gtkGXqL0CYDz7sxSHUQSgx/6ECcqvMmk
	 1O23qNDg3m0AyUkFqnYdcMPDiM+jqu3UwmIPzQEPiaE9cjDQTJgQv7C4mBx1SwkJ0ZXjH
	 cn3R/q5Pu4QkJA6l8I7ZEvNW5RtI/AQxBJsBUcuIZLjYvIaGphV5vmjDvRl8GwDjtuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=w++VrqNqxFNnrXmcBYnx0pK/MKdYNGGJTrGlAwp9FIs=;
	b=LPdgqz+8sGCxWDMMcb2W8dioqWYR/NM3WFRa4q327kuJEhlD19ssAEt3cUt4yMrHNMNL
	 SzD55G1thxsxjtSNP5w6nCREX4nPdZgt7BExH3u3Ssbku0DC8NND0BLYmRJFjh2WxWtXP
	 hFVFlp8oScspN7EHxz/GqO5cOKRsQdk8C1ixKTfKF+bbNS/s/6w7HRz273pgp81OrLVTN
	 6X+DlbEvIoHp25U8yRG1Nnb6OriC3KKzp5Y9fOMy9HbWc8xjNFy4USbq65JOr6pTC+UTS
	 kLCo6Gei+YnJfu07F3tvJcTUmE4n+Rlwatl+l0/893YX3Xq/cgGI+4HuDe8TTcu+1WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8d1oIs9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAE5606A325
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 23:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAE5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8d1oIs9
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d26094beso80548057b3.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 15:14:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795994085; cv=none;
        d=google.com; s=arc-20260327;
        b=VdJ3ltFAsK3tsXVF5+2/0l/Gfc35oXkDSFAexhkpmAc0iWNi2w5JtdbTlcByzl0gjo
         dVPufLqjxRJ5hfdgtJ7V0HTjOwssdYPiycacUXyLaQIEMwH65Y5usbwa90IW4vCa/Dnq
         kom/5UKQ0MTZVXrRsPfCW49I9dM076xxOGTIAH+Wgk/Eir6lHjlYM1bPpsIqQJVOD/+z
         wmUCDZPjD6vwHF/fbJ6Fby1JIesIMEOKEYX4mgzqJJB3DSjL5M6Q1fN7AS8vlXjIrFrz
         WNc2C7ueIelea82w6/8gARPKjTaTCj4B9AP/5LAvlcG+tE5wmgz9RyNpv6wZnrkz3bs2
         pf/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w++VrqNqxFNnrXmcBYnx0pK/MKdYNGGJTrGlAwp9FIs=;
        fh=zWP4HteR4YCKJQJKwERtBB28gJZDtDTkDKEnaeW5cXQ=;
        b=St9JL307VzoK3qRCOBjsnMToBKL4za7AiSwccIFvGQ/I+RYBo5kCMptq+n2vNJC1cY
         FQ79fQXEtCyVYxEQQTwNRj95PPCywPdhYgQQGseGOQqwyLzGxfmzKHbT+i7ULZZeyXBo
         wXhQjxGP8sOF5EM+PK9AgWgKR2vGmfMnJ6oUc7OU/Wkb2tCP5dURfsUxsgtKL43qwncS
         V0gY9Vm+6J1rD5YhyIk4HShmb7CGbItIZVAztpe7Mpr9aV9Cuh6Q8rrnda4s+S8hx4wW
         /98M8QhJZA1l33Lhfoa58Zwh9nhIJJAAvQ9lHBj/bfIUo/SJJf6yw+5P/GbeLRVtEHut
         ITFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994085; x=1796598885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w++VrqNqxFNnrXmcBYnx0pK/MKdYNGGJTrGlAwp9FIs=;
        b=E8d1oIs9tBT6+Xu/OBDl9GcsZuv23+669Q8sidfdn7I4VW1b4NaiUDPv3XWma/m/zz
         JOL/v1uTXredQImSMnoQR2EV8W/r9zEY1tmuzcszv5/75GewNXM2TBT6oX5REh3OT/oI
         jFOttvdVnKcu8i8f4/hiypZlzsC1XnpOiIDs757qYktYmysZOgABxoxInuiY84g50h5w
         EB2+L0CncuvrRduSjXsqlgMBVZT3hD/nofcJfxaro3QyuCQHbWcol2GoSWNLtp9Wj/uD
         QXEppG96Ac1AicJCMfM6FSbBLSoQbF4BjvckRVX/Z9bYU1x5CxiFuES5XMq3FzUtHpGf
         BU6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994085; x=1796598885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w++VrqNqxFNnrXmcBYnx0pK/MKdYNGGJTrGlAwp9FIs=;
        b=sjweclgPfbCfIalCT2lGTHN49uTRdVE8DlkipmfoYlVJkGqSd8exyc/YTFKEF2bqSV
         XjUjeKFWaA+lx+gZ/ghM/450p21T4fNEGyUPsBtvKf4+F5D68KfjV4LGmfm5Ti5e+u89
         nBF8zTlkmigrEOCxII3F5gMLEoo4l2nUCoC7zsBOl6XYp7f4+GZGdQPT9L4KYvD0Uxy7
         Xg8pfLwo22pP176Cl3KaXr9J/wPSyNEA7wopeq3dLdxiKslU+feAeN4c+RvG/Qq3kVWA
         ifxaWmVM3EcN4miu5bixHXOdcAhov5w3tMin1wW7m7QkIrPeC1tpctX02lHCS2lmr1Ag
         4lSA==
X-Gm-Message-State: APuU4Z/qf0uIy7BTgEmTyqmxNItSZxKd7FveAq1FoDELtS3Mm7SzxxyW
	JJMJW+BjkF1zVQgicQHpLSXyXzuhaCF3V/4C7Qiq4vSseTF2hHOlWokymy29obFtacCXcf3BGSW
	eQXTrUisqpZfcZu5FJJXJI5JnyFj2LP9ah1oRLNI=
X-Gm-Gg: AZFdTZfilqJ3JOK2piLkc0fdIKorErykUVBOGjPj5ijQ+NnfDQm5YbANFfeufi4T5dj
	/SP0MKOJSlBdvlKMQkmowCnf2v04nuPI4t1ArpBPA5X7XY8ttDsNcKHmA7+OeUxXHohFTFk59On
	EOg4RhdhmE3kj69w2Fi9RKj9VGoUNze15brr3w9ONm0bBL5/LynUMDGBgL7xunwH5tqWYLa4LUm
	OlhfBgjuRs+ljw4xy6LRZvK6bDLpowXigMkNofhGuRoX5DlUMlQ1HcTHXWltog+fntpvXNNTtos
	BJe853cmMYsOYdFUO9j/5HE+syfCp7mQ20EA9+zdkcMj/wY+Vw71qQQl+xALc38j8I86yyJv2ba
	OyeQlFgFZN4cTIemMn6FYTOUZ1/8CJ+AQsxGqFow9OWLOsL8aXZWyGm31E6Iug4jN0Ks1qLJCNp
	h77W2p6YxWLutpTmF5ugplO8gCKHnjojXWjPnQ+Q==
X-Received: by 2002:a05:690c:9690:b0:8b1:2b0b:eae2 with SMTP id
 00721157ae682-8b5204e0a3amr140709947b3.43.1795994083881; Sun, 29 Nov 2026
 15:14:43 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJOGg3x1KWjXrMpXoCDEMAV10i4Utk8E+hoJx7UW6Lr3uDkbEA@mail.gmail.com>
 <e46ea453-5a56-4009-8b33-900166345905@gmx.de> <CAJOGg3zRpJeaoZh=bSqcH7w4exu1Dvcwi73WRBEO0sfbFrpqKA@mail.gmail.com>
 <377e5035-04cc-4424-ac4a-890921b209ec@gmx.de>
In-Reply-To: <377e5035-04cc-4424-ac4a-890921b209ec@gmx.de>
From: Julien <julien82453@gmail.com>
Date: Mon, 30 Nov 2026 00:14:33 +0100
X-Gm-Features: Aa3M54pyGV9jlssWlQe-ZaXL854UxTU6p_NZRNbwsGZH_d6dnRztb2ibcc76SlE
Message-ID: <CAJOGg3yE6mPStHVa+z1sTOnRpUZU3g8rJjjN3tyGCcLOkZG9qA@mail.gmail.com>
Subject: Re: [REGRESSION] hp_bioscfg causes boot failure on model HP Laptop 15-bs1xx
To: Armin Wolf <W_Armin@gmx.de>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev, 
	jorge.lopez2@hp.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 30, 2026 at 8:33=E2=80=AFAM Armin Wolf <W_Armin@gmx.de> wrote:
>
> Am 25.10.26 um 12:34 schrieb Julien:
> > The same thing. The system hangs as soon as I load the module. I think
> > it is a firmware quirk. I'll try to dig more in the next days.
> >
>
> I see, can you share the output of "acpidump"?
>
> Thanks,
> Armin Wolf
>
> > On Sat, Oct 24, 2026 at 6:01=E2=80=AFAM Armin Wolf <W_Armin@gmx.de> wro=
te:
> >>
> >> Am 22.10.26 um 16:29 schrieb Julien:
> >>> Since commit 467d4afc6caa ("platform/x86: hp-bioscfg: Fix automatic
> >>> module loading"), the hp_bioscfg module is automatically loaded on HP
> >>> Laptop 15-bs1xx.
> >>>
> >>> This module causes the system to hang during boot. Blacklisting
> >>> hp_bioscfg allows the laptop to boot successfully.
> >>>
> >>> Sometimes the screen will go black but there is no kernel panic
> >>> screen. When I get to see logs, there are no messages related to
> >>> hp-bioscfg. I suspect the system crashes before it can display them
> >>> because on a normal boot the next message I would see is "Module
> >>> hp_bioscfg is blacklisted".
> >>>
> >>> I think the hp_bioscfg module should be disable on this hp model unti=
l
> >>> a fix can be found.
> >>>
> >>> #regzbot introduced: 467d4afc6caa
> >>>
> >>
> >> What happens when you load the module manually after booting the syste=
m?
> >> Does dmesg contains any interesting messages in this case?
> >>
> >> Thanks,
> >> Armin Wolf
> >
>

Sorry for the delay (and the double mail for Armin). The issue comes
from the ACPI method WQBD called by the hp-bioscfg module when it
initializes string attributes.

When I call the method WQBD with the command "'\_SB.WMID.WQBD 0' >
/proc/acpi/call", the system freezes immediately.

Here is the link to the disassembled ACPI table containing the method
WQBD: https://pastebin.com/aY7TL7df.
