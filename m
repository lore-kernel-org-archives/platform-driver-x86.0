Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634084;
	b=VflL0D2h5sc27o577+5X598F52+eaIOdqhaXu2U4euKea9g7Y/4Fq+RZVOOBOLP9yotH
	 BeytotYn0NTv47Uu/fZ6wL9kGiCNGY/BVFZySz7//6dfj+EofTOp74xD+eAdeiFWscAHA
	 wdRdrp/JyPGbXpiGnTSV1xL3RqfwNcIJmwp1tiqn5hbdjyS1jn54SupXAr8ESqfhB5dyg
	 cQ5FnEmv2SJuotOmhH3pM83PVdTxZBTsHMRumGgQczC7CqsYXRpm2ncFNZcjouixnAoKv
	 UI+pLt/dmZB6Dyk2RMFzODvJeEmdCfVBYvtElhS73rnRxwfL7eAeTBrbmAJb91e2GFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=sc52Vm7dIRrJMXJ7sFctgAXCGnhXA9HMGc0NQ1A8hfg=;
	b=gtOt7VSpnGe+lmonSqWSAmeTCgEgtfYhDnZLTl2eCCjLDsf687cfUWxMSn13AcT26mp5
	 2EzayfEfxS+ym5lTxMJWu2i7rr0yFvSrhZmGDwm6BUCYqoYcYHoMNxTNoUnvMflMAJm3/
	 SsJHwBS8tloL4zjLL9Kja26k7ZyHP6hv2oPXw0zmEZdk3TF+Ib1QL10/FlA98efuf6LBX
	 o+SeDVv3q3noVLUkKDaIR/VCMvVjvMpqz+0+GUuwV1WbCeGNFX9+4WTSku1lDLCNFeTS3
	 2X9SG0eJ1i/xEgahvhkRKnJT0faGMYYYFqgZVBZSClv2ydzuvheSb1haI62ImDMh29g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9BdVc1h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9883B606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 09:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9883B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9BdVc1h
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso2211300e87.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 01:01:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796634082; cv=none;
        d=google.com; s=arc-20260327;
        b=BMQ3uo9xSZvFniCYTbj7TPxc4flF8RITy+DuJuigT4zmiGoHuMPQWv54qvym+floTO
         TOd0PoZXogwSxn6P31nU2JHq1CF1rqows0NxwewDsaDtIdhYSw8yDfLG+j68y+2rzRro
         FuL0Izkb8HjpWOG5+TZlDO5fTNpAMXNRxh4OCzgs5L/ed6wBYD14jB9FzGcKpwNFX1/Y
         LRn9S2ycIxzP4UYs2ND/tpc+vlALqOibYKvixRkMehv1uqdcGS27uwgkWIX+4zAMmjjL
         PZPpcxfA7MKcwcnntUkM/sdWAuTZ50pBHxll9WBEM64p4Tn6jl4FcGprwxl7lpG6idAJ
         fGuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=sc52Vm7dIRrJMXJ7sFctgAXCGnhXA9HMGc0NQ1A8hfg=;
        fh=LAtpHtVR30q6rinFeyskR7Ff9QyURHB8q3bpp5R7hcA=;
        b=ppeXvCRXte4CBw+ADfFk0/O34bF9kueKdyKw+0jhNCdXfNH4Ggh6QLP52W0yJoR9gp
         pOmySHrp4Lq50PofAcKIXJBH0LXdv/Vfxu6sk4c2R1vtA+8seeHfYIBtQ/Lchf8kTdy9
         LKPb9o8/YKj+VLeeUPKTUPRjDBXLYaUv/sIOARtgV/xyfMa5B4lhB0QPzqaBUCikhTcy
         +OXu7rIxMzAwbtRzoPWrLhVggeTZN+ikqusPf2eKgvulu5JOahLsb0/tvhUiGwpxYmFU
         sO6DlrlkfU9dvi0dV1YUbusGZhPxvaQvr3seJzstNlP61asFx/30fB7UFAaBS65onUS7
         ejUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634082; x=1797238882; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sc52Vm7dIRrJMXJ7sFctgAXCGnhXA9HMGc0NQ1A8hfg=;
        b=Q9BdVc1hcjqxtQL2T7SwxKWxgW4HMd8XbTkbHQLfCC9peOKMGPra4gQT2dXkhH+CAb
         LD5Iyqp7/6F8YuoegDuuWwBFWmSnN1n7w0IesCELEKXCDXiBKA3wJ9RAclGTc9qpBEWg
         yBEbOj2XZnjhNClOpKGIHFpor6mEYOiux/udJgB4lSwUll8MKzX10RZhfxmwZ9Tof2QR
         HObA1INiNQdGBz4zS5zDBIcIiR9Zs0z7QODu42fmaWn99JXkbsycE79xrKNIHevXjxWZ
         yaoeLYWRzKPRA0n4a8AlbEFucFNhelAn98+8nNpgEVvbp4EfLwA0kykqBdr64jPQLClY
         lOig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634082; x=1797238882;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sc52Vm7dIRrJMXJ7sFctgAXCGnhXA9HMGc0NQ1A8hfg=;
        b=HwxX+bAW3d1KfWa8ryTpme0HNXLcRvLb1w1FytTaPVnuRVnrkhWq7oARp4sXRGlSjS
         ycfPO4+WO82Zcu5ZFpbE7CqCugKKbFkycKwBOug6iMmyOaicU/e0KcL0zpFRTZtA7glw
         8ZiIvO/z5F1wgyvoItaeBu0b1d8p5pIr/a1xljHfUKXfu3lhHQNCqZweWAHdx42GDe24
         Q+48Gv1uFEi5CSkXAuodNB0XlIx2NzZ8PhpB2Ag4/XaUYJjnKq0lUxLh26/t88PcQ2w+
         Sya/mJo/kc+VoZcIvBNcERMiwk1er9mtvEfY9IBN0A/dImjO9XUcDkM2TUnZOzIABmDl
         DWfA==
X-Gm-Message-State: AB4q+uEyCEnge0qEoMK9QiHRx9EdxS2IDnBa+4YKKRgsU+nGpZGTFOLz
	wjAZKV+czDXjmSRT5KS362lr7uzIu9vb0PF7ZQ4SNXuqbMxdNay3LSGCc9H0UbsOH8/jz8scT8m
	phFXdbW7Bk4Q7jV2aCv6rrOMHWaL3ZsQvPPwy35UTwg==
X-Gm-Gg: AZFdTZcczxKCohug3rrQ+hif3jW+hLUpb3Fa8R8nXPXscSTJe7ctc4mVHoOJZdFzLmW
	TGa6D/De0K03PXxeHZ7gJ/vHFITSjsxSGyu+oaU2Xrxuj8WDUAtR2uPPLr1MSHmLmJ3A5Qi7keh
	QhFuRti/7Sm7b0isgfTWOzEmSmfAX63AjPF+zcXaM0Nvg4imcLyhOH/9MA3pyooIi0+epQ7tUuA
	t3rMdsH0TiDeEoDcrgwweJNiPvDBpmUnGWCXHuHcBnd7nE4d6zw1LrElL4mRcMV2J2KydEcBSO7
	fsepjC0azll0nPU+xn3LeGHFsQdK9aXPUfmEGQfnuyz/Dl3+s/hD17gzL3EsdH09PbDaPu0Nv07
	0iXPkUIDn5JMGcTjjbxpFIF3bwLu88dVU3hnYZA==
X-Received: by 2002:a05:6512:2529:b0:5c3:2517:e864 with SMTP id
 2adb3069b0e04-5c3861cd9abmr2221289e87.53.1796634081715; Mon, 07 Dec 2026
 01:01:21 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lk=?= <korn3r@gmail.com>
Date: Mon, 7 Dec 2026 12:01:09 +0300
X-Gm-Features: Aa3M54rfxdUb0b6j0ge3t7wqRyP10ggyfqgZUUqw1m194VVNR8aIZzO8Dc1cuP0
Message-ID: <CADnoEWTfOTmarE_4RtwJYeQ8wr3PsF4JS5hn4hgHQn9DQAWyGQ@mail.gmail.com>
Subject: ASUS Vivobook pl switching not implemented (needed acpi calls attached)
To: platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Greetings. I have Asus Vivobook X1504VAP. platform_profiles are
properly switched via asusd, tlp and ppd, but neither of those switch
power limits.

My findings are follows
How limit can be changed in firmware
https://github.com/korn3r/x1504vap/blob/main/POWER_SWITCHING.md
How its been calculated (advanced version)
https://github.com/korn3r/x1504vap/blob/main/POWER_ADVANCED.md

First we need to invoke _SB.PC00.TCPU.TDPL ("echo
'\_SB.PC00.TCPU.TDPL' | sudo tee /proc/acpi/call") to initialize
mappings
Then "\_SB.PC00.TCPU.STDP 0" (where 0 is number of desired power limit).
On given laptop 0 is performance (28w limit), 1 is balanced (15w
limit) and 2 is quiet (12w limit)

(you can find more details via links i provided)

The problem is: after i manually invoke commands, limits are properly
switched in firmware, but powercap does not apply new values.

I myself not an expert in all of this - i obviously used LLMs. I just
want my laptop to fully support linux and ready to do testing if
needed (i use gentoo, so i can test patches rather easily if you need
so).
Also i suspect this power limit switching algorithm is used in quite a
large number of vivobook laptops.
