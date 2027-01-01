Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788430;
	b=r+n4PRVPNlFyjhOXwR3vULAmzi5glhTLLZ92Zgo2oYIQE3fz/4LrHMY7TZ+ww1L6az48
	 GbjrRve7hqA5EU1xdCXjJinlI8xIcdh6erzvWwFEKao6PUcDcVIWh4nDRohTZEFHj/L7B
	 Etz0a0LM8Fi4ypm5sulb0JsahtXI6AFgriHsnBwy3yvEI/IRNSZeo35ee6OY/W383seZD
	 3ARtXvNgCxemDMY2lTKFka4iBLbix9JQLMWVe8ZA4eGEeHzqe97uPFcCf7LFQYFzqxDrA
	 wuTpXjjPA5pUPYY/aovvhfTe/qCmvvsW04TAzVAVJxIlVfy8LqqJ3ookCxrZDpTqoLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Subject:Date:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=afiB77vweeV+rWtthInDUpPY4DxB+5RR5S0IE26za1k=;
	b=YqI7aNDZosVEIlrCDQJ3m/dJxG7Y7K75iHltR/5lgfNhF/hY98QG21mJs4BH1JdfLDJP
	 P3uF2l+AJrQlvyzWWE6nPwa6HZCu6Rma0ZtpOXrglMsuV9uPmSdfqHVxPygcoW2stUYJy
	 F+pZ7MUTJHbmOvnH2yNnQBJEiqX4k5qPy5obYHDAAHljGTpHU3PAXOlzWu710z8ky8C6S
	 MklSGU9mQoc9LDB+WADJR6ryJ/TBowagZU7BVrpTYkbrAldUmSAA+MSBaWftOT6cP3Ww4
	 oZMYn3I/PGV6w6Zr2v9pzcr3zk4LuMCBxawcarufL200tCWsktlccsNUiYdX7pTTxBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDztS7gM;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CEE606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 07:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08CEE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDztS7gM
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3c3a4fd22deso66544451fa.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 23:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788428; x=1799393228; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:date:subject:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afiB77vweeV+rWtthInDUpPY4DxB+5RR5S0IE26za1k=;
        b=HDztS7gMeaVxnA1LifveHPJJ0t6x+QuySWCyC/L6H/r4H7b7S+gh9uGkoxDt9EZ/oj
         vQ0n4aeH0Erk54KcU+zorUov5x0FmvazEqB22OixeWCXFI/mOXNhgXsdZ+wlYAXuzrFm
         P1wNOrdJ8xHgKF+hQt/6IOYlfEnOiyqMz7UL6O2fLfZfQk/7FNjfRjfmgLvEfwQY6Cqj
         FcTodx2+r6LwCWjipwrrVCgAxskbr1rCaxh0a7o4iEGGjStt5UhnNEClBEHWV2wrlU2D
         iW8ixGzIs3RdBDGTj0+LfktILk7VsgX6hiEAuWXEk8I63s1IABFzJO18EPfNQI3nDlo/
         jy3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788428; x=1799393228;
        h=mime-version:content-transfer-encoding:content-type:date:subject:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afiB77vweeV+rWtthInDUpPY4DxB+5RR5S0IE26za1k=;
        b=TTsK0U/22Y9jieLzD4hsLtOdigGoRzfZTI7JtvbkXffQ5tGq+77ua9dA271mtjrk6Y
         Nv1gnD6LCjOGvvNkKX0KURkUeiw/YOBgtWcNtgsZ3EL0KJRQ5GNa5RAOjzubWL6hGyFZ
         sYljxpk61+pOFvPWT6IDDFysjD5E6agzzK+Cg80nvjhVrA6vgBCx9z7VsjGhdsOB3+MV
         fYy4hVpWZNgSLF3Oij3L6ZkiiJzW+b60ej+h505sopdhX88BB9bUNzY9G8blJI4T0EaZ
         /4jHFft7/q7lMVtZ4ku1CDtjdAgYkzIKM3dikKL7Y0xh36nQxf/molLeAMKw/hBNTv2H
         bP+Q==
X-Forwarded-Encrypted: i=1; AL+hErFDEufLxb2y5ruOeUQvTzUw6maqHm1vlJpZsVwSDsilv7kEocXkXBNtHxqcJUT7d5cHI7rOwAea9q7Y/OEGYdDLWBns@vger.kernel.org
X-Gm-Message-State: AB4q+uEToELYQvuQtk7kbr0gM5tiVJywba7khzg9JMTeh+TZlD+7aXjB
	9bJQjLwrmT/JfZpQgjurTqEpjRqtR/YvEhQqxeaMvCVfJTSphxLe73OF9amYllXw
X-Gm-Gg: AZFdTZerutKw6oUXJgNIHrqq6ClhkwdB4ukV7kR2577O5U4ebkFrxLUiUoF/dWxpTgM
	C7KYXNnU5IoUJeLsC/kVmo3joTPGP95Q9UNzOeZZbGdpeEtQ7J9ozlut46vjdx+JhQk5tvuOT7D
	fpR7a/UFDetaInJ1ROth7rP4W/y33xDU+btylaHRb3Pw9MsauMzgzUngX/2WiEtTOhRA04Azj9X
	5JBrma3QZm76+XH4XuSUwWsybW9yWHR6IzJjYyzeQGllZ7e8UgS7G1sc+mWkpUfosVPp9RuPlMv
	N/s2DheZI4IX8tvuaXS1rlw6qYSjHteWbvhNfwIQnX7M1lvAVTXr3Vs/YmKECpjm/35zj9rAaqa
	vevCfbc8+Mkk3w6AXLKEJ3F2ZMEb5Zo0QLl6/BGwQx10JPXLRaFO36/sYMCRNnQ96zJx4d91TZt
	TwG0prSDk8hwzoCDgbntGU7JXN1YIIF/tiMgBr+AQzn51/QAmKpeHHMmTxxYhNGt0eBXSdEEU+g
	g3wHSX9eNqpepJ8mFjOc7/rzRPMA+qWsO15FdsHArVx9C/Gyq8lCa4uOu+IoNYhKoP5CZY+b5sM
	dRrswRLEpfgTN8olv9wfYwZwhnMSzeuQcZPfxLHy5+a6wYcQHYAxy9iRGCwzujZwBdroymAZ
X-Received: by 2002:a05:651c:508:b0:3c6:414c:a545 with SMTP id 38308e7fff4ca-3c6414cb32amr52352001fa.2.1798788427883;
        Thu, 31 Dec 2026 23:27:07 -0800 (PST)
Received: from furude-honor-fmixx.local ([178.204.38.172])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bfc3b6cfaasm78739511fa.3.2026.12.31.23.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:27:07 -0800 (PST)
Message-ID: <6b37554b.1fcfb6c3.34e928.fcd5@mx.google.com>
From: Ruzal Daminov <daminovruzal7@gmail.com>
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Cc: Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86/amd/pmc: Add s2idle quirk for HONOR FMI-XX
Date: Fri, 01 Jan 2027 10:27:06 +0300
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The HONOR FMI-XX (M1030, Ryzen 7 8845HS, KIOXIA BG5, BIOS 1.09) spends
about 11 seconds in the noirq resume phase on deep s2idle resumes in
testing when AMD IOMMU translation is enabled.

During the NVMe D3cold->D0 transition, the ACPI power resource
\_SB.PCI0.GPP1.P0NV._ON checks the EC MSFG bit at 0xfe0b037e. Firmware
sets this bit while suspended, so _ON calls RPCF and UPWD; UPWD writes
0xE3 to I/O port 0xB0. A kprobe trace shows the same task resumes
10.832 seconds later, and every slow resume logs an NVMe IO_PAGE_FAULT
at 0x58edc000 in a firmware-reserved region. This is consistent with
the firmware SMI handler issuing DMA to that address while the default
translated IOMMU domain rejects it and the handler waits for a timeout.
The power-resource transition serializes concurrent PCI resume callbacks,
including xhci and thunderbolt, for the duration.

Clear the MSFG bit in the existing AMD PMC s2idle restore quirk before
the D0 transition, so P0NV._ON skips the RPCF/UPWD SMI path. This
mirrors the Lenovo FCH_PM_SCRATCH s2idle quirk and keeps IOMMU
translation enabled instead of forcing passthrough or disabling D3cold.

Tested on one HONOR FMI-XX (M1030, BIOS 1.09) with mainline
v7.4-22618-g98540d5e5c12, using the same source and config for
unpatched and patched kernels and five valid 8-second rtcwake s2idle
cycles each:
- unpatched: noirq resume median 10967 ms (worst 11465 ms), total
  resume median 12533 ms (worst 13029 ms), one IO_PAGE_FAULT at
  0x58edc000 per cycle;
- patched: noirq resume median 160 ms (worst 161 ms), total resume
  median 1716 ms (worst 1720 ms), no IO_PAGE_FAULT and no new errors in
  the captured per-cycle dmesg;
- iommu.passthrough=3D1 on the unpatched kernel (two cycles): noirq
  resume median 157 ms, total resume median 1719 ms, no IO_PAGE_FAULT.
The patched kernel logs "Using s2idle quirk to avoid HONOR FMI-XX
platform firmware bug" at boot. Only s2idle on one unit with BIOS 1.09
and short 8-second cycles was tested; S3, long-duration suspends/soak,
other SKUs and other BIOS revisions were not tested.

Assisted-by: DeepSeek:deepseek-v4.1-flash-1214
Signed-off-by: Ruzal Daminov <daminovruzal7@gmail.com>
---
Scope and testing notes:

This adds a DMI-scoped quirk to the existing AMD PMC s2idle restore
quirk framework for a firmware bug on HONOR FMI-XX. It clears bit 0 of
the EC MSFG register at 0xfe0b037e in restore_early before
dpm_resume_noirq evaluates P0NV._ON. It does not disable the IOMMU,
change the default IOMMU domain, or disable NVMe D3cold; it only avoids
the platform firmware SMI path that times out under IOMMU translation.
The same quirk mechanism is already used for the Lenovo FCH_PM_SCRATCH
flag, and amd_pmc_skip_nvme_smi_handler() already documents this class
of NVMe SMI resume delay.

The unpatched/patched comparison used the same mainline source tree and
config (kernelrelease 7.4.0-s2idle-test+), with five valid rtcwake -m mem
-s 8 s2idle cycles per kernel, measured from kernel dmesg timestamps and
embedded PM durations. The iommu.passthrough=3D1 check on the unpatched
kernel was a two-cycle causal confirmation, not a proposed workaround.
The patched kernel reached deep s2idle on all five cycles, kept the NVMe
device in D0 with no IO_PAGE_FAULT, and had no new error lines in the
captured per-cycle dmesg. Pre-existing boot-time ACPI BIOS errors and
ath11k regulatory warnings remain in the boot log. btrfs device stats
showed zero I/O/corruption errors and a 64 MiB raw read from
/dev/nvme0n1 succeeded.

Not verified: other BIOS versions, other FMI-XX revisions, S3 suspend,
long-duration suspends or soak testing, or patched-kernel testing on the
stock 7.3.11-2-omarchy kernel. Only one FMI-XX unit with BIOS 1.09 and
short 8-second rtcwake cycles was tested. No Fixes tag is included
because this is a new platform quirk for a firmware bug rather than a
regression introduced by a kernel commit.

diff --git a/drivers/platform/x86/amd/pmc/pmc-quirks.c b/drivers/platform/x86=
/amd/pmc/pmc-quirks.c
index 26a9388319af..f9173e83f4df 100644
--- a/drivers/platform/x86/amd/pmc/pmc-quirks.c
+++ b/drivers/platform/x86/amd/pmc/pmc-quirks.c
@@ -25,6 +25,11 @@ static struct quirk_entry quirk_s2idle_bug =3D {
 	.s2idle_bug_mmio =3D FCH_PM_BASE + FCH_PM_SCRATCH,
 };
=20
+/* HONOR FMI-XX EC MSFG (Modern Standby Flag) register */
+static struct quirk_entry quirk_s2idle_bug_msfg =3D {
+	.s2idle_bug_mmio =3D 0xfe0b037e,
+};
+
 static struct quirk_entry quirk_spurious_8042 =3D {
 	.spurious_8042 =3D true,
 };
@@ -420,6 +425,14 @@ static const struct dmi_system_id fwbug_list[] =3D {
 			DMI_MATCH(DMI_PRODUCT_NAME, "16U70Q"),
 		}
 	},
+	{
+		.ident =3D "HONOR FMI-XX",
+		.driver_data =3D &quirk_s2idle_bug_msfg,
+		.matches =3D {
+			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "FMI-XX"),
+		}
+	},
 	{}
 };
=20
