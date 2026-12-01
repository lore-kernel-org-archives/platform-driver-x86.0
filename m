Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162643;
	b=Ep4OXzRp6WfKVHX/AEU6ST219gapRssiltyRhkqF6UqG2qTmZiJstj5zMlpFTsDm/Wl0
	 3APkwYJqY0fiBHZ/aBiRGFscpWPoQgVny0ox41BBC8kp3QkZVieM/J1NIZEGmD29lApHs
	 WYY11JiJdFStXRQf3uPO/Z44+7S8rqvS1+v7fquFPTR5BHx+Hi40uH+mXQkpA9dy2tzaw
	 psORXcTkR1L9/XVhjT6Js7/Qz+G9ZvrMxRCHbtRJRe9Lm0b4YicCE7MtTNVEwGVVt6t+x
	 weYokr1lLir2ZPqV9DVSxRqHbSUo6n6BfAZWxmAsfl3wVHvfhWAe2u0P8DdLCr/Bptw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
	b=ddSD/Jh+0+/GNbID9r0OL/62ajdFmF7bYMi1hqj/ZzxPCNckrit+QQlEev5Cm0K5mNJi
	 KvnagFxHP/0tv/Sh5lNIiEY2WZjL6yRlLM+Ztkq2xZJ/iklQjMOauQVR1UzX2YrivJTvu
	 xJ/MWxLa1/v8/wEGOL4daAUb3pMZP2pzza7/jUEW2P4VzT9kv4JDMeQEzYtetaicKONln
	 k2lC3lAw/H3IARDZRDHmzv8jEN4R07fwk/HwKay+7tU/k5T7QQtb7mnTEsosHT5tUUfpM
	 YouHi382SUw0wChTcUnVuI6hGhp/CE1MWL5+yHx7eDY4tq2LLDewuaDOnVIYd5PJfsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ogevcgt1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD24606A320
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 22:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD24606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ogevcgt1
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b59dfe466bso5729540c88.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 14:04:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162642; cv=none;
        d=google.com; s=arc-20260327;
        b=heCu8bUAGA4VnMw2QY3S8PlHAfMXJTbh+Dhn1I8nn3vOCtpAQr7DMoiVWCTuE0DTnK
         1sJ+cinipo+UdcEjxQpIIRl/j22DotKSo7HmXN6dSSH7VdtIesw1rMA9mFeRy/ckzqE/
         AN28z7u759ygFfj/XEJI6arjdrVAPPFyWGpX561AeVQcT8MhB5R3CUrYZr76cSuKNS0Q
         acVR9u3OE/yVJy5zZx5/WUBuKuVKsxFcvZjMW8WtvfYGiVwhi+s4qO3x4PRY2eC0bF9G
         fmiB3A6MqDdk/9AXr71tuOJsKYsHwWiqnr8xlVrNFAexdmqtcCrch45+kIsYPQYM7uHV
         gf1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        fh=ZaO4rVMjOb38/p3ZT7txjfXeMh1ZpYI1UmFFlT8xP1w=;
        b=LZY1XHrNF50W1HHL4jsZvdQV2yZ8jlLE04Nt7p1NB2fK87expABmDQ7xJS/PBn9Rf2
         vKJogPFXCR597B8P5tVrLo8sEDCMKPXFi80ihnxJclYykq4fJAD0j4uyVzijjzaHf1h6
         HuLsA+DqDyOoxCECwoJyz23yQQF0ME7Y0sOjcZfnulO8rK5Wd9r+ftpphj84ijBIZALv
         /vNaSUp/0sjMPB2/jLfBFo+CNZV+02MXLMqDFMdy4pThvb2qsUSROUha+42lgmAO3tFs
         +MNe4ia8ypca4fghDOhamFfcz0vnP7GxH5/EMdkX+yj0vAqisUWNVkIpigBVHZFf4w8P
         amlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162642; x=1796767442; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=Ogevcgt1zAJndKG+PWb7jhJPUCWK1UN/aOODjsYuwG7ZU+YsKCTHE0yLbH6njpAZ+Q
         xWY2cYfJ25vrBHx340DpSC5YBSyrkzxoZx4Wzuyjwu5g6ZbL4Xg/HDE6G3zss0oDwIco
         OCZfypSxQ1XbF63OKZdNhf0zMbrQ54fsGbF7cDvgqF27SHcc04h+PD4nQcyws0gzQPBB
         8Y8kJm5ZRDm7orScvtG2v8+/1N6WzRLcjnwYgbhWAA5gPUiVsEUTsBHtGDJngeG9Wyd8
         QKV9Ut5453xAd03avF0z/Ajvt+rJLiL2FJmbFszZ6swlZXpjRbVWf+WQ50bbIShfFmq1
         6rLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162642; x=1796767442;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=O9nBph59H5eqHljpqOR1q3veicZya6ryLxQ+//bkN+9GyotcryUREvAIg9EPpww6BZ
         uwAKOCMp533pL3Yj06U8luHeTO3nF89KzSyE8isqMNIV/DbHTHqIzDOfLR+pThT+CDAI
         Py4Gt2EtHZYV4oouPfMXEpA6DhuDL/3/1t0N/wKCJtCnypJi05C9NKJVA3//LRuyE1OY
         zJA+3eT5ij9d3bjf1eyp+3g+ZgzyrYedpetCoL31B92YWwc4wxVCtWqd0N2o1icQkaWP
         xHonqRgKXJPzaglXeKtGsQUJOCQ98poOdHs9F6j4FNFyb7aWaRih+s+N7tBWJaIe0BWO
         tl5Q==
X-Forwarded-Encrypted: i=1; AL+hErGxvDGXhQTVC+hyKIDwmXposwmLyvOeXOoh0YG0K6vwEGzTL1Q4EryYs/iA4n64I0jWKig866uVsbBQ/rVLqeX+/Y89@vger.kernel.org
X-Gm-Message-State: APuU4Z/UUmnjeBuiAXdXnPt93gV2Wv1lr1OKQAcYno5UNVBLl/qrUV2m
	RtMtYNcqXIJzGsoPU4KQerWh9YWaKx/wD56nLHR17KISK3n8/0lbi4q8AzaDylRvSgc8MmpR6MW
	xohC7lc6vdMcoKNztJeK/6E/V5DeW958=
X-Gm-Gg: AZFdTZciqVjpN50ei9IvpJEzkvh8n7PQE29l4Gs/W6/OGoHODdbZIUiVnMDjGR8ZLEL
	YUgfQMsvR5mZOkNqTdwcHGXO/7WxC9fiC1++kUaZ/LZzjzZfvJ9GUO7RbHMJIYVuQ1yBJXlNA+D
	TQ71v2X0CpQg81OgVdTT1oXniN2WTLNCw6Nz2C2qb3+SqcbbMETZxCSKbgfEi9sSCKMSVCkPoNx
	4bSC1Gsokx3aodw1Db+N0N9EWlcZTfvpbIi5+mAOj1k+WT/pUXZIMkfgvvgkZAi93g2AZnvN56j
	9IdgzL5dwdtGSdfPdqW6YgiEMyQXWvkEsu4GOus5EAS7W2/fgGMXcV2p4dGW41vMtedMxnhsNF4
	UJpVUZusUE8kmviaCatd8NVBC9vYSuBW/F6fU
X-Received: by 2002:a05:701b:4503:10b0:1b5:86ea:6c01 with SMTP id
 a92af1059eb24-1b586ea6dcemr21494526c88.5.1796162641862; Tue, 01 Dec 2026
 14:04:01 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com>
 <BYAPR19MB229323713AAFB68EC5D8443EFC402@BYAPR19MB2293.namprd19.prod.outlook.com>
 <CAPKD0HfNGqFcf8CwMDX=XnXRmrpcxM-bfy3n+HHu=3=Dpjjs+A@mail.gmail.com>
In-Reply-To: <CAPKD0HfNGqFcf8CwMDX=XnXRmrpcxM-bfy3n+HHu=3=Dpjjs+A@mail.gmail.com>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 19:03:50 -0300
X-Gm-Features: Aa3M54pjbsnyIn_hRhy_HAQ2FzJkflNRbsxfhJiFqXC6rx4AloWKdNYe1tjccB8
Message-ID: <CAPKD0Hdt+VKAM==UJt+3tn8YzSdio7xzdvxCKfnmSq7MgaiZ-w@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] Keyboard backlight for the Lenovo Legion Pro 7 Gen 10
To: Marco Giunta <marco_giunta@outlook.it>
Cc: devnull+ciro.pedrini.gmail.com@kernel.org, aer@tuxedocomputers.com, 
	bentiss@kernel.org, dcemin@nvidia.com, derekjohn.clark@gmail.com, 
	hansg@kernel.org, i@rong.moe, ikepanhc@gmail.com, 
	ilpo.jarvinen@linux.intel.com, jikos@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mpearson-lenovo@squebb.ca, 
	platform-driver-x86@vger.kernel.org, wse@tuxedocomputers.com
Content-Type: text/plain; charset="UTF-8"

Sorry, the v4 link above is wrong. The right one is:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-02acc82bc0b6@gmail.com

Ciro
