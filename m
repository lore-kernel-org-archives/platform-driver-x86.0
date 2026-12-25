Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798184098;
	b=4X/u1o/APxThJPkiLH3gFGRGCoccWU7q2ySdghj3sW3V/WMX8VCjzmctMfgv+OmlYkDp
	 R/rpu86fuvPpqjJV0TZF/Qe10mfpYAQrX1Ti5sK236VYZr5jvFlBjexD1HJRUeqITHLyn
	 0g/ADIU7rbkVMPIjImtCPol2IAWEJTK9QGtlEbR/ccItdsUyjLbA7WivZzOE4yCaY3rQl
	 6c9jK6TeM8MsJm33wqtjvcyVoBpytE9KX6f4N7xsmLwPEsYxLgTy7hf7zbRHUm43xSO1i
	 uF144fgGdrp5moY7fZ7YmAoK8WU4+Dm67I9t1aLkkiJ317+vXW46KXHHiTq7xp95H6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=KaxgBNYHUL0tts8pH0lcaJy/UYuD8Iw414Rc1tHgkOM=;
	b=pZBZfNOk9RVJ24BWBEIHaScJIl35TjkXFtT3fdZ/eJ/EsP4+wz+Eqv25VGjG1+CFpcgb
	 trLUhQMGfgjeopTwWvPLoKmTymPHEyL9ZKE68bmGQ9E0lGWQX1u6LOlVjuvdJQO3eq3M0
	 9LKT0DF3KhM6C2ibo78Vs2LqAE3Z6vA7Cjjb4wgVODqz4AqkM+d0ZFOlEFH+Q0n/XeCQ8
	 V0Iz7acBLlzHmP084YXTEExdjaPxDyc9aVKlS8Ea02+fdGRliZ7o5tRDZmRojdNstdVEa
	 2m3kjr3ULuM3QKpsyoZOYMsF7rWPD3zm4Rs9bZsUShGCklo6lwht6iD+5QtmNa9H/nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mx0wwEHo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CED606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 25 Dec 2026 07:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mx0wwEHo
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55995a9ca3so381466266b.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 23:34:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798184097; cv=none;
        d=google.com; s=arc-20260327;
        b=lHudx9aHGSrnwTik9mD041k9u/jgLQUriBvuSp3PfD4WR3RZ6MnVZukJPKhL3W8fGI
         aAmzQba/GbwdR4lZ/jKLhf777HYTUj0v/aYDSfmsScDQ7kCuMnsqujXqVGK1FL35tLHA
         kXItLQqbFIuwJE6rQ8pmVHHkd/CU/MljUPaOY4v9zxshugrn3uMfNn1caUZ7/9Spvzx/
         U4/HizZDkFyxZHdhZaDUQ2elLLdhSrsEQUUHTJROOwlW+ixO8SM7VjQEdE9GvrcQ2Ub8
         weL06U3Isd6nA45OhntoW+o4A0qFSTD8uNJEgRAkl7lZ2CN7nKojkofNQ6OAhq4FnsZU
         muCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KaxgBNYHUL0tts8pH0lcaJy/UYuD8Iw414Rc1tHgkOM=;
        fh=bl3oaCkJqJLi1976U6daTIbmpx9cT8+79DLB542x7lw=;
        b=Jllmt3OPj5Iobg4g6iVhQBD6hIn8BCh5Dgh6uJ+9vJQgTbHlTPjZq+WsDLUlniafwN
         O5F1Kl3jkLIe4VQHPMJ2a4LNSX43BUOIRvIpgtj8TODHyqvltiUJwfDnGKLrD4iF4gjv
         5GaG4TLkso1Txav+jwbEfhrln13essONMmKBhI6S0eE7RfeH8srYrI6XoTm/alq/IYt8
         OzgwLUtvio6uY1sQ8Sl8SDfPeYUxL8VbYY1FVbw3xRz3y3c81P6bI+UzgyyGYM87Cxyo
         SLOYLtWlsSZLGJxc4A/XeHhrAChVTZBZtCQL1eLkd8Lx4YDQywTfFIMEPWa+G6KjE68K
         jnCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184097; x=1798788897; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KaxgBNYHUL0tts8pH0lcaJy/UYuD8Iw414Rc1tHgkOM=;
        b=Mx0wwEHon0N277WAxJ/M8xeaQBEy2Yy4gk47rhk++k7WQsekYLgdGJlDFSQH812vBR
         OhDaZBh5h+flbfHCOxLVB+KSeLpa8tBOy39aA3fU4peiEFZtZ+FzI8AI/VPsqnYKuI9e
         dUl1saGvHUWH6P8F62f5Zs5ihD8WBFgsLZTTz7MYQoT5tS6AO+xRL6QbhnnjISfytK2f
         3e5MmXLm2jq/zF+lAJQPP1B0/hKpe5MzBgQj7dCwkBzIntpsEQhPVHqe1KIKBKHq7kDK
         3vb/ozqS3VfQfEpYb0DaihFeExbkmt2Mc9izYVCiv/Sam0D8v0+Y4M/qS0ugaOq2ofI4
         6GFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184097; x=1798788897;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KaxgBNYHUL0tts8pH0lcaJy/UYuD8Iw414Rc1tHgkOM=;
        b=n2Vcvb/NrUoNZVlPy60hlW4xOfipXoLo0VbUIfu+E26u8D61gogs4jIIeElk5dtrkJ
         7xeud64KcOvmocone0Fy1tZFOA+f915VfMfiKts23FXuEiBIDxV+fE076a53aEiFiu0p
         kfJKNPEKtshzffEV4/E7QmILYsjOJBsgxGwAN+dtpsaHj/zcvr/KRXiZ4IXz8CJ9O130
         hM1vO2WreT5JhvNZQHGTVVvmDw8u8TkceYdmc8mTWeHpEyXOApYyhtXQTkW/9ANw59Qm
         c7MKu3GfOusrSkBjoyPdDsdH0Yu4WK3cEDPLTz+z7YlOMBC1v1CWitb0MSQ3NaSafbyZ
         p1Fw==
X-Gm-Message-State: AB4q+uELbpqv3NdVfnhxGxj31sYIH0WBBJv9AKR+VDEitBKye4drdsAk
	99TNLAuxQDjP5pidwZ7/BLtbddiTlu+Ft1wjeO4E8gT3dMYLGhaQ8mQuSQ8b8wC5eeHI2xpvMou
	0FCteBgzqYDN1EvTNRQS1wjviaaFThuhxwXPFucU=
X-Gm-Gg: AZFdTZcgxN+ttwrM6QTDNl3u1OOkuWb88HMC3VL9IIJYmRV6EnSHjo/reAFkhFByNhD
	SuDDnzcdxfXXihKQspM/hBvNHMAiBJ/cGWnFOSkxTNoG7JR7NO85Fv8XSadhz5nrmCl1LL92Zj0
	gLGCWgJCovVNt8K8GUVKU3lneQ3C05WoAK+Q8DyT+mSbkljOEdfri3H+aOtBmo+Uq+CJgutjrNX
	NfxLvyCT+usQFLsIpyx+KtOIFdyAYe/R6hANZTy9bbEYgyO7L5LnWp2dEJNOv53BpMfqNY5mvsK
	roj7k8isWgyxPJUvaoLCQ5iRUXoseZE51BIRso2TQSflR1gPfakhIFGxnNC47l/WjH4dL+YJzRq
	P82n9W5EmuQNwwtkMRfgHqgAVEjUkLpdP29jHuijbQTxFCGSbNcDHdAQQqxb3I6dCK/GgE4DytN
	Zyl+ZPPadq8rrrAOLY
X-Received: by 2002:a17:906:d551:b0:c55:a853:5d98 with SMTP id
 a640c23a62f3a-c59ea7e71a9mr730304166b.10.1798184096531; Thu, 24 Dec 2026
 23:34:56 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Am Dev <amad3v@gmail.com>
Date: Fri, 25 Dec 2026 07:34:45 +0000
X-Gm-Features: Aa3M54oibNjJ4JfAgEnd7UkaipZfi5tNNajTBxMzoMA82YaVKueZRV9w1bmXrS0
Message-ID: <CADfX_O1zBFvH9PSt4LC2AzJAb18QZmTb8zCkj5iJFEqJ_H68QA@mail.gmail.com>
Subject: platform/x86: uniwill-laptop: EC_ADDR_AP_OEM is cached
To: Armin Wolf <W_Armin@gmx.de>
Cc: platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Armin,

while testing uniwill-laptop on the PCSpecialist Recoil 16 AMD, I
noticed that EC_ADDR_AP_OEM (0x0741) is not in uniwill_volatile_reg(),
so it is cached. The EC changes other bits in it: on this laptop, bit
7 appears after the first press of the power mode button, and bit 2
when the battery is full.

From reading the code, the cached value is written back when
ENABLE_MANUAL_CTRL is cleared (on unload and shutdown) and by
regcache_sync() on resume, so the EC's bits can be overwritten with
stale values. I haven't seen this cause a problem.

Marking the register volatile would fix that, but regcache_sync()
would then no longer restore ENABLE_MANUAL_CTRL on resume, so
uniwill_resume() would have to set it again.

Is this worth fixing? If so, I can send a patch and test it.

Thanks,
Mohamed
