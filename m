Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798729778;
	b=Um3t4WyiSXSEwbKgtXjU8WQp1XIbq+u8rMNoj8hgNUiKJ7mYxAHfWuRlZVgnOG2Iylp5
	 XEPpaxuuExXCu4asJO1KEhLLPGFsObTNRKORTZU0NMbD8PjuHqXyv+ayJ8F05bw15r6YT
	 upJNKQmLcPg5EpFtaJy61GhYNqLpYKGDVoTivLclKhuBOpuISq6ym8TtFalZmI2NhpaH/
	 mjKlM2SRo1+W2HRUUT77yvEPXyZpLxg08SbcnDvx4R1BpWSlnBalafjInTRx3czOuPfht
	 UCphrkqGGeU6UeiWT7BxI+2QKdLcO3FwZRZBPv/VDWLIklL7qxCzU9GyxodSuY79mFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=g8K1UFxKHmaBGvPHINFdLimPP+YbgkBOBdqCsHntgmE=;
	b=2gFB3GWpTDorZxG9CZa2vkKftW0y4A8UzkwGviGTLFSqvhEyKePGobP9PIRFGCOTPqCR
	 lGCmIXJISy1T4198w9hf62DLpmfMnGS2XU3j0ekbaNf74y79EfI0PSWzqhx1ilxR54qpu
	 2JwSazGbNgw5gMCviu98wCdO/zH13eA4DF+YghstSGoujEg7R+/1M2mKVU8yGhuo5rna7
	 eMcPcxvuoKh7nv79zkb4q1rtiE+DBXQywbkgFfXi2UpJRBbj/y/bz5BlHCGteBEDd/jf2
	 9WhxqCm1O9z32paytjlpThMpj92p7YT+mce2+2qjKEm1f01tK7q4cZwVEtzJRvxl2ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJ8QOxSb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B70606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 15:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJ8QOxSb
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8654be80da9so6165718a34.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 07:09:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798729776; cv=none;
        d=google.com; s=arc-20260327;
        b=dUWcZ7Npf90TRqbJ1JVfLgsSMykR4SUG3JmO4p3u9CSpHJz33DWM//nyxEqKTzy7dk
         EMEo0DWayGDXogrMFvkPUJwMBpeqwMZRhLeCog5Vkq1thlLYzoFSfhNnugMX+rXWIl5L
         KZBftGsM9YllgrDfLTG8a1fhzk8cikdxCn4bBY5WiiZBDCA9AxEakLjAfHRqJB9S2rz+
         FP/6hcXU5FBoLbIMQifurmqmIeCr1J7zfwKcVxeEmbonqNjwgbTCAinXGg9nnvjkqQ7y
         Ex0eJAPFIsXwetU4lInFba8Wv1sa42Z0WPa0ZOWfImanIfGMj6wcIbYADut/Fz1MP1v2
         6qaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=g8K1UFxKHmaBGvPHINFdLimPP+YbgkBOBdqCsHntgmE=;
        fh=1G9COLqa2xNCYziEc8pANcVXm/KBbbK8QWHjlPQRebs=;
        b=BTDBsLoKLW5bxxf3e5MYx40oRvuw4S+D4ac9o04ouMLHyWNq6VpinuYcXxHffXZFq4
         J0gI/F6/nv0U0Yz7l+KPWQdvGJD7HBgdD3XFAgnVbokHXyP2s6TF50DvNLt7XRjBwUm0
         WNEIwM00+hK0vNrxN6OQCtOn/QuFdw1cN8yDSiaxFOUZkWEHGSioxrNla2qszyNCQg5s
         qnqEvJ+9VdtZe2sZ62XOQhbifrN85+aaPyyOLuokFKmKY7YgYUZIMS1vAbzpcwyBxbZl
         eXKqGoMlVOpOsWdXykQF5hrZt/savbjWN6psOJ1cQ8VPKYqVYNSbghjJmdAngfrdcXml
         JA2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798729776; x=1799334576; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g8K1UFxKHmaBGvPHINFdLimPP+YbgkBOBdqCsHntgmE=;
        b=xJ8QOxSb8rJO4fwF94LOYA0k+A5Z5mVu0QGGZFXwceMppWmWlSOo7+6hQtZw7Yguey
         7HgL4aXHAfm8rnb6ROEItScO9790G4zqCwqyzOiWOBWa/hdM+1vwqokxojRUM9hKAvtS
         AFpbaNMqPKrmkTncZgfBLywpe0iHH5/ruFtfM/D6WSfMOjbrZqQeANMVRQs8UaKzNfVg
         iAQBG/LRwCjrQkS81n5tcSspEEkBZNNKAFOe1EnrpzbJwpX+rnYji7QHF/gpOwfO7NY4
         Mi1qUXOsNRmtxSDBlwGOwAiu1ZHgdH79DdnmG85M9BJgTlKKKPo+Yfi6EBqmg3YAH1Fh
         wWHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729776; x=1799334576;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g8K1UFxKHmaBGvPHINFdLimPP+YbgkBOBdqCsHntgmE=;
        b=r2IVEaZgKQaO6cHmLZIWhav4q8qzIf/WPAYP2HzZFC+GiMzE/dSvdrSSa8bncXL0/1
         9nUlwDs4nyU+jljnWIN+QHigM46m0TK6Qnj6V9anzZiXhJVokWdGS4XS6VsFRLqmhBSM
         Paq9HpFW4Y1HjYbNJrfHjXuV4QkxNWGRDnO8Z6klPQO6aRLqXPdzNZsXqcgBTFH1wv3f
         S+7UwZYtZJDS3Q08M2KiNdxUbdjULoTI1+oxuGy4rIckCWvqN3orQX3vePNgCIhjh/Jy
         EGhlM626moQHKEjhG01Ah51Vb5pApU4Gv1SAfJ8Zx2RpqyyOyQn1dpwCyGfUAn9j9y2e
         eAqQ==
X-Forwarded-Encrypted: i=1; AL+hErEpuEvxA44QhYfKUjnubeupQj2XZCVP15qTIACqi1ZMkVGUKSt9LOZB/DlxP8GmqmxZwRxfr3+SoftAAV9Sf4cr8MJG@vger.kernel.org
X-Gm-Message-State: AB4q+uHX4VYnN47YibrDGDcjbwicNVeqW/6+nDtFs4bmh7yDv89MaVo7
	anK70F7ClYRj8bYGfqtFjn7/7qu+A11TJNxstoHFoiuELzx4/6rN22uHSgrx5BeAJc8MWxL+Lk6
	hx2QMft2EHUdT0L3n6cdT4fkpmJzRiy8=
X-Gm-Gg: AZFdTZcPxI/pk1S/NJkMsdi7mjbBOzpYF4mUa07zE+F0QP7VC561l8N3/hK4zPzO4WR
	EJ7/Q1KtF6Yl3TTAREfGezrSetUlFppWC1v5BgwtWdiUhnq5fRh38e2M8qehmsQ7KTcd6q8ISaa
	SI12HDbuHd/KfzsbO9ZsIzCLn1PH2XfxTy/QaeJKWuxQuInGC7u3L+gdG3ed4xyFYJMcOSB//5e
	LZFLReS5hAZjGuf+jK8AOaWd7BQdVYnWTf8Xe/YSjLJ0JTh+C7UPRV0hK4qZhDDsJg8jqcbApjC
	ALKfbQYsSecQGzs0xffloswTi9JprEj1ZZHJemKU/q6nVmxImNIh6XX0GZDmeLiezq5MaoDeobE
	CUUUL79fqEurnEP86Wisg0oI7QcIVYnHPyMy5tAhwVHGndJR56HVXhG6M22Q=
X-Received: by 2002:a05:6808:3186:b0:599:8778:6c6e with SMTP id
 5614622812f47-59987787ddemr1457582b6e.61.1798729775988; Thu, 31 Dec 2026
 07:09:35 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 07:09:35 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 15:09:12 +0000
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiatao Shen <qq2524715857@gmail.com>
Date: Thu, 31 Dec 2026 07:09:35 -0800
X-Gm-Features: Aa3M54ov6mAjEaFI5RTvkPnrmC3-GgYvhTjdiylrvEAbDJNSxs9ti45qVmuUmZo
Message-ID: <CABSrMeiweC7cX2zBoQTMnchR1yZvOKByoin8+s_fvLtRwGND2A@mail.gmail.com>
Subject: [RFC PATCH 0/2] platform/x86: bitland-mifs-wmi: probe optional
 features and fix TM2107 profile control
To: qby140326@gmail.com, ilya.gladyshev@linux.dev, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com
Cc: matias.civadda2342001@gmail.com, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mingyou, Ilya, Hans, Ilpo, and Matias,

While testing current mainline drivers/platform/x86/bitland-mifs-wmi.c
(at commit 82fcec964621, including da028623c2a7 "platform/x86:
bitland-mifs-wmi: Fix TM2107 profile handling") on a TIMI Redmi Book Pro
14 2022 (AMD Ryzen 7 6800H, board TM2107, latest official BIOS
RMARB4B0P1111 dated 02/27/2024), I found two separate issues:

1. Optional WMI features are exposed unconditionally even when absent
   from firmware (and control sysfs attributes are also exposed on the
   WMI event device 46C93E13-EE9B-4262-8488-563BCA757FEF).
   On RMARB4B0P1111, OemWMISmmCallback.efi only dispatches 0x0800..0x0C00;
   hwmon (0x0D00/0x1600), kbd_backlight (0x1200), kb_mode (0x1000),
   fan_boost (0x1400), and gpu_mode (0x0900 -> EFI_UNSUPPORTED) all fail
   with -EIO or -EOPNOTSUPP. Patch 1/2 probes all six features before
   registering/exposing them and hides control attributes on the event
   WMI device.

2. On RMARB4B0P1111, WMI 0x0800 (WMI_FN_SYSTEM_PER_MODE) does not change
   runtime thermal/power limits and writes UEFI Setup NVRAM on every
   toggle. Disassembly of OemWMISmmCallback.efi + OemODMSmmServiceDriver.efi
   confirms 0xFB00/0x0800 writes offset 0x24F of the Setup NVRAM variable,
   invokes OemOdmSmmService[+0x60] (stubbed to return EFI_UNSUPPORTED),
   ignores the status, and unconditionally returns 0x8000. Meanwhile,
   DSDT + SSDT7 (XMCC2107) implement real runtime thermal profile control
   (15W / 35W / 48W-65W) via EC RAM 0x7E (STNM) + EC0.HPTC(mode), which
   Fn+K (_Q24 -> EV20(0x16)) uses. Patch 2/2 adds a dedicated AMD TM2107
   DMI entry (guarded by RMARB4B0P BIOS prefix + FUNR/HPTC presence +
   FUNR == ec_read(0x7e) consistency check) above the existing TM2107
   entry, leaving non-RMARB4B0P variants untouched.

@Matias: Could you check whether switching profiles under da028623c2a7
actually changes live APU power limits (or EC[0x7E]) on your TM2107, and
which BIOS version your unit runs?

@Maintainers: Feedback on Patch 2/2 (and whether full acpidump tables
would be helpful) is very welcome. Patch 1/2 is completely independent
and can be applied on its own.

Jiatao Shen (2):
  platform/x86: bitland-mifs-wmi: probe optional WMI features before
    exposing them
  platform/x86: bitland-mifs-wmi: use EC/ACPI thermal profile backend on
    TM2107

 drivers/platform/x86/bitland-mifs-wmi.c | 299 ++++++++++++++++++++----
 1 file changed, 251 insertions(+), 48 deletions(-)

-- 
2.56.1.windows.1
