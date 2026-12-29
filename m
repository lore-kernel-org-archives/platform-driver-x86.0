Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798503727;
	b=a4MOX/zBf03NkQ3x44N5gb69xySEw1698pzY6hO0jVGLV0hN59lSrxunL3KFnaCjXs/G
	 eY2VuWEwIDl/4y5220IbaPKTNHbkGrtNHaYHalR5CRDcDJEYi0NmSZmKqMWM63hnWrI8v
	 co//CGHoOTIGWI4WOWa1wWK9BzgfiFomZB6jB4u72mGEzGJ4F3yxrjkfTt6QIF5hJdB32
	 bFZXeoyhQM77lj5OVVFz5m9kmS8GqTnBR4bK2wsgeRcPTvKD6MzFezpxfDUf79/2Fg6HN
	 CJmJFt3CdWCGupD08DCOdmxZplGsrcWAZDPVMFpFizmUSl9HYTZ4cB32df8FFLDihaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
	b=XuiefhKijrz08kSIsd4Wae+1/4bHNzb9JNNrlOg0nZ5FftcdEWJbIMfo9wzvKJqb4YmW
	 sZy7kfBf9CDr9zkDaoLxQioBdUbsk+pnzP4ipr5o8qfXIcz4Gr5kSmf1R0IYoOekL6Ddo
	 9a8BtuzZFLAPlh0SvduAqiDWDFSH6jga7CqCw8OliEKipxZhPAkq0GCcUtEDpjwCRbXXM
	 AeGo1hyvmz7nxi071wM58gVIf5BtiskGPgSboAjXRPOSc1O9GT+xxwcbmlGqG0Or/Z/EU
	 TnUAHtcUx+31cPeryFJPh8hIaiMa8twMUdSBvaSMF+C5Yk8H7R6lvRs0nDCWZkoXCRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu2jCxyr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BCA606A685
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 00:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BCA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu2jCxyr
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-990703f817fso2732468241.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 16:22:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798503726; cv=none;
        d=google.com; s=arc-20260327;
        b=sXxj4bf8dF7s4eg/OxZxQjdG88HVXcRpuJFV4WliDu6X496BYnH5A7vx5Yk4SHL7ee
         JF0RZ9Gog+MSM4ItSAmhGQKRpI2Gd3UwUr1YmbPlmwy6yn+O4UwsydTkVxNOkegCGkbd
         2lOtVXTkJjEjnFkYy4z/nLZ0nsZO5VoAd/JJFOnh3vzC8RfKvQCBLxiDj5jybT1vDATi
         g2gU7g0lOGPLvM7SGb6NdwTHgmQHPYo5tDEUF93lV7pJNo+kY08unIGItCVbnX6LyMZ4
         8hbEob8V4gD+ypjUHJ9OFy2roz1b4wFoLPtfPTfR72thzVK6cm24AJLo4EHNj6/VLABI
         1THA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
        fh=9Jv7YtHETY6vm5aBtICyppQq5fVjbs+yFaUvPJy8Eq0=;
        b=OUIkVkQqPkgfY2jZzqF1FR8eVMgmxxXb763ooW/wOq/lYfPB4kfWYOGxhNudMyOarc
         TuXyLeI2rB/QJPKRtEvUG+JH5/8lI6lKnihNTP9WxroOMjdtIbxfFjgdtECUqu4C6Wsq
         woPyJRQVWHrEx8nVOgqyUGycRE7e361pscRtFo+HrPfcVPuSmbWDJ7tqHi/8HWkZqpJt
         n/4R2xeyh0XKKYpyOM8pAhNQNnyHyOJwZGRMLqpKvZcbT9D0SCakA+27xmA/Bz1LRP/U
         xTwqOqs0QteyJ12w+WmmC5V5lmYa2JrxWAJVl2SdkyoKC5RAuRRHCT4d4Rm/NZIM1HMw
         CKeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503726; x=1799108526; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
        b=Qu2jCxyrkxws1DktWISGMCeYONdtuVidbU2nK/xbmhq+bY/Ke2CkeSYhY4Axv6TGKM
         sd4eDypNekzu9b2bG5LUQ5R4CLOFZSDsEOwb13YcAaEAz6W+ctVRTreczJEm8Q3KkCus
         jsvHPcY7gIGjCOofz9Pxsj2vdIn4pXRQHI77VimdlSNSy0S6KZVdYf55AWtrzVL91sga
         4hLFxQZccb0L79As/6a2klWi+h3RtZD+ftjMed5sHk2bA6nYd+2YUr7hKbwAcp+5+u57
         Gd9MBmnvIMDpD9VZJ4vaps+L6NqfePF2ZfyzSZXOP0nwJAvUqt+e66MZql8L74FqtgUs
         5XAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503726; x=1799108526;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
        b=bUVjwFABBtk+aJz6MGa32E6HNTb+qWuCYYWZ3k0Q5/YudqAf1QwyV2r4BGnbt8+hQ7
         enl9kMd8dUWVA028mW5fQxjcQVWF7K7HbnP1vTiS8aEsrqCHtJ5VfAh3xKb/3puzgPrR
         oFV6wCtSMPDtfxbO7k79ahtNthxp3y69XsvaCuuAbSBPB4Oak0UZMwWaVabOmzhB9dV9
         TYLi1+++EFsF+Hqg3/C9da/k+srxSBN5H9vC9XxZxht+YMJKiWOMIx8AH+rIHTZuU+26
         DBVF8RCMXy+FLBRIp6oJorfWkMetMVvk/E0pQp2rifUgOG48JCaLS+bmR7+T6e9X2Fny
         D1cQ==
X-Forwarded-Encrypted: i=1; AL+hErGDsgi6fEbmM6dgPHEfJjZl84UcSlG2jb9AWV4tax8QYJX2cM3TbyGey1apfmLXlBg18a8UEZgkLDjXBO3a/4yhXFCb@vger.kernel.org
X-Gm-Message-State: AB4q+uG/Dhf+mDxpp00uZn3teorWjFQT11ZUqCqz3I6ZSfd3ArLqAriA
	gcrP3+JbdzdD36x5TgcYHNddd02dymEDMvuPP33vlCbB18vLDkw9ug7s1IxuOe3CaJc2nQ8V5Ta
	H+Vj2M2FY0AYGyzkbjaPxShOSEyYQyI0=
X-Gm-Gg: AZFdTZcIbsgo25iEOuumq6+u3t0QMdThPum/XNurJBrXDEYt3+TgJPme5c7NwCxEdBE
	aa5xoD9x4EZ1VvgG7SdiwTkd+r/DRk7vz6nssCfHUS8+fRkfh1P9QR+s36uPYkPfYOO5KnrIt/h
	FQP/p9tsWT1eAmKinpxA83GO9tMXGKiaiEJYuN317mz3Wxp1r6H9AvZDSBXQGXGe+IR5C/baJAA
	2iq6PvfCfAlbz2WO3H8yv+1OdLb1Et/wrtVJrLeCv3DmqISZ/IurxFZn1bJgdtsn8Ls/QqUpGLg
	PA8dJt55LuYO9aLolzDf5I53/Dv0A+2Cu42k9Sb4IOLCAsfyZIMGqmQIMnxOCJxF5XosVo5/mga
	ZSNqwjZKeywB/w3wiKhT5OGGNQK0JzQXrFMdudxQLmCcr3yKSo/xZd/im4VhSu8rYHZvoXhX808
	CRj3DQ9yM81XLmySvrdfZ4dXqKCl5ZWkcLl1hUxg==
X-Received: by 2002:a05:6102:e06:b0:7db:bc7d:9bbc with SMTP id
 ada2fe7eead31-7ddbffdc032mr7305673137.13.1798503726498; Mon, 28 Dec 2026
 16:22:06 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 19:22:05 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 15:15:52 -0500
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
 Mon, 28 Dec 2026 15:15:49 -0500
In-Reply-To: <00da05fb-ee7f-4a7f-9034-2b7e25ab8ea8@kernel.org>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-3-mauriziocasciano7@gmail.com> <00da05fb-ee7f-4a7f-9034-2b7e25ab8ea8@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Mon, 28 Dec 2026 19:22:05 -0500
X-Gm-Features: Aa3M54rxag-2F-e52AYFBzRxdOaLhlQaKo2aKxaWmN5xUrHaxaVjtTVcysoWvIA
Message-ID: <CAO7O_xhx3JU4dTZs0mLJm4=UzjXBQr=79myc+575W_Y3KTu3PQ@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] platform/x86: x86-android-tablets: Add Yoga Book TS3A227E
To: Hans de Goede <hansg@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
	linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
	dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

> Thanks overall this looks good to me, but please drop
> the "optional_gpio_irq" and "lenovo_yb1_x91_modules"

Will do. Thanks for the review!

> Do you have a matching alsa ucm config somewhere?  I would love
> to give this a try on my own yogabook.

Yes, here's the UCM config for the X91L:

https://github.com/Yoga-Book/Yoga-Book-ALSA-UCM-Config

It supports both SST and SOF. The SOF long-name alias is specific to
the X91L, so you may need to adjust it on the X91F.

Best regards,
Maurizio
