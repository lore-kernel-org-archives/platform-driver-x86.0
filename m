Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049003;
	b=uJEVFR2v9WhAkltzYTqUzCEUCkuMmJPkqoyhlURWSykgLvcp8906nFMm/KgQFIRGi7l8
	 l1NGEk7HHGT7yik7vDXEAEobavFLStGyG/oPaayPz+dn9dnFjgMnUnCywuKzMsAnxnzQn
	 ZXOPUF2f6UvxZbohLveNRltm1DoM2kT5wEK15GWfDbEpVEWBMqk4WKoqeeETlOQNvbypx
	 nXd0mu0/xZbfQF6h0WZyOqTDOoY0ZCksR3v27OhAcLHXyz647p5qF+iMPLtp2Hp3qFLW1
	 uHXAJKuxwZ6uAY9lovBwuq6a+zGDf+ZK7Uy54QeFoXCmQlzxAS6Zngt2hrB/L3hVPHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=CVNM6uJNISPVS+TObfzfoEOuDNDBCtZgpTiGOVySUPo=;
	b=FZprksVUL4mEuI/w1FG+7oDTl7o4Q+vpBCH4Plbg6m8z2IUsQpK/puRYPYTLCDLixotv
	 rKVuFGu8q4peyuZVsBUn0kqGb79s2+e5eeGWkiTYXPLT46hrjlKuoF6I5ScU+0tTlT/2l
	 U0nbq5iahZvThNAotiQrqD2LqVz8h3gPGAfQM76wgyYOEbpv0MPXxUrybYI2yfSE9d03A
	 QblV0HD7ezGynoAu+ZwvwEgEFeINNx1t3I7ZsVaPadjit7kmihroOraDZZOX+gGF/OdVE
	 Fbq86jzw/Y3YjxDTwq3diVFluB5nH3CsEF8FQYDDOVvL0zQmSrKLuXGm3y1aWJxqfuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofs4cH4v;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50717606A331
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 14:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50717606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofs4cH4v
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso4562889a12.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 06:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049003; x=1796653803; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CVNM6uJNISPVS+TObfzfoEOuDNDBCtZgpTiGOVySUPo=;
        b=ofs4cH4vcG9zVjXejDxnfBYv3MdOG2PBCb7qU13wiglqHHVcHuEll1TZ7GJGkWk2II
         QHN0PQVMLsGmB/3eUiIucnsypCeFDy5rYt2LP/DgxRnQqlLlqU8rX39BgyWe5K+4KfDn
         nmt3sVm/Jyk195LujuB1+FqLCjv08WTGBw4I6SLajIWAmFDhuhu9nnb02+5Z95kGcbkO
         7fJJUx8hnM19N27IZn61/5dEpK8nYA9KGI/kAETeW9qDk1if6Wofp8tm4wdmCKhgGGcc
         4xnHBNdoJD++h+VKr4CJvAMgS12Il6fWMDdDK7bU0vSOYPg3hAxMVaiF1uPuWc4uuNJw
         JGYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049003; x=1796653803;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CVNM6uJNISPVS+TObfzfoEOuDNDBCtZgpTiGOVySUPo=;
        b=jNkrxWfJf2a79vkbbitFlHHsPOTNURsTeUf1tnUYqpUgwrCXB4frzZfbU4kcnKkykz
         M8eZrzKkfaytqEWJcVwTxHqsEaVwVD3oV/VbhBSxqiCK6cw0pXFV/y49uGQuVYm3QYo8
         aaND1qgoX17WQKZVodRulVhMvTIrieuqFRV4qxbuNFzdFrT9H7PiB1ZNSsBCuiKuBFRw
         gondptl/CJEAi67OVeohEQGzsnLrTvkkx//xomYyqXrgo8x3gfXIEa6JFYJARGVxpXi1
         RSG64r3HauBb043G7TrCEHVWCpRaZf6DrqNjnuO2LzhD2hJplLhVNesAzIQml2Du4qzR
         G+1Q==
X-Forwarded-Encrypted: i=1; AL+hErG2QZDxs+ZYivO581Ewhlz5PI1KGMm6CjG8BsM8smC7n+9A3Mz0PwPUxXGe4vjoqFHlOfIKyElxSRHZ456ZnZcG9MUi@vger.kernel.org
X-Gm-Message-State: APuU4Z/K6O1SIN1H0Cc1p6FYDXeUneOcy9FVB1Q5/pUKNL8bgrisAEg+
	K0QbpLM19WVksGNpYOk9EYNAbqlDab/mMZYSWzcODfbi25t6Ozqq+Idj
X-Gm-Gg: AZFdTZfPjJwdv9tLe+X5FE4aWpCmLkeiT3s/28FLooOFKZy6RGkFFd0/TtEYlC/ubpM
	bXoQ1pLm2kaxns7FfBySeFrIVGKyTQgGSA+SZboPLEfq3dAZLOhZCRMgGDuZaJqoIxdzg4n9Fbd
	SZjLI5cQR1lKAmluwDBCaho5c3E5+Ge0xSkvdEmV0okKPArQnIz+fnwpeBIZnnHQoKF1UHnW6wd
	CMh87+MvYTQAwGdIU38GtsODH62vr02tgmeykPELvec3KQUVCyl0kWuuLRERTLu6gplTWiM8yHO
	QRpe5YPmFK/TZiFhNDCydIDSRJc8fKSc66mQUi9dM6ll3T2IhkyDx4XE4Bn4h72gHjOw572N4vv
	vzp5yupXh5pMcXbZuHYRDqNcke6fHUtWZ5ZNvDpGgdGgI2dkLer5Q+qDG8PxHmJ4/9h/tRGLPLq
	eGwJ7wYadEkuvHcd5jOXfYLYBRJBsGs/9qw4Onz+iRx4+yKMQ06OrKi3IncSCBjECR6LL7kpkRt
	JOiJ56/tL8nCaan/GQcrwVf+7Z5M9WNifuOucD7HzfV5B3XRvm6BEfHTHuMOlpQ97YWfLHtFMKC
	9VWI6DU9YgsAWyisuvRdoEUzB13rCF04yanhMxzLECE3qREMnUdqymipqerbusAAig3x/iM=
X-Received: by 2002:a17:90b:2496:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b4fea305f7mr10073688a91.11.1796049002617;
        Mon, 30 Nov 2026 06:30:02 -0800 (PST)
Received: from localhost (61-245-143-184.3df58f.per.nbn.aussiebb.net. [61.245.143.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5624d0b07sm10893157a91.15.2026.11.30.06.29.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:30:02 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 22:29:54 +0800
Message-Id: <DN8M8DCCA7OQ.3V4Q71NFH4DOM@gmail.com>
Subject: Re: [PATCH 1/4] platform/x86: clevo-laptop: add minimal WMI driver
 skeleton and Kbuild plumbing
From: "Nick Dowsett" <nick42d@gmail.com>
To: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: "Hans de Goede" <hansg@kernel.org>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Armin Wolf" <W_Armin@gmx.de>, "Werner Sembach"
 <wse@tuxedocomputers.com>, "LKML" <linux-kernel@vger.kernel.org>,
 <platform-driver-x86@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261122-clevo-laptop-v1-0-881debf4d4b0@gmail.com>
 <20261122-clevo-laptop-v1-1-881debf4d4b0@gmail.com>
 <96a85228-50fc-1670-63f4-4234c7bf9177@linux.intel.com>
In-Reply-To: <96a85228-50fc-1670-63f4-4234c7bf9177@linux.intel.com>

On Mon Nov 30, 2026 at 5:56 PM AWST, Ilpo J=C3=A4rvinen wrote:
> On Sun, 22 Nov 2026, Nick Dowsett via B4 Relay wrote:
>
>> From: Nick Dowsett <nick42d@gmail.com>
>>=20
>> - Add `drivers/platform/x86/clevo-laptop.rs` with module implementation,
>>   DMI board check, and Driver registration.
>
> Mostly, don't use bullet lists to describe kernel changes. Only if there'=
s=20
> a small part of the change that clearly is a list bullets may be=20
> warranted. LLMs in particular tend to overuse bullet lists for things=20
> that clearly aren't lists so don't fall into that trap.
>
> And definitely do not to describe algoritms using bullets like you do=20
> in the subsequent patches.
>
>> - Add Kconfig and MAINTAINERS entries and Makefile wiring.
>
> You're expected to add Kconfig and MAINTAINERS so mentioning those seems=
=20
> useless detail for experienced kernel developers. We can see that you do=
=20
> from the diff so stating the same adds zero value.

Hi Ilpo,

Thanks for the feedback, its much appreciated. I'll improve on these for
v2, which I'm aiming to send in a couple of days to reflect a change to
the Rust bindings.

Note on LLM use - I do use LLMs as a tool but I take all responsibility
for any poor quality code or comments, and unlike an LLM, I will learn
from my experiences :-).

Cheers Nick
