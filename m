Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796745095;
	b=zeCpUz7UZxttho78BHqktSpt/9CAVOZGHBO4ngEcEkg1F2/bEze5NrZ2DkM8Kdns2BtQ
	 eNxxuOMokaZ3/0iipiREU8RlfQ1U0xxkjzqJOps2w4zNz2CE3Qs5EORcRg2EVc9AmW5B6
	 vh4AuCUkVj8Pj5OnxjcxWLlTgtti1g3b3ENNDrKbHkiwk8zMr4JXEkRwXPEY9pBV2sENN
	 teba/RmHgfI3L2qb+krs55oScji2WOd5UJds2RlzShYldj69X4h7B3VVFMF/FaQtCQmvn
	 6Am7Y3ErMHuGLOPT58eaK6ZPmljhUEHx4j+r0veInBuYZRtk6kj3CZmjURuceieNK3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=LUsB9Jevx+PRycdQWqt/r6qPQmu8262uvnfO1SD5E1c=;
	b=XnbSPD4VsNoWtG4lLN1ytrOF5fnY5dE6nUQDBqgwkpb59EUsqWT6YQvVEj8b6+bOCq06
	 HllAho+8IJLXCgp58Kq5O2mx9qg1lV6foI76d2eC3wqWJY2TOJv3es0v3H1w7D96gbwgC
	 uqJMQi+j38Ej9SRRC0L0utIerWMksQ9fH65ebpTxAYL5aDmI4UQppnxTW8hizjpl8CkgS
	 aJ/xmBwlzQZSRf+6xXwmtnMxsA6s+TdypRz4s1MJCvFW1dDdvhtEYmUCfyQS9vBDpTcp1
	 1rs6tqST7j1Nf1g2KeJyzjQ1RYZ0Pler+0JfMThvFoiaJbm9itrRDvGEv50k4nQY7ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHpxdN+W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0737C606A32D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 15:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0737C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHpxdN+W
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5545be0390so249362666b.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 07:51:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796745093; cv=none;
        d=google.com; s=arc-20260327;
        b=YGWcJ5iPSC6Keu6IgV/owdCbc99sr5vYue3LjwhWPb/0vcrdlghZRAUMjgXwIXnK3Y
         2oZ8cYa48UA5xbyebsC1zPNJcQg1qlP3AZLu/G7AqmcshPmF94zrEK3FYTbc/l6ouM41
         bVTKvyuX8U7gVmWOX07etAQKlnolJLXhxgf+NdtHLevsYN3RZ02uYhgR4FMjOMl/Jt2C
         wXfMetZcSHi9TbOMUQbx5kMBvof3VAPtXLVgb1v7yyyFItrPChnkJi7MRwyjGx7kVCQX
         nxadB13W42QISpoY+CtK3F/8bB6QzxjiQ0404h3WH8Ep1VkIiB+wGH3anpIaNOwM2Tam
         oheA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=LUsB9Jevx+PRycdQWqt/r6qPQmu8262uvnfO1SD5E1c=;
        fh=ZTMcBtN05AcfeigRp8RWuSJKrZzBTFEmcpHX6Sua1+Y=;
        b=YKVoi95qTJe2v4kYn6lpaRl2Hr7GwHcu6cjEsSqMTurG/jZQtPCbsU4TyvoAO7sPQ3
         q2ryTZQyYVVd1e2buPpOruCVzeuSlGtTP9JGNq+Vnt0AGIX6VsCpjsyEDz6zjoZ/nGLu
         t4Oi70egw8rKfRpgTWWZ99Ut/qxwkU4ZlirqImYPGdUGtu/StDTigjZgtQKnWEvp0yal
         aviYj/XThxb4T2mYbEljH+gOntbp66193a9UThtAhLJvvHIwGQ8AS4y6jx/mKRQroOHT
         gm6l4AFctMV8h129w6InAURz1gHG1L8krINk5rNZf+QZUHPep69T8OURGsaDx9BywmUa
         LTWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745093; x=1797349893; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LUsB9Jevx+PRycdQWqt/r6qPQmu8262uvnfO1SD5E1c=;
        b=BHpxdN+WskHJnIm7gyzuQAWqUZsH1Yf+pCbVNOndoydZR/m5v5MHhZ3yBPzFpKhJZ+
         rIPkyuCmd8yP4cZ8g/9cJ7cAfgZHfCUn4UFP812F4ElSHf/IWHUT6EiLXdMLneAq3ZS4
         7KqB7siM3Y6hufeA8JyeCyMjQv8BU7R3R5gOVzD+FQItj5puvtCPbREs4drBEvXssbY7
         5CtK+Tcvwh5/tKdM21ySsRgw3nR8d8JpMU7Lfqb0XWNbjuQP9RTkwjEqm3ikkNbRHLm8
         vIEKNoj8VTNiQO9rrXDLib5tHUjjDXYzXSKO+0r6Hby42VrdV5hgGDKUS6UBe62krVzx
         +rPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745093; x=1797349893;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LUsB9Jevx+PRycdQWqt/r6qPQmu8262uvnfO1SD5E1c=;
        b=q2hjPjaGHyCostf3SBJBXbG7qWcjrS4ENESRf4m38mPabyzOIJBGFvCY2wOMwYmbLj
         WeskH8cWF1JJmXppMz9plyHaub5DNwtdaSlsI1EXjqbSwxtqEhjDJtQucO0y7T6TBJnS
         1IQzKq2ex3PmbSX9WI0IzVgbfCciAXxk2VC9D3aNyZokejD91FTYLJChXf9G9TXG9aXk
         C6fIdzyKMvtoNgMoBoiFQkxAQU+1X5EFRPinFt3FxslEOCHLq3krLpPIIJ7vkc4nkKdY
         i9JQNPZ/GQV1brgOT+njE4B87K7s/s1JI57EWGgBTVDel3ybCX+DZ2/DMg0EGTZZn798
         tsVg==
X-Gm-Message-State: APuU4Z+mbfehmL5zJiaIqpb7x//9jHdgHQcS4zoqva+s1wDrx8Dq3JWX
	wuFIWTx2/en+WSKsHINMTwZq1MqdGibB8MKQx4QPqyhz6Phs0GsdiLI/GSzu0OHgu/ODlLdHtKr
	vrjWSOUjyhzAmKh/lda9+Y3lViuG1Gg+XiOp9
X-Gm-Gg: AZFdTZd+Xgs6nSziEy42vRKhBRdJhPgNGv49RmyZVTBdJyMWKp2g4/0cakCstecPBjO
	EjOvJJ/RIWHOQPv6FAYfXIW6ujPJDU2HTv13iyL9RNmN59NCBkfQLvg/WUnbsGxnSPyuIHWE9jj
	uDrTEVQt9iFByLkv6mpP8JDAPNNwyq4hytETbAieQ5AU2eTQjyW+alu1KpGfw19H9+in7Lm3yYP
	Jn5lNAL/GDRRT5FUWsergL74Uqu87QEzxHTvyH2w46kVZUM+OOfCuTUgOI1a71ZvkJwai2nUg4H
	kqu4ISIQno+HcAIvqk1A09WnG5fObdEhOVCuhD+DN5l8YU3c5AA0G2wLj8gLcwtdmkoGavAcqmy
	18YFa/9bl8nSHIxHLztS5YZMLf26DU0CRrDyJqHuhndboNR/yMEsqlBN+L7w8HRqwFkS1I6Jhx2
	pveIGMluv2ovN6dPqLJJZIscxrkZcnptHHsqGVFlqoOgofBnk6e8RPQ5VVXdRWGngBrw==
X-Received: by 2002:a17:907:d40e:b0:c55:8652:d129 with SMTP id
 a640c23a62f3a-c558652d633mr146474566b.17.1796745093233; Tue, 08 Dec 2026
 07:51:33 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 10:51:31 -0500
In-Reply-To: <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info> <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info> <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Radhey Kalra <radheykalra901@gmail.com>
Date: Tue, 8 Dec 2026 10:51:31 -0500
X-Gm-Features: Aa3M54oScb-_NnTf7Uw6WqX3BJ0Q-OcxfZe3UVmHFLqgI79dEXJK55FPmiwUgns
Message-ID: <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: alex22_7@hotmail.com, nonameblank007@gmail.com, regressions@leemhuis.info, 
	ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

[Resending as plain text; my previous mail had an HTML part and was
dropped by the lists. Sorry for the duplicate.]

On Tue, 8 Dec 2026 16:25:01 +0100, Slex wrote:
> So with the three patches the CPU is no longer stuck at 400 MHz on
> battery.

Thanks for testing, Slex. Given this, Sourav's tested series looks like
a better fix than a revert, though I'm fine with whatever Ilpo and Hans
prefer.

The root cause is victus_s_powersource_event()'s 0x29 power-limit
refresh (from 6e4ab59b8391, v6.14, only tested on 8C9C): boards whose
firmware rejects it get stuck at ~400 MHz, and dcabd63cd12c only made
8A3D one more board exposed to it. The same symptom shows up on OMEN
15-en1xxx (88D2), where David Davies-Jones posted "[PATCH v2 1/2]
platform/x86: hp-wmi: Allow boards to skip the power limit refresh"
(<20261122234351.278694-2-david@exultantmonkey.co.uk>), so a per-board
way to skip the refresh may be worth considering alongside Sourav's
series.

Sourav, when posting the next version please add Slex's Reported-by and
Tested-by along with:
Fixes: dcabd63cd12c ("platform/x86: hp-wmi: Add Victus 15-fb0xxx support")

It would also be good to check the low-power profile-after-load
behaviour Slex saw. My 8A3D runs on AC only so I can't test the battery
path, but I can review and test the series on AC.

Thanks,
Radhey
