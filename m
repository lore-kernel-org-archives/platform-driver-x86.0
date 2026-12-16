Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437169;
	b=wkh0t8CWFsVDzUpFabsAaIHLvNu4Z5wC1/B3gcy6ehG6NlIEzkhn4f2/d9y890+9gnvH
	 5yFq6R8hfLRSMLH5gDM27wO0qHdULv5qn6FAN7QxrU10LTp/axoKH/6D3tg6mLAxp+jwV
	 knJRnEleJ/L+l8/mNVDVh4FteCPne662/D5ipT2NZ74otbQg43TZyOvBdHgknFp+MwBVF
	 eSL7cVebxqks7DhU5EBTvFKntoVZAtZp1d6mAQgo8gxegZadjAzLAdZ2MCm+kun5IT+1F
	 7c/0c1SON8bvgW8MQyTzvIlpu5cAvQwCL+Kml1uKfao0To7tw8t6uF3Z1ZdMVYIjXqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437169;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0Z/4f01TterrQ/BeTWB/TSqJO13k4j+XZ/ss/ONwzCc=;
	b=O1QX8XQeRjwm083USq87TfDsei6OoSPDBsF/CR4Pl3zdW8DMUauCV7OEGukczbanVJDc
	 cPgjTex5xDJUEPBgFRj4FIJng0VcIv0QCj3TrG9tS7JmtcfhTywQ7k3wPYWqLW/8tPnpd
	 omOwgrm3WbjUiGEIIPbrsrax9lQQorffVJcmPEah7M/tk1qb7GoAuhnmvO9luoXfudlBS
	 ZGa9ygYim3WgE2iVoy8ex8B4UvKfEkEWXgjdZ3Mrh+yNR9uxRWiLHMAZ/lIhk827MMrwl
	 aT/dg5MD04ZiEcFE+sCtygNQ3QsSOhD2eFFxHwe58Kd7swloC3BAJEdpte1OeE2+qow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=KH0NMxH7;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BEA606A682;
	Wed, 16 Dec 2026 16:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BEA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=KH0NMxH7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797437156; x=1797696356;
	bh=0Z/4f01TterrQ/BeTWB/TSqJO13k4j+XZ/ss/ONwzCc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KH0NMxH7c5+TFi1Ick5o6+PZ7cGrZEBDQ+I2Gnb8pyUhZZYEqn70HtKCI97EtcNC1
	 yJw5rKhpWx2o7z4vvA506Qmh/o/u/SN6VcnA9fPwO3kWiHe6M6g0SnEZZR8+3i3VcF
	 NIbtQk0KsgnM41cbshZt+O4fkZrtmf8gn5POIYcpUo+yVMToCuI2Fb0i18NNzXshFO
	 +FiYqRSyS902QMnsstdnprHb/sw6wnEPYfyPw6ogrU72IhZYpjaCRFVImHTqppwe/J
	 OhtfdloIGdgnT3KCN186BnhJTIK16Pyw1S73YI6VAoYOp5M3ZZEyId/mvfgEk9MxzC
	 uuozldUqitcJA==
Date: Wed, 16 Dec 2026 16:05:49 +0000
To: Rong Zhang <i@rong.moe>
From: wizard28 <wiz28@protonmail.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] platform/x86: ideapad-laptop: Add battery temperature and manufacture date
Message-ID: <AmnXPg8yQjryfaHz1PbiaRbbeSM_d0OEomOMnutYNgD8vuGw3-K43Buf1VQCynNNGFW78-Qp8NtvlRJip9ec2Hm8bSl-x4JvBkoAyTJH7co=@protonmail.com>
In-Reply-To: <7a9f8312efeded305a32dbd480a3ad81e475e3a6.camel@rong.moe>
References: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com> <7a9f8312efeded305a32dbd480a3ad81e475e3a6.camel@rong.moe>
Feedback-ID: 34868085:user:proton
X-Pm-Message-ID: 47d27b23a975878b032629296dc7a2cd1593c994
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, December 16th, 2026 at 6:57 PM, Rong Zhang <i@rong.moe> wrote=
:

> FWIW I've started to test this series since yesterday. It overfit BAT0
> and hence didn't work on my device whose battery is BAT1. I am not in
> favor of adding an additional battery extension either. As a byproduct
> of making this series work on my device, I will take over the series
> and resolve all concerns from Sshiko (they crashed my kernel!) as well
> as refactoring the existing battery extension to make it scalable.

Hi Rong,

Thank you for testing this. Patch 1/2 says it only extends BAT0 because
that is the only battery name I could test, so it should not
attach to a battery named BAT1.

I'm fine with dropping the second extension and folding this into the
existing one as I mentioned in the cover letter.

Could you share the oops or dmesg from the crash? If your machine has
no battery named BAT0, my series should not have registered anything,
so I would like to understand what triggered it.

I'm happy for you to take it from here, as you have the BAT1 machine and
a plan for the refactor. This is my first series, so I'd also welcome
any pointers on what I should have done differently. I can test your
version on my 82KU which has a single battery named BAT0 and review it
if that helps. The GSBI details from my series (temperature offset, date
decoding, buffer length) should carry over.

If you reuse my code, could you credit me with a Co-developed-by tag
(or keep me as the author of the patches you build on)?
