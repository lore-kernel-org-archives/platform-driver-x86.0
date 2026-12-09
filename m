Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841889;
	b=Ya08h9vOzoSAEs9HQpZ9z0fpnHlAwjOddQVk6OHZvqP6jXbCEGtTUcGzqyoZFUBwUV4o
	 y0hHcUY3hldpcWSAHo4+0ofZcX6HyOIIB3TC0vXzUSPftLxoOmxIDTZCXXPNdJT/x/y5b
	 f7GUazjl9AW7yh/b608PE7ruX+AVLVr7/5B+b1iUvrSM9dV6arw9ffeScLbvEYBw5wGel
	 EyBFrLUnSoNiD7iVFLhiJZ+OInmjdqmIhPeXidF1hYlo91h1k+Y0ioGpB0Z5xCdblSJj1
	 GU39stnrQlqb13KH6yubEqNw5T8rc9wH/QZxJzGP8Kfr/joSre51sLY11TA2B2s6iBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AwlWFZW9+PJ85Gm7q123cv/KXzXelA9gLBYI7MYspn8=;
	b=5MGHt20hGtfoxdD0UPyAtwD1Lo31Kdopvz9hSvgyexOhOPTCZvktX+WrurHblCWTu2bd
	 D8xDsY/XJ+BLq3xgYjIfE+GeRjWvOOM1Gn7PUg1HLHlVlY1qSNztapAyYhHlMVeVBxoo7
	 bTVMg1k5YZ6f+vYjOjFeAygc2p56Q8o6TVsEJPPdiB/xazYTBRUeF/mldQbqR/i2cGPJs
	 mv07TnVrknr1spWyjKtBi3wj1vmqG61BP/Y1MReAt1D7sogetD7QtX0Lo2FkRobOvPYAu
	 S2yQH8nF0MBEvaZ2ZCDB32fLVQ9k5Obr0qvrODpRMrxS8aSqCug3zhQODXy18vCg4Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC86+ocX;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A1D606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 18:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC86+ocX
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1149312c88.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 10:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841888; x=1797446688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AwlWFZW9+PJ85Gm7q123cv/KXzXelA9gLBYI7MYspn8=;
        b=UC86+ocX7gPYrKJYxMtjzQxvTKgt/ih+NbaL0VLq48XDH1NtMCuWaSMeasdbi8T4uQ
         n6COgz+whA4qPvbFwMiZ+9kJ8QFNyPn1vbTGXi9uzb0uKmJhFw2QjtFupt0db2AJp9oC
         b0XzPfK7gpmeEPSCKkA7EqLAqCTqWWir7ylsF9EnjnXxqJTIwYOlCitSH1ikwwOLzbK1
         uxSH0UvmuDb/v2ZaENjkqr5xH154ROREDQw0E4bZj8FPE5UnGxLe8KJcCImnQKjWtxEf
         F1/wVqozg76exxX27bzt+RnypA21q9LJIr/P5dRsEl8897B8GCsrSxgoLSpJx92yp8KZ
         cBVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841888; x=1797446688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwlWFZW9+PJ85Gm7q123cv/KXzXelA9gLBYI7MYspn8=;
        b=Jhi2QAd001QButePBUo46SpiZWOnkxvs3wEhFEgb2LAQkTkK7tQ1S2Q8Q3K6gCD78h
         5MSeqg7LfKFZlRaA/edyZAjZaLFSd2QfJ30uHEHfVrSiy+ykjkb7Hv9Bqp95oZnvnQ4D
         NRwspjDJszoI9e8EZ9VJCSpEIGfkmVN3NDNCIJzcb76L6iW0Fa4qhsDdKEUTjXnohXeW
         h2wWNvHojDIIbgEE5wvcibLo5p5AxNIJzRdu69T++U8UYxhniExZtfndxS0+tP25QCl0
         HqBGWmKHfzZfgPk2ep9E9JnLppcwhpPSDfDb5WV1VgmM+uMVSkQgwGkKew/HA+fWVJrv
         R1zA==
X-Forwarded-Encrypted: i=1; AL+hErGJHzRrFg+N8RQB0Lo1Q0HoyyAgMZLhX/iIFHr0m/lgjKJpzCbNoaBEfOqwttfqWSj4fdbv69iqz10iR83r6RGds3tm@vger.kernel.org
X-Gm-Message-State: APuU4Z/TbFp9Pc5+f23yOd9GhCRC2Y7d8Xwige1LYN2mW8C3FfxpOma1
	X4s5Az/Svz0batGBa4URtyvQEyFWp6ZOIvkFnD9ouJ1xLGYOekLVr/eL
X-Gm-Gg: AZFdTZeoIvlNoMBg9WmZwCFGRfN1R2nchRxzqS47Fq4EZqqABG8+XUdhpbxO4c4LCgh
	hjCou/Wrq0FoDwaC3N9u1/3/0oqcMNRKRwKnclsrS5BYxXmaCZdx/1hXbskWVYPjywbAHSwaOGY
	jktovC9zAnOc58f1jjCQuGV0RMi6fOWiPQOECbpikAMGJ+n0ZYHwI7Dn/1lMbOr6RYyao+d2zbW
	DQiR181iwHmXWFa39ZyDzoe1zR/kJ4wH9jRl7dx58s/DwGWtai3fdzSG6y6tYhJthEvSL/gNI9n
	rh8hzvj+MLDG1VHbyvFLoK1LDOX9KAvN/sCBkXNZhPUvWi5mon1CxEW05cm/Bcr3rstquGJtkjo
	geAiCljmSxWZWH/QVtdY/cc2klM08AIvPIjg5oEqZ9z0CZkS6D5lSMKcIZ/mjC62WV4GSCV4frU
	rVR+YEhbJ7lU5O8eaOHqwk7k6UpfObQWBoI4iLmK42w+6yjE4eZlSwuQbOpQCIJhzERCDdzDUBY
	1999TL5KsBDWkgp+XnOXPN1VBCnK7E35dhyqfQcgqtjVaPJ6ZybA+5pr0oULmHpramkkuSgXbO4
	CFHh0ztSdTKeW9JOVPRokAc4U+8litide2tqYPZFZZDMslK6zNBu3ua2z5a0CzfbtBUZdSVnsW3
	BmUomSLK1XTB5e6UAw0QloCfl/dRmhFXydrcQLYSC3juoTS5a4lb+iXafGipL/rmkoXQa
X-Received: by 2002:a05:7022:b051:10b0:15c:1679:1cc7 with SMTP id a92af1059eb24-1b5fe8d0278mr3052118c88.37.1796841887671;
        Wed, 09 Dec 2026 10:44:47 -0800 (PST)
Received: from [127.0.1.1] ([2401:4900:8947:c5dc:c4f3:57a9:ca7f:fdd7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm9683838eec.24.2026.12.09.10.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:44:47 -0800 (PST)
From: Radhey Kalra <radheykalra901@gmail.com>
To: Sourav Nayak <nonameblank007@gmail.com>
Cc: Slex <alex22_7@hotmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
Date: Wed, 09 Dec 2026 18:44:38 +0000
Message-ID: <179684187819.274562.15066015654900694447@gmail.com>
In-Reply-To: <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com> <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com> <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com> <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On 12/9/26 11:19 PM, Sourav Nayak wrote:
> Test these with previous patches for resume only and provide a
> Tested-by acknowledgment:

I tested the resume fix on my Victus 15-fb0xxx (8A3D), on AC, with
7.3.8-1-cachyos-bore-lto. I rebuilt hp_wmi with v4 1/2, v4 2/2, the
Oct 25 power-limit patch, the init reorder, and the resume fix. TLP
was absent and power-profiles-daemon was stopped during the test.

I set each profile, suspended to s2idle, and read platform_profile
and EC register 0x95 after wake. I then unloaded and reloaded the
same module and took both readings again.

  Before suspend       After resume         After reload
  performance (0x01)   performance (0x01)   performance (0x01)
  balanced    (0x00)   balanced    (0x00)   balanced    (0x00)
  low-power   (0x03)   low-power   (0x03)   low-power   (0x03)

All three reloads logged "Registered as platform profile handler",
and /sys/firmware/acpi/platform_profile was present each time.
There were no "Failed to restore platform profile" warnings.

Tested-by: Radhey Kalra <radheykalra901@gmail.com>

> I'm still in debate to send resume fix separately or with V5 or with
> power-limit issue, would be happy to hear on this from Hans, Ilpo,
> Radhey or you.

I'd suggest including the resume fix in v5.

> I'm going to add Slex as reported-by and tested-by for resume and
> initialization reorder patch and Radhey as tested-by for
> initialization reorder.

No objection, I'm fine with my Tested-by on the init-reorder patch.

Thanks,
Radhey
