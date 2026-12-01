Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133629;
	b=MjGE6+Qyc4WBLH/vBqe9b7oUmIexgffhRm0s71dTlsCM5AS1viyVrt4lWJCSAOArJYx1
	 ynyXUW5RUsDrS+tb/fnldJ1XVa7xH/24LTgNwD7niBukNX7uiHBWxJjUDUqsApwTNdc+0
	 7tU0rIWxCbcPrXFiEA+I9iY7BXorHbe7brOB9Bb+KNsN4xuN+ctvwd9TPkU2YdRTxawrQ
	 Q983aZhv15I8NQAoI+/G+vRjGHI/g8RCb8tmK1VKd65tbSJWhpq2KIUpABxj7dueUZUie
	 t3VMP0O3XdC801SwOjpQek1ZJ1IZ2IeQYnxPeIQ3Ez0toDDQG3Lp1nyFKiRRn5np1mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Vuvdk2QorR9NJkB1NZ+78H2l341j1afTYFQv8ENFb6Y=;
	b=lvtyk9HMHRRnuv8cHsMPfa0DQK+SdnUL/LK57S5Pv0nBnvEAjqDYrBefuJ8uaNCpH4Ln
	 7cmjIfpVIPB828TUeu2Eq4XMc/Js9OKU8I6t0GlO1QeF1Jhe60XJEqvtLJrltx2g683gt
	 m5mzrfwpu9feKTBNftxUTv8zfPzVH6MeicxZYHo8/eytP2L03CHEp/XVPVZ13j089wpBs
	 7eVgRkrweU0S64nokcmRJ7ui6Yb3rIc0OS/ZswZQzydTffwpKiEfcQZjsskXCCNYPJSKE
	 tx9kJHxHmi+iMEYA6R9/0h8RqNN7uOOlShg2Q1OpsbLnpmy/CI7jhapxFc1dU4PXw0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z3/DfbjP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A861C606A322
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 14:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A861C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3/DfbjP
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b0d126f631so103218897b3.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 06:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796133628; cv=none;
        d=google.com; s=arc-20260327;
        b=US4BGgZx4O95J7nhW+9FDFi50XSOfEIFv/ma8JNhA2OxDznPlRF1dnlj5NfsM0S2Nx
         jsunMO2PTATpjU26fWS0LQ8AQ5smF3rudgKYMKiRTiBw0UWmDctYLrN6L7o/uIem0jfo
         hPrJleTVC9gCj5NLj6dUSTlsI9LUMkVXVcI5U+D1H0NKzfB4BJtmlyqWFoKbqBehdRbK
         zC5abEQ747SMbAWk0sUeiGbZj2Hfmor8A8CN0X6eEnqYfE65DHXd5RjPreHci5Zo1nnM
         HzXgF3HM/TD+5TMhxw3CmwqvBNvxC6xU38G5cWugigRwvBg8mQrKC2XiFmuTCmGVqyoe
         1Fbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vuvdk2QorR9NJkB1NZ+78H2l341j1afTYFQv8ENFb6Y=;
        fh=jxeFqkcvE9cop6Z/UEWQKFZ1QIPZA6HPhfeSi6NIc3o=;
        b=k3KDvHBKgROnCV5CagzZyOGHC1KoOD5B4uLHsjHKSOyGe4Ww53DIs3yg8VsMNKf0Bu
         mohk1q8tsDPqNJ+MjWJkpg903wb22k0JV0/LEaZXPX2Zeo4VzfV+fFvcRWvo3nIOjfz+
         bnVmR1LqO/KAGNjAizQvn9/suFL4VB8nPwvOb1K3pIVBqD/XQhZ3GFGj+n6WfUaYSeOa
         8FqRxLj7tSHUxsMgVqdMrJLgmBFOqtgVSRbxjhRNsvJ7cbNRgsKAHUO0JjMuf6DTX84q
         jA28hAFSOcMvoVxKFoq7t8xEvtqQ5glcrH8Cv7JjFiX1ViV2IChY3T6AiwhfHlJrJ1nj
         Gh4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133628; x=1796738428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vuvdk2QorR9NJkB1NZ+78H2l341j1afTYFQv8ENFb6Y=;
        b=Z3/DfbjPbLHARaVnZLfjrDtTOLuPme85/4Zu5C4hm/qOVA/z3VYNCHInKGM1pFjEFT
         jj9bIOfGNdJlHMH989tIDp+aPJ5dbWo9yJdvJHtumxk1d+9p7E1sjq/VSV9oRRJxQVaM
         p08l8bSezfIgPFzL0OLHI2PmyJ9pU3qRTM/ofUdbDhaLm9rXD2JtZabmMZvkQ2dFOVca
         2o10mlrzCy+XwMZNPvLl8qIboihqqJnMxq7UUQVo96tVNkfiZVcxj14rjrLv7U2UYM30
         X+nx4eeHUcXQ9my2B8zUfVlc03WnBOWBOaZRJVjgkjHOPHlRun7DW82BaiYs5bgXasjQ
         eYHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133628; x=1796738428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vuvdk2QorR9NJkB1NZ+78H2l341j1afTYFQv8ENFb6Y=;
        b=hOfQ3mOSb8FJ55m9mTH2uiuQBBo4tdDKcogEkF1WioJR3fC5ugrd6qGQhFz0C/jn/f
         IQ3b9d0l3PRLD6HoG0GsWf5xzxo03N9VCvDYAOVxFQk6/7gyUVH+OWtAVMPZhIhX5eiz
         Bmi4UK+77i8sfZEB3EHa+JLo+dZSy03KTjOOkW/678j7x/WZyzLtos5Ddf7gz2OcrQjS
         IZzKOpnpGL3hQobpLjF8yDYFY8tIcIES08C9MD0m/8Z+dsuOx4w966HCXmm22MKGfET5
         zGaD3DPUq5rPigVblr2YyBCVNkekuymBllqmtGl+cjeiw/esTC7W6n5EG8mvXyiJ7zyt
         F3Dw==
X-Forwarded-Encrypted: i=1; AL+hErErlPk0bOajH4zKLjfR3JYfeuqIhnRgdKxiWL8+qovuUMPhGaK5RTfAkO018pGTtmcORaTFH3wT24cygAJirwv8xIzs@vger.kernel.org
X-Gm-Message-State: APuU4Z9aXhtxKa8BdqoRLrYkA91mDOT0T9b7kDgIsG5p6c77cgaGhybe
	5jeXmJ1z7x3y1s6TVgGOJmFnZxvYnYp7RiLOROrJGtljFmfgwps0k/iiqjbmM5UdouPH7WxRhIU
	LY9VMGeFSNE3LHpbv1uy6GHtQ1n9aE2Y=
X-Gm-Gg: AZFdTZdoj81PqHdeY0gv8h1nHZkakx0MCa5KXSYBvo3fpXzH7r8FWIWqmoPXY29JkOB
	NMRdF5UFEoAm7p9FLBfDJDRcArWCkTdadMvsfoOevi6H+FPrW8IPbUT+pzoX1j6LsR+sqCUmA20
	PDu6REhX9Q4isVf+7mVYviZJRQHGe4FJ39NSXwtrlUIAtTeKTN/CVUD4zSFcwCUbFlQODKDuKcI
	W0WQnWF+IC1GDCLjmNFk8qUeVP8h64QA1tmMGPwM2E7s0JZbljP5zItpcjI1zizKtq0EwzukHWz
	W6GP/tO4pT4MjNsz2bD+e7UD+USKOY8GTq2jJX9yJHaz35GDA/doQT1NYlAo+P2Vt5kziO6dF/0
	pfQBELwlVDrC7HFNvh6Wku8Yq0YIlHg9+T6MjOcAUEvPTUScdxceNH+mJQglT0NxBbmidYzcSN/
	ywLUHJgf4nXTFZc7tkBYnyA8szu2fkbpZs72Tb1j7kPWd75c29
X-Received: by 2002:a05:690c:7348:b0:8b3:2b8:856 with SMTP id
 00721157ae682-8b520524419mr170838087b3.68.1796133627446; Tue, 01 Dec 2026
 06:00:27 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107140700.16036-1-punnaysharma805@gmail.com> <43b41d16-499f-b3bb-82f3-ea82f7ea99db@linux.intel.com>
In-Reply-To: <43b41d16-499f-b3bb-82f3-ea82f7ea99db@linux.intel.com>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Tue, 1 Dec 2026 19:30:15 +0530
X-Gm-Features: Aa3M54p6mGG7c0982djZM0XJR6UjGa_AKoMDG-xkBJiZOe5B_UQfKj7f-w4QtBw
Message-ID: <CANw-i3kPwm=Evpp8EZJCs4ckUu9v+hbeg6UxKnUZg9DWUnYZ9g@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Do not warn if KBLC reports
 no backlight
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>, Rong Zhang <i@rong.moe>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, Hans de Goede <hansg@kernel.org>, 
	Ike Panhc <ikepanhc@gmail.com>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Stuart Hayhurst <stuart.a.hayhurst@gmail.com>, platform-driver-x86@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 18:33, Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:

> Hi all,
>
> Given what Punnay says above about BIT(0) and what Arnav's device reports
> [1], does the BIT(0) have anything to do with the backlight type? If not,
> why are we using that bit while reporting an error about unknown backligh=
t
> type?
>
> [1] https://lore.kernel.org/all/20261126073107.765676-1-kapoorarnav43@gma=
il.com/

Hi all,

So, to answer Ilpo's question: on my LOQ 15IRX10 the answer is No, KBLC set=
s
BIT(0) first (RETD |=3D One) and only then checks the command, so every
result has BIT(0) set and the actual data sits in the bits above it,
like 0x5 -> 2 (KBD_BL_TRISTATE), 0x7 -> 3 (KBD_BL_TRISTATE_AUTO) and
0x1 -> 0, and the brightness read already drops BIT(0) with
FIELD_GET(KBD_BL_GET_BRIGHTNESS, value), it's only the type check that
uses it

Arnav's V14 G2 ITL is a bit different though, as his patch says its
type query always returns Zero, so BIT(0) is just clear there

so I thought of a v2 where the type check looks at BIT(0) and gets the
type from the bits above this, but I need your guidance on it

btw the ThinkBook question from bug 221198 is still open

Thanks,
Punnay
