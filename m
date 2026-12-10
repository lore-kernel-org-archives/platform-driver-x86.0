Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908796;
	b=ce3uZFpFdSYI2l56gNB1/iEbDUnOlYQmqDSv0okRwHnVXNvSuboqYWjwUgd3auDPBjPv
	 Ma8VDMd6zdQRm5UpuQfYk/3RxzxbpHzAIEeXgJWs56TI6b/WrvhBWkywMJti5sA4SOnXb
	 ug8ykr4R0d/+0hpBiUhwVD1gj3fb/k+SLv6XJGmaT3J7mkNdC00EKmBICHqWresW8CTA7
	 axyojeQAsvlHolMA9cA/9+LfG9iGwVYOfaNP7pLlvdyGwHdH4YWebH1tzhtgDchhXIUom
	 6uyvY0ePp28XGls1aNL09REGCj/rt22t5XdMN42/w9QNVLFtZ4w5ZfDyRVdG5DPwYkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BSp0CwowBaQZ1u1osnIyv1jHPj+ReLqSA1X7ZfQv8Sw=;
	b=Fi7sU8zMVGZyh3iMLkJIeUB2XIG3iXCzfxsNrm0s8eVbISFIhYTqGUgdV2IxVfl0D0Fl
	 Nya7sqnqk3LAs9tm6BS7x6heFniDlrFnxkrjWXpKtmx+IT9LRde4GvcAUQZBcyJKz78BX
	 qxP4H23TtAdsUxKXujY7WnbUsijxE2cD69llprpahrt4C/5QnHg9uzJPvJDRx0/nRYPiC
	 HehqTMtSZuByp3wbKzw1XXiHseL19UwFoPbM418YvFxxOLuiNxP/+bXis41mtZh/m69YH
	 vCntWgfjLswoRMwuYra80mbsfWTOaIoh3hUOWtpTkwkehrUPo52LAGTOhsmcWYeL7WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiPdYORE;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93E6606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 13:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiPdYORE
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03920c477so16040895ad.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 05:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908795; x=1797513595; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BSp0CwowBaQZ1u1osnIyv1jHPj+ReLqSA1X7ZfQv8Sw=;
        b=eiPdYOREIYw5mMglD8FgnLn3BTFxmmo/WoW4F6pPzYZO7QqkjPXfDOzONv+462Bm4u
         IhwYZVwaSAx5fFL+PLU15/sL4UxLd1+a3q+j6/Uzi5hvBZdhe88fpjZK0/B9P15BOb0v
         SwWIRie3Ox24r6CfABE4QubFj8V6RVs08LHxXaWSVFj4Q6HRRaZ1YzLKFeM395fEUB3k
         zvtyPFbfxoROyv/LPWlv86HihotaIdUP3z0LGEEQXoE8cH4wqq732ocExLHEkoIUBu/P
         RussA59dOj3Rsa9gTLHpoxMVVYPXPncX2+qzCcN8Q7H9GOqIKrnxM9JrQZfRSuywkRSC
         AgLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908795; x=1797513595;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BSp0CwowBaQZ1u1osnIyv1jHPj+ReLqSA1X7ZfQv8Sw=;
        b=GuzyxceIhnGrOTtJHvAvFBebZ0QIYNI1ljgTPPCxRfkH2PbbmFZYs1nWKwCWPlez1R
         sfJ5w38z0uc94fbVzm9I57GlFZ4jb85B8ASHKekaBU1vXvTZW3dKIlJ2pwT25dIJuCLj
         7H0bACA8gVNXIg6HFiQNP3BTtdzAQfRu7BZMQzfhOcLGkrqCtYWDjefLdbIfTQYFAw4W
         4oWKm6jRg0EsBoWFvDXnQ1i2uqoN8ohCsEf1Jv5asfEFscHYMf2cHB8f2y/4uICwjgIA
         ZxSrLAZQlAj+aYLWLkIOU7Ihdn0CZg+pU2WiOhUxcD6/qSgdzLG8hBK6k8OsBribmBQp
         RIGw==
X-Forwarded-Encrypted: i=1; AL+hErGv144H2Oe6TNudRX4+Yzaz+lbgKduufBKol820j7xbwNBl32XEnOTLLHcdiQMPQFNERIVgOm3l4hk8NuGu2UYLcIi4@vger.kernel.org
X-Gm-Message-State: AB4q+uEJLTK2eR+dZc70zWoynfNoX1eWWkOD9q81a7xZkmyMTFKlkrXf
	5Lkvc8ZXfZRhOjBo0672ua2c1uyj3QN4TIE1KpqYexQx1LRIijdJ+knR
X-Gm-Gg: AZFdTZfvU916DuutZlKWIoEbOcgU76fS0+yNLn3YgR3p6kM3m49xhFhYiEOSr8Rdc4C
	QEi5TuqZUFrU4iIQJOMvxs/hBtIcKt5Al3nObcrTxmJn/DpOOkmisl3+jFz6zUd09RLDkixsLGW
	w0ehOgSptZ1sQZeFekQf2va72I6j+6KJ77ec3bpDdX4GREnf9wfCQvl55unMyFWMfq32HPMiVnL
	QLsGlvxAgUOdF32r5KAmPkCS6El7hLJzQbCD0PcbnN1s/vPIY/KOYLyQIPkif8ujvuZyBGCaJlD
	ZhpdlGYgtW87UX30vP8aoDh/miVaashikFy5KdQXxysKaJK9jb4MQ3g8l90HEouXJfqI1LFoSJZ
	CMWlBeVMGfB7eTXaaDs/0WFc+6DWlXSrGiM01SISJzB0g/pPHIpFaFJfS/T/SCp4HEsvuWMTbyX
	4d8iu2Oqx7yRFLxs2wt4HwCoatsRaNUsIUpcRAF4B8Ll+pPcnJkGPGuNeT8GQ8Q+3VtzfzGhVFl
	y8F4GK9HiR9AzOqhNIWZGpd3FvXWNOlr2+5TAR7UtbVEG9JmyHNVCysVxnr95TvqTxGkEUDACfP
	RsK85Bg7xB7TaaGKZhH+NX3IlZ1aSvptVoQaE19uafUMfaI5TwyyS9O8FSC3YbhkRR5L6KiL0Zc
	pR+i5WksSG6M=
X-Received: by 2002:a17:902:e5c4:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f42c42aad8mr65440445ad.41.1796908795071;
        Thu, 10 Dec 2026 05:19:55 -0800 (PST)
Received: from ?IPV6:2409:40e2:1021:14de:32ba:e2d6:3b2c:4435? ([2409:40e2:1021:14de:32ba:e2d6:3b2c:4435])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b571esm40264935ad.15.2026.12.10.05.19.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:19:54 -0800 (PST)
Message-ID: <309a524b-687d-4d96-aa5f-fab521fcd10a@gmail.com>
Date: Thu, 10 Dec 2026 18:49:47 +0530
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: Radhey Kalra <radheykalra901@gmail.com>
Cc: Slex <alex22_7@hotmail.com>, Thorsten Leemhuis
 <regressions@leemhuis.info>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>,
 platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
 <179684187819.274562.15066015654900694447@gmail.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <179684187819.274562.15066015654900694447@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/10/26 12:14 AM, Radhey Kalra wrote:
> I tested the resume fix on my Victus 15-fb0xxx (8A3D), on AC, with
> 7.3.8-1-cachyos-bore-lto. I rebuilt hp_wmi with v4 1/2, v4 2/2, the
> Oct 25 power-limit patch, the init reorder, and the resume fix. TLP
> was absent and power-profiles-daemon was stopped during the test.
>
> I set each profile, suspended to s2idle, and read platform_profile
> and EC register 0x95 after wake. I then unloaded and reloaded the
> same module and took both readings again.
>
>   Before suspend       After resume         After reload
>   performance (0x01)   performance (0x01)   performance (0x01)
>   balanced    (0x00)   balanced    (0x00)   balanced    (0x00)
>   low-power   (0x03)   low-power   (0x03)   low-power   (0x03)
>
> All three reloads logged "Registered as platform profile handler",
> and /sys/firmware/acpi/platform_profile was present each time.
> There were no "Failed to restore platform profile" warnings.
>
> Tested-by: Radhey Kalra <radheykalra901@gmail.com>
>
Thanks for testing Radhey, It seems to work. I will have to see if it
can be done better later.

I will be busy till Sunday, So i will wait for Slex to also test before
sending. As you have tested, I'm gonna include you as a tester :) .

> I'd suggest including the resume fix in v5.

Got it, will wait for any other comments and include if none received
before sending.

Thanks,

Sourav


