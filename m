Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596521;
	b=alpRVcPQjosgAXi8cV4xtXkeh6TGTLQBn8d9o24Fb4Fk9qh0+d7gKRHCbIPBwH2HEaq4
	 IqYx3B78U/I6FD9sesFZSmVTxWM2O7aazLlFup8kGdGkwgrQgr6aY1fgmWkXNVEdWR4pu
	 HDObFYYm2rV/rsyWeSAyUur1HcDKN2bihhq4mEuw4yeHXmN7WG9hYr4ufdLpIwy+Em3bV
	 yam20Sw2P9AZ14PVSZU3JkJoiGPtZiApCYxNRBmBtfIxQcoNFpaC8wmBJDR7SUuE444Jp
	 9NG5a5njW3cTCd1IGaX83H2Qzr8ewnESx3kAEqeehPWkd6Ok1cUt2aCatqdMt13fWoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=wy8IMhZhytcDxTklngBjX4nFwT3CUzWvvuwFF8LHeJ0=;
	b=hVqFP4c0UptPiWw1264tMOK+8+gJjKzpWTOUXLLqi0GuTgUj5//Zj+fU/o4dL1fXIgX5
	 U/1H4alo2DZnTQwgQ6D1npK+Zkrb0dMy+2Zul1QPpkVhl6ksDDLB1TOQtPLa1DNZzZm4i
	 vh3PdvPejVIMNM9URQuQirGyB2hbQkV4tuPf0KU1ipfhlWxvKT7pUtFSx39SZldTjZGgc
	 PGu1HfuSchWTXA78Uq0TGbREyGaZKl6nHgISLIjJoYFiF3InVpTku6EovKfYokR6YdHID
	 YPGKdlSGNjG2/gPiLv90YwJKejQpv6Hwvbviol/QK+itn+8E8OWJkvpL80DfnQZSeMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRil1iA4;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC033606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 22:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC033606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRil1iA4
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38692f62b22so5792696eec.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 14:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596520; x=1797201320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wy8IMhZhytcDxTklngBjX4nFwT3CUzWvvuwFF8LHeJ0=;
        b=zRil1iA4AWablRStsy0ZOzMbECAo2Jdwt9T2FYVxWjLPIcyFZS6ibaBvV8f7Zv2Nvr
         GBKptl+WBNNA7IUJLNXTD18yjEfOIlMgn7Q2SC07EOK664X2M6L37btQL2FeYMoBibBd
         65OgNx0ecHfDtFZNN7G5GlRxvdARw+dBR1j1+1i3QBVj/WVPXou6c7J4Tq7mDzu1l2Y0
         cwqitTN2JZISRZIddTD2l1JM0lFOUSETreCFusTtOlVHarxczHRyGnbDul29DiSuOl7Q
         +8fEkCQj3T2xX1CjPefq/AHMS5b6/hwFoavaw8WRiLqObC/scsOjkaGQPIwd8VMDHtuR
         VYKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596520; x=1797201320;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wy8IMhZhytcDxTklngBjX4nFwT3CUzWvvuwFF8LHeJ0=;
        b=2tRZ+Bz0cUIItv3WzKD+3SDkblqjVzxYdYBfQF2rqzP3jnnQecED3YRj150Cv9XlU0
         W4ET1WOZPAZmna51SWkr8PGM4s1kbea20oBMCTTODDalTlNuAj8XG50r0Ix5fBLovH/p
         wCRu34D7aUWhIBbJesulexgn9nhtsR1KjMfUGI9Ez+eooz3n02o5+6SZAYIDNkEOJN3z
         ehzry0FqPTsgitU58W5lUa58kGWuxD55irMyJTp/2/97Uhq7CFKH+fAQfjtdDxGRcFry
         7/HnaJ+5JzoZ6D2LfY06AeK2LA8iu0USi6TMTKZoFy7CSe6ZA4H4yed7VnVcqdTA/VKd
         llGw==
X-Forwarded-Encrypted: i=1; AL+hErHD6Veua4Az4r/fUEQPVVkGFblP2lmkN4a/5JvuIJGeSt9A0HdOmlBCEJv47djSAfpNrV0Sg4fk5J++fvZ8xdJ3naWT@vger.kernel.org
X-Gm-Message-State: AB4q+uHbf4hBPc2/Ix0W5UWkzTpb3kqDX+kwaG+lVQfMRBjcTblrlhIg
	6xfMl95gB841nVGAQSc/0WQXsTSNpgkwg6hj9svlbPjBk+evdtJ7FsrU
X-Gm-Gg: AZFdTZerX4kr2XNHzVjFoKav6alJPDmMYl+B2YFiMn99sIjmOjl5qjquvBYZnXoMvw/
	Ih6zSN1R1/qD+BvyeovxVtrS3kcFp+lPBnvcFKC+KC36DG263UsN4GdgiMdqU3/abst4nxLxNoK
	ln0vWgtKJrVhGFhJe8d3Ml8al5DtgmP+JRhqh0VUgjviUNaLVfAMv0Y0OX+v7aEC/KYLbZfMpkS
	2fWJ1rmQK4rzBUkkNQOB7vljS1/JHt7M1u9KGfp2BxO7tiW8LaOOBspHTsVXzT0lPKoD8BiBuf/
	q0XH2BmHyU46mBEpH+l67NwoIiIvGgyxrwLZGsoE4HsMkzEO/evxYm6h5I220e9tcUHIvDY8Zk4
	L3TzHLKzbRJ+OAo0KN6ci/Ow83giwDLNo5XU9gXPREgqbhjvdPdLU83aenTnOcw2HA+toJALpuJ
	UKbbw8plo7Q85mw3Aa6zmE3I+mEifBk061FJaiiE9zGgwQN/Eiz5j75e8B/pWEERz5YOP4VP5bB
	RdRVPlx0A/PJE7p25H0b97As0ZBBH2NdRqfKvgpN0jScl2lU30nSoMsGaEOwiPlBxCCIE3yeeZF
	pumXeBJwEZg4seSK2I+3hGOSGriBlZoFdhxqhN54OAMlkLao20dubg0sQe+EKo7rm3Bj0v0ZJg1
	lYCRT/ikc
X-Received: by 2002:a05:7301:1806:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38752169f2emr8856678eec.14.1796596519978;
        Sun, 06 Dec 2026 14:35:19 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:e468:4155:5271:1f1f? ([2607:f598:b3da:290:e468:4155:5271:1f1f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm31769884eec.16.2026.12.06.14.35.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:35:19 -0800 (PST)
Message-ID: <7a39319a-8fc5-4916-8169-6f08b89ee8e0@gmail.com>
Date: Sun, 6 Dec 2026 14:35:18 -0800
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
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: [PATCH v5 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Mingyou and Ilpo,

Thanks for taking a look. I tested that my firmware itself has the 
capability to keep performance on AC and switch to balanced when I 
unplugged the charger during s2idle.
Low-power and balanced stayed selected on AC too.

So I dropped the _PSR override and switched HPT to the existing USB-C
power check. It now leaves the resume profile to the firmware.

I also replaced the single control flag with separate bits for GPU mode,
RGB mode and fan boost, and rebased onto current for-next with TM2107
and TM2309 included.

I compiled and linked the driver after each patch with W=1.

Bozhen Peng (4):
  platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
  platform/x86: bitland-mifs-wmi: Describe optional controls with
    feature flags
  platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on
    resume
  platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT

 drivers/platform/x86/bitland-mifs-wmi.c | 136 +++++++++++++++++++++---
 1 file changed, 124 insertions(+), 12 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
