Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796324283;
	b=1dODk1jggrUj6n5EYFY/DZrMq2B2CSqYgf4S6qdnDHd4PaYWXUTKuoprMTynp1HsJpDC
	 RloIRezfOt7NcXDwIVobCVOJgKges2MAvczLWn4Gnk73W0+/3f0byblkedLW5L+++Uc8v
	 v/CLtkqeTCyIMAkmqVCYFb/6NUHB5p5lCJ4SXa7dhABlk/6o3ugAVko+M+gFE3cXjpLNM
	 bYcX9/SzSLsLF+UaG0aQ70P4xuKCQLgWL4cUoinJBvf8bLvLyfMSf8Gx2b1IgyzszHu0F
	 ChEjaIVnKirHi+RV+Thrz9ElC6/F9IKOqtkgfY4DOoUdbLmBtGQt/G5ZIPoI8/FqxZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
	b=CgllE8JY9FZfUvl0DRXGPD2VCtpFnkk7Xvx/e2MSm26QEw+eNO8qU9GkQzSnWQ+Lw08Q
	 a809l9KdTAMvcymN5fcgayi0xyye/vMWIV4FQm8Wd8zkRANC/bpx5qbFxGc9uVRVR9Jm/
	 ZptDwqxZoRgj9vxPc47qu7iuL7qnZabQZIwuJp+nSPhwaHn3Xkr85K/K6yVaI7WLwjX2T
	 q98B43pnMUMnqxIP4k/3W9+61R8Yc6DOwDvA9kPLZPjzr10h6UOJNeHFoW4nrppJxvk2g
	 UH0qonNK7Ug3BFSkY8ZeY5KtDUZRyAEuyisTznGOSx5NOYCvf2iCcxvjjwue++myrGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CugnYa/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1504A606A681
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 18:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1504A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CugnYa/2
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4af81963f35so123919b6e.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 10:58:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796324282; cv=none;
        d=google.com; s=arc-20260327;
        b=H4u0xQOyUKBRh2tCEoa5HEFMKsg3YaM7QOlgTIwiCvGmG7n3NaC+t65X7EI3541ihL
         F+wGYJHx4efpvLzoFYM6koEFZKJ3J1fdyhzteoRpRZHdnk2pRiiospHPz/SUJ57hWSsx
         Iqf20mz7jX64eTNn49Hf/+ShSpn23Zu0ZbPxr4b2IopTzwoXjqy7S5EyKkhW95YLeSoH
         e9UjxpQgXIGvrtYocYXQEGFehOnBCwziPMuxjCm5PUY41FVWTjCoyVzOd7wHgJqMrMPE
         Z9vxGqqgJoYWi9AydVkyWlGk5Ga0INjQN3QjgMMxEUKmTe+GUgmuhNl/t3rr2EdOvHZA
         sisQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        fh=/x8aScDrlUuhh4aQiy/r4/gxERY7VIgDVtHGpwq30iw=;
        b=aKW4omCWVA0V8+HJ+PUyrrMGUeHl+ELtpJJ7WZcd4NCTXdAThxcpHJITnAPw0/SWqb
         0ak4cWHQe7L6cjiIUnyKdT8qwZa9pxxH804EnZlJvcuy+Q/CHG1EsHnFFgEsw8Ni2qqT
         Wi+aEJOyFfYI5Cw1c1iQ4aNHCrMrsA2us5p5eY3uSUM8Khm2M8l1niSyncoNDbpLWPCi
         hQjjwjKcJ6Wcygn0wDOMdTcJgi7WUDwjXMOhMg8FrPu8lNST4L1Pye5putqEw9AvjJFN
         /4c7ajd3aZhY/Zw8MY1IJCKca2MBgQFM3cz4Zn4tXrcr0Dd6/ArdfNqmvnwkZkRhUhry
         TGkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324282; x=1796929082; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        b=CugnYa/2XxNmG7D+P+thE0O07IA868pr4qp8mD/N3RL+zR73DX/gIERhe7JMQl9BI0
         A+7rMDNn91Lb66j8uxodMvCX07NrZAA7iDv1hNn5d+wfJGiIQBvGL6nhTJQZohIQNP+f
         USaG9c9rkqHJO1JvEdq5+RSQAbwL61aaxxFiSieSUYeRfkn/nZJ1eYhOynzOHEweDOrh
         ydMK6k5pnkHXoHd1bstM6tRQjdLfpdysuhxgGc1XTa8PrSbbvWlhVC6z44QaFrswAUBb
         FUPBBmMJhKP7Gxraw4sJnU7YPoyQy+GaodNWnrtdwRnYDUNqUc7En+02h9EYNSNpAo/4
         ypsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324282; x=1796929082;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        b=RtZGQ8CeIRezsc3d7DuPegkeqN0MdiYudbNjxE0XGIxLt1lGmQBz6D1/Fq66qmrsv0
         YlikGzVfe6d5Y9bzkiM2UQBYGpsvEfQdb/SSvSAjwuOnkcfKLZfy+JYAND0OgypGhD8p
         hBf4oOGLhIkbZBWwopkgtHg6yB6CHuDBD8RE3+fYBKotEr5FZ749YYbGXzZWJARKZTLe
         bmJaYIMBQQ3IU263it+lPqTcPH5l1s1/vciRVYXvQZpDUJZSWJ8UqGti+lvZDG1/WUvV
         H3ZuYLCL/2rCaT29xs8SZ5aLKbuMkpAHfBJv3q0OBCcre7hvS/mQtTZ1EXTUQfIURN1x
         LQ/g==
X-Forwarded-Encrypted: i=1; AL+hErE8R4zxIEIb0pNgi1+UmVvcO7dP1P+TiSqfUshKMsXkPrRbhJi/XHaKMjH0GIGKMyHOPFOHwRxFssHZh8gEx22SYvy4@vger.kernel.org
X-Gm-Message-State: APuU4Z/4hRZmiX8Kgi1OahOrVmK/mfVG6if0oA/s+Ap3aMz3nVCK/iMy
	lwZMl2XHVZje4MoQdpd93HzkDjJC3sE+NbHc4PJynYrw5L/2qDabUugizqmbG7pxOfL9GykFzLK
	KmgWPHA0HlQl1sIOgmx9YSc8fMlLY05g=
X-Gm-Gg: AZFdTZdI+WS2zLGe8baURFB6POUWR5zF7mgPDGcR2wOM/9EDXukZbEb/T0HPV4jkFkt
	UoVeR+dfHKgYHW0IKXkZk7NVM26SWJ5eDQRn1XQH4jfhZRpa2MMAwE80trgN3pUMm+HIwv4Qh4N
	c+ONJg7xmPkAT7c2XFFPLGGK4y1CMdvtmcIJqURRLY+0QECQLaV+2lBODketiV8KU4rFvPv3OKu
	iM3brF2OIjNTJcpoUVNHaG+CV4Pl5fiSjVv2wzz/7Oi8fR7COgWnwQLfLOOG2v6EEWZisqluU+U
	ROl7sqLJuQ+0JiP8IhMJ0m3azqIMA5JW/Q8hsWmMLpgSbkwlbiK9jRPc1/Jwr/QZIKMT6Cd1yED
	mhn9bKRheBfiHMXwzFxwY62LLFhqovUlzMOksuf78VxGZv2epbwK7J5smPPBKMUxFCg==
X-Received: by 2002:a05:6808:4fd3:b0:564:30ff:6cca with SMTP id
 5614622812f47-57a0c9c7e91mr53715425b6e.60.1796324282017; Thu, 03 Dec 2026
 10:58:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 10:58:01 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: getfeus@gmail.com
Date: Thu, 3 Dec 2026 10:58:01 -0800
X-Gm-Features: Aa3M54rFaCNeaNJ8zrXOCnsFXAmTnbwpSnc0rqHpMIp0K8DHSmNDzxFYMYPAxBE
Message-ID: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
Subject: [PATCH v4 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

These patches distinguish a failed EC UCSI_REG_READ (0xd3) from a
successful read with an empty update mask, and move the connector
fallback out of the EC IRQ notifier so a later USB event can run.

Changes since v3:
- Remove redundant runtime count/mask checks and an unrelated rename.
- Explain when an empty USB event requires a zero PAN acknowledgment.
- Regenerate and apply both patches against the stated usb-next base.

Patch 1 supersedes the PAN ACK patch (2/2) in the earlier platform
series [1]; please do not apply that older patch. Its short I2C transfer
patch (1/2) remains independent and applies with this series.

Both commits cross-built as an arm64 Image and modules. Host tests cover
EC read failures, empty and matching updates, per-port fallbacks and the
PAN ACK bytes, also with the short-transfer fix. This revision has not
been tested on hardware.

OpenAI Codex assisted with source review, tests and drafting.

[1] https://lore.kernel.org/r/CA+m4KrC4-oEkg2_+_B=kn5ObqAd1ZB+f+hpe53Cmqx47LHnGDQ@mail.gmail.com/

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/platform/arm64/huawei-gaokun-ec.c     |  16 +--
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 135 +++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |   4 +-
 3 files changed, 89 insertions(+), 66 deletions(-)


base-commit: 9357829ac604c28510b71b154cb6630af81226ff
