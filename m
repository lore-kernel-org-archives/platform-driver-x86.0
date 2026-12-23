Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798038265;
	b=3RGXevIt2qXB39nxUg+hp5Psb+uVoD6D71mXGyUdXyA0QU5VnUJg7qudJN5Q+VRgCI+j
	 M4vM4WUT2R4UdCCFdavFJM6V7dvq7uDhl60R6bPT8xxvcU5cfAltKiK6LJF7yFfSjCuOy
	 7CVAtEc0a7ok0+gSECI57fqT6MSDtpztMvvY4bTP3cC+JGpJ8vazuLQ2s1xh+rhWnZ23r
	 P4+JW1vQkDaB5cvfdgJy2COZ742kDZRXDuBI9+fMtbm4SyeBsJWERmI2trjrep+Qs51zF
	 ucLtZDSOA/IldRnHnArFsSi1yRGEHJVx2tInf629Czqv+yLI6p2hSCSd5p5YNjEqaXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ud9KzOAEJIvfbDx07gKCtxKwvY53PmjodjQMpGQyb3w=;
	b=HOLlYFdYBVlk8v6582ldRixC5uEblvNQAWd4WsP6Cu2KcW1pbPvBCkGCZ3Bg8Bkt2UVl
	 wTZRGmGHXx54y0o3xt2m03lb7F0F4Mj2Op+Fx532lGLFxskhgPCsfOKNb9le8ZVRx+wnZ
	 FSeqfIS4yW+c63UdhTDS9jh6dS3lBbVmXd0/2HRtal1KHzTygLD+aTX/+oCEYuA222dWF
	 ibQM0fWcT54pT8nnvcFdA8IhAeJjKe4p2un4NH2llANWdQr1uYTyrsIRC9/1EGvDoNIVQ
	 6HBjILpe99VWgkXiPzvna0TuKXWkjMHJP6qiJY3/ZrCSMvcVOIVrGaP/sXPdPVr1mUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qd4BdZ23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D49C606A33C
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 15:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D49C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qd4BdZ23
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2252892a12.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 07:04:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798038264; cv=none;
        d=google.com; s=arc-20260327;
        b=ncBII4hLz8k9DKtMk46NODtqVx+lMbBPHkkqZ05ATJXPcy5kARL5KeUADQ/QkXHYvX
         5FbZ023ST3+cNpefOCfGJfge7iblKqQbZTE/djUOLr+e7fx4GcgbB+XWZfgiqdory6fx
         2Q6xYZf8gRyfX+QRIZ4QN46jkseTRszA36+pek7i/mS/CqmdVXmMTQcQHptAgAQhh9rE
         ySphIQtUgK+iLcpU5q1QUhFhnFq1K8uPnKcXgUupa6D85F6yLbcEKIhpXhE7ZKfrTon6
         QJ2SkCaqzoJLOXIhZhqNi1vivpjM0BbH+iJNA9aKg8lJ9DMuL/ucMQ8xFDFz15cI9FcX
         AK5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ud9KzOAEJIvfbDx07gKCtxKwvY53PmjodjQMpGQyb3w=;
        fh=XqAQvOpA7XeBZqxTXFEIHxGPoI0g6wJk7Y20vaC+JQ0=;
        b=am4oB86muGP5/x75nfqk+UO4hV0Hw24wEn7NU4OCoCW6ILYQOzWaj+EJDTvfPZW9DP
         APFsoT98mMCpz1HvmG4nj6pUPrpkEyN2tUpdzawAZ/3Z4t0wneh/UczHNBxAMck+edq4
         llb1cIz8O2UOpBRWYupDkbIVOduj4mwxtgEtNlcC5A2Xrrp3IooiuiBSvKjsPBJi5H4G
         XL/VuUvwbmUu4lmufnYTsDcSCDTTVJ01liwBBhHW3S9y8pz6D2Cms/1iWmjhUMFl6kDO
         o16zMPsrr3W8r2cgVPKyflkF9chGvWVaJVFGRKy/eYtnkf266h4oO+WU0VAYRxK8UvUe
         cztA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038264; x=1798643064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ud9KzOAEJIvfbDx07gKCtxKwvY53PmjodjQMpGQyb3w=;
        b=Qd4BdZ23qhF5raXChq0X1nG5vNfZQbS3eBkstHlN5ZRSKgoGXr5SY0RyeBS4Oh8ffH
         2lWxCeUjMpo53qE9NCD9T/vzrgHtQZk3Es2kYLk7MD2TLu+tpPPnd5lGihV8vDaW0yAO
         OeRP83/XdkToh1ZHJL+bMv9Vksx+UgF8EZ8ndn9kBggA79KwPXOzrl5Lz8lICKqWPICu
         Wb36Orf++UpywzGTLbWJtc/APE93vQLslSqdu5A+6AuBG1XPw+NecxXb0MS0vR5PpACH
         s/22fURxLUdGvBk4nnl1y0YPNy/3cWV5hSdWMpOeBdKYbG8OrEF2n0FQ9eEP/JwJ3dyv
         8M1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038264; x=1798643064;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ud9KzOAEJIvfbDx07gKCtxKwvY53PmjodjQMpGQyb3w=;
        b=oTuJ5JrIsJeRbq1FIXTRoxz/uaxMnYCxaatamqBsodXqOpR6VTd6BawAOIcjLh6HVo
         IFRoksxjtztz9eGLAqsbILTDR68JvIdFFsU80KalsehhYNq8LKW/VFrIzrb+xe+bzwhb
         vPpp3TBmUWZ+0U8d7lAQKHRFnhT8qoe4mA+t5fifjciVs9yi8THVcApGtJPuC6a0ho2+
         lIgX4eyqFRLHe01+zTm7ntZ81s24l+MXrUxWpVr36zT+f+2gWy5nlXm3StYvNzkx628U
         Skjsu093nma95RddZDvqwUMWfwGD2wKmXA1BdA8tvtkl/DEeBg6h+zeXIl9khWL86MZ0
         SnyQ==
X-Forwarded-Encrypted: i=1; AL+hErFdBhR2TWlmyNdFk43mEw2kQJSFnp1MEvOB62leWYKI8GcFN7nzrQA8Kldjr2UzUSejs8fj2dOuI272Jzq7lvgshORk@vger.kernel.org
X-Gm-Message-State: AB4q+uGa7z+0pP09Y5ijeC0NEUe/i1pyE7d0zQF9e7U6lXpx6VvMPGkI
	0m+U/NYG+jU0vuqWbwLYLx5vVWJn2rKevYwAoC5bhdh7Cf22TKpw8yW2A+5cVPsMUk3CMvR12fY
	xLXUeTieOSy38Y+0s93WvOk/DvjWIPa0=
X-Gm-Gg: AZFdTZeC5K7rixvOwuwaOcRKN7tOkDxOX9/N09SRrxbtIGqAzq5bkkCwsfrVyiqyvxj
	63N7BSVf+ob9FRhfn/3797XF8QCBTwbXWihtHsV8prCUDPZ1ipI7r3CyP1zqZmh+nvJEKKqK1vD
	j1guLgjnmG25kfze7FD8FLnxdiG8XCCe7G0JhmyE0dyARM2z80t59I3o22i2jzswRR3ER5EPyUg
	r86oLlTfAnGuORGihJBgME6kpXxem3EU9tSheUEpwR0l7FdE3HFzjD0yYU+q+Y+qyplJk8ZcbEf
	HwfTQxhsiyPNgzpkLdVMuTQd0sIBTuV31FIpi4cPeFRpqJWAVheQu/XiOUxR52/TX+vWCGaND9S
	bADHVamIjXz93pYNYisvI8sru79HmRp0L5OmRGvYEcEPQlyGPfP3iDg8mZEil4Bthrb4u+10y9+
	SZCVMXAV9PZG6nsWxxxv3wje3wX717DDlhMloQ1zvpEs/fdCAjAyZcuzcc9BElm35TkYB1o/ENh
	TazvtpgraeKhjA0YmzSY09IapQYVsYCLQ==
X-Received: by 2002:a05:6402:2115:b0:6d0:1817:729e with SMTP id
 4fb4d7f45d1cf-6d2fcc61871mr3388759a12.3.1798038263487; Wed, 23 Dec 2026
 07:04:23 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+yWORssgh4=FtPU1jVyEG8C1_-ZBxP3JXOv__=be+BzSXpzUw@mail.gmail.com>
 <CABxCQKsC7QXTdAFBwkzOOEnYzRsULYQUmeuUGTRV-P9DyAJ5mA@mail.gmail.com>
In-Reply-To: <CABxCQKsC7QXTdAFBwkzOOEnYzRsULYQUmeuUGTRV-P9DyAJ5mA@mail.gmail.com>
From: =?UTF-8?Q?Mat=C4=9Bj_Duchaj?= <matyduchaj@gmail.com>
Date: Wed, 23 Dec 2026 16:04:09 +0100
X-Gm-Features: Aa3M54rSRgGKOJkvNlrHsgJHLqyTjjBBs99L62oUgNplsdNcOkGf-rQdgifJWF4
Message-ID: <CA+yWORtwVsqZJYCRUROypgM3ntYVn25OEm2npH2UAYL+tZ4k=A@mail.gmail.com>
Subject: Re: ThinkPad X12 Detachable Gen 1 (17ef:60fe) folio keyboard
 backlight via HID 0xC4 & non-functional tpacpi::kbd_backlight
To: Vishnu Sankar <vishnuocv@gmail.com>, =?UTF-8?Q?Mat=C4=9Bj_Duchaj?= <matyduchaj@gmail.com>
Cc: linux-input@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
	jikos@kernel.org, bentiss@kernel.org, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com, mpearson-lenovo@squebb.ca, cchen50@lenovo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Vishnu,

Thanks for checking that on the X13 and X12 Gen 2 too =E2=80=94 good to kno=
w
it's not just a Gen 1 quirk.

> One question: your script waits 80 ms before reading 0xC4 after
> Fn+Space. Did you see the old value without it?

No, the 80 ms was just me playing it safe. I just tested reading 0xC4
immediately (0 ms delay) right after getting 03 10 00 18 from Fn+Space,
and it already had the new value every single time:

  0 -> 1: +0.05..0.27 ms -> 1
  1 -> 2: +0.07..17.27 ms -> 2 (GET_REPORT itself took ~17 ms here)
  2 -> 0: +0.08..0.37 ms -> 0

I also timed host writes (09 c4 XX) while I was at it =E2=80=94 0xC4 update=
s
immediately (< 0.7 ms) and the 03 10 00 18 echo always comes back around
3.4 to 4.0 ms later:

  write 1 -> 0xC4=3D1 (+0.12..0.25 ms), echo at +3.44 ms
  write 2 -> 0xC4=3D2 (+0.35..0.60 ms), echo at +3.99 ms
  write 0 -> 0xC4=3D0 (+0.35..0.68 ms), echo at +3.77 ms
  write 1 -> 0xC4=3D1 (+0.31..0.59 ms), echo at +3.73 ms
  write 0 -> 0xC4=3D0 (+0.34..0.67 ms), echo at +3.63 ms

> Would you like to send the x12 gen 1 patch on top of mine, or should I
> include it and credit you?

Feel free to include X12 Gen 1 directly in your patch series and
credit me if you want to, I'm really new to this so I have no idea
what effort gets credit and what doesn't. definitely Cc me when you
send
them and I'll be glad to test on my machine.

Best,
Mat=C4=9Bj
