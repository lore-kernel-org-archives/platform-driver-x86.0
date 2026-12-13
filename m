Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797188299;
	b=WfFNqparfetQQIJdxsPl0VxUTchTH0ROEOmNUPCfAYNNEjk4sxYBvETFhXNmdHVD9IXx
	 wdc6pTX5oT5CazTanvRnV91Totpex/Pz4YT2MgkTyNIFBosEtcRzvdpkbHozGAVrf9+7a
	 3uPWwJBBWLk0TlDP85rQytsRNGkfEdmCjmOVwbGGyqa99O+TlB+Wtb9jpwDcJiHQgIRHd
	 UToZkdu7UOEBfhztqNHj94n6DRlevyvMhUNYXIE+XP5sRjBVw1Vh4lykPtND+FeW9jLSJ
	 93x7Wb10IDt1z78a/wHyEexXopN40rz7l8O6UVWAhVuw4JNuWu6T7lc7SmJ8tIbrBsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
	b=omGH1PqLgWRiH6au5cvB9TZXT2KWeOFM4PtJmWbcLILNH1AcDQtG2BdwjI/CdzMwcMxf
	 MxEobk88WKJKX8j63wmjowbWHA0swk5QLl8EjtYwYzUv24z7bAf0DCWOmyMvw1KQ9IqEA
	 vogTAvLKGdCS0/MvxJPs8WKH9uueiGEd7vdXqNmSn+wDWfsBGEKwJkP/9ZPPLVz9Tme4x
	 qPVJTOZOs0fjiNzpBLUI0c3n8Ahohxtzp3cz1Q2cW9Brv2Ps1jeGlxgghUf3p1IPDQjiI
	 9UOXMvDZdTDknqkDLhUavIlbCY5Ds3bCCx2oKnUG0XUUcebvhwYNOUbV7FXWVgdxKAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UYofnmu/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DBC606A329
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 18:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DBC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYofnmu/
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2696348a12.3
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 10:58:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797188298; cv=none;
        d=google.com; s=arc-20260327;
        b=Iu3cEt35fS1spiGXKq/syflLp8qkpuGNyIPmCwWZHWzNICb6oaSdKkGvF4DPK/DfA8
         NPl/BWe5Mfi7OonWrCEAHU0zOztPe7K1Mjz/nxw1pPBHEOjeKgHyitHZ+qR52DAPCQ/K
         92jA4Sb9vu2dpPBrQDbzDHLT4gzHtFQHoRxWTJo1UMWuoL8QpAFyP+vVd/S9jxVsj1Eb
         MYoQNHajMESfcJIwZUbFuTqviZkK3apW9jz7AyJOdRNyXFL56meg71j7owaGiybY/XMF
         XBt7yE+fHsOO78ENIIATQsGWq974YJJ4DfL2K9FuET3Bgm0qaH9s0W3bEf7nOglyj0Yo
         r/Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
        fh=6cL2U6IykHXHz5UENaUzM6t6MCHz7vz8Jy/9CDK6R5k=;
        b=PFSILqOkJtfqJy/LmqmyJh47qAdFtBtS4VQSXEHCwwUV1oDX3tmyuzQzhCP811VO2P
         U728sxVfLpXk++fZ0U3s5yCqpeo8tQ/pSB+q/Gd6r3zrlEq+i0pg5b/QkBT7+WDRs9T2
         j7hCRMexuqIjnPpJHiDAbHTCSNgIvU+DkLm5cV5Qr02nd46gZdSsSKZjEv5MQtv4Chjg
         Ioiya/SMdeGRl12whRlQ4rTboaagohujxJ8yioVCy8MtMq2H36OaZ7nn1VMAc3/JuKgH
         a4wjALwVEhLxFu3+8XXrX8W50j8MEHfTSy3zw1qd3Eg9t6SCqbjC1qtMJVSq0Yisq9kj
         NJ0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188298; x=1797793098; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
        b=UYofnmu/wZqoRdt0T6lJTDuARbNFyXBCb8fHqHK7f7wSITxxJAqoGq+8rT0IEu+ReL
         AIBKYUCpJEE9t3Yi02M22zrcu4jSSVwB5kWrwWS5WdNpdUz819O0ZjEPUsoh3EHFLFSd
         FRJDWs+By/FXVjgtphrxWnf95/AGqXV9pxRD77lcQKW8jYlj6ybSNOc4seU8YOFA2Zo9
         w6Vjl6dzK5BAEvg8ArV5brsipxvEPdbvyTj+Xo2N43xueNeo+yve1eB2KUhWvKBJEKSr
         bKEynWyHj3mHwoMjCMa/bBn48wtmEDAXFLxMCQE8PStggOt9lyG4Xk9gtajlPqiCYwX6
         +J9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188298; x=1797793098;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a7d5lGm4OekhIOinHe4JNyy6sZXPdMRTfnXh9RsqGVY=;
        b=OPRcNorNg8ge5y8MBXHf0A+q2+t47SskaYPI7B6J5RcyEDqBQecPRCapZ7rN2mSy1d
         dGIgqvZtLHkfA3GJ8RRLAcBphHc6JfuHdxeNDYRbwQ1gPHN+qyAo1IwuX1Pcc+4xi2i6
         XacBw2Y7l7YHVNJL/Il3+w+Ng6qivD2WS719V74GeLTG4Fz8b6Q7icfMzkxDrNB2y5TJ
         zPN5R1s2B21G9k2nathCxyjtmUc7Q87x1SchsdHS4VC0gBZQYQxrj4E978Psof22tcw7
         2UCSSixTwas+RScyx4CHbvD+48PDMA4FeflfhcPxiSEiewZgc3agMMDbKWPOa8Qfca4V
         CBuA==
X-Forwarded-Encrypted: i=1; AL+hErG7WyvNE9cq/BWMHcawA2GNSy0W9r3p4pKTx41z6mbSyUnZbZ9+RG02pet4a/OVZV54GaGQTkm/xASAkdyeZqP3rCC9@vger.kernel.org
X-Gm-Message-State: AB4q+uG5KSU40V3yJK3X9wudGzIPDeeYlIITp/W7qn/nkWWEi1N09UqX
	usVEqxjxsKpzXt8wqyhg7zXSz0lAneEcQiH9/KUJ4oBYKOCzf39OrKs706tKuRii1yie+P9gwiK
	ozKVnBUqY2WI49VLv0XD65bYQMbLV4fs=
X-Gm-Gg: AZFdTZemluuGNyLDCD3UH+w2li14hC7URJc17k/OllGplxLCNAXviJa4kxNaVR83ZnJ
	N11c3ml/W7qPUhpVNU2GWkzzTrFnP87RQnX7qJPF3SEtKNmYjpap3dgWTlZFeAVJW7uJWJQuycD
	oinK/wV+ksa0Z4D2mzoA0nBvKtmT1V9fpj/ToUzPJVpoCLDs2EYcoZ0rQvoCrioMIXuOgEFhytZ
	k6Lo3x5OB3lpWYK2+2ljObEVx7d5pbgXxMIpWsLVcceHfM0xhpp7Z7i7s3m/5x1SrB78VmMD05B
	ggb6chK0FA3ARtjHJmgcjYXkcw+FGNSbbXbClq5By+S5QrANOEvKnKxdw9Q4cIzM4iEJWX9wSnm
	gVw0o4bT+U7q92GcUPQODMzu7lUOztVHgK22BPQ2D5B3mlkA3hT8AF2CoEjRJKZvM9612lN01/D
	0Clg6pcWKeJ2ZjInia1OtA
X-Received: by 2002:a05:6402:1cc2:b0:6c3:7819:da0f with SMTP id
 4fb4d7f45d1cf-6c3c5ed24a0mr1807023a12.23.1797188297743; Sun, 13 Dec 2026
 10:58:17 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213161447.3225155-1-lee@kernel.org> <20261213161447.3225155-5-lee@kernel.org>
In-Reply-To: <20261213161447.3225155-5-lee@kernel.org>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Sun, 13 Dec 2026 23:58:06 +0500
X-Gm-Features: Aa3M54of3yJFI_GqSWjFzZdxdhZnSecVn9zWGM3miPe1aj2EjFjyPGBEVmp4DUA
Message-ID: <CADqcGBkFxApc2P82616un276zd4eAE4AF9u2+pG1fAKnzH4OFg@mail.gmail.com>
Subject: Re: [PATCH v2 04/10] platform/x86: hp-bioscfg: Avoid integer overflow
 in audit_log_entries_show()
To: Lee Jones <lee@kernel.org>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> -       if (count * LOG_ENTRY_SIZE > PAGE_SIZE)
> +       if (count > PAGE_SIZE / LOG_ENTRY_SIZE)
>                 return -EIO;

LOG_MAX_ENTRIES is 254, and the WMI entry numbers are documented as 1..254.
On a 4 KiB system this check still admits counts of 255 and 256; at
256, i + 1 wraps when stored in audit_log_buffer[0].
Suggestion: also bound the firmware count by LOG_MAX_ENTRIES.
The division check protects the sysfs buffer; this would enforce the
supported entry range.

Muhammad
