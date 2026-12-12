Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098232;
	b=y1KGpQp5hGKzK8nsi76C662eH8w5fS4bObG9G4JsRxjncpDnwu9bnkdJ+afWaZkamFU+
	 q07KlHpxUd7FU6D8ttzpQ+uwId3dNoOCkUEnxR0VdSEqnvoyskWdlnqMMG2bkNa0h0asE
	 o9xnc/uHTnOPXuF6x7+ZTIo1gzp5vpkSFXWPc97BwRKubr1IJ8CVaefwCp10ckl2KJQaH
	 kF/5qRyQ0lyK5XK+7c6p2cVy3+zY+0PnZal9D0smZX5OwtJyaxCwsbbfhYBUz9iCxVF1m
	 /sCll2e18IJ7u0DdwZrHYjo6l48Qm4CbNcKRmmLL7gj9cYzGhf/Im9qZHeCvOBCyShA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=r1p4fnVryHVTNMylzB/fKLFTK1dC6UWeScCxP1DCJ0s=;
	b=RSy9/zF/Uif/conkmfwEM7hbZn3A01/9+fWu61j11z8j/B50Ch0DEeiQ2LL7/plLwZh/
	 VoRURcIsviOiQ3zMFFBnnD7nmdjEq3DvC0chaoKe16agBq1RFpCXZL/iXyCjg+nB9rcj/
	 l78IaSmyyff34q/ihKbup1XJ9tFVPFK/0MP3dj2WllP6233cQh/Fr9ddtxZSw456FB+uP
	 YmO/BWDLUY0ymnOPv10L18jvWK7+ECFJBCDmtfP4J6bQ/UfAynjrFlTdPDXpSP9Xz1BOd
	 QBvZOS6jEK+PmkQHugDHnpKcnYmDWs0ONSS8u26UuXewu7IAL7TXJ5P88+dOBPieLaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jd9tVyHt;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DAA606A31D
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 17:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jd9tVyHt
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso939327a91.2
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 09:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098231; x=1797703031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1p4fnVryHVTNMylzB/fKLFTK1dC6UWeScCxP1DCJ0s=;
        b=Jd9tVyHtx6AK5qth9Sy5KmmPJDDY/a9BrkvTwzBprQjn5NApXYm9v/s+r3wenR/Wa/
         pHjLY4eNvqjnMOfCPw1GAKU3kt9WwECtzNsSI+dTu5gkZUvylxIPO7eXGUOCBN5bFK/e
         jCxt/N1kChRIQ/6KIzFALZ5Nvb8OVOtpwOJYme0pzTXseO2Nhng1xhU/PeeNbVhV9vwB
         qYuri6xVpghJ1fX4FdUXqSZY0qgqR1NjLPLSMSvGLdF0X1+GzFiGsp2LQix80ttvTzM1
         hT7O8IERKhr/gVrjKXQCQ38fx/OcBMD/MgT10JUGkmEJknBYHEKHzbT3lD74OoARkGlG
         VffQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098231; x=1797703031;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1p4fnVryHVTNMylzB/fKLFTK1dC6UWeScCxP1DCJ0s=;
        b=s7IgkwPGuKnlbFe7P4CxIFVStUMFZ7UdWVJyQCjdF1Wa5vYt5OmuaGAIXdJ6mGKVaW
         9Wk8Foz3fnYzZnQSUiZvIeqSaHwQOMFFShdNosrflX5TbhRcg0WKk4uACxJsjtWBaGv3
         my+vfLqZpbktNBwCJnkuRW9jUHtDjQOCzkn+PURaS6Ugp85mAqPbrNLQleucnSL6R9Uv
         JPlP4sHnQu6fNn5TTaYIw5ItRFYWtBA+F3fSbD4jmFvuJx5Evyalp2lsIGO2enT8ScHc
         PZz+wwsyiPFqMECAceG7tW4dZkMFhrxxue7IJT7QNuGyPzc3NTpDoZDfdh7T/I92JlNN
         eY4g==
X-Gm-Message-State: AB4q+uEXYWx2B+ByZ9aV818MCD3XfZiKCUzgjhLugnVTW8FkLtCUZHKb
	z9OMBuYeOyOYfVw4FGQns8SYTIjGSx2I3DPfFSCeCiOnIUziLo5/O9oT2DmQgg==
X-Gm-Gg: AZFdTZd2EfaH6bulSuhJtS4WDI/64ivdKmt9VrOchfZbf8th+35AT39mGVPs7UwB4WV
	HMppcUXN45dlJwQ9zqRI7Acl1R3fW/0hevE6IShbbk4UG9rlpHBdVWoVktvf12GWU4bKVSWzmh5
	RU1wj51a9UI4N9VkOzqgsJPoCW/qSqXd0+INMi5zDR6W7b9iLFuNpcg9nfg11r9aZP0ef47MiBB
	/ot6zxDb/3OSpAZGX0CFDZeFqWwMpNISvosvR+RSrPccJSmu3hT3meBC+6itfyPJ11ZBd7pQaf2
	EMnPIL2gWj+GuP7yupuo6ZUFU5Sii60ly3XH94AeJ+wqcTz5zsyAQL2xn3WA3HPQALli0LrgGQw
	2BbKfbKbrevFGG4bXzptgiAxglFuktUR6tJXmylY5qBqhdnPn0tzAr8/3RJaasBZB9bL9Qv+at4
	EGNCfA+izEywPGj1ifZBNGbIF1tKnKsIeD2Y3J+IbSw0rQnLvf9JuAkHSVZbdRbf+7WUqzH5zXD
	aSO6xGPBGtSg2g92oB4R6qGXeixV83b52RIzx9H+R85VKkwV/kYiEDLwQBZikhn2SlJwjNPrSgr
	jAiBbPcBa2GsGaBia5Liszo6ZxBYUV+TrTvcLkqVFkhqb8cCxnoYUVhmIjh1/fGk2EYv7IpPnNy
	lSQzuUfpf50RqW5pQvfMmzxUQQD4rEw==
X-Received: by 2002:a17:90b:448e:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b8e9fecf56mr1068198a91.35.1797098231616;
        Sat, 12 Dec 2026 09:57:11 -0800 (PST)
Received: from ?IPV6:2409:40e2:1a0:f106:d368:4364:49b5:6015? ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea89b082bbsm161853b3a.29.2026.12.12.09.57.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:57:11 -0800 (PST)
Message-ID: <e94c63c6-bd4a-4c3b-965f-7ae15a635457@gmail.com>
Date: Sat, 12 Dec 2026 23:27:05 +0530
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
To: Slex <alex22_7@hotmail.com>, Radhey Kalra <radheykalra901@gmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
 <179684187819.274562.15066015654900694447@gmail.com>
 <309a524b-687d-4d96-aa5f-fab521fcd10a@gmail.com>
 <179692244288.181370.13255376090306206345@gmail.com>
 <179692244288.181370.13255376090306206345@gmail.com>
 <GVXPR03MB115251E4CB8E1B1F8C8107523B7532@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <GVXPR03MB115251E4CB8E1B1F8C8107523B7532@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/12/26 2:35 AM, Slex wrote:
>
>
> After the resume in performance on battery, 12 threads under load ran
> at about 2.8 GHz with each fix, and the kernel printed no "Failed to
> actualize power limits". Every reload logged "Registered as platform
> profile handler", and no "Failed to restore platform profile" was
> printed in the whole run.
>
> As a control, the same stack without a resume fix, on AC and on
> battery: after the resume in performance, platform_profile still read
> performance and 0x95 read 0x00, and the reload left no platform_profile
> and 0x95 at 0x03, as on 9 Dec. 
>
Thanks for testing both patches, requested patches have been sent for
V5, for power-limit I'm seeing other patches doing same fix in archives,
so i would like to hold it for now for a review. As per the logic issue
pointed out it's fixed in local as discussed before.
If a similar fix arrives/applied i will send patches for our board.

Patches:
https://lore.kernel.org/all/20261212174803.19785-1-nonameblank007@gmail.com/

Thanks,
Sourav
