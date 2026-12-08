Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746734;
	b=gWYWMTO/0i3TuankQo70+wVz9hAtrFYRhJBEzNTyhHiZxY7SdA03yBSv25oWjbnIFI3T
	 CgQSZKQ3SMio3wmsSIt+ik1kp8BofJw/k1WJl+SH+kkmagTNDpwGI2g+YdrZJbayS5xhi
	 HspZBKRVKtIlKC3iWxiEZvNIhpeavVonixftB1RPfZd5MSJiwIOdiKJ7yQ6c7PSSEZStX
	 6qBChiMsgI/53mjEwKuDmtDPOXbc3rZO2850EJJ9gFHuBYZi4vcki2obxvVCHGRP47yEA
	 cIKXbatb4T/eduwfuF6zDo1LRoYgLsrfD+qlbLlq7ReJwmnVT2EVw/M28ZTvvO/JH1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=b/RWYgphvCVaQv3AoZNnfg4ouMlw1aulB8XRfQLhq0s=;
	b=eFd/2Q2EG6tKCjmHPjZObQ5Kb8QzKwN04/VWRl1QXp6GbVW9Dey9ROAd55MyNCFvcUQf
	 XeBtveub451Ga+YkpMNdYLuHqkbDq1yqwtKPL78+ValLvD09csv0IFp/yfm2fa6y/xuAi
	 ZkC4YZzZXGA5nJeT0tEFz8zLA6f7EfAtTPr/B+1eDwaY1iN4+FsWZ0BQgl1FX+rUcEfdZ
	 pWn+Sp0SZkBLOxLEMQtTK+UvOgFlKNQoYcfPwrEc3xBjhnIxr+YqVlrLdzL25kLwgDVXA
	 Af4kLbKmP1YLKhoEuDhT65YOsSZmFAhHAmzcX1h35AFjIsM6KruQnDcLMRpEIwIxvpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mH/qJGfO";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC12606A32D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 16:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC12606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mH/qJGfO
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cddc597d062so2642893a12.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 08:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746733; x=1797351533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/RWYgphvCVaQv3AoZNnfg4ouMlw1aulB8XRfQLhq0s=;
        b=mH/qJGfOeSLpZ2n4qrG8QGRE1qqJ132cMay+2TZvT37xOc0B3Jbb1/14K6KBPjqcMe
         3bdeR75VCHwpQ3bNAu6WZCzAZHvqrkF5Oetk3jMbdnIh3jIIaI+TvVXrY2lDnPGkVo9F
         iDLYBNWQo94Kyu5f66mU1FmDixWxgEjoegzKccff2RoAZoC9juKfBTvDvBhllk3mUhkD
         yVnSJKGP4b5CdL6zAs32O/BRo1iGD4uEVrjX9bLFBZWJww1GACK0MAtDxxSMLr6R1UJi
         d0/UPsj2FwWz3ZYoNkCrmPtJ7dRzhnGe9YLFzAY8RWSi7uFVhQ3KXfkwUTLBjtfycd0r
         NTTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746733; x=1797351533;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/RWYgphvCVaQv3AoZNnfg4ouMlw1aulB8XRfQLhq0s=;
        b=00ImeQxCAxYAVlxZCvcpoYEISv/BsfdYoLmYGP+az6wxBH/LMozzDK1RS0j28vLiUE
         K2GphOkmbEZOcgGnpFICnqYTErN5UZg2BKSDUeuvlLyBrRazuBFsdP1qRJl4P2m197AH
         rqCcEaC8KGyRww8u4BqqKI4SnKEM0I3F9vJglb01tO2pOETK/0O0iPBh9AzHMyCDo3Vr
         b9QIZFT4Gh4flbtNtaW2xMNQ81HwwCOwvg4pQ6roAcDlw3tUWKPHUq1E0DerFlnpSpkR
         kHf4KnnPMgHfXKsLnfhfylAHzWxlydW6Jp+J4txy3/OYwwJcN8jdYqinoFhuSJdPyqIn
         wV9w==
X-Gm-Message-State: APuU4Z9GTfgAS1aU+dLGlzvvS1eFCGEtEwfhuYRBVwMl2CD2YA8N+Yrs
	4nmFBPPaoVfbJAHuQHQuiUYZcdq7/sIVbyqRZggjKWb/dpFEOfGPOI0k
X-Gm-Gg: AZFdTZexyNjX3g5A6Eb7TuSZam+ckjqQJN9UHuk7M64wU43KmNT0RYQajafI0yRWfed
	q4yIMnJtrIvdYqsF1fWFSoRaazk2B5Y5/wCunaPGLC2C2UcNoeM5rjnKCZXKTGllaI1fJuRc2AU
	Xh9RwIBilM1VaQZQSMzV+4Y0IJATOYl5xaqr1t/MCa12jGaJbHqAF4uiBbe62Q/Nnla2XUWqClW
	ZUdKjHjyMbj4hVUzBS9nm3EIzY4tywQocJ/2PFvdK7ksvNNRSLMFYDx4n+P2kwNl0pkvf+7A59P
	0D/GcTJJn4ghOEPdvnTcc0X7a2EQrnpwqqffupxzb0sX33tZN3yiYRBp9LbxhyTsJkpPL99+i5i
	6+7l30NbEBTBXiGn/shi9dILwKfZ3wxHxx2RnTrkfJSI+d6W59tL14FVm1brRy22jmMhxpVENXh
	DoyTO5sjLU0/7KoBXzl0gVfBRzTQpLnsfXHE3MYlhfA5m4CUCp1x8XJN5Qr1eoDaIUmRBL8Z+WT
	/5wswaUWcKORvAdZ5vOur5nB6EaERNcp6HPimjUIjsPogGojnuSM8Td1xGk0+gBEsslDms8m0Yk
	eWv5d+cFb6qKexXeWaesyquv6KXW8XxpdDriEb6Ek0Wf1IiKpr6geAqRoVbhBesQhtHyMYGOI4g
	jhPKtj9gj
X-Received: by 2002:a05:6a21:398e:b0:41c:416:58c with SMTP id adf61e73a8af0-41c04160702mr838350637.72.1796746733190;
        Tue, 08 Dec 2026 08:18:53 -0800 (PST)
Received: from ?IPV6:2409:40e2:16a:5f25:7670:e158:8f0e:4a44? ([2409:40e2:16a:5f25:7670:e158:8f0e:4a44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1625bf431sm2175215a12.17.2026.12.08.08.18.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:18:52 -0800 (PST)
Message-ID: <fa326479-caaa-438b-b931-b666283f4119@gmail.com>
Date: Tue, 8 Dec 2026 21:48:47 +0530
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
To: Radhey Kalra <radheykalra901@gmail.com>, alex22_7@hotmail.com,
 regressions@leemhuis.info, ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/8/26 9:21 PM, Radhey Kalra wrote:
> Thanks for testing, Slex. Given this, Sourav's tested series looks like
> a better fix than a revert, though I'm fine with whatever Ilpo and Hans
> prefer.
>
> The root cause is victus_s_powersource_event()'s 0x29 power-limit
> refresh (from 6e4ab59b8391, v6.14, only tested on 8C9C): boards whose
> firmware rejects it get stuck at ~400 MHz, and dcabd63cd12c only made
> 8A3D one more board exposed to it. The same symptom shows up on OMEN
> 15-en1xxx (88D2), where David Davies-Jones posted "[PATCH v2 1/2]
> platform/x86: hp-wmi: Allow boards to skip the power limit refresh"
> (<20261122234351.278694-2-david@exultantmonkey.co.uk>), so a per-board
> way to skip the refresh may be worth considering alongside Sourav's
> series.

So, i was considering V2 patch for wider fix as well and waiting for
review on V1, Considering it again what Radhey said it may be simpler to
introduce a flag in hp_wmi_feature_boards and setup_active_board_params
to act as wrapper and call on required boards.

>
> Sourav, when posting the next version please add Slex's Reported-by and
> Tested-by along with:
> Fixes: dcabd63cd12c ("platform/x86: hp-wmi: Add Victus 15-fb0xxx support")

Noted. I have the board as well, so i had removed tested-by for fan
patches upon ilpo's feedback will add it for power-limit failure patch.

Regards, Sourav

