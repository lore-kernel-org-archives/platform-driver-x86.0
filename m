Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500934;
	b=TTD8jZ+fIxhBNO6EgP7xXoXnjO06o6RwblBAyatAPFBSrSxPEnigeGTgeep2r7nUkrAy
	 AXNmao0hjBfY8LN8GqrEraaQ/kxNNENcmyQ1M6D9K3FUV/A+VMO8nmBKWSlCxD+TTomRQ
	 H5kvs+zbQUOPqoZevvVhymYrVXNAHcvY37jw6hBfRYBTQdARI3qow5fOVqNfZdTW8y9NB
	 vVvFYxNsuPo4SSpIqfWz6TbXp6AYLelspLvFvVkkG/zt3gq8pTsMSmDPFQjYGUpXsHLXi
	 3gb/3LwIbBaw2ATDXuI3ntft5kSOgPFG5s09YTVCvjuCVhvNu7e/Ie3l8r7bXK+CVTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/yJLYtoS8y2Rk6JPvOHdebhxIixWnb8fN6owXfieSvE=;
	b=q/C2ysmiZgz/rq+do5PXbAcxQyr7N/3BvZxVjyhOZiTwTxAiBZz+FqrGA+9uwz4niPpb
	 DWR7ZAp3yuiZ+xY5bcRHPTkMLT9xGSEH9FLBL/JI51Bxj7Ehp4QRbCJgCrBIWR6b5ixiI
	 Wjgdkk6yEgB360Hkok6JYDbO9FcmWuSlj2a3aciujAMiLLG1WyHFa4gZEO7KC6qf7iT+t
	 qwhVMR7vpioQ+RZcFp+ABDQ5DshuklW6q6HmcgAO1vcIfgOtNGP7JPhi+nRXDPLQA5DNQ
	 cITUzrZJlQKCi1ekFKVLij+8ybUSC5jRO6Sh1Odrds8feRq85qymn5FvV/H052gTzjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdnViQBN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C30606A32D
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 09:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C30606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdnViQBN
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566eb60272so106512066b.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 01:48:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500932; cv=none;
        d=google.com; s=arc-20260327;
        b=b3z/w1UylEDk9f/+MFcgubafkrcirxOFRueBPYdbEDJk08bpLlkwLFXivWRhmoBXa+
         XsxmMfFii/DLiro0dIHVr4ibPrnL0T2HY5eX2EIbXlaxVGgRcTgQmeyfRoOHvtHUbUt4
         0FD10Ff0qgSG4psBYcSkutKLM8aHsbzlUO1gLb+av9C5rB9JV0YHwoslOQhC7XDIAT+1
         WU/JbojQeDCsgo0cKeoWOIT9fioQUkFs9W3llLQVWwd09VE/T04V76fCvoi0mfoKl9w8
         hljleeq1RAOokstWMjtsVIxXHzMWpvDspBz4fWnwyuD/HrSmInO7nYjruKJcoeqvF6Y/
         /0nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=/yJLYtoS8y2Rk6JPvOHdebhxIixWnb8fN6owXfieSvE=;
        fh=oShDDyr8lDDjLIimU3wzCOHwA8tpcBg9oUnppUkithk=;
        b=q3SsrDkcZh8gUYR0Sdf3ZDnKIGGedad0UoeZ85UtvD9fPZiw5dj2pBzw613FrNFz0H
         3S5hd1ooIDU17c/cpAuRjDyZ71HAbwlA19VoFKeKK/j5QOl4dAkBQRNQis0AM+7YEufs
         veNCzjtFq7zs1tiBmA6C33rlRfMcL6CCU+uavBvzwe/I/xtMdItstUPDilibMhrtJgpz
         hiLZNU65w8pdwlcoRcwJj3mOtaAh8iKoEyeQse6NJ2O15SCylR9BBKkrRraiZ3NGma3i
         fkUL8HmvMl32bwLiueDZ+AcDxO/7x/+sPq4GSW5zUqiYlvrrki8ZzA3ZHIhDSJXaYjZH
         XKEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500932; x=1798105732; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yJLYtoS8y2Rk6JPvOHdebhxIixWnb8fN6owXfieSvE=;
        b=vdnViQBNi2Se9Namkf5rVOal7AWWgn9b7hq4XW2xePh+6lKQ8AkNxGAEyudhCWOV2H
         kpY8FgKG71gyNYTLqNZfcNVZAzYI9hegv8DnO5wJ9YR/2DQxnpZDGovuy2Az5oFwd+fo
         x0Eo9fQfZtv0Sdd3j0GK471AurjSXXnVSwitlSlDv+ZICMwCs7bpiP7DI4buZ5STpyQf
         U2ljit5yazzjitSNAM97G1g6J1WqgR5J3H9I9xY0epERqcoZlbRJfB3QqzuH52rAS2+v
         h7U9EgW+3skf179CLps5729MdWxmyo3BxPycHllmtlp563PkhBVPqtN8P8YrzgJQdmH0
         RNMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500932; x=1798105732;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/yJLYtoS8y2Rk6JPvOHdebhxIixWnb8fN6owXfieSvE=;
        b=vpVbi3jTVR8WMRnm0D3Sj/o3ulHuRx1AgCTlDmPOiO91vWfrMHKDJNn4/z4tyR1DMm
         +8C+oMItdYgcPzeB0oFu77Ib1HrfSyehr3UQDPc9kZcoKG8yhV6k3uNCeJju9wlptcvM
         Y1NTocEK5oiHmSxBEY71mhKIp7GkJ0b02I1x3x5fv91Y8tWtNaOWJparwJQkZ4njzv6O
         UcA5hcoJY+r7hif3dJZIaqW2RF2I3rbSS60JzVNf7DpIU9IoiDhfQVRVXftplYaNKnvO
         WIZHhXF2pDT5otaQxWrq8JHhD+MIgMvyUfeNlabEzgLNrN+1bwwoyiVccPC6aKD0wYY3
         sHlg==
X-Forwarded-Encrypted: i=1; AL+hErHJ5Ic6YrcyAPxxxh9z4eqaiIRdYkOfICuFt8jbItBWAjdySGoMcR0JnsX7L4fZzoJujIvAv9sKi+e8PbJUlEzbB5AV@vger.kernel.org
X-Gm-Message-State: AB4q+uEQq4J0D3KSPVRRcvTGaH5al/ddOKG/N5wOIzxx/QqFSs0t7D3v
	7ae2CHnp2vHZUCjLdvjNPvbhn93VVR+Q9lxjFaQhmHfBrAQce6Ct2y17ygKmR+CgGXsSaTPR6zR
	oRKj1RaTI4x/Z/Aky5v+znkVSO+XPMe8=
X-Gm-Gg: AZFdTZdmvNutHdFBBNkjOfTALw0Ljx1A2IZjcxi/D5YC90BX1CTl/fC3CDlQ07z9Bj3
	dUW+FkPSuWvhIgp8VM+jQ/S67x36BHLBXThT3B3Apdi/2dCpT5oCXZs5XDp9LohtG86qmBtTuhU
	rOcXMn/3KooSXkzng7MaRQwAmnYziKb//73CXrCinsES65ty76AlwdQDBX4lsN5be/vEgvuZrS8
	fpct7gXmSbYHKmWU4rrKG3COfP2paR2id2r93TM6FpyeVnwBA/xzMQ7CVKJZJ5xbtxzUb1jDd+6
	2RLy29M5+aR24tGsmBVJxUto2eDBkf302/vKolb+XQOir8WF+4RpQsRo8rYg+HGneEfj8GK3MZ3
	zC1PYr+9PcUH7LoEeQk5pmUy3sNNb4XaTjhXnXM/AGbV2A8R2H5SMVzoT4ZcPFalmTRuGyC59aG
	jndyRWRkew3k1dJy8WvBoxo1InwDWuC4y2+sUTi3JA4YgjYaxaNMwGE4AKcdoIbZpp2kdj6nbGF
	wyI5eRQZZ5ExOUiX+L3F7AM4ym8EF8MQi8=
X-Received: by 2002:a17:907:3e0e:b0:c46:d493:501a with SMTP id
 a640c23a62f3a-c56a35bce7emr85120166b.22.1797500931783; Thu, 17 Dec 2026
 01:48:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 09:48:50 +0000
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: radheykalra901@gmail.com
In-Reply-To: <sGMB4t6AHNdu0KLHFrY0tL3oUq97hQdbXF7I@shangen.org>
References: <20261027233512.211524-1-sim@shangen.org> <sGMB4t6AHNdu0KLHFrY0tL3oUq97hQdbXF7I@shangen.org>
Date: Thu, 17 Dec 2026 09:48:50 +0000
X-Gm-Features: Aa3M54pphX8-EQKUC8Fd2x6H1offad_jMA_YgF1LDEnxdxp9Xe8uxYEbS7s3CUA
Message-ID: <CAJ5VyXJXybza=xLOYC2AnWNcwbMfAz7MZ8Cgu4ZUY3ri89H_pA@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Clamp PWM input before narrowing
To: sim@shangen.org, hansg@kernel.org, ilpo.jarvinen@linux.intel.com
Cc: krishna.chomal108@gmail.com, technosfan14@gmail.com, emreleno@gmail.com, 
	hello@kursatabayli.dev, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Looks good to me. hwmon_attr_store() passes the kstrtol() long straight
into hp_wmi_hwmon_write() without clamping, so widening pwm_to_rpm() to
signed long lets clamp_val() handle both negative and >255 values. The
other callers in hp_wmi_fan_speed_set() pass u8 and are unaffected, and
this still applies cleanly to review-ilpo-next and for-next.

Reviewed-by: Radhey Kalra <radheykalra901@gmail.com>


On Tue, 15 Dec 2026 12:31:33 -0600, Shang En Sim <sim@shangen.org> wrote:
> Hi Hans and Ilpo,
>
> Could you take a look at this hp-wmi PWM fix when you have a chance?
> I'm happy to address any feedback.
>
> Thanks,
> Shang En Sim
