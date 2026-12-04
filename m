Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380894;
	b=KFNuY/5B2QpC+MafnT2vrPHsp3p8h3Po4vjSUDqemYOoOKV+7NT4s91kGr7l64EYpNdu
	 9jKcq45Nmsuh/CHlQLeLfocCMMxqzIKR4gdGdzZbx8iDmgqW0l3IugK4RGT9Zd4oMnPnd
	 ieHt4QZhhNQFbtSowgsPEKkEbFubZGhfPmMd8aWtH5zTFj4sXhkZiIEQByIRzU7SKry2k
	 LayAwPS67sVq3i994Eu4+GoMJQnkaghMJCxzDDmoC9IUtxr99KFw78CUwFkIFK6wwkzji
	 /D95sVCgfkv2PrwXRsElnbamupNHIhPD8ct1obfdu5n6o6eCrUyHJwrFv8QKAVUNfPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+H1BYrCEDf3Ut0K7SiafJh5on6peKkMnGIlxiqw71UE=;
	b=fsr6cGYDebuBscFcmFvBA/Ek0cWP+fWW0hRx3aIfu8NkVBC2dzQE/ZVo73oGoEkAGqJj
	 8jNLUCt49mviJsns5S3rnUZvhigjZ5mgqLiVSCFSF8l4LWJNBLJjM4e1UIofw9S04Ftjh
	 eATgz6q/L8YIZZRaHMztyPZFuYroNuwuyn29i7jj6u3r1yCfns+QHG2KO9VsFz5Ql1I3V
	 xA4OUSn/oql6s4nlQJLts+iHP5b8gtjoO6iL2tbShDBQ15Nyyk54kis3o98cJCWA+LgFQ
	 MBe3pYUnvos9MBy5/JZLde5dRuRvONOcDmkCVRb4TbYZdap/M4CzweJaGdwuV7F7W3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4GcjjKb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B1B606A330
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 10:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B1B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4GcjjKb
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so793241d50.2
        for <platform-driver-x86@vger.kernel.org>; Fri, 04 Dec 2026 02:41:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380893; cv=none;
        d=google.com; s=arc-20260327;
        b=rA1iISnKKkAqxU0L3+BVOfJAaFNfJk+viUAUDWUaronjBymuHreoPuXHt86Eq9AsHE
         nneuaypj3+1gsDQxDtXLbGIVwbTSb+pgS4Syvo4lw4Zy2EnHEOPLseUP7R5xQfd78xwn
         VT2BNFGSFgnQBgn+RwxaSsMHcLsJJ2brFCNDRsHN0lM+317zkpgyjd67oFl9Ux+kHyNx
         yk5Qj/ZkvjqyMUtIdJIEpLCI63gyCiMiCrxCVOHLNOM5ImAdR57KiSL2jpqPTiFu3ruS
         Lb6IMa2j2HdjKS/gd+FQzcGKy/URIq+HO1/vAv8S+L2j8dlSMLb86mzOgwQi8bBefbEc
         07UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+H1BYrCEDf3Ut0K7SiafJh5on6peKkMnGIlxiqw71UE=;
        fh=CVCxnj2xarNTqJWKwx7GEK1wvUupv8Qov10dJBaaSb0=;
        b=QjySXDeM/WlvdhLP79vkXXlAGdmqGod/ptti/BuJBew5NUgS3gftfPLSjHnNkvr+gT
         EaExjVniQI6F1s0YphyIYmGiAK32wH/ccuSZ0T2aPKB6Wv+ZOltZ9g/cEmmeFdVQJw8A
         S+1ll2Lh0VJK+WGUa3YuXkYYPQn3yF2ViO1El3oEy53T7+Ea+d8thOIYIcoMvVoOavLv
         f/O/UJDkrHgKhbu+7LYPEKYjP5STPLBxAygIezitz59htKVMdOI4k3h2FooMU+kIOG/7
         fGeDVGh68+uxeGdwLPWTolNUU/pu8Y/xDdgvCz1ppFUZsNXo5zjUFsDkwPiHOllyrIwB
         dG4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380893; x=1796985693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+H1BYrCEDf3Ut0K7SiafJh5on6peKkMnGIlxiqw71UE=;
        b=h4GcjjKbBkOwYu5BS/ym7L2yK2jVgHuMftL+6clQWBAcC83biXNe2PdwMHWiKbq4m2
         xV0eZcFUlf0S18K+YGnRvCCcfcxS3oNj13Vira7CSudxf+AbF+w9Z3ZI4k7FitdU4kSf
         MCmvzxPGh7TD1fcQ3STfQ55k+hLAPwPJn/cOwdznjKhI7chvGdl4VQBT/VSWbh6GBu0r
         xJyze/vh13fz+z6PcLaTu21pxk5ytFEtcb/ULv4Bigtd0mLcgAP7i14MdefOdXsnQjpy
         BRZ3XT10zp7siJZLp4NlyXdyJY7kBvvGOvWyrBcL2NojbMimjEqluaSJf8aWMIcgZRM7
         lSzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380893; x=1796985693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+H1BYrCEDf3Ut0K7SiafJh5on6peKkMnGIlxiqw71UE=;
        b=Nm8TKtNRtGWBOWbnNyhVBwT+ZNCOu4k1qR88FUZAqL8tziYAocKYLGT8Jc+nWhTXkW
         sgYCqN0QYDRwRnTCmayNTxlLLEE88/HL4cx1N8X5ORIaNSyumTeqIRwWGVt+6l+I4tL8
         79jY+hvQqvFHZb9YNtgFSOevZ0YrRcsRCDDFkwhYzzmnc1rLQEMcwitYFU0J8lKIbTBB
         FMGqRXTsUhpzv49wGUZetV6siHBxE9sZS64o2w7iGEL/EGrHp8XmtlY7ZQntGFaQLZWr
         PucGihvMgZqzpQsFvc7d70z1cWd5QL3Mfb+ao0yLm0cBIszvqkH2kGtsIX7aLe2308jj
         UUJg==
X-Forwarded-Encrypted: i=1; AL+hErE4J1XcVe2WQbsGpxOcHjSe99GT8q5G1MipxcYyVgXie5sxLulJgEiYooYP7BwEdiCFSXGqwSveUFQnPuMmffyOXtoJ@vger.kernel.org
X-Gm-Message-State: AB4q+uE0bfIIxtjg4bm/+6B9qVwadhpAk4L4DFObOqIPW8VeEfvkysKA
	aex8z0SitRn/q36akfi8/z0S6XLlgl+bLup4fekHZwdpu2jtNhjJU8F1ria7mZFrUCBBJMQBe/4
	m7DGuVMLWiPGnDjaFWUSR53PP+wCzaE8N2NwYvZc=
X-Gm-Gg: AZFdTZd4ThExNuPTXV/DkVXlqIr/ILZZJ2yxVZNVAgC3urwSQzsGnmrBp6uhDzYeHbk
	nXA6VxF2ou5WZxa/vpsnt98Bo4uQZZa1JsOV1/apoVTjHWjwPwfL1Lk1i2CVNf9cqXo/a5kcCIU
	vAbZ7Wi6V8KNEHrtguzRPiUav+NGt9D5Wu1f/qAxc/lcZtpw5iMGsmNnK5ngvsBqL/G7yTnL+Dq
	2J2FJEkPbEUPPVhcuvCc0DGI/H2KqXA08zf1FmQh/h+RRhp9eesT/oapVrl1kLc9M7cWaapmapf
	W9FRorNFonJsc9gRqFK77Ar+r59tsIqMjqPUc8rAckUB8VJOntkxeXlLfpK15nQtICM7mVmnELl
	cE7mmIOS3+K+QjPVZBg6i/+yDrfrGJ9AMDEw=
X-Received: by 2002:a05:690e:11cd:b0:67e:d925:f584 with SMTP id
 956f58d0204a3-67f7245e3bcmr612977d50.93.1796380893357; Fri, 04 Dec 2026
 02:41:33 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMnz_-Dgg2eCgZxcCaGuKPV=3-kCfg7ajd9w=vs2fGL-Cb6hvw@mail.gmail.com>
 <f1b7d729-771a-4fba-89c0-996a8a168126@linux.dev> <ce46d69f-2a3e-45fe-abe2-f643f683d09f@gmx.de>
 <CAMnz_-Dztuj3CRsxcVnfe2=OCB3tTJzK6Lu7-AKfkbuqn5N-UQ@mail.gmail.com>
 <DSVPR12MB66402023AE5250384B26515942BC432@DSVPR12MB664020.namprd12.prod.outlook.com>
 <CAMnz_-C02J6CznPD68GgWCPCWEDSGsq6hoC+AJhsZjw39H+hhQ@mail.gmail.com>
 <DSVPR12MB66402044074D6A8B1EDC584825BC432@DSVPR12MB664020.namprd12.prod.outlook.com>
 <94785b4d-c807-4465-84a1-25ae317df4b8@linux.dev> <20A82893-B458-43A0-A3B9-0C090BAF7F00@nvidia.com>
 <CAMnz_-Bah1bg9mR-t+oTnDVMXBwwm9n3GJ3cPB=q-X2y+_=YUQ@mail.gmail.com> <DSVPR12MB664020DD633E4E2333D22C35C5BC4A2@DSVPR12MB664020.namprd12.prod.outlook.com>
In-Reply-To: <DSVPR12MB664020DD633E4E2333D22C35C5BC4A2@DSVPR12MB664020.namprd12.prod.outlook.com>
From: =?UTF-8?Q?Riccardo_Zangh=C3=AD?= <riccardo.z.dev@gmail.com>
Date: Fri, 4 Dec 2026 11:41:22 +0100
X-Gm-Features: Aa3M54qygFbpxVTXIw2zVj0-DYXKdEOZYz_RaMqxY7toxrwXG7R6P3_eng-AJMg
Message-ID: <CAMnz_-D1tuK1th52nOUDX0FCF6dpzuXAbaacmVAtviMf5-NhiA@mail.gmail.com>
Subject: Re: [BUG] ASUS TUF Gaming A16 FA608UM: working backlight device
 differs between MUX modes
To: Daniel Dadap <ddadap@nvidia.com>
Cc: Denis Benato <denis.benato@linux.dev>, Armin Wolf <W_Armin@gmx.de>, 
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, "hansg@kernel.org" <hansg@kernel.org>, 
	"ilpo.jarvinen@linux.intel.com" <ilpo.jarvinen@linux.intel.com>, "luke@ljones.dev" <luke@ljones.dev>, 
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 4 Dec 2026 at 05:59, Daniel Dadap <ddadap@nvidia.com> wrote:

> I've attached an updated version of the patch. I'll wait another couple o=
f
> days to see if the reporter on the launchpad bug has a chance to test on
> FA608WI as well.

Hi Daniel,

I retested the updated patch on my FA608UM (7.3.7-2-cachyos-a16test3).
Brightness control works in dGPU, Integrated and Hybrid modes with no
acpi_backlight parameter.

(It's "test3" because I accidentally built test2 without the patch,
which I only noticed after compiling it.)

Tested-by: Riccardo Zangh=C3=AD <riccardo.z.dev@gmail.com>

Thanks,
Riccardo
