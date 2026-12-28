Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798453500;
	b=N+EV5f5yQlGjXZn7wPC/F2XxweNqpDxAeGLATmnyRIwR425/nbCJmXAblnsZCHgL9fL+
	 jmQ+gzwaC3Y429EsPBqFe52GCPQdsfQ13lWChwwYC6/dNfurakWcuN27NkRn3mATHmpz2
	 6naG+BsdmPHJ2sB87BY2CoaIQnBIHy+x0fk4RXOKVod1y/63My/Zl//4n5ZByGG1OtsjL
	 5PScfvb3RHsWRRSS5KbfflkXMZ1Wbao1KGAeyO+8PKd3Lt5dpMMqHGLSauKwRKDi3Z1ob
	 RyQGUJfsIOxxlRpoFhdqTwpitfI2PVFeCcv+qKQIgHtGZ/VUtpSgnjd379W+eVH9EPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=5oEvmlsy5JJYuk2ucyna/rZILFn5TwPcZhAan5/9q1s=;
	b=una1Yg+T7HOrd0tbxNrWvng6+IUaTXsplxOCgUzzFwuVhNczwTjGmgHv8aRJZkASb6oS
	 y7j1CCPrtOlMGV8KuJmpxbxhc8uwV89YTpyMTJNCoRRhib0S0vEELHr4tDr7wL4S4ASg4
	 u88ROr08wzFggg3+9aidJC5q5GA1G+4M6Lxt+Y5XOL9aFlCUYHxoIh/+koNal9i3MqygR
	 Lq+8D1FReyPJb9RVMoJcEN088v8XZy+ZIFhZc+tkknsIu+yM9Ee4+XwjIghmz1P+4gEB/
	 01SiYjrAwElp/8Z5MbCuNPpDBw767KXKje/Ujo5S/F+hY5kGwvrU8qOqnawCQdfRn5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VAv56jqo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CDD606A682
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 10:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6CDD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VAv56jqo
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c334d36a4bso39944621fa.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 02:24:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798453498; cv=none;
        d=google.com; s=arc-20260327;
        b=jQ9iyTqSwqRpP8LrQ1s4gZDl7IeaKRlEKXJsTZPQ1L8Q9hIBIwiu14tIkONds3VUG0
         8P1uJgABa1PGerleQi4uMhLd1XiHkvsDSQ/wE/s11dCHkJsd9kB6nCyaf573EnuxJebw
         iscvjADeKZK0ZAj8AdpKLefthHgaRPOSuNjwluGNuv13qEyJPenGNxg77K9iCz0lcT3O
         GSx1oMSqEZkU3OyxYGxT9WbzgfKNdz7AMp8lShunr2Y5hP0iIh7u5ZXTZs+kRTNKzaJV
         p3laUa1QCjTMyN4OZ+nHv7dgp8zYWSKVPXkPWDM9DDPswPXyyTuvmCOaaWZg6+vkgNno
         11kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=5oEvmlsy5JJYuk2ucyna/rZILFn5TwPcZhAan5/9q1s=;
        fh=A4uw90Kq6NkzcFhfBAKXgZg0QRFmaQvY8iDMXtZoscI=;
        b=s5Os6Leg2yAntO3N3aYWQAeP/3KDD9cQvXVQPF1w4mJe+RJF+apERKtOZNgRM+u9eT
         DPUpF60NkpvzK5vdCWpiTbMy69aNY5QgtNtuWRjrd+ca67p0ya+2SvIw9KUOInmnjs0U
         HFPVa7cofM1OyUFZnda8U0594dunQPH7AfvvtkrtIWTj135VTxB3Kldnlu0eNWl7g2k+
         Lt0fKVKyA4kFcZmO9vlf/fzz3etdZ0kzXyekU1oZ1+EKZWQqPxiMXCrapONc9mZeFa3E
         hcjbYEbtbDhwzDH9fa+n9uqCVGupgSU20dS2elBPowMj8e1VipCvTDcy78MjkqwY+a/F
         yFeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453498; x=1799058298; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5oEvmlsy5JJYuk2ucyna/rZILFn5TwPcZhAan5/9q1s=;
        b=VAv56jqoK91KIDKxYcJnxwzYVqUWGrfwuQRUnWoIcejKHICrcIb8G0bnB1BFL4A7Lg
         HL9cxiCoBHN4pWKqbIZR3UiprgyUaoZoLyUuW6G/zqVCJZkdYGw1uIWyXa9P2HjXMOra
         XpSn0ea62nQ4u2socL2L7QYQ0CS3m9DCfb81sBHvGhfZkbNRgqu6DE4Td6WG6piHRkUA
         /mNjkRHQpYVf5vqY4o3ChsYBuWZT8Y7p06CmPttCXf9euhIX9WbN+s0rxyJ/iLj8BCNc
         Gi1Hb6A4zRnXqOFrFgfhKTcVkWDsUk5T5AzsveQUGlv09A79R3LX0aa6dHllWX80BeIs
         cyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453498; x=1799058298;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5oEvmlsy5JJYuk2ucyna/rZILFn5TwPcZhAan5/9q1s=;
        b=NI+CLI3kTg5dWfEDg0qh6C3PaWHAZ7HlKgQ2W42spCctml1kZSgmF3csowf1AuOMl3
         TiaSBUBC2mYdKqVrXLXNTDHGsTXDnyajaw4f/7am5+17Ld9edhYFnuKvKYZhSjWHifsP
         hQiWW+P5oJIxpcNO26vI2y0UbQhRPJEX/XcrIo5HFB42UWbraBIYEcHvV2jJSVCN90qS
         aCCjDJ1FZosCsFQuZaj319MhA5KnSfk0MQILr68SmtSq5Hf26irQoRsrlCw275AGPchn
         WiJ30k1Oae9CvCNwe4MmITkhqNBj8/Bd3AkQeAcRtlfjNaXKbHuSKyQrg14mk2kGy1aV
         XdZg==
X-Gm-Message-State: AB4q+uFqOCZx8d4BdnGVh4+VagipwsY0/ZjvTaSMELMh7XWFtrsuepoJ
	oatsvdyanb2JNmHt1vSMFVOmdZe0YAS6ce1bTEM0t/lrSTvoecby1So8MT7UP8b9/uHgjRgXk2U
	I0h/FOhdVfCWxCBmnaJKfk26RApQy4zh0plDf
X-Gm-Gg: AZFdTZcVUlN+iXeHixxZDbA4DJA9dmxHwq5Q/tSKFiOy1G5jLRBvKcN+vOTIFHfo+Dl
	8cyeCzfnmkZnmwGmr/MIAasIkA49QS7BwDxqLaO82B/x+BI2MzG+qp5CHbALo/ZmLoCgn0VVN20
	SzGsbungUfHXD6isx9V3UWWcZGqQ1Pkack3GJGGEEKyDy3+v82JO6i8KkJ4tg+vIYiFqdry89KW
	tNoObkmZjrfkH8AF9h0qOF/uYwOQfV2yFFHGwoKDlhAjVZ9D7BB9t9TZtpXwzk2WVkxhi3xKj+M
	nocUGQhvLy8JFs0Cl92muas5J9T0upL4pIzEbOn/PCd2ZecFVvIpuHf3tRqVDNrs4T3ab/FBLM4
	OOhztqWZHPgYSTdHZuLp2fZAObOoAf9lNw81LPOQVhw4+gFwZn86RuOh1
X-Received: by 2002:a05:651c:a322:b0:3b0:2810:8c51 with SMTP id
 38308e7fff4ca-3c253b5a7b3mr40075271fa.12.1798453497777; Mon, 28 Dec 2026
 02:24:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 05:24:57 -0500
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Quantum Channel <jcklokbox@gmail.com>
Date: Mon, 28 Dec 2026 05:24:57 -0500
X-Gm-Features: Aa3M54qQJIRFB7Nqpn1ahruWaP1NGGCsZ7NYcjAr3jcYMlihnWBYrt0aaNxoNFA
Message-ID: <CAJqJAv2RB_WmwimWKjRyDisi8OJ++box8V1Evt9f8He0U97Y1g@mail.gmail.com>
Subject: amd-pmc: 11-second s2idle resume delay on HONOR BRI-XX (M1030)
To: Shyam-sundar.S-k@amd.com
Cc: platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm experiencing a long resume delay on my HONOR laptop running Ubuntu
26.04 (kernel 7.0.0-48-generic).

Hardware:
- HONOR BRI-XX, M1030, BIOS 1.06
- Ryzen 7 8845HS
- KIOXIA BG5 KBG50ZNV512G, firmware ANXA0106

A power management trace shows that dpm_resume_noirq takes about 11
seconds. Several unrelated PCI devices finish their callbacks almost
simultaneously after this delay. The last PM tracepoint before the
stall is the NVMe resume callback. An AMD-Vi IO_PAGE_FAULT for the
NVMe device follows shortly afterwards.

The ACPI tables contain a conditional call to the UPWD software SMI
path during NVMe power restoration.

This looks similar to the problem addressed by commit
e25fb2258bddbcf70df69d1358be3e1274bdc5f2 on the Lenovo T14 Gen2 AMD,
although the firmware logic differs on my machine.

Could this model need a similar platform-specific fix? I'd prefer to
keep s2idle and IOMMU enabled.

I have collected the PM trace, kernel logs and ACPI tables and can
provide the relevant data if needed.

Thanks,
Sergey
