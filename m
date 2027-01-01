Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812395;
	b=X6SeY86SCROsWouZfjpCkmiJGR3VnSlPoALlG8+tqw4yoHlC3iXuyNImZPRJFZ892v8N
	 /POyX4wvsuAM4JwO/beSb3gEGJ+LfvSIknqgoEBvkkqMzqUlbi7sTZ55ANoICKm2KLvMh
	 q2N8VcW8P9JxAy2JIJethC2wecRjy/F2PpjPa57KvZu5lRtutXCWC+Dvb9Ibh4/TtnnGG
	 a+MYJdsyNIAgPaNcRa5ZvpYC91B+O3U7onbMudmtGwt5SC9RWJObyqEdkBQ9TSMVZXqvt
	 xHoYOaFZ2CiVDJJnq48tQd07il0QrJCte2gsw1To5mdZTvIazpBnNIaLqhdH78RJujg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812395;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=f7QEUAbfUiJBvK28VRsxSoMSUCBkVq6B2RU4l+MLq6g=;
	b=Q4QlTH8fO/HqrVU49CMVvho+qSBvsdF43JuBM9LArqz2IO/3VmmVTl87WEwLcXJnInXh
	 BjzNlrh4+kiGk2uNiHcUzPQ8e4oRKKfG50ByjjCFQg5Xm9b2XiZn0PlY4gHVj72SLhen6
	 AMmIhFEj74zyzlY2g7TJKQbGgVvWuhAnTOOY7vjLgnpWmZ0pS9v5c/AjuG8EFwtFo7Emh
	 nEy6qN18XWNsoU6mSvxFAgFJmM68OtgzpZ4ennwz6FzR0VJeZeh+zNzEPtbdNdo+9iEI3
	 cKkHR2MfjDxvUzEuEvaTHl0QonrfuOpz5G+u1cyJoZzgB+vUTaHtHqkwzRIiJ/O0A2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D984A606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 14:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D984A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95157d59e0cso943758985a.2
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 06:06:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812394; x=1799417194;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f7QEUAbfUiJBvK28VRsxSoMSUCBkVq6B2RU4l+MLq6g=;
        b=EUqRlwG5/3MHvDnPVNxeX2MGJ4bhZlYf/6LzcRoGjWRKKrzrLa7iwWdQrfBvfcgLk2
         znzzOMMCjfgDjcC8LcbgDRnd1Wky+9tnfeUZpCd+Jh+BiwMSWecyUjKGaGXVt9Yz8Aak
         4pqdsT4jhHkJ8t1D9jfAZ44ybPVObVysmQ+S57RmFhFZ4AgKxCJ99J97xspKJAoeesrZ
         ET8cqSY2ocPncVISwcTUwKVfGIrWiSUo7toKdv6XYi/ItS1S5s8g6Id8lUfIzCrL84nM
         d4Jic+qOsJoJDx4a+JtSm3mdXHNjztY5ae3pcR0fODiyNHWrII3py379wazJuWqBECQ3
         39nw==
X-Forwarded-Encrypted: i=1; AL+hErFZmK+uwXYjvMF8/mzfFJnZGIq35Qc6X75Ld5mAYoRjYP+5C2aGptmsEHjk/r346qTg9AUsmzggN8jK/lOAmuFcz0tW@vger.kernel.org
X-Gm-Message-State: AB4q+uHwcQ+PwyVITQWR//whCDINbBWkEe9ohuPpeq+39JNmJdOMTGiS
	zDSTwKDdXzBjvgNa4Qg1kvriAIrfAariIU56+9DQD7T6rHCZBHT4TjBDnRw9q6/S
X-Gm-Gg: AZFdTZdAGQp68hhZtNr6x442XgtdTPxGBGHYfvoleFjC+/QsZnN8GqQAm0ih3hiafoW
	N0p+zWdg8SQ0edGm+cEyyjLqveEF9Ne2/sM7bce9oNTJDraKQ3eMhMTw6h0Zddgn07xM6/D6cqs
	AVBVqZH6K6oUnAZaRo3dHV0eOkL4O29w5sKc2iXvvxjGX86PClQTjozEfK9Bty58X2jDXv4FxH9
	BdZz5NXCCPJaR4VjRURpi2/CAgCdDhmOSOdjj2grcn24QHFuCMhQ+HdXF/6q85UgxlKjC79SUO/
	1AoU/FOQVAiwH6PLWRKdTivEOI9EbzFRBAuG3J0L4rPlUHj/M4pIMCo2jWYoXfPTPb1b3PMhkMq
	/f4yRgXR5dGRdI/WKAMMZiVpIJ0KEopb5rRuVrVXZIVTRF5Hw67OmEbTCdFICFZBYzLszjwOXIA
	hawkOTiTfleg5b7oFkICvM8CDj8uFqfdKHgdJsPZsO5GZPqrvRhUCoY3a+74yXBXDz2izqsoAJg
	0EG0cJd/NBIGFS+ypKKX6CRmxyiSJed9FrkNw6uBMmYz3tHu/4rbnghNzPboAPGrzdWv59ODPLX
	+m2Jdcuj6LEaeb3KSJ2yHdee+zNqnaQ9gakUeUlE4zvR/tte11PZWoe87y2ZJYyRo2hqRgMD3HR
	sXNR7qxjfg0NsnB44sw==
X-Received: by 2002:a05:620a:448f:b0:949:70ec:7e76 with SMTP id af79cd13be357-9562784233fmr5456852885a.1.1798812393620;
        Fri, 01 Jan 2027 06:06:33 -0800 (PST)
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com. [209.85.222.172])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm3044278485a.26.2027.01.01.06.06.33
        for <platform-driver-x86@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 06:06:33 -0800 (PST)
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c9138f7edso1110615085a.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 06:06:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHBZpz31hUnGqeSBf7jbDPU51x34SSsv1DfLnkGzvPKIza9bzvQo1XoYcz1LNsejunSwJyZQRjqE8kWt71CVDU/+wXA@vger.kernel.org
X-Received: by 2002:a05:620a:4542:b0:939:5cd5:e243 with SMTP id
 af79cd13be357-95627842368mr5745595985a.6.1798812392916; Fri, 01 Jan 2027
 06:06:32 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <8483YivCRk0gvdubbt9SM0WR4p8wdMS872l2@robsoncassiano.software>
In-Reply-To: <8483YivCRk0gvdubbt9SM0WR4p8wdMS872l2@robsoncassiano.software>
From: Joshua Grisham <josh@joshuagrisham.com>
Date: Fri, 1 Jan 2027 15:06:21 +0100
X-Gmail-Original-Message-ID: <CAMF+Keaf6h+-iN=hL+E2Kpiox-jJ-UeQwF9d_GWtmZFMgeUkOg@mail.gmail.com>
X-Gm-Features: Aa3M54r4bNjsvG7gi69U6XVmYARJ72_cYYz5F7Z3bMGmXOmDqRI1wbEK9ACVeks
Message-ID: <CAMF+Keaf6h+-iN=hL+E2Kpiox-jJ-UeQwF9d_GWtmZFMgeUkOg@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: samsung-galaxybook: Fix use of input device
 in ACPI notify handler
To: Robson Cassiano <linux@robsoncassiano.software>
Cc: josh@joshuagrisham.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Robson,

Thank you for the patch, and for the careful description of how you
reproduced it! And thanks again for the NP750QFG DSDT.

Den tors 31 dec. 2026 kl 20:41 skrev Robson Cassiano
<linux@robsoncassiano.software>:
>
> The ACPI notify handler is installed at the start of probe, before the
> input device is allocated and before the hotkey work items are
> initialized. Since it started to handle the hotkey notifications, a mic
> mute (0x6e) or camera (0x6f) notification that arrives during probe
> dereferences a NULL input device:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000028
>   Workqueue: kacpi_notify acpi_os_execute_deferred
>   RIP: 0010:input_event+0x5d/0x140
>    galaxybook_acpi_notify+0x86/0x180 [samsung_galaxybook]
>
> The devres order makes removal wrong as well: the handler is removed only
> after the input device has been freed and the work items have been
> cancelled, so a notification in that window uses the freed input device
> or queues work again.
>
> Install the handler as the last step of probe. Everything it uses then
> exists before it can run, and devres removes it first.
> acpi_remove_notify_handler() waits for running handlers, so nothing can
> queue work after it has been cancelled.
>
> Notifications that arrive before the end of probe are now ignored.
>

You are right about both cases. Installing the handler last, so that it is
also removed first, is the right fix. The notifications that are now
ignored during probe should not matter.

I tested it on my Galaxy Book2 Pro (NP950XED, SAM0429) with 7.3.6 and the
current driver, together with the two pending charge threshold patches.
Loading and unloading it several times worked without errors, and the
performance mode, keyboard backlight and camera keys still work.

Reviewed-by: Joshua Grisham <josh@joshuagrisham.com>
Tested-by: Joshua Grisham <josh@joshuagrisham.com>

Best regards,
Joshua
