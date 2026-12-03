Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292669;
	b=Exgn8IMO6UJXfHkwyqD6y0zzWYgWSJFgPil0V2XmLdAEmukexE3uOoojAP9w5BcUebCr
	 1dBRM2tKJZnHgsYg1x2k9sdlETKAT8C+uwud/maDxevz8chR0KzyOcgZqqUEcllh2npa5
	 bijz1F8z8P4PRlJqy7j69Ou5x/n42Q8tmzFeAlWwONnhs9WxzSMODQ16PJOCWGcBHCqir
	 EDgH0LLnq7JfXM91LzNr06IOpkFZwKZIoFCSd/8MeX7niSyBrQ7Ep1T+wud2gHwkwATWQ
	 HbjgCoDmdVAL8a+hV9cGXzJQBfnaSr+D1g8FoVn/6Ub4RTs/8HB4dRFtcxrJh5gK33w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QLAQJCQTisj0BwBsiW1TG6xP1MHNZlBJwyOliWMI/6w=;
	b=2xWdrhyXoZ2fH6AYVvAcVNbk+zSBeJKxbFnnUj3jeFStVCoTcbLpNCvItcNX2kSQmrZA
	 BeMdvHDF4V7gaJQ4NrkiuFM3XMa/JVIhf0grKmhrFk5QP1WX0NNS/eKdyED4rj7Ip/RV/
	 KqL73TsnNt0nJ4eZIU/2FH+BSyiiheurnq7/tAGWW9MtbMZtgAuchhvWFGzXdtHnMfPQx
	 G5R2lGTD21Er+GbZPnlhS1Oq8vtIKeigYftSkT5yBl8V9xUlIAfiLKzVAl2tyinfK5R2m
	 L697PqvDG7z2AFTxJKBcORBRt5ibuDUXOKnmg2t8MBCcxP9xgan6qPsgYZCvoWfIQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYvzGOse;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757B6606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 10:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYvzGOse
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5ed2f163a2fso4517204e0c.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 02:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796292668; x=1796897468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLAQJCQTisj0BwBsiW1TG6xP1MHNZlBJwyOliWMI/6w=;
        b=mYvzGOseQDaJaylTxs1EIAOXMKuCdXUNwcRPljOQ4dQogR3KAmOn2fivvg2RlfeYoH
         qgrQ+S8M+2/y+gN69scnX3sqRSBYVrcrYqKXdgv5/KoMzZ5iBcmpzjQAY7Ymi4tabanM
         QnqI6Ilty3nd5RV4zA5MRb3u09ECSnWX/a99IZeqKvWmOYnAVgd4HUKXHFC3r9+O5eqk
         Y0y89+j72evzLYWJ8EyBmjc0L+JGx/71pXvRA5GcwYeAasSAQSC5v/YuNN4zG9cmauY7
         aujGLZsEorirGAlos1AF1H//d1pD5JPL9l6XLqWcoiLjigOQTLYzjlH2CJs+OHRh9ryt
         6iuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292668; x=1796897468;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLAQJCQTisj0BwBsiW1TG6xP1MHNZlBJwyOliWMI/6w=;
        b=qjT624vdQoS57EhlwWRcB2n5oPv6+z54vp5lsaD9rguiv+541g2xsixPX5dS88Twic
         F76ZyZAsj0lwl3WuYbXcR23B1L3t+0IUd/CJ0h5+ORPy84ot7ePkSnlGPE6s5nEBVHDT
         EGUrazUdv9eg6jMblLewNWw1O2IZKm/Heg6jW2qixLRm+nQQIsjGZMhsbbmjnxCi6sbz
         6w8/HIZocxz14aIFnAHX8fNVjB6+UCFyEhANlgH89vgzpguZxtGMAK/E9ZiOO43N58yw
         k6nT8vu1QxJhCpaGy0lKkVLGMNDWTmpQfbRu/7ZvV2z4ctnP++SHcLe7OPHuiFuX3nRo
         7p0w==
X-Gm-Message-State: APuU4Z9EKVmFiTJ5aufrabmwH07yfW8+O06pcsEwrAEL3IV+P0d2JSGZ
	nPQ36g4bwobLas8UmXBT7ZYqpRtPu100O24m0cMVYW3C2bWBqfPm7PcG
X-Gm-Gg: AZFdTZdSeuiZoGpz/YeKn5AE2aZssj5TBRhElfxUMtljgyY3tzbZJ//sGjmIlB8Z5SE
	+KTO2JtriiZfIdM6aEMPb7PDFX8gzoOhniloL4NIW6H2UgHXWAMa4+Z4NcaZHOB4Q7jiHSbES83
	/z+Vtm3uClIuykoRmkaR65s0vo9nOz4lqTzXE58aRRyxxp9RS0h2kb753ZFhGm+d3hQVAkY1iLL
	lGt47G8l2NgdgYdvlZMosYHwfTbsssvqT2bFdRz9mlJaaiFMASRTV48NhALpqCBERXuiCJe4Z4A
	v0rW8WfTbf5wXbFei7x1fiSYcYS60/br/wGlSdk6gUYU7GQR4ZlqC2YQeNuYcYdE7uUTOVEigGm
	HWLrluae0Z42aMa2sPIujTwQElKdJlf+hHHhQrrKeKJkoxDfDX3rC/E/m5KrWUb+DaB8lRxPZhi
	p+9F3XYW+K/CVDCgA8kyIFKhN7cigYNkrxsaqXYVO7NMjDVeXowiCkVjOLO1MUkRS5hqwSixrg8
	cBbiMJhzMJ2tbaqmyMs0v386IUUDFWs/BzXPRtTQlW5YYUrBkY0s7kRP3BpIIaz3ObdIKzTtG4K
	J1d3Ju/dKBFFG5+gS/DH6oHHMoq/towoCjnElEmNRXDjASS5TY4fSQYS9kHFmeNs7xws4UYrKw=
	=
X-Received: by 2002:a05:6122:9003:b0:5ee:b4a:681f with SMTP id 71dfb90a1353d-5ee8af6c710mr27868258e0c.20.1796292668398;
        Thu, 03 Dec 2026 02:11:08 -0800 (PST)
Received: from [192.168.60.6] ([207.115.103.98])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b653081sm41766295e0c.16.2026.12.03.02.11.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:11:07 -0800 (PST)
Message-ID: <16f69d1a-5954-4240-bbf3-8c3d0b2ea50a@gmail.com>
Date: Thu, 3 Dec 2026 18:11:02 +0800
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
Subject: Re: [RFC PATCH v4] platform/x86: panasonic-laptop: Add
 platform_profile support
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, Hans de Goede <hansg@kernel.org>,
 Kenneth Chan <kenneth.t.chan@gmail.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261025191300.1259541-1-alexyeo362@gmail.com>
 <5e490faf-8a52-cd3a-8e29-24b9f0bc0215@linux.intel.com>
Content-Language: en-US
From: Alex Yeo <alexyeo362@gmail.com>
In-Reply-To: <5e490faf-8a52-cd3a-8e29-24b9f0bc0215@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thank you for taking the time to do a review.

I have submitted v5 here:
https://lore.kernel.org/platform-driver-x86/20261203085856.1005881-1-alexyeo362@gmail.com/

> Avoid "This patch/implementation/series ..." openings in changelog. Start
> with:
> Query the firmware ...

>>   - Used DEFINE for driver and platform_profile device name
>>   - DMI quirks restrict support to tested models
> Drop these 2.

> These two are overly verbose in the current form so try to shorten them.

> Write all these on the list without bullets points into normal text.

> We generally don't describe algorithms as bullet points, using LLMs will
> easily get you wrong when it comes to this so you need to pay attention.

This has been rewritten. I have reformatted the commit message into 
shorter 2 paragraphs. I have taken out those 2 points regarding DEFINE 
and DMI quirks.

> Can you send v5 as a proper series. As the other patch was posted into the
> same thread, my tool picks it and not this one.

This has been done. The first patch is the platform_driver and the 
second one adds support for the CF-SV1-2.

> And why is this still RFC?

This has been dropped
