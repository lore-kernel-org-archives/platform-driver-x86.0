Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798656822;
	b=shdRm3Zp9NxKKg+3FwudOmjDIFQTN3oq5I+uOOKSBAYC9J5JYkmDHpgCH4uVt1MOaMN7
	 1VeLnKsgrEYhFqwPr4H6rgLYRh21fjZOu/7BupG1AuGNsoMYwZ2qQfewR0AVAOUqorrvA
	 1RcfD5lYvM71ccqZNrwUtX8UzKOocNlcfOtyeHyc4LEapCWWSCB5hRGcoOYKtMdyMxpAR
	 q8eM+1SPSCKqaV6DNZqCC/EgFUB6A6ryLYL3E3BgUH8T+irqNL24LLO54SpMiITYmlfpG
	 PuN3aSXMp0ZmF4fF9YjaIcfkETVyIqtFPU1U3zOtc8CYarLOQdiw2a4xIjs4i8NaS+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=raDrueInZwZbJQtCsGjYvwElYUYJnA6EMR+iS8APnlc=;
	b=361E9StAprLj/2L0KhA0qAuj+WZn+Usn4/Pnvjuzbtbsh8F5mdaDfyT5+AdNSP8Qv0oK
	 ua7SzZClBDFgxH6reV0ZxJ8ODhSEUyG+sBrTC8PR6JEXXloJ5mCVXc66Bc2zyffpvb3Ol
	 2q9V7S1mxYe1zp2XYxl07T9AJCygUiz/DgAyuVDF1Mo4sxOhJ1+1ChSwiOps8rvByCeKl
	 q0eqX0BMvPVzfu76+q+UR6PtLA54oSpG07HJIKpG5Y6XpGXBlnuuLN+rckhX8tKNgbzwe
	 NlNLObl1zUtfNr3QjTELHPN+FPWjBV65Rq6nnrgyWJ8PIVgVcQRfk9V+Gn2di4QTZcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mw5kO9ro;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0680606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 18:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0680606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mw5kO9ro
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598f0c533fso1042406766b.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 10:53:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798656820; cv=none;
        d=google.com; s=arc-20260327;
        b=Jy2ENYQfEvx9kcPMaPqTywSfjHLIuNivKRCVJll+0FJvX7YTm1HGciHaQZaRHgMQfh
         4ZFebQCR2NCRRxbptbuKmWZM+u/hQUdVW/LTVS7sr8Vz0ksEhJ6O9E8llTQh3iQNC1Hs
         R/Zi3d5nTEBz8eTZlVvmPvAexzENnc1/8ZFNOmZqXhy5q+RROL+FumoR7lUUdnefpwQA
         1WJXgF60oMOocPj8edbytLhd2V2GL4Y9J3mKIPe+s02cV8rsOhT2z127CKb1k+5Izi7s
         on0OREDnR/+cwWPUMXrIHs+MJcONhyRId1I/lcZ3EJHfPc5jjM7agMGYg2rlENyMqR1w
         wguA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=raDrueInZwZbJQtCsGjYvwElYUYJnA6EMR+iS8APnlc=;
        fh=1IhAf2HHWm108MD/eSqlYohl6aKCflgABMjkEDfntV4=;
        b=EyuFA6g706IIKf0PZyB3tuJEYO0ySYomX7vbfKIn78pY+2dbw/x6nQaXxU4RyCD1PC
         fJ1GnceAiJEM5xWBQ/I1solNxNMferLtOdIch2xqCEUxiA+30scFYEZ8NaUWZBxjGMXL
         WFxDz2Nr/fxon3l0qPw03doozQXjb2I7LONGVsSPMywmZIJus0o0VHurGO0vbkso3dgh
         9ajskzN7oDA3s6z7xyJ1bySvEpGmRF9vg/ee6DoRNdJyWJL6h2fv4VrT7uxEBYhiVP43
         XORYXlsA5l6lIucdxaoQ2dYQey6LszfiEETHbh5YZTRBwAVf3oG9qvJsDkEwc0ibO/Kl
         g75Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656820; x=1799261620; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=raDrueInZwZbJQtCsGjYvwElYUYJnA6EMR+iS8APnlc=;
        b=Mw5kO9rocEJwdP11eSdlFYvxDDrP9wUnj3vGaJdT2Nlhh26/Qtg6HJyCfsdVK9c+Ur
         vwFNj8cXlYH0s5XooFCAxKp1yF0HWsT9nNoTTLdO0Phd93DLvZQEeDiPn8ttaDhKtEGa
         Bi9TqSsRSkxRlvYQZMXEB8YPWLIa0WUoTLRzjvKScud0Ray735WraWG0mN3Iz3HojE3o
         co0jKzD54Cu39muf+qTf7dc6F/ah1/ey5GJRCwC+7Oouy2DYkcW5fW1oxCKlksULYzd2
         c1UnfdAXCruVFY7UazWfBdJife11lZbPKutI8p2rZtiBHOIGoRUFdKI8IyJExzWoDyCM
         fgDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656820; x=1799261620;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=raDrueInZwZbJQtCsGjYvwElYUYJnA6EMR+iS8APnlc=;
        b=D0x49teciSPbCMe6oscwhuLTaiOUpS514nMt+RznBTbZw7/8eOfR4cfJw0Mn9VpAry
         Ansqkeu1rTyZY8o2Qrk5IAbMvE4pASD4OpycBlq/0MLLamDaSlyiaMntYwzqUZPvZ4Fc
         WUj1hnmwc3t0R8/XzhI1xE6gUCXDGJnvSINESsM3mvqEJLeNuwg+VyxeWTGxhfJTgs0y
         StqVQSRzt6CfhAbPFfsQbMs6FZWxb07fqKBlC5xfeCI3zlFtAdZDBOjNLCGpfs4xeZ8N
         Hj1pOUJYHO11YQZuiyO/g2lytVaBgoke/81S+YH4aasYXwvmkHjdvuB9hLctHPZ6ETE8
         7Ktw==
X-Forwarded-Encrypted: i=1; AL+hErHArAgVwuAttJQeGrq9GPUyyUWJwBu8wKP/S69LAUoXP4lIOxQjlhVwBZKCTilGmf9rr3LIIPYsuWg5p5nzOOjvywPE@vger.kernel.org
X-Gm-Message-State: AB4q+uF1b34RHEePvqm2ai93/7UktKSm0Wvk5dfRZYfhU0rqMj0stP1W
	CVjlKKG+/AJjOe6Fj2RFZNI92XJE+PoNaCT3V/H9V9J7cT4EVaUipgS3llWatI0vEAQGtPaaJJO
	bvPqVv/Z7EBuRWW5fWTtmK1Hjsjy2sFg=
X-Gm-Gg: AZFdTZfOEsNkr9YU165s5PtlccMpFYHoqJ0W36PwXPL9OZuNHuxHzs9dGnwUdbGsQ3s
	36mdprL59uTxRV+TdDIimXEwXXLD8mhc/CxU7vN/txEKR7HtyEpQYy55p941CN2nYmrXP6hkHeM
	p3vvtJyt2eE0sUPyYpUIjbfmtNr8GaFhVTXJau0tKVF2d7Q9lV0yfoEuZujlbXQ/1CC274PWujX
	HzlokaZMPJer4ZEHEX1kLtOP3yBckKWWy/MiFVPG4S2I3EFNaTvJgapkN8AYHJAsqNYiZ6j6al0
	WajcgdkA9deF93HphFicGenX7bdcU6AKW5eubFaPy8fNXDzOe07w4abzUHEILCGLEik6MgO7q1r
	2pt+eMYJ1Bf9feBlJyaS32TtRlyGKH95U50UU+kMAk+wI5O0S/s428YJ5F55vz1Q/CgLIK8Um3W
	tMTswHy9nVyDy2ugrDGqlJK4GNdTcArVJuNux5WLywrA==
X-Received: by 2002:a17:907:1ca4:b0:c54:9fc0:dfdc with SMTP id
 a640c23a62f3a-c59ea7ffc98mr1801457566b.16.1798656820149; Wed, 30 Dec 2026
 10:53:40 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230175347.19935-1-me@ciderboi.xyz> <20261230175347.19935-8-me@ciderboi.xyz>
In-Reply-To: <20261230175347.19935-8-me@ciderboi.xyz>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Wed, 30 Dec 2026 23:53:28 +0500
X-Gm-Features: Aa3M54ogjpVLVbIg2ADietExdgZq7BBoAtbDKCQGtDp9Lzb1Pdryjup9yP17zgo
Message-ID: <CADqcGB=OKaAPNW+cpqNxaVdNr9VpH3QAuWbhxujcY9ogq50fgg@mail.gmail.com>
Subject: Re: [PATCH v10 7/7] platform/x86: hp-bioscfg: Propagate package
 attribute parsing errors
To: me@ciderboi.xyz
Cc: jorge.lopez2@hp.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This drops attributes that are registered today. Any -EIO/-EINVAL from
the parsers now removes the whole attribute, which goes against
b0e2af3ec94e and 40e10e6cc8f7.

Only fail on -ENOMEM, keep what was parsed otherwise.

The kobject cleanup should be its own patch.
