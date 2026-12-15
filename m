Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362173;
	b=sxzwUlpCOddXWzE8SqVBcNQVlzguEvtp6sSubv5yLFJlOcpry6YBmE4x2tQkZvlpVwlr
	 vkt2u5W2bqXfx32G9LX98xClCw3qmHiPv+EV0D+Nyf7J0bZNik9vuRtUTuNnvHYh6j6ws
	 GlyxKi2fZjLNAoQwsLMdIicvc1rlk9mT4lBQsLAWbmmHe17ch8xDSRRW0zFRXhK62xFbG
	 i38lRi7SI0/jfyY7uxVj5eQT4hhxSKBYt/E56t7+io3vz0HPMdjBRgzzyJ6FPRYqFOyVB
	 2O+EibTJ+nfu0rILQSv3jdmdpDB5LnBIVLzhKaYtCWDamUxyU8VcVDhO3qZYt8O1nHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
	b=NNsRLyyx0n+byAQvX7Rwj3h07j6sh97hVlihWW9bycGiC19ZSOrTitepqp2JR6hIvdhE
	 /CnQZPkyW36VAZB6ZABPsRNoWrRgYuIIp7Klejmpp0dZmbxj9xfgrIv0uXWBQqfIXIgoS
	 V8R72oHksDOp5b2GupC3Q+pBZ867L7cSnvAcqqk0IwQkA4VqdkK+GgFmzMB/QcxkQ804+
	 +ZL4Ju7ss5IhUCjNFerci3NQV+wcAOuYiMYR5CdPnSRDYLYXY0GueGl9KY7uNXcPZq0NG
	 dfnVxG/Zm9/qjU6O9fTesw3N65gwt9cky7XSpA3IIZDjnBFYuLXA71UiepSO6yPL1zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PX5h/YgK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F691606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 19:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F691606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX5h/YgK
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f4f5bf835dso8611845ad.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 11:16:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797362173; cv=none;
        d=google.com; s=arc-20260327;
        b=AzZJhy9Si2x0NFvEXYEwrn6QmdkRRNq+NXOpo2JDtbK70cSEkXw5TnCSLulxBnXXYU
         w8PUekgk8h5TH2kKYJ47zGEpvxhNTOpn9Fhk7XrxmcnKuRTUc2fs26Sc8lYIlCHCbkCX
         ONljj8j5PykRjEvH6TnrG4IVzjD53PNMMG08ZNuZzbIIlCtzXohBxF61Sq9lGq926JJ7
         9JX2Ay9skv8Pbyr9UVPzrg3VUU04teMGyg17TuKOEPx9/dXpRc/ju2tfOCHZKlY3GAPa
         CsHic35AqUlhydDlFpjFI7XcoiLIALR4Fm18iWakkO6ysrqFVgY4/PjATEIUyCIQNyGP
         /6RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
        fh=3NLEs/tgq5xhkX2E9LORw3lhoA5vMW+jHFX90ZiiJJk=;
        b=et22ZSD7ZUNTEYmGxjy1dBHPUUa8y3LY25MOvDgnXBbkl19mTU9RTd9o5pEc5daHBr
         PYFoa+/m4HqrXS78VmpWaConeFGdfOQL6arBLK+ZZe+5WGlnDZgLAkmtwFaPF1iXZUyl
         /10fFYRXQbNSZ6GMqRtlPkgsMhMGIxk1GWAhrN/u1od8bdvDE7XRXhZ1FLy3lacEHsmu
         Ic9MT40aJ9t1N7mgMqdAu00rB5tebZAguPoLDPvzSOJDWeTsjJXVY7fqx0ch1ZikUKaQ
         3RgXuRW6uimtv2L75lITJ54WkwMpOgAeaHpk0VDwS2J/yjMU3EybTDlCfu9iuCDeFxRh
         0rQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797362173; x=1797966973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
        b=PX5h/YgKAmAkm5Q6zR7Pp4nczH+6pfEAWQouGLCovty/qkgSbblWLdlCOLKNZ5h5Lx
         BFSfvhGTtXQ6OVmLLE98rzJKTMjJ0ELx699qJsi3FW8s8C9EAM5BVc3UAv4ZtNLddrqD
         1wFRWUQGpecA2uO7Zukow4lCZpiCLQ6cJ3qcNdhQpZzZGobs3vCeNgtHTYIDeykdp2Bn
         fo5E2+P2tsw8A7Hrlbs5AtRS/kVEugMjHDk5HyQ27QCciWlUitcMeqDgNFOJ9A1y0zjW
         tl/dglqrv24I/y9Ifx5qycU2orI+1Wxwm6RiMYb2TmWQ4PPjr0zA9hBH5/cCIjOKDcSs
         WUQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362173; x=1797966973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
        b=N27lcbmJTHg03ProQh7716fIa3MUDlshiXhEdWPO4L4Uq8hLts1wKT60IOtY1SW7rM
         VdhGvWm3ggl7zbNEJYizIo6EwXkpSQiCZpfYzdoZ9ZwSR35GM1rYGzxo9vp5x8tfj8GP
         uqm3KXZjkMAOYRoywZjF0ni1+tU8oLpt2mCf+982Nss4HDZDYbGJ1Tl1zh6htPmWgXYV
         ZwHNc1pY79X+ajpW5Wq8QtDN3OMJMQpIeqksJmBTJNx7LhcLLwdEu1JU6FhUNH6kOt6P
         1VZiQh3RuI2vV+cBIQHbgPEztHl1nYdQfCsX7NiPTwIMCDWMiN1Uynfi3t/V6vyouiA7
         Hilg==
X-Gm-Message-State: AB4q+uGWG8KBH9aqD/hAghI/a8Hi0wRDtuVdzzvFhoA5sAQG5HU+ANSc
	PBXgx8hrJhOy4vf8pbamamUj45m3W6nMZ+MUeOaVl4yr9pHzbwj4ZI8T2wOj7+NEOTBSz+RBk7g
	IqpB8v70eKa9/gcFGedtdt1uBc5BTMFQ=
X-Gm-Gg: AZFdTZemHBVfzxKo4jm+YwefIOpuviTKqfCOWXwW7q/JLw/+PsFMgyOKKkwsx/vyYIT
	GdsVk/mwL2dd5fxQLmnq1ZTdYqTFogUlbacOGap7NY45khTohGvrXahd6kAgevDBxSN0D977Ws6
	KVdn4ZM8joM3uJg/V9PRVfarLNYWc3Be5rQm4Gmj5fiaOWxFIaKDUNPAsL8xs1RaUwsrjadPndE
	G9dKRaIHnlmBk1fqmNvqn/8UJgq2KII9ZXZJUkygy9jCKGl8EGwMxo2WUGT80Dd3q1cOnmtlNAE
	lDvCWietk6iG4YrtGY3nmYPu+z3MhwwIlo0Aua675N6aQXdnJ8lOC/i2fCOLnvqVpFHQrb6S9az
	QrBSPANVNY4+n3IKSY4VNzI9+Qc2oVAjHFwxLQM/vDpjHzIU20h+2cyXHHPn3dxqmGqdI5w==
X-Received: by 2002:a17:902:d509:b0:2f4:9806:6213 with SMTP id
 d9443c01a7336-2f51f1b1afamr2529995ad.8.1797362172347; Tue, 15 Dec 2026
 11:16:12 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <f8889b684bd17ba939427d1b83861850@gmail.com> <010601a278d390c4-9e9da017-daf3-44da-b113-6dd26814334e-000000@ap-northeast-1.amazonses.com>
In-Reply-To: <010601a278d390c4-9e9da017-daf3-44da-b113-6dd26814334e-000000@ap-northeast-1.amazonses.com>
From: Curcble Forceps <mqf080@gmail.com>
Date: Tue, 15 Dec 2026 20:16:00 +0100
X-Gm-Features: Aa3M54p5wABGfIZ9nLsrEvHpamotUCccDRgFyjYRBFrCklrmd_ETTSmjrLu1kiw
Message-ID: <CAP2PDzOKxjVfLKfd=kePqLqwyoscESvLrCvb6Dow4oBC2u=WCQ@mail.gmail.com>
Subject: Re: [BUG] MECHREVO Yilong15Pro (GM5HG7A): keyboard dead after s2idle
To: Tom Song <cucumber@salad.best>
Cc: platform-driver-x86@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-pm@vger.kernel.org, Shyam-sundar.S-k@amd.com, mario.limonciello@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tom,

Thanks for the follow-up and for pointing me to amd_pmc.delay_suspend=3D1.

I tested it on my machine (MECHREVO Yilong15Pro Series GM5HG7A, kernel
7.3.8-arch1-1, BIOS N.1.09MRO19) and it resolves the dead keyboard issue
here as well:

1. Runtime test (writing 1 to /sys/module/amd_pmc/parameters/delay_suspend)=
:
   6/6 consecutive s2idle cycles resumed with a working keyboard and zero
   atkbd errors (previously ~60% of resumes failed).

2. Clean cmdline + cold EC reset (power-off, all i8042.* and atkbd.*
   parameters removed, booting with amd_pmc.delay_suspend=3D1 alone):
   4/4 consecutive s2idle cycles resumed with a working keyboard
   immediately and zero `Failed to enable keyboard` messages.

Like on your N.1.10MRO28 BIOS, `atkbd serio0: Failed to deactivate
keyboard on isa0060/serio0` still appears occasionally (3 of the 4
cold-boot cycles), and I also saw one `Spurious ACK on isa0060/serio0`
on one cycle, but neither affected keyboard input.

Here is the full line logged by amd_pmc for platform-driver-x86
reference:

  amd_pmc AMDI0009:00: Delaying suspend by 2.5s because
delay_suspend=3D1. If this solves problems on your machine, please
report this whole line to: platform-driver-x86@vger.kernel.org so it
can be automatically detected as affected in the future. System
Vendor: "MECHREVO" Product Name: "Yilong15Pro Series GM5HG7A" Product
Family: "HPT" Board Vendor: "MECHREVO" Board Name: "GM5HG7A"

That confirms `need_suspend_delay` in `amd_pmc` works across both
N.1.09MRO19 and N.1.10MRO28 for this DMI.

Best regards,
Qingfei Meng


Tom Song <cucumber@salad.best> =E4=BA=8E2026=E5=B9=B412=E6=9C=8815=E6=97=A5=
=E5=91=A8=E4=BA=8C 09:31=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/11/26 03:16, mqf080@gmail.com wrote:
> > Summary
> > -------
> > On the MECHREVO Yilong15Pro Series (GM5HG7A), the internal PS/2 keyboar=
d
> > is dead after roughly 60% of s2idle resumes (10 of the 16 complete
> > cycles in the retained journal).
> >
> > [...]
>
> Hi Qingfei,
>
> I have the same laptop (MECHREVO Yilong15Pro Series GM5HG7A, running
> Fedora Kinoite with kernel 7.3.8 and BIOS N.1.10MRO28) and ran into
> the exact same dead keyboard issue after s2idle resume.
>
> When testing on my machine after cold EC power resets (and waking via
> lid or an external device):
> - Trying i8042 quirks (reset/nomux/nopnp/noloop) did not stop the
>   `atkbd serio0: Failed to deactivate/enable keyboard on isa0060/serio0`
>   and `Spurious ACK` errors in dmesg.
> - Booting with `amd_pmc.delay_suspend=3D1` alone (with all i8042.*
>   parameters removed) completely eliminated the unresponsive keyboard,
>   `Failed to enable keyboard`, and `Spurious ACK` on resume, leaving
>   only occasional `Failed to deactivate keyboard` messages without
>   affecting input. It has also been working smoothly in daily use
>   since then.
>
> Could you check if booting with `amd_pmc.delay_suspend=3D1` (or writing
> `1` to /sys/module/amd_pmc/parameters/delay_suspend) also resolves the
> issue on your N.1.09MRO19 BIOS?
>
> For reference on the platform-driver-x86 / amd_pmc side, the DMI
> fields reported on this machine are:
>   System Vendor: "MECHREVO"
>   Product Name: "Yilong15Pro Series GM5HG7A"
>   Product Family: "HPT"
>   Board Vendor: "MECHREVO"
>   Board Name: "GM5HG7A"
>
> (I also posted these findings when withdrawing an earlier i8042 quirk
> patch on linux-input [1].)
>
> [1]
> https://lore.kernel.org/all/010601a2773fcdc0-9c9ad012-019f-4aa3-a163-bf65=
5c4ce612-000000@ap-northeast-1.amazonses.com/
>
> Best regards,
> Tom
