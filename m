Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798503730;
	b=brJBnUOuidvS3sbV66P0SEvBBWjrMCW8tO+FF8k1Tx+HeFhdJRow9UK6CteZyLp3G3vQ
	 nBX4whI9MiSVEunA55ukpLlV9b+tlw0Ax5L1DrloiRXJFsJ1C2N5aaw24u8wQUJkjnZyk
	 4LzasA++a/1kz4pph4Vy3QhRSMQLQQk1GfSrTlbfGKfvVL9m8+slq218/6iGpk+fGOoXR
	 SkpXpk/sRtYlk/1ayHRYUwOwqptVDN3Q8rBZTgiban/d9jttZYyZaLkqgCExC4I+XP71t
	 iy42fpqT4oevm4mzfbglQ5/J3qIPrHj+ONHw440dPgoIP4qFOrK6cyB74862WZFUrOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
	b=0thzdycmQJFtQtnmEsBI3aSRsYC0MqvBfV3u0JjiHzEiOykwODTQSfp7bEtkcs0+Iv6n
	 RBVfXBG1AXx3DkyO7KdNAXc1j11d1ucnY5f8MGUFBqXCivjdX/CBRQhDsSnscqJUXzzGK
	 W0fd8FiwHLKVRsNO7wXhKU75lOrHbKN2pUkO0opBO2Ll2trtZHOZuWAlFWoM4cpDrWtNp
	 eqL0Jfb8TKzWdSSN6TUdWqGmmITKSEEjryuXr/JIPN1VdLpN+WZewIuUqf5QYKGCc8Ven
	 LN9v2nqJUBIUIkXDXZYImbsU4yamjIBkMq0WNMke7lLdQSqQShVJXQkK7XxJFIcJtOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoMEUYK5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75AD606A698
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 00:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75AD606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoMEUYK5
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7dd7794a8faso3089383137.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 16:22:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798503729; cv=none;
        d=google.com; s=arc-20260327;
        b=cywldwbtUnV2HgOE1DhMnjElTlSl+AA5Wp5Klcz1DXb/emG31Dc7sP1zzl30pNRPCu
         0Sx2+XoRqd6cccKCSzdEK7TIUbyd8SK12szIOkhlbgBslva0AYHqb0CBbOWJ1x6LJ21o
         guz6Yiu8NyXS8Thk0C6yypzviD15yMMPr595ppDSQKdQOMmWFAEv7DyRWrN1RoX1oNjv
         HtqAgBLr0dFuZ1Ljsz2MvakRhL5WenFLnDupZ0Xvmum8CDdJxCay1++3GhMpdtdAHOzK
         A41svSw1cYYUmoeHOa7ap9yfXqbtXkyv5sitns11ncONOcXcSEthwhVv9qUt8/hy76xE
         +rpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
        fh=8xuHCNwIyJNfYE/kKkM17vLzstH4ulQ6rVvg9Kq58BE=;
        b=nYJrjrqMqfJk5pa8sGx17JzMUAg7vhOU1UKXc37CQQN+2jVablnM4z1lKSNPld5TMI
         2q+8EcirUaWb3J2CklqxtXaYfy2xF7wi5HA6hjLF2SNotcWTqBxs0q7i5wwIO9Y8xyyE
         27B1OGLZQV1JjfSTauKP7VCUOFD+DqRPRVSpkopWmtZRkhb+6/riCrsrRkCzmrdBvUm3
         9WT1xN/s9hlUko6Apc5H+6ufGjhaqLV8GemF0mnvAseAR+O/6bPH+zuMlpanv8Q+MjB0
         XMGQczlCYJzLQoHBn/ph6UR0HFi+yOct+H0IDXXWTPYsK8NIsit8hDErtTP7ffn1i5ur
         Bokw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503729; x=1799108529; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
        b=yoMEUYK5EntrYZ4tBeIPcepoejgkGcP3Qmsc26G2sqJqYRYl8XuHHzYSTR/JG/xYjH
         a9byAPvnpgvBgilheL1KopjuFHgRTMejbVjCo5E2U+fKsabV6ucGC8n3iNjiX6bWdhDd
         6JESyZ7Ds1PLpI5xsDsq4DNuyrQ+qzIupf6inwBcreNcHAqxbgD+o10Y8l0h2YIrRIFH
         d338gzPFQWZLBtrCL2Q9ZoZKe/cHn/UhyWy6cYy2wn/pLwnf5XvApxdVydl6qkUsZels
         uNID5cT5jO2rtNSk1dV5zNvP0H+vX5ByV9I/j7n8/5S+6so3lWW/L3mX0mUVwZ3QIwKp
         0NPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503729; x=1799108529;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
        b=dgG1wuLzOruewq9RLV9waO0lmZqpBw5br+nIKsb3UMBpIVvU5FIIo/1LrGeni+IdHk
         jpKSSduIRDPVC5t2wXIcdi2b859A5qLHYsOR7sgDUj6jGZVhkCJcrzq2VqvFLQXKX2+s
         GhK8wVOOr6Jq4I7OCBq96sTqAI7L8EdTMo7TlEYW1lrIMYdzGDfEZ5gU25Wsh90Eb4+d
         xPlYIAv5FoXXBiEKZyXJ6vORmh9O/f+o2NDMaA/1b/BE4Dbuce7GPZW1Y2fqAC+zCCkc
         5DIY4ETrAxV2n4KV2XW52LMI7nCqGJVLZDaZcy7isiCZ27lXAemxlcdzBAW8gQk17CjH
         SLBg==
X-Forwarded-Encrypted: i=1; AL+hErEBBCzrUknA3VYtT65Ha/SfLn6gfmNni9TUt65hBNzn09RdBjWKHeRbtQ/a9qChyLgfSmoRu9aiBmOk6ceQ/i9lJxal@vger.kernel.org
X-Gm-Message-State: AB4q+uE/o54mJUEUbYtRLH4daI5cvSGYWGw3DFLVzrL3fylZD6x9YNRM
	21dMEA9RZBSI091AxMGa2+HoCGI/G1TlcWQj+Fs3KBki5qYjSlDj8j7KesXSQbW0sav5P46gxn1
	Lho8XQH9gSjvCy8/wIlnvIvdNvmWugaA=
X-Gm-Gg: AZFdTZeWoZLHyWpxw7VqF1vXd1DNSxkNVwrsmwkp9gfofYA/0MW3TnsSF71bxVfFWhP
	iG4sWTvKePqu3aFWhQB5Aj+LDSxoPBbdv0vSLAmBtefRDHN4dWdM31cysP83ZME97P4a9y98at+
	OciGxUM7GQMDpdqKWyNxKWqFd1ABoR/IUdXg/HEyqLw4K2D08yG2vTllqnos3bcYjlqc3PhjpfL
	5zqbwpVC5ZBs3ioWB0HjnAOmCarSen0DaM+ZLPUVkRx2Ej4BDT7eVvSjJL4TMl9rlsNMGcbxYV0
	B+tJRKBxU+B5gVujLDdmXKSiBue4s2xxpZL9ZSRDg4Pte9gvn6NrNDgC+gbyb6CGHIpfImUM+DX
	/x/bA/Dag76mlwVJoMG2Y6aqOGHMN5N1F2klnOLzIuP0ingZrx54o+5FGhzzOMHhirLpdjZKkKv
	CBXHj2XenGmD6B3/MLBGo1M9W3eFPZzwQAVH5/PyCT69hfA0GLFV27EFEykQ==
X-Received: by 2002:a05:6102:50a0:b0:7dd:88de:19b7 with SMTP id
 ada2fe7eead31-7ddc00dfe7bmr6208369137.36.1798503728716; Mon, 28 Dec 2026
 16:22:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 19:22:08 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 15:15:55 -0500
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
 Mon, 28 Dec 2026 15:15:50 -0500
In-Reply-To: <b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-4-mauriziocasciano7@gmail.com> <b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Mon, 28 Dec 2026 19:22:08 -0500
X-Gm-Features: Aa3M54pt9zN1o24GLW5Fay01D8RUtFHHT941whYEhKzJTTam7m-SGmGZWdCsEr8
Message-ID: <CAO7O_xhDSv1XOPZpoTbBVaGvrxv6TjAVETjcX_ZtXmB5YjTABQ@mail.gmail.com>
Subject: Re: [PATCH v7 3/3] platform/x86: lenovo: Supply Yoga Book actuator
 properties before probe
To: Hans de Goede <hansg@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
	linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
	dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

> I believe that the solution Dmitry gave to suppress the drv2604
> ACPI enumeration completely using the drivers/acpi/x86/utils.c
> mechanism for this and then just fully enumerate them as classic
> I2C clients is the best.

I'll drop the notifier and add an X91 quirk to skip ACPI enumeration
for DRV2604 only. I'll register both clients in x86-android-tablets/lenovo.c.

Both _PS0 and _PS3 are empty in the published X91L DSDT. I'll double-check
that on my tablet before testing the change.

> I actually have both an X91F and a X90F (or maybe one of them
> is the 'L' model) myself. So if your interested in helping out
> with supporting the Android model better I can help.

I'd be happy to work on the X90 too. Could you test both actuators on
yours once I have a patch ready?

Thanks,
Maurizio
