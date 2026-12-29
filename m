Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798503724;
	b=HGaTWiWsQz7JUmwrbBKYWGjNvhNhkX7W77KD+C6+KrlKe1RJtLdZMRFzWP2UQJU2Ty+A
	 kyPCGP7XkLWQqSoGHUD6FK+EVLkQhqSuPyXVPmeY/hIMC30hrvwXRKhWCmj3xXBSOGKRu
	 gOoFlqjRQgz0FcJZ+Rs2X+IAh3YKO60Pue766cRAS96YBoKQQ0Vomt4Fi/VhO/WFvHHHt
	 zRm18KIVxUWjft4VrtEy88ZLJ7+xkWeiYTQjMcQQ3+zWOFwLoG+XWDq0rOUmH6DTJT0Lr
	 1Ga0qFaEQVlOVSnte/62+W9rbtctw3mE1IIarYkIGNIrEi+Nmaafd1RtUWlHaAWTK3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
	b=k9GcO7/IZGnwAYl3YztQFN6uUSG3mRxeMX+yxYFX4pMaxzWy3Jogmb4cfOsP1liP8GJY
	 Zpm6o6na4/BC2UIz4AhMlWMQR+gDiSu8Vf/I+u9RqD2zvHwWCmRGqIue/e2vHgXXp0YiJ
	 JFNwO14+ITuA4JKSYXi8QGN2r57QHr4/KpXB2cVdiwf2Tbc7tceMHNn/fzG5QgscJnwJv
	 211P7XP/57siQJt3z9uMPKI3ZfGJs9BzvkRwodBNq9/CX27qie9Vau0wStDf+4efHe/ST
	 z5uJL8Q4vGsHV/Bo7aHkkrfr2ziaogdeDbQ1gJMNNyAtBQRGfSsmk27M1IBjbhSfq2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2c+DLP0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCE2606A330
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 00:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCE2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2c+DLP0
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so1273820241.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 16:22:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798503723; cv=none;
        d=google.com; s=arc-20260327;
        b=fMdmKcIGohC43jy7B3shcLq7BosKp9OUGsdrFOYCpCxSSX2Y4+dwBxMB4Wvi1KJMgF
         pBQ3pfr/i6HZAksbUeRfYJM48JRT4D768iYGy+pBPkd+4748rKbl98TFjLymHnL9lOKx
         KAuN8BfpJ9ZTxLbzGNUudwxlF4YJ6ebAphzox/keLhSBSR9uMA9UNwII9iEbkLQr0hYo
         aJElnhaLvYjz8vPEfN/f6eJWo1+1+TTsOQrtobB6KksJynXwBYuCsDOQgkr2BK4iuJK0
         q6UmadT5yKfUGODmmbEyvAfxNBgJ3pIoBZBStq4wChOY/gxiwKKyTF5F6a6rLpTTvaRz
         8XiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
        fh=pcPZ0U58tgIKmEXY+7pRrIWR0rnSjolKPQodmPPQMAE=;
        b=IJCgRN60JwvMYvwLKY4DqXwJcKHT1bwnrD71+tqANbCXYvVdk8oxU1BHTg5x/JUeFv
         caYwmAQBiTuxgQbC5gH0o7C/veYJp5mbSNQHSeRwSZ6uvphoVBzMWj8IQw3gpTnT/BL8
         ivRDFMTlm9r/sekMkUP9YbcXbOnpH/CP97+CrWprvlHFJEwcmlcMxBvAzV0bWYg2YFGi
         dWAUmBBwajOipUSAGaWOX9Ks59d44k5jo1Za46ESGDCLG6YmOw0gLDArixgWH1Gm84dp
         5RRmYr7dv95sqSwJ1jaLYTsq03M8m31BCT/SDG7+ydAHc1N3eMMm2a8bM60F6kRk5JYr
         32xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503723; x=1799108523; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
        b=Q2c+DLP0iGZ8BdxFPC4uFsMj5nsiAMFhxqbSBNMJNffG2h6SkbKUbboE5f1XGJ2Acj
         Bjk+p4Yhnhy+g8gYe58sZbOCLwTTCULFTZw+IN6y6A3mjP5P94KBlrO2zokpZ01fIk3S
         U6SV1GVcsXdGZOjAQRExYbVGZCNdP4U+qhc5n0vRUKzm3OTYfwZykm1fVCaSjVsXq+s/
         UEkTxtDwdUVGFFYEdJfwwZRVrRHR7hd7VgoP0kgACOL3nYaLhpntCIdz+todUMzCSa+a
         l+e7z38ORPQuhBVkuQPmZWQXnshiTKlAQy9YOKSbZIz1AOjEWmIsDTG4507EozMnIQeR
         grVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503723; x=1799108523;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
        b=ezQ8C+9JRIVz/aTmJwvW72d3xrFekuo2q3WYbr2iVN9R6KoC+XrqIOYLD8ubnOcYPD
         3sVkJ8KifNNidISnrH1DpTESOgGeuUZ95HdsmbrHYNSOSR+Qq55i/6TEo1mKwA3IYeq4
         ky5iD2tElmCtiN1/SRKbFhjvilSIIKAIEPEihU0MFSsLXOYtHHEGxPx5K0RuvlyKwHGC
         laQkEmCsxf0aVAnRogdI5HSYl5AqOXVoqn+x3qe7WYsqp6bUQfLFLrZu32VkOm2nVZ6O
         j/842+ogl+8ZnPyyKOzOAwXowUSOsJmnL0wdW96lrUU9o2a9mmAP91zG0lWxKTQnIuwB
         n/qg==
X-Forwarded-Encrypted: i=1; AL+hErFGgNER6baNlB4f4/Jims6meTSs/qrVYveEl8CqyWYdAhYqBWgjt0S/bUV+Cx+dB609TLJ4OO0fCmrWt+gsfZLRepVg@vger.kernel.org
X-Gm-Message-State: AB4q+uFzzsGEx+3UjlUfflgnyRMkm5IDb/in4ZC1l7WEkkyXJ+JAR/UC
	UDHtJthE08JNu6JgoT16VVEiuZeAVQCz1QFPZG/CRQKah5ZB6qZmm5vl2k+6sktwSmRMmR0SO66
	SOC2g4wsQ+SAK5DV7rcnBLF45HGtjsXk=
X-Gm-Gg: AZFdTZcOFlMCWCI+YlY+iRPT6Cc6ZoIrOfSLZ86w0fFl0uD+cfFsiTBqB+rTR2n2Ng6
	RPkT+zj99jLCnzMyzawU7zey6k02kDAdrzYoKSNhEvSCa5dWLFNcd3vPTs1M+UXYU16Ph0uNBCE
	PfZpezH0l0VEdCU5eoOztOQzXlMG4RqJI2UZy/aX+uqHjzeBZ1waZD5z2NBMFIl9+zVtrNVzRhr
	VvrIRuRJfJynxwCOxhqHDc7Rr9/EALw3e7p+QffArQzhuKmnMDSnyoGaghHSOFhWHZxP6/P1h4J
	2cZDFZTswnu4DQKG8IkmXYnU+stgef5efEb++O1gDwlhbcEnRYO6unz1CfUViF4NLLcVrJq0yXD
	B346eIB8k6iXi6YbzR9qsuyMm1movrGUXeAdPzfg6Qv1eMg61h8AxPTN4IaHC54Sz0HCA9AQJVA
	FZL60zB9KVmo1WZ7q6dx1CKMKsZWBOCF+oyW3q
X-Received: by 2002:a67:f0c6:0:b0:7df:9b79:60ce with SMTP id
 ada2fe7eead31-7df9b796bb1mr816268137.2.1798503722988; Mon, 28 Dec 2026
 16:22:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 19:22:02 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 15:15:36 -0500
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 15:15:32 -0500
In-Reply-To: <778d53eb-9adb-4fbd-9e9e-b78db39bacbe@kernel.org>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-2-mauriziocasciano7@gmail.com> <778d53eb-9adb-4fbd-9e9e-b78db39bacbe@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Mon, 28 Dec 2026 19:22:02 -0500
X-Gm-Features: Aa3M54o9lMAn-5ZInC45k8KSVZbbZc8CYW6WzxvHlfFrgZssbZaBWkvBJZtoR1s
Message-ID: <CAO7O_xgowdyS2CNBkE6qqa+qULReF6-YzOzWjz9z__fDrNNmVg@mail.gmail.com>
Subject: Re: [PATCH v7 1/3] platform/x86: x86-android-tablets: Isolate
 optional GPIO IRQ clients
To: Hans de Goede <hansg@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
	linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
	dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

> Likewise X86_ANDROID_TABLETS should always be 'm' and with that
> combination the problem this tries to fix simply does not exist.

Thanks for explaining. I'll drop this patch and look at the Kconfig
changes separately.

Best regards,
Maurizio
