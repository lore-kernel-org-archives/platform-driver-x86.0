Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798648513;
	b=a6xERn4RY3d547b1xAUHzK1yrJrvYy/6z10XwRK1t4niCyTnD1e15G9/uSOjd51SIKC+
	 D/WpC737fB9e5dC5GSyic7yiVH3qMWgh/Wq+A402lVrpLGzx0rzdPlfnglKC6A2NQl1vm
	 tS1fRg4/wb2/xAR+tjDeEESHpjx7S7wNvTivGBQrnqCpJYRIoDvbHfQLkMMP3tqAZO2nI
	 BEzix4koXgCGz8Lx4iJ5sAa4ZEMbKRhujbbeFQz3K+1vYQBwFcwiVF8HySw9QBzBkKSTK
	 rnLRI7mXwEEELzntktigokCS9Z75ij9Zx/JXZcAhcxv9fK4EJbwZFudfarTs9sfE/nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kcfmsMR4v8HGD7F/kKrMZ9808NFrmVl60VEKBBpDCe4=;
	b=trSBRG2WLUPu9EJ2xYHOAPuwAlFTigjed26a/tyHP/NTperFdlui/7FGai9M2naAbkxl
	 gP6BNtlq1EJ0xDjVPFyYUgUZdrHPLSsQJHgxvA0WiWiACr32xHwSmp9Q7N0QEaud04xxH
	 a4UQffSMwoQ9cn5LTfjhc3OfBCzQBD/0NFnQGMXcJLJCoNb4J745J4lpw5b++iI9nAb8q
	 fVKP16BHPItYbFW7Ru2K5MZKpWzuv+ghZyi6Ry7WlVhlhjX/4R4A+dXDVHsMMT4YS7Td3
	 ljgihOS/sSVsIJRkwCEi9cKGn+nuJydDOptDZ4Ce0fwwB2ImYfDba6h59et9NWyalvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6p+sKYp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798FF606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 16:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6p+sKYp
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso8262075a12.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 08:35:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648512; cv=none;
        d=google.com; s=arc-20260327;
        b=rHYsxBhfoOLjD6Zl1CfYghzHojeOgNYt5cpXU4qrW8JKxkcXqM2U32v5OJVLTpV99i
         4HBOWkEodppWyRuVf45qDqbjKkV8SpftBhhX+joHYzfyT+CuVtuZ8aLoV/Z4iQH/Pv20
         sGpJFZbEONB2lwN6BTS8QoAd98hH0U8VaKm9F8W0YCm+b24u+813fcM+FLhbzj69Yp4B
         I9iwsOJYGY5/pYTq+FbINoOSa1U9byxy5Rd7F5LSWD1HOLVDJ0ugr5P8RFYg0VATx4Iu
         2NB/rGsn8OWmrupzulRQw0zOpEy9M5AptlVY34KxZSAtewLVkYNlDBdMu7Wj4frnl6mS
         T0xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kcfmsMR4v8HGD7F/kKrMZ9808NFrmVl60VEKBBpDCe4=;
        fh=IqSwYhr0aLm8y43Wug2gUVwhIaFGlLTqDOzqFCogFGE=;
        b=P7RQTFJlSUzFBczp4LnBQf2jO1XY1A4ARhIIZ1r9bFiUS0NuRYL/+9/8v5yeTWse68
         eEXW2otvkPr5YzW+gSTscPnG+nacVR4Sk/r3bh7eQJ7z5dwt5dzflQojN9doZ8xG682j
         K5ad7HiISCb8xl/XNZi0LpJSY+r9iY1ma7ejfO5wJJGOcuuo9K/V5LWeoDJtm+nvNWIL
         dWPCQqykxmfU+6L2PBtBgEL8XB++E+oPN1AEWOPxvR4rPwcYEA/ZqGby2LGFgNqku1tU
         vpF72r02XV5NzOZ1sa6utgaZbjIo/slxphQl0Sl5qDzwjmzTBvOxjLHRwAayfbqb1vJ4
         ZTaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648512; x=1799253312; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kcfmsMR4v8HGD7F/kKrMZ9808NFrmVl60VEKBBpDCe4=;
        b=C6p+sKYpydJRY8/tHew0coeBRQJs1YxbRhbkbPYcZmR0qhoyhfxxUp3/ZcxWT5N8l9
         MHCWpy7DHWv/kTTCK5T/1xE/pBMpYNOqb1FgeAHEkNCtNJ0AH89MjX1OXQC/GD7Ohu6z
         Ra63j9NJ9ESppVZlGnrW69y39tbF6EUqEjf+vZCIlVVV9iT9HqupwEOmpfcduq6TeKQf
         HSkoh02JYEZsezPlZmUAW9w0DYo80rwQQE65VJ48qM6wCmb6oHMzNJ3lkYBsOz6gns1D
         dfUL0Ffcy4bReC8Dk9b0NDnVzqbbpJji3eplBDtXhEXBouPKd2GJx/rJes2kahS1Gd2T
         ChxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648512; x=1799253312;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kcfmsMR4v8HGD7F/kKrMZ9808NFrmVl60VEKBBpDCe4=;
        b=QqomRqnIwbOKiRhlzqRNyDSNRZ+WcxonYH+XuKk+IviUhip5cfeQ3GBp0n/goHEFlm
         QJzDy5Qr8DRVG5EFevcrQOqIUCbwSJMzoo4NzXxJQ2ViVF/nYwfCSBHo4P5q3ChI7B/8
         /0FvG0/YO+jJ69udpYa8cxo4VJfZaPC9B4wsZYiKZfLpwqUxCNj6IKr2b2eUeaizvVYL
         BnzUkn1XfDKy2IUiJFsR9rSjHRV9PRLtcd8ZqpYBmBJMMUID7UwFAdfZ9z58mOGMsT0X
         9ph6bLmvGp8ob8zsf8UMxCWWC1/vhSTWiJ52sTPTPeDDTzzBN4Q4jvSCHQVXyhNo6dq4
         qd2Q==
X-Forwarded-Encrypted: i=1; AL+hErHnt569G1S71lBjw4uFiniv0QLBveyUiKH5pne7B7cCnCWO7aHwQGyRfQrWjzl+8isAwGdVi8t3H8JReVpeUauB6mnv@vger.kernel.org
X-Gm-Message-State: AB4q+uEb8f8fBYSNUnmu3GdGZ40xHP25OxRi7Jx0L/HBccJnOtjMyflm
	RX65NXNebqiGbeAO4uav1APIl1TcP7f1xZi5h0edPbR62nvRwfxrUEUiQMjV6Nyc3FF4ncpLLy6
	bx46vvH25qXQosAC3PXka6mg2WmIamFI=
X-Gm-Gg: AZFdTZfVT6pQ9qdTLGveA+PyTnXPq5NSY88Ndo/hKpTvS0fNOxnAC6mOb+dzJEoqgGK
	r4MqFqyS257ro6izR5FPpqCgtdqd+CrIL1W25EKK2bU6NWwp90B5ZnOGb8IqYmCLG5jPEKa2XMj
	FStS/Jo4andDpo0eHFZP3kJDmxBwDTwGAAOX8rGOWJ/muYV4S4DTjoYxrFQYlFKvQ7XxKCsIXg4
	1XxEzO7CfnOkR/wVlId160wJsDvXnuUcq3gN6/D8+zKRIg3Ygdwudnz0xGAlZKyh3JDi/crnP3M
	oXwI5VoybAqhXcrEp9yW5gJoVeeEsJO4yB2XirSzJowNcvmFuAfPi9KNTXccu44BW8gPlcPncNN
	0occcyszHsp903k0HO1PGSd7X1/CbHrDTODaUnRagIgDXdpAas8S6/hphZmVA8ZfC0HjHOrlQWM
	fAkJfZce0y7L/XN4zJAhjwVdHdoBMhyi1yXXGePCzy8Uv8ZQ==
X-Received: by 2002:a05:6402:c506:10b0:6cf:237:3a4a with SMTP id
 4fb4d7f45d1cf-6d30045f027mr8551406a12.36.1798648511783; Wed, 30 Dec 2026
 08:35:11 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230151106.6320-1-me@ciderboi.xyz> <20261230151106.6320-3-me@ciderboi.xyz>
In-Reply-To: <20261230151106.6320-3-me@ciderboi.xyz>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Thu, 31 Dec 2026 02:03:42 +0500
X-Gm-Features: Aa3M54oTehvyj0fBNaudO8zSC9i6lrgr7pxF1tAZL7eNZOP0pTLN9fxyOZIqzH0
Message-ID: <CADqcGBktyEiY1mE=6P8tRcSYo1eBFfQu3mwwmrVrNASiuMfFFw@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] platform/x86: hp-bioscfg: Handle plain ACPI
 strings in BIOS packages
To: Nitya Naman <me@ciderboi.xyz>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Use the wrapper for all package string fields

Too much in one patch. Split out the kstrtoint() leak fix, the
elem -> eloc guards and the ACPI_TYPE_STRING checks, each with its
own Fixes tag.

> + tmpstr = hp_convert_acpi_string(order_obj[elem].string.pointer,
> + order_obj[elem].string.length);

An empty string no longer fails here, so elements_size becomes 1 with
an empty element. Before, it went to exit_list. Keep the old behavior.

Muhammad
