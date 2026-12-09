Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841279;
	b=kXSKmj21ySEUax4iIFuxtgRzZggyGIBzeBpCjmCXmmfgxSItf6Ibpx0voKLRxTLjJLxP
	 HOqM3m23kGgbNj5aHJDr/diM5oTVNMX1C/FDk83C/M/Pzxr/4IogNLGrlXrcCY/bh1Wvv
	 k/wqFNm0Fve7vjaSi0//S5hGKlMyXfdashs4tRiLwtpkxl7qkX73Xy8YYs51PuUnoRrsu
	 18m/p335syCiW+U+E9VqwzXKjei/WmhsxgwmU+wBGZdAiyqoLgh7S60gbLtz5KlDa6fqu
	 BjXsImlXsiyntVeF7N0yzuST9qJM/XqLm7/KhQw8uL21lA+PrdfhZfvM83N5qqrdl8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y7qMqNilQXhaEmy9QmnPbGMvc4+UNE4TDJhqhdaZ6fQ=;
	b=4b+4aoqjWAu1krKclgUY0myGhU+WRVZqZUMQFebrGWs2Z2kB0F64QlkPoB3OVRQLpCk4
	 PymxrTdM4MydkaD3jcKTd2P5ufgs6uGpnzXuDV4QXs60QyaSa0hryWvk0eob/j/bPjjai
	 kmOl4dFS7IB7MOrnXigisefSdf/Cg/r0VQlYOg31MAFZm9rxIEeaa9dhEJPn/Q8s14JoQ
	 C/sC0iXYhfXEJjshxYfWfDtpzWwkgOEmsz3AmFxtuT66WqHQ9OdeVkMlWUWZHzE+/sK97
	 tTPjIjvIMIjsY9depDSncg4aRU/zG91NbF6+d+RUVFWnAmbXJMCyEiBliDX+dEORmJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmrOWKSf;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611A2606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 18:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmrOWKSf
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1120908f8f.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 10:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841278; x=1797446078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y7qMqNilQXhaEmy9QmnPbGMvc4+UNE4TDJhqhdaZ6fQ=;
        b=nmrOWKSfvth0O3R6Xh3yygCc4S5BMc7n0yqQz3ImOPIHohEJh0H9MOFdaq6mDslx01
         CS1gTdvhJ9zspKVLDPxmeaEQoLdHmbPJkd3tnWJRNEg29llJQpEK53LngAD2sn2HmBx/
         9rehF4ayrXwP73VGMC0HD+t2fQRHjy5V0LjMwfkhS6U6+L3Ih2l7f6Fl5GoFpK0W5hmR
         I7R+/g/31m0Rftd3GQa+0fCh5uTIlALGzkNmYsFWuYb7odf16Zsk7gibX9q62iMmgPpi
         MPTv3J4ezK1/dJF7XYnzdmEHjGjYZfGl6Eq+CsuPsp3IFRudDJbzUgQKijZJLTNo/hY5
         EnrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841278; x=1797446078;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7qMqNilQXhaEmy9QmnPbGMvc4+UNE4TDJhqhdaZ6fQ=;
        b=ROugPe5IY4AQFtO3hTHm5lKrBaQK/S57f3EoayiOKX4AAxYALMf2LF6eTBNmxSfEgM
         M/uDqqS8ztUvHwXruMj6aIowHFQ+5hffZbshWYQSpDk3OaxOCSY5YYMrEXY20TzxDV8m
         rFEknv2v4sDKSs0i4+NWR+wW0k9soCjtYrcsWAsA8FEx/hLFJOlJd5WARg/KrZ+5TO3g
         Y1M5KqFuF3D/MzP/mfhG9nqV/OP4u6pz9SVXxXJ8idhWXkKqgU+H4rAc6F2nHkSW6IH/
         vh7BqxtaBN7Dze7ggOWgIM7WgextwHZM/VDG4jexLrLeCS1UDRy2qnaIrBB22z8MGGo3
         cADw==
X-Forwarded-Encrypted: i=1; AL+hErGYvpeCamMi9T1fXYTa9Mi5gCVA3A1yZFhirJ+bbAsGee5w7RRHuXrveI4e24lGBrB0USTRr5ne/KpNqfND8BDsLC/1@vger.kernel.org
X-Gm-Message-State: AB4q+uEd1kcwplwUxxQ2IUDuoCVc6ac/Wkjt676IQjlKBO9w8KIqooI1
	8fjHkkzP5DmeeNTxf6xaMIwtZvSoEVSLLSSUlUB/BNIXmYXMJBhdefWm
X-Gm-Gg: AZFdTZcX0tnBN9AVu2BLV1mEHeuJEOrnDZCf+OAkqvEBVxfsNKpxl36WKs9LYZfNv+r
	lfDQZJd0+kMKc+Qo39hWB+9dPDTY9bab/T94g9aBikdnGiVa+x4wZH0KgRdkl88sQ8GM5WWGVeK
	HSzViD3tvbAPKmZs7usfRFQ+0o5YRsg4hLo00RMH5sWi2DwzjonB5AuHJfg55eJFTxPoZCOSBYp
	xtK8FEKRC+xH/6BkH4JHm3jvoUCW7MPCXLhEbGj1CY4Eemhf8SDNHz1c+4sg4z0PcjjYsR1Han8
	GSSL+Sm8pmkCIVlL0J5ekSh6bSBfutvertw9IdKxfwdm1QqMl7pXucUYsdUbziBnKi1iR+ckdXk
	G/A72ufI780fb2aipub0aLIjvRyM5XaMwTeJhB4pnQB6z/QP5oEsGxf3j63VtJT9b2Bmf49vBoo
	2nc3AWNHt42XugWceoWVNhZH+NVab/zYPAd4NgPnV03Gf4S4q5v30b9HZIDPTQ5Up2ziUzR/Vct
	R3lY/yzEoxGbVuZF7MJZ9HHI9Tnrc6kvJjk8IL4wsgZnJBygpFBgVKNppMhdIEeb72mzci9SY+F
	IDEX8mPqwYBW59U2B7YBZ2l3tA9nnQEA24zqAPoTRgmyOlZ/TD0FmeKiJkUx93rCYtAuDdCWAx9
	yxB7w6hm3/RKgh0zu2gfgMfhMpotY8JheX9EGHbOZSPVcvXtHhjb8RLyF3U0ZPLSlvQ==
X-Received: by 2002:a05:6000:40cb:b0:493:28c4:331e with SMTP id ffacd0b85a97d-4e04b781fb3mr6071625f8f.28.1796841277466;
        Wed, 09 Dec 2026 10:34:37 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm7757989f8f.42.2026.12.09.10.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:34:37 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] power: supply: surface_battery: handle battery event 0x1a
Date: Wed,  9 Dec 2026 19:34:30 +0100
Message-ID: <20261209183431.319317-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cdf44987-3a3e-41f2-a067-8181aea08880@gmail.com>
References: <cdf44987-3a3e-41f2-a067-8181aea08880@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Max,

Sorry for the slow reply.

On 03/11/2026, Maximilian Luz wrote:
> I don't particularly like it being named 0x1A. Do we know what exactly
> triggers this event?

Fair point, I didn't know when I sent it. I have now logged every battery
event (TC 0x02, TID 0x01) for about half an hour on the Surface Pro 11,
together with the battery state, on AC the whole time:

- 0x1a carries a single byte of payload.
- It does not show up at idle or under moderate load, where only 0x16 (BST)
  and 0x53 (DPTF) arrive. I have not yet checked plugging or unplugging
  the charger.
- It shows up when the system suddenly draws much more than the charger
  can supply. Loading all 12 cores while on a weak charger, so that the
  battery discharges although AC is present, gives 0x1a with payload 0x0f
  about 4 seconds in, then 0x1a with 0x14 about 18 seconds later. I got
  the same two events, in the same order and with the same timing, in two
  separate runs.

So it looks related to battery discharge power or current limiting, but
that is a guess: I have no documentation for it and no way to see what
the payload means beyond those two values. Do you know of any reference
for it, from the Windows side for example?

Unless we can name it properly, I'd rather not add a made-up name. For a
v2 I could either drop the patch, or keep the event handled silently next
to the protection-status TODO with a comment describing only what was
observed. Which would you prefer?

Thanks,
Ramón
