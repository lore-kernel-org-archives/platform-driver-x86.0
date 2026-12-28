Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798453795;
	b=5doBFjbkCQpy2/bqK4CgjNJkXd57bnDCagc0VRqasHUfiKiTSS+cTzgGdavytnko4b0h
	 5/iluNUdYEebiUEzECfzL7Z9X8a6fWnWuKGf8iGqBSUPXxIg5jpLrv+dO+2/FsVtyLGKH
	 ODd3EqOT3NXuhKFMrdbsPxV8TqR10J186htkHxD1nKt0B3Bu8WwZUh75uYq1VZQd5sWz5
	 H19mnBXShaZRCLyya8/piOb+GsX+NGx3qeRVKxDoCRzmCNUFZ5nZL/qhTnfkeWJ3Zm3tY
	 S0LcDVv8vzHC1uyeobdDTyXkJzC/UkdKA78LzblfA/7ZFEe8r0WnyopgulBaw3zDxQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gQfeZ70BxNAULSY1kscKGz1b6VJ2EtE0fg69akZtVbk=;
	b=KH0I22CTV1r0MOa6E3IDCqr7WX3fxemRouTr+WnymRJE4FeFgf60ewWNbsJsVDE01abp
	 eVNTSxnwTLfbt3FG4UB4fA/scOGCoEJjo9m7RQoG0sUE3U26k7/8wXIWdBvc5HBZzbGUl
	 r6zESykVYfVxd3U3LHDLjPWWMVq+D1Mu7ZnkGt9C1EJGP/M7HDydul0AuFC4vHEKfPS4L
	 J32Uu8twa2aMLxDB4v1LgUz7B9Sk5Y5arrrga0uiRGMXlojN+MHP7jCoAv0cacroYa1cL
	 pyxDkwd/XGQ3n7U8KG/56yI+npSYgHXp43coodeNyZc60XB57pqW39/FG4lIwbzo7MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3Luz3o1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059B6606A682
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 10:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059B6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3Luz3o1
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9264e81898bso59025256d6.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 02:29:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798453794; cv=none;
        d=google.com; s=arc-20260327;
        b=qPo/Gm2JVWr7EoeDvthtQ0lxU7MvW0c1R4csXH8D3EzZPsP0sBA1mZ1V3Uo4VUasg1
         bKbKkraganXZTKH6q6HVYwCDSSDERgYOAqHihk6y0SU4VW4x2Eawh7i16081VpQBc+Hf
         sD6fr1trDEzIdnAMeNdOPIXGJuivxXKuo1aFvijjuohKU3k0Oj+Mh4CTIpMPBOV/8FPF
         T7py6GS9p3mMFvOdK/93eDEcFchG+s3LTTUFf6tRS5AxpjrKw9QFVUB0XmnmMWiz57DD
         4SGSVV1ZqzxTvobXgjIlSTvR7+9ZUh8cOBBnWgJbY+cIzVZxYaM4uojZUd0+KllMUAbN
         J+Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gQfeZ70BxNAULSY1kscKGz1b6VJ2EtE0fg69akZtVbk=;
        fh=9h8vuVPb1TqQNuP19LAMeRRFmodQnP5kZJE6h3iGOQA=;
        b=MBHzkwOxiA5/mqU9Tiu2GTikvLU8WB4tXjiUlNm/82WJbwAArIMSquWfN8/SIXr+Ll
         g9tDN6BI2EfXWXCIzzVFOZc5k3ya5emHi2M0R/INPunURhl4dbP9bHGK5xyH318iafIz
         GCoQvGp6Yut+DTAXJkaqHf9mi1MDR/s+kBs1pqXnGsD8n0ZYvyrzvzLSgRpuUUoeSB+Q
         aiUtCcj8heFDbWFdOLkgdKNyEi5GfpXjBxWwSw0SeT9tmd+lQob+eB9rwm8l/N+l9KeB
         b1Am3PtZwatqzjRS6DkxsGUK9ecYXvN7Sf3gZebp37VpCJ3/ASpK9ET2NHn9ELanz213
         9M3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453794; x=1799058594; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQfeZ70BxNAULSY1kscKGz1b6VJ2EtE0fg69akZtVbk=;
        b=v3Luz3o1keDC0+A2xoCHft9nT8fMnPpqcgSOiwLQnC4qMvBENwlH3u+ChS4R2cj7BV
         WR3JWWVG4RWMjF6emNpPnzYQwXyzgAiYmOjU4kmeDT1wvR7YmsCHTHAY+YX1zxqZ7e9Y
         x0O6GkLhD5P+RY/li+oCdqvoGJ/zYALirahcFciXi5Y38AIrFOB52dXo5PfbJ5U8vRA+
         4Wa3lYE9DLQYLZ/W6/YYzj3ZqUl7ae0FZQWHuOmwj9TowXKUXmFM0wS4CFQ3g4P1tsV8
         xsTCFQJ/ztF57HmAVbF8T8mqT/5+JJmMwbFX5yHci99W532dnqETa5e6cJObiRccV4a3
         QXvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453794; x=1799058594;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gQfeZ70BxNAULSY1kscKGz1b6VJ2EtE0fg69akZtVbk=;
        b=GahnayL8BCYug7WZwk+AcLIkQ06RTVRSzYv8icffYHdsz4ckHaVG+MhCkUF7QscvB5
         a2NW/DgcrGI8aAnhOB11vUWgfE8X3QGOfWTi05pw9Vx6hgZIjCzfUFWkivXjYlXj/WJG
         /WyxqDDLDd4dD/FYRZddRLLJaosFDvdSJEG086Qg0jz5xGrh9p6p87nRLgFsjAjCLlEf
         fibyt2AKRU4I99gFUnFxUIe7/tTSESB2KVozHmbvhYeaMqg419rnyan1ZpT4vRuHgYSl
         aFBc7I9nk2zOgvTh3wMwe+2YHL+RUCRnemtBYWQxTA5c2v0UzXRN+/U6KhAW77D0it64
         jZXg==
X-Forwarded-Encrypted: i=1; AL+hErFLTSfwow7CiGo1lq7mVP4+LyF9Ix1Ugvsmw+JWQrtgvliXcvc0Nd3YxBf4QxPxHeBC0SdeQqIcIcAA4igbDPte6yT3@vger.kernel.org
X-Gm-Message-State: AB4q+uHiWNFoHZnAagQ4P4dkGW7gFruZ35dJiE4y7Dc+6CUoLH541zWB
	hVxfc9tMTdLZzgWWUrmVK3opACO5ejjkUzsDt3rutb60E5pKFwbbkLOgPhZ7GxIrFm9MhmvwEsK
	wbQh4OrGDOQt7EoIDD1MHn57SPN1au3YhnJ9M
X-Gm-Gg: AZFdTZfTGt5NdukwCNhn+wvl6qzmJIhLca/zOir+F7vkWJxiiHTGxooojW4ceyzQSwb
	9Koa0uw0mCTjLxel8qv6fnKyXSKjfAbc1bTWdmEoVvKYDNyukobTFkqpV6Gi+0XPjmivNZSVp3h
	rE4QwfQeTfgMUKPLeL/dXTVFkU+rhXajpOZAr4C5y4tzGVLtMTFwP/vVpdH6Cs+zse3kPYiGEFs
	oIsUcVzuRka6TjWnqDGwks2lfSfWRDXV+EibyIFrBDrZGlVJrrX6cMUugAH8B4YuDS8CQc9YuKm
	4VY2FFsDi4GOx0lc06LN3MvQdIzK+FR5/xCK/auVctgRuwqlxKALaH6bN1D7S1wMBuPri/0Jd8O
	wI54rNtmBPaQA01gI/Q9AgntmxcImzEt3FJz1/3Uupr3kUCXaWj2rLGQcKdc=
X-Received: by 2002:ad4:5ce7:0:b0:924:9696:fffb with SMTP id
 6a1803df08f44-9249fd8ffa4mr388966016d6.44.1798453793937; Mon, 28 Dec 2026
 02:29:53 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228101136.44877-1-qapkyy3@gmail.com>
In-Reply-To: <20261228101136.44877-1-qapkyy3@gmail.com>
From: Qy Qapky <qapkyy3@gmail.com>
Date: Mon, 28 Dec 2026 17:29:41 +0700
X-Gm-Features: Aa3M54pftXfsFeeFMLzDt6CiGL62jBu9f8M1VsPKZllIomfF1wR3AJOjmIZ1_-4
Message-ID: <CAA3hxsM=3SuBQ40FF3iiZW6PBcv1a31Kj9x=U4vJ-q-AcTnpJg@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86: acer-wmi-battery: Add battery
 calibration and ANV16-71 support
To: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>, Jelle van der Waa <jelle@vdwaa.nl>, platform-driver-x86@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026, 17:29Mulky Fauzan <qapkyy3@gmail.com> wrote:
> Expose POWER_SUPPLY_PROP_CALIBRATE on health mode devices whose firmware
> reports calibration support, and document it in sysfs-class-power.

Please disregard v2. It only contains the changes on top of v1 and does
not apply. I will send a v3 with both squashed into one patch.
