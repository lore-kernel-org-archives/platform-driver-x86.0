Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798682313;
	b=YzGWFm5zHqW766fPohaObC1CNGmfpM+nw+m9ZcTMvUIGBmBWSC2OVm0b4biinv/aqbrI
	 bioyx5Xqug5HyOwus5OcMWV92zNXiPtFWTzewk+Vp1PdJXJFFOtorRkY6mjToFC+Y4A35
	 mtTbdKrM6mw/+M1BfMzH0uCdDm4eT+QC3lrvqV9G8h7Bo5tVRhuXwPeu0Mimt677bV29W
	 T9w6d3ALA+mySwum9m77xn/Vb8483QPJ6bvHBQq0+lPCNzXtUWvDjK30eL6ZNuaY8nVKL
	 /pts+ZU67kUAelE367JctVyFfYwjn6yfKWcgVZbDNBovvHI5of3Hw35+q2v7gct46bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fN1iap6xjs1XAEpivPEpJpo3z/nG6SZibokSAVBHotk=;
	b=Br5anIMdEfmrFHiZmQxkpY4EC5saDRgBgq444+Ok+OWOwIFxlAyS6OrPKmIq1gTYW//n
	 HTMN21/kKpCJ73z2hJDlBnnoUbFWo/dlv84sp6mQnoS0vkXnmiS6r7Vm2rNKKsfmvSxcs
	 KMhIDi7TDx9KMh7fCfXRIOavX6vjJ0JLFM15VFFSzMO9kekqEkfTsZU/gH36pTYuBvsut
	 oWq5efxcnt4f9+HiCVMLITzfYFxnoviELNu49O3GfNbeb0L6Gq6LIdllg9twsOoF7LWPE
	 GsxCSg9fOQ6hzg6maM2xuEJUSC89Vj7VJ7M3znNFEAPo4nqyPQyThzObHbeBKf/S9cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1eRR3a9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D2C606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 01:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1eRR3a9
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c598f0c533fso1074348966b.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:58:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798682311; cv=none;
        d=google.com; s=arc-20260327;
        b=J0bRKI+LymhA9dI72dKNCtkNU1CUUmFDpX3rpytWv3u9Dc3Mj81jU/VTV/+2pwujTU
         YoYvykuFDlSq4EJJyNVJG1Blp4sgWkAiQwm+RZJxYwexRAUuk90UCzxNCBcep6MfLPqD
         nxR08KL4Gc84QWb0ZNwVswB+BgA1Nl7biuRN4Yh9o3lfXAQ+BEL+ZCEJcQDTDEWi842D
         NKn4Sd3vAGVpcRTVr+PZUdFEoF5Y7VBeE0xh/aEVOuXeCWpQLSBo3hNGJVJ2WIEwdVUT
         /Cd4Nf6LNHsweddoxDfLelJMWMwvLL34bIo/M0G5vg8WoFGz+TclqvHPcAHKI2mbFazv
         Vuxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fN1iap6xjs1XAEpivPEpJpo3z/nG6SZibokSAVBHotk=;
        fh=izDqarv/3/A1Pxw/f3PMyoZyruVcBbYWxCidMHVRLzo=;
        b=AZAq+bVVIv1AckjN0cPu2ogHaMhwa0HOKZp3L9FXCLFhjfquYEo1PqHCFQb4jQHYcT
         fQbpGZcWmqhO3xwoTFDuli61pxJEyvFYnPYHVzraNz+fjGElJdwv6z/aorvYVdNgjxdx
         WZsbZCzJWpWQdfGG5kKno8Or4WcgqC39gWm8bAbHN4qpeK41KaH6yKNLBg+CjuVzufcP
         osTgu3J92HX8j7H8PAKXzCOZ9XyTUqdbl9jRzIKE6+WKIeNs8zOtONl6+6HIMdJ4pHyt
         OpG3ubMNygrMXJOIR6qnT34KfDBFn6zaoptzyz1ZRFNDMVt8BSJfruhIqOE/7iiFvTdZ
         0yTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798682311; x=1799287111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fN1iap6xjs1XAEpivPEpJpo3z/nG6SZibokSAVBHotk=;
        b=b1eRR3a90QXJi8+BY/5sXXkpk7+nWn+VNUl9IYDYCuIukp6Lumjo6io3GCnrflb1Qt
         fws07oJ1TqWfymYNdpMgI9tgUYnK6LUHud9zeZxbKgXab5xaEpS5y4Jkb1f/1yK99xJn
         mKUZ6f2omOrX/1pJ7y5a8H8LF2ctDkeqUsKwcEMG3+oVo+DYk68rmYn0nkDW6AlCe99y
         JLZXWyQygKlDlOmfYhFEPNObzZ9LO4kqTSUD5U5gM1KSvEB9yiJoCU3jkJzTJMf3kcmN
         BnsFVHlJloReATFllh2SXvkO+c67BuBukJwoHr7sr109ivQPE1iMVmLAUuP06V40uwNo
         qTcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798682311; x=1799287111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fN1iap6xjs1XAEpivPEpJpo3z/nG6SZibokSAVBHotk=;
        b=Lg49p8nJJlNj+Fv5MlJLqw6GEdeQjbGccVSsvHFnq2iMxddU+kVOK90+44M5ojj2L7
         khQJEEhplxS+dkTDTMWbTaz81Qb2xz10yOBZEdgrXAiwd62G3NAEEuICGSWPteme+EHm
         HCQKu1G+xb+VxEiMjYrx4V4wPvftZclCbkvJKPynMMJ8c+XTRBw1O/8IkHXODsLc19lC
         m+W9kRPeFxYj8yyc/saXa8wrcZ+qK/Gz6PvjzgYw2ci1xLrgjGBM3xVDhbpx/jXImuJa
         8EAs+E8Fk9FYhOT1zfjDSm5QG54X53OehF++UFuwwyBe2yxjAxsihP4VUuTQOerLjVlz
         sOwA==
X-Forwarded-Encrypted: i=1; AL+hErFCMM41+JuYC8yVke0cYPJHA1o5F71J2IEHIkpNAP/GxzpzIMU4Acy2BPtXg3WMeBzm+KI/vsiukz1ORahJhtmDNw8N@vger.kernel.org
X-Gm-Message-State: AB4q+uGFlBV6Zgo+oNcX05chssfKSe/H2aBsJtPCN+/Z8jxeBRvWdpxm
	+FHvTOk9mnK9vJybXaqWYMj8nYdxWv9c/zkkZ+0lkNV2V2G0sBCd3/obL3I/XH5IouYclylixQg
	wZ/FRNmU33NcdfQioSmMiA53cnw126w==
X-Gm-Gg: AZFdTZf0H5GazrbwXmUJU9/dLWMI1vor38R0bntC6bS5sJs6ftUm73GgHg5e9IxalDd
	axbLZlU1CZI/IvzlazGFAUnGSV/vOZDfXoxBZ7NgyNy6SR4Aot+6Kz+jIH56XbaUwC9vM8pgwOA
	BDgxtGbqatMOJu4kpbF51ZT63TPRzNwYiAvpQwtw28lyYvpfUd3C2Nz8a21ozBH1pJ/c+jsu7ia
	a5EkaNcccdN8MQd07zx2vkwund4+xBvkB3AZpQgDr/OTtRNEC6dBrgMu4oFfyJeSN6PNjxxscRx
	Ps48QqNvMfcQnO6BZn6CBh4dkaCDiSXndFxtUsRMGUEKopSDCCU9AX9fDKkHEJOa3rxSBiJ0oIS
	EIMgjwpXD0C1VVWpfF5+7JGskdmedWBXyhdv989ACto1TFSnPV3469D4tk/bhVGNi8L6RYD1BAh
	3Jg+MGZ6+b+7wn4nUKl2vdK9MnCv3nMbJlcaRGOYslh8G38MnkW5w0vZEO1rk3e8XQjAM18wz7g
	/wLlIJSaIZgqsbLAbFIBgOGOync4k9prwHP5qw9L37l50OqXnZsLzQR8Rfv/Q==
X-Received: by 2002:a17:907:72d0:b0:c59:9ce4:d701 with SMTP id
 a640c23a62f3a-c59ea961098mr1347062366b.49.1798682311230; Wed, 30 Dec 2026
 17:58:31 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-asus-wmi-vivo-fullspeed-v1-1-e637b66da9ee@gmail.com>
 <7e8b178e-64c7-47ff-b91e-2446bf5b96f9@ghoul.dev> <CAPb8o-Dcx2H8MYaUCytom6d4VCDMbmkX1YXaGKnfFD6zK4AjBQ@mail.gmail.com>
 <20261218154822.1756868-1-lsobala1@gmail.com> <470e6fbf-9488-4c4a-871e-0fbfac0ddbde@ghoul.dev>
 <20261219201532.2864245-1-lsobala1@gmail.com>
In-Reply-To: <20261219201532.2864245-1-lsobala1@gmail.com>
From: "hejtmanek.jaroslav" <hejtmanek.jaroslav@gmail.com>
Date: Thu, 31 Dec 2026 01:58:19 +0000
X-Gm-Features: Aa3M54rwHY8uZFXfrlilVGNl12tITqG3oZcYaagprIPUlHMiTOMeVKBWUS1VzIY
Message-ID: <CAPb8o-AuA4+O2tNOp7nbAVvrja_2QeO5wi_c5NQ23DDdpNTfLA@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: asus-wmi: support Vivobook full-speed fan
 via pwm1_enable
To: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Cc: Ahmed Yaseen <yaseen@ghoul.dev>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Mario Limonciello <superm1@kernel.org>, Corentin Chary <corentin.chary@gmail.com>, 
	"Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?B?RnLDqWTDqXJpYyBBaW1l?= <frederic.aime@gmail.com>, 
	David Dietrich <d.dietrich@vortex2d.net>, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I badly described some stuff in the v2 submission. Please also note:
I've since tested a normal graphical boot on my M1807HA with v2
backported to Arch's packaged 7.3.11-arch1-2 kernel. SDDM started
automatically and I logged into Plasma Wayland without a freeze.

The freeze I mentioned occurred while testing an earlier draft on a
locally built upstream kernel (7.4.0-asus-v2-g0c5a63b74cc4, based on
f69035c81d74). I suspect a regression in the newer tree, but the
kernel configuration and driver revision also differed, so this
comparison doesn't isolate the cause.

Cheers, Jerry.

On Sat, 19 Dec 2026 at 20:15, =C5=81ukasz Sobala <lsobala1@gmail.com> wrote=
:
>
> Hi Yaseen,
>
> On Sat, 19 Dec 2026 11:36:06 +0000, Ahmed Yaseen wrote:
> > I agree with the max-power approach in this case, and it would cover
> > both your devices, assuming UX5406SA also ties power profile to fan
> > curve settings the same way. Correct me if I'm wrong on that.
>
> It does. I set mode 3 on the UX5406SA through the asus-nb-wmi
> debugfs interface:
>
>   # cd /sys/kernel/debug/asus-nb-wmi
>   # echo 0x00110019 > dev_id; echo 3 > ctrl_param; cat devs
>   DEVS(0x110019, 0x3) =3D 0x1
>
> and checked:
>
> - The EC switched to its full-speed fan profile.
> - The CPU power limits (MMIO RAPL) changed to PL1 33 W / PL2 37 W.
>   In balanced they are 22/37 W.
>
> One difference from Jaroslav's description: on this Intel machine the
> firmware does not set the power limits itself. Mode 3 selects an entry
> in the BIOS's Intel DTT policy, and on Linux thermald applies it.
> Without thermald, only the fans would change.
>
> Also, "full speed" isn't a fixed fan speed. At 43 C the fans
> stayed off in mode 3. It is a fan curve with higher RPM targets (9000
> and 9500 RPM at the top, against 8000 and 8500 RPM in Performance),
> which the EC regulates to.
>
> One more detail from the ASUS service that may matter for max-power.
> In my last mail I listed some DSTS(0x00110019) bits as not traced yet.
> Bit 24 is relevant: on models that set it, the service
> refuses Performance and Full speed on battery, or at or below a charge
> threshold (40 % by default), and switches back to Standard when that
> happens. That fits the max-power wording about AC power, so on such
> models a driver could offer max-power only on AC. None of the six
> models mentioned so far sets bit 24, and the UX5406SA allows
> Full speed on battery. The other bits are for the Windows UI: the
> name of mode 0, the default mode, the Fn+F hint, and separate fan
> modes on AC and battery.
>
> I can also read the EC state live on this machine (active fan
> profile, fan RPM and duty, CPU power limits), so I can check what a
> v2 does beyond sysfs.
>
> As before, an AI coding assistant (Claude Code, Claude Opus 5.5) helped
> me with the reverse engineering and with drafting this reply.
>
> Thanks,
> =C5=81ukasz
