Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798735015;
	b=0g86SBmFjHPmTJnRCnI+Vx4MCiWpbL5MjSaFet40hMpcl26HmprSi4SEz+IdzpMwSLxr
	 PEEqAhq2Zch+zLnROHijzOsshFs3jOUOT5bDqwQ92fcUo6uvT/PnWHyGjuPxBQpJnSG18
	 lB/A2o3Scj/kNdM8xjg4Q+tCsiRe0yQBsBPecVmM0VueiIubm+7mL8yXdeZ86LE6smzK2
	 u2da8ZT2ws6ZiX/5j8wV5zdYIpEfjKSZd35cG/MUvtE2BcoQtW9uZcXO5ytX+nYSUSKSI
	 3xvhyncTj/L5wpYS1P2VDHN1rjPf04vBkFi53i5L7WxQenmn3ebmx6ErwzRYK0NXCRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=p4Y1fUipYASsWROZafkcnDyUaVCZK7TjRbtfundIEiM=;
	b=HZrRrc4gGEiH8uAOQ4qtd3WEheErRNAwaBWzc4GWfQQSRuX3XHmy1TdvOb8jB6qBhT81
	 tlsWRJM2pvn4lS+rrXdf1u5sIF20pK9G3ShgM+hW+nTvew+LTDHyOCqG6bIZ+V9sIfcXY
	 qW6EUg8fDirRVfEcB45htCvnQ62erlkpQ4odJ2K2iVO0CeOvZK6mJZDdGE+8Hn4eBWt92
	 nhNfIhdod/R/fvY7UfFQ6g+YFv8MzYM94xk/SmCZW7oTvSWpNHhugIp6XST667HGA7SQe
	 v9wrtGmiJ1r2g3zhMmlxv7hvtlp33jk6adAtoAkbfLpm4o1mUeCImDvlM6NTnW3UMIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U/vMWc+E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B6D606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 16:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U/vMWc+E
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1d77971d06dso497657c88.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 08:36:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798735014; cv=none;
        d=google.com; s=arc-20260327;
        b=g+O7BwRPZPdd2M+iJKg40wu2euurObnZ1tgMGMo2n6MpunDLIp2iPGjwFboYkAFFU0
         BTZuJRc2C6jDsHk2Mbjyfp20ek8rjN6idQ7b85UjMK3WgpL+7KnQhkbgpdFhswaS8eqC
         PSNIW/dra9n4sFQja58uopF72sdiPtskVa8SBR1r/SGEoSAMco5mT4shhNtNMe0AU9NQ
         TIRoQrun/WmUakiyNE643Zu1Hxs071g1uYOVJSaLB2bT6xRwFrPvb2zQOC3tUNVllZN9
         OOkxAbamdNnrv3VRTxuLwuccPhX767z0XZhugQWPETOxQxtyVVQluhVdF3rkJWha1Mio
         lUKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=p4Y1fUipYASsWROZafkcnDyUaVCZK7TjRbtfundIEiM=;
        fh=81cS87aYJh2L9WjSk0/rjii0ZQRowxrbGn0Vf0efXQU=;
        b=K59t6GGFO1+DC5CBbHyT/e+h9cyhfVgTzz89l2dUvqWNGP7jm2//5NS9EI7BxFYW48
         j0EHjEurfsmp9IEjMbUI16EdjDhkku7I/aBAztZF4hllsZw18UdxiYng5ba4tC3oD3Nr
         uyfrKi/RnzCMvOHQqXmOvtF9QU1AlTeUObSapMVQbwk2i3XqD1KK6fCIm/rEnYvo3WRf
         XqnIbOaezy3Lq31aKYtRFh00iYqyGypUGrlGmtq3s+nledBHQ3RgTpNZjKNZS+JndwDz
         zWDe40yC3W1bHDMXuF3G181+2vIgh21T3SvrBcKDKe6zVPsoJQN4SUjVy+ARy5a9EIUJ
         7lrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798735014; x=1799339814; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p4Y1fUipYASsWROZafkcnDyUaVCZK7TjRbtfundIEiM=;
        b=U/vMWc+EivmKDJM1yD+EmwgQ9cKrdBThYssuyqlPi4W8bmfYhAnP6IQSfdIN9nGEwl
         PWlH/SmRwixc5smy0eyIJxF0NdwM/JivOCl0vV3vQKdpuM5osWnrvyaKEdo3jd9ZoRBw
         8DQGuqjvXWLmYJoGH/kwWvtQNX8on/Ca4htD73VmlrrcxOYUw56Bfr7PB4vHVZWOC0cE
         HPGG7pC5cqG8/5j5QhTokfqbitKcNE17/KehNxS86/PVZFDwH8QNqHJk+jFSwVWDcavu
         csVKnsNc0jXexvbg1bRx8aZEKTX1mrMKowKrvIeFeAiWvEfDEpyKqIoYd6WDk3jC6dL0
         AhiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735014; x=1799339814;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p4Y1fUipYASsWROZafkcnDyUaVCZK7TjRbtfundIEiM=;
        b=rjwZOIlFyWMMKEOLnfiqT4PxuIfqraRZVAkCrc2zES01kSOHTXVqXdPsCwhfhqtVbX
         hn1pyhv4wpT96yqV4oBWExpFLuhV4dwxcjBmwgvvrySczzf7FiTmTr9OBHLF3pmcyHVg
         56EuRKln793wXFf1AWSkSy+tkmUCCr3HgX+0MRIloqGyC1VBtCjWRTJahPXjV7WNaRVl
         JRDcGCAKtq5fm95xHsosf2ef+1rvksynIfAAb41SdPsb/8GYDEqknzcnIBzxHF8TUtV3
         5kal9qk2ajxDMlAJGKtc7+cJZ2cMOEdQJm9PhU/oFmHMBEgWNxa9h7dIp170PjnR63ZR
         IsWA==
X-Forwarded-Encrypted: i=1; AL+hErEVhxJ1I5OJlAbFOvutnWRLgvjhJKJry+gZasTrQRUeETw6vDLzyhf3o1R0KIr77NM9qJhpJt4rQmtvaKTQAfblSi0a@vger.kernel.org
X-Gm-Message-State: AB4q+uFrvUv/qu90WkEz04A3324JtQihabj0W7ZBg5JJKjaqwxOG0M/C
	dzk7eRCx+yfKlTo8tdBHfIo6Jp1niNpTN/nRxhPfter42HFtJcTQV2Ivw6bHl2lr8RqpE1IbcGm
	vK5iHhjiY5gaksciwXuiSsjm6vFay1/c=
X-Gm-Gg: AZFdTZfoXskWz7IgScSRWccX0RHcJsAg0m51LxgK8V3rDj7tzSvVgu1l5Kb3RkxpVAF
	DcTI9FJGYte2oJ4p1iFg8NV2HyBgY0fo8WLtMfzBdByyNkBmwJpfrpZI4n/8q9m7jjMLZys+C7O
	cRawuJLqrviqLOZep6+oQbf5ivQ5ArZ3LKR6BXUlG3F1HhFZTGob17/DirT/SPUsh7b+sERcY7I
	FjTmP/lXBmPVPGW6Ou+Q0ovhcbq4D3Gvb/bIsNffR66Gmfgi5Dy9MZRlOaIudhlXNjwPYFqArJU
	5zFEkiWRh7re9LMBb5+b2i2Qn3V6bicXeOd8U4O0y5T3Zi5E1lM7ifIJo8qU7tkCTmBlg7aLlpo
	wDJl+u5undJGGooogOEtRdN8lF1P4vSQzwUKuxvQ8eLPyO4opHVQA21ckBjI=
X-Received: by 2002:a05:701a:8144:20b0:1b5:4401:9d69 with SMTP id
 a92af1059eb24-1c9b874dbe0mr26167287c88.25.1798735013712; Thu, 31 Dec 2026
 08:36:53 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 08:36:52 -0800
In-Reply-To: <9b55a3f8-9ec2-454d-b1d5-6ff0d0c8cfe9@hana.im>
References: <20261228-b4-bitland-mifs-tm2424-v3-0-84f407de38f5@gmail.com>
 <20261228-b4-bitland-mifs-tm2424-v3-2-84f407de38f5@gmail.com> <9b55a3f8-9ec2-454d-b1d5-6ff0d0c8cfe9@hana.im>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Thu, 31 Dec 2026 08:36:52 -0800
X-Gm-Features: Aa3M54r01BL8JOQp8Pm4Y9UzMyTncuI89eS5y5Q_n_Sfs19FlS4ElSPSOX-GP6U
Message-ID: <CAFJmquDLcCr6AFkTN=N0+S1iC-hfpF-uCM=G4E1Z_3rWs38Lgw@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] platform/x86: bitland-mifs-wmi: Support battery
 charge end threshold
To: LTSlw <ltslw@hana.im>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, Mingyou Chen <qby140326@gmail.com>, 
	Chris <chris@miget.com>
Content-Type: text/plain; charset="UTF-8"

Hi LTSlw,

Thanks a lot for the detailed TM2425 ACPI analysis and hardware test
results -- they are very helpful!

1. Skipping the 100% (0x00) pre-reset
-------------------------------------
Comparing TM2424's SSDT25 WMAA implementation for 0x1000/0x02 against
your report, the AML is identical: SET 0x10/2 sets/clears bit 0 of
Q_EC.LONL (0xA4) and writes the percentage directly to Q_EC.HBDA (0xA7).

The pre-reset to 0x00 + msleep(80) in v3 was carried over conservatively
from an earlier userspace acpi_call script in case the EC required a
0 -> 1 edge on LONL bit 0 to latch a new HBDA value.  Your hardware
observation on TM2425 (EC asynchronously latching HBDA -> AFBC within
~250 ms and switching directly between thresholds without resetting to
100%) is a great catch.  I will verify direct threshold transitions
without the 0x00 reset on TM2424 on AC next; assuming TM2424 behaves the
same way, dropping the redundant 0x00 reset and 80 ms sleep in v4 will
be much cleaner and avoid briefly clearing LONL bit 0 on every change.

2. Adding TM2425 support
------------------------
Yes, I would definitely be glad to include TM2425 support (either in v4
when rebasing onto Bozhen Peng's feature-flag patch if that lands first,
or as an immediate follow-up) and would really appreciate your testing!

To make sure the TM2425 quirk bitmask is accurate, could you confirm
whether TM2425 (REDMI Book Pro 16 2026, board TM2425) matches TM2424 on
the rest of WMAA:
- Does 0x0A00/0x05 control the mic-mute LED (and emit a synthetic 0x21
  event after SET)?
- Does 0x0800 handle platform profiles?
- Do legacy functions 0x0900 (GPU mode), 0x0D00 (fan speeds), 0x1200
  (keyboard backlight), 0x1400 (max fan), and 0x1600 (CPU temp) return
  0xE000 (-EOPNOTSUPP)?
- What is the exact DMI_SYS_VENDOR ("XIAOMI") and DMI_BOARD_NAME
  ("TM2425") on your machine?

If you are happy to share the SSDT25/WMAA snippet (or confirm the above
directly), we can wire TM2425 up cleanly and send you a patch to test.

Best regards,
Qianyou Wu
