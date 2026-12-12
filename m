Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089106;
	b=dic5EgOhqZBUQx+W78f16pvD4JuvFqJx32YSZDG0DMwu+tHDGOquTZgYKOhTEJTEzWot
	 Jcn00oq5tXYd0XuSVYbImmu9PvYSf77BkZjVZZMLXOP1Kmul+ZZ7/KbSMc2MGRv+hKpus
	 OvpAIouzcpXxNhcVpgV8butv2sMV/M+eCNcMBwJnYXFwIOt5Ry6olT0AyAt1VcuXkCasZ
	 Q5lenG+VLMyPOsVsbApAYy6nA3ajntpz1Q9SqNyZFSlESoEZty414MkGhD3SHLS8ITDFT
	 qYFvlK1ykRq/t6UuYFxJKnpYWOu0rTM8pJTZ1VuA5F5xjkMwFAf0X+pMJurZQ3/xm0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MajR+M1p1YvEwwOVMKBWubMWitXULrAIIlAN4nNG6yo=;
	b=ARchgKLxZPWhyvmN0PmNIjAqkhHIpfGreftdRoUvpd/G9wkYAypWX6NmSEjLeTzH3OIv
	 +M9UoG2U7a3RYrxslVij0Es35kmv4oA2WBzrVtd15yqMEPC7CHfJfYyqKXC8nQClsRBOs
	 XpB0fjVlM6F/+tG4VYuZByqVMNgK/hg5xSK8614waDXaOGy6xnC849Iyg4rK8dZhbSc45
	 vQzRLQJkgirChRsgBqY6S6d3AihBVfJJUIaSUv/MWwpBmonEXzs0EI5TS113K8FU52kkk
	 4Vu589D1hQfM27L9F9VdFWXf3vdvKEp5O9ML4h0aXQDDOpA5TAD6bhbb8NZ3ApVW0fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xi6DsyfA;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F408E606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 15:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F408E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xi6DsyfA
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso15297525e9.2
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 07:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089104; x=1797693904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MajR+M1p1YvEwwOVMKBWubMWitXULrAIIlAN4nNG6yo=;
        b=xi6DsyfA0V7k23dyB2M1Yt05ttTWvVnE2w1jKdkQcyht80CT9OZfVd1N+o22tsCD0p
         S7xYLm+afUGeVL3ZfbFxYfTSIRVipUfM0r+gIaGjC+zOqftBY1kjALDbWt1Kxh68an8j
         koK92hIBEYAc119E6zoctb8NtDUOwRyzNzK4k7GrH8gmBbWKn0H8ECbjm8wNHOk2zrrv
         ICfUCBum2bEOTbKc7xJDbc0vjP3+xziD347JNJ2kgRu5jKtaSKGJpLoX/A4lB0V5Lt5J
         nnrJTIWphU0hmUmb3w3AEG/ERFu0ugncvjbrOBcZYwQBBJYdD7633mZfrWbYvdiWlJH2
         ZK2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089104; x=1797693904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MajR+M1p1YvEwwOVMKBWubMWitXULrAIIlAN4nNG6yo=;
        b=0ZlhmPMU0R/vG/MU+flRosjuVccOtdyyEunXGTeUstEWe+pEc5qehCA3XZLGObWHwf
         ZftwYTV5f98xco6sAttWUOicrsjfdwqVLlUYPCVCcZ5Gr4bWPw2M5oSVbRDwTnve4kpt
         kUTF/6TSbP4wTAVrW5rOVNzxLHnhdSlzO4ZsZXqL28jFlDQxsfrxobU0EQlNRO103DRW
         VwY9DejrfRAuDOdODEP3x7LbK/zsyjMQwpk5+B4U5VCN8wGu02X25KlohytRZCnrKSt0
         GDkbTxu9PjW+X7OYLl/OLTlLI6rExNbXpsNrZ/K/nwvg67tdJxNgv+FcgXg9tGcy8/dm
         FQmQ==
X-Forwarded-Encrypted: i=1; AL+hErGCL3ikkjsQ96DywjHos2ADi8NllMsUjwbmZmxaSRLRsgR7AJ0xe1Y0wL9rrjVYMQR0VwBfi+RA572qx1L4nFTe3uci@vger.kernel.org
X-Gm-Message-State: APuU4Z8uw+MVTu6CDNEXOyMpaVhOIQEtoKwGNuygpd9oknLxBNyU10Z+
	CjU35hzGwKkKssIyKOZ+GBRr4lfR36wVZgefPkrR1lTy2kXo9DbpX2692u1px/f1rCA=
X-Gm-Gg: AZFdTZfVgToa29IsiDEjJcVtig4DOkZ0dCbjO9jwZDWLhqZcn6HlpFcpL4xc+JHFDM5
	Pc1vriAch/6b9KRv79JWWLU4Y/rwaZZMV/2SWxsuBaq2VUOEA/LLbaD0NVVgH0Hmfkd1k+z4K2k
	NofUWpEtqutEfnt8eb9ZDRp44YVwIrGxP6UUx48vMsuGchPpKaPhiK+uApOHU/aUnPbhEhEvGeQ
	54zY+fj1AAKRa1wWFNsaPrOzFo6EJmi4OTWz62Rm2Ay6JLX77E8dg2kgBQWd5FxIC4tXOdeoL34
	OSchJ1ik4kaX/NiP6HbRkVR3s6wI5yw4PATRCT+rH+wVI6qy0hTVzeu94z+fwVlT8AAjjWnffJg
	eSDPl1/g2eUbIs7Lkc32oMyR0APnM585Ww0o7oN667PV/eWnzg4/r6xm1E30phbbEzrscSVi5tv
	Dld0szSl52l+YOzgs50ftfH/VPONm4Ey58jnydWpuI8RcXzXiSiO66uJ33a37obPgSrZXm9XmAr
	yKuqvJgCWYifaRDqJxrh+PhqsL9h+MwCFkcvoK0h9JTRYjOL1uzfp0F5tAAi4h3HgwMkPLJNq9g
	GsPvryFLAsb+sh9BQ96vXUA+HDPNfMgOnoF8i0ZDhtgn4l+J53R8oDZut8V1Ayy5xmkSJxyCj1z
	0BOPYVvZPLoqa9gmUFBtuJXgU3ZKz9rs94mLaAR9rjrGF5myVC98G0REpIhfP4g==
X-Received: by 2002:a05:600d:82d0:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bc34d6e4fcmr44422465e9.21.1797089104378;
        Sat, 12 Dec 2026 07:25:04 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm195547395e9.5.2026.12.12.07.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:25:03 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Kurt Borja <kuurtb@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Don't hide zero-valued attributes
Date: Sat, 12 Dec 2026 16:25:02 +0100
Message-ID: <20261212152502.2137333-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1e59239389b5280e1b413b2d51fcc209e1b789e7.camel@rong.moe>
References: <20261211141448.761440-1-karpenkovladyslav227@gmail.com> <33b2845f1d3179b041402e8c17c471013e9c4fcd.camel@rong.moe> <1e59239389b5280e1b413b2d51fcc209e1b789e7.camel@rong.moe>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 2026-12-12 at 19:27 +0800, Rong Zhang wrote:
> I am working on solving
> https://bugzilla.kernel.org/show_bug.cgi?id=221347
>
> Thus, I will integrate your patches (this and the RO probe one) into my
> series with my proposed fix.

Sounds good, thanks for the reviews and for picking both patches up.
I'll hold off on sending separate v2s (I already have both updated
locally, including the separate U32_MAX patch, if you'd like them).
Happy to test your series on my LOQ 16IRH8 (82XW) once you post it.

Thanks,
Vladyslav
