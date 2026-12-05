Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796478866;
	b=VQcumqPq9tetQcctdf82l956opxLWcS0i5JXzjK7ps5mhqcO6IU46snCCA4HPgqN5ASO
	 dfFxwHQSRpfWsa+7rYNVIaTjfjC53ktnylpGoNRfWRXUZhJcGzl/bEQ8JJUdjx9zYQ+7z
	 joRj1GSozYVEpM4Txm4xIcK5mN8JrCtmkXfztLVy6mqSTt5JZXp6y3SyHRJ/WX6YSHT0t
	 R1EpnkcMDrghm1TXZKVJhAwwrkBHNmYniOHlQsxNhQvbo7b2VeKWCozvgbGgjj2SCXQLS
	 k32NCQrlGQU+IsWtieUDWEzoS3LcZn2DzrzTBBSB0oO/Q5SFXgJGPYuWV5q4iHpCEkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=23rhuCvKuMUJMdcj11nw7GdBV1ocjX7RQ0QUSQx8DyI=;
	b=y5BS1QRm9lIYGQe27TpC1P/4eyjNhy4oPVfoDX7p6uo00Ixymh1SjHP2H8KHF2N779L2
	 s/9dQV/5hJchiiUkpiDOFcHenxVID5wZG/RpxKlzfqFwgdWKNgBqCCoCCys+xY0uE3cYw
	 Aocc3+tfmmqVqVRRxhIWYa/s8XSvK+LLnL3EuBhNcKBWmGuU5wBGigzjn4unqTHWyhJGE
	 SP4jZE8JUuMMX6d99lc6PhLBUpU07EniGDyOb59IPsdHJEBNpQvT6IuL+7A/Kd6ZsczRl
	 w52q5ysx6GV0jzAY4JboCgYUuQoeDajK2wL0o1GDP+c07FQVrEZFJvC015zrU0fAA5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0+JMquV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BD6606A330
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 13:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57BD6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0+JMquV
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b6fc6923f7so2246507b3.3
        for <platform-driver-x86@vger.kernel.org>; Sat, 05 Dec 2026 05:54:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796478864; cv=none;
        d=google.com; s=arc-20260327;
        b=j8hZlKhqST5gSS98ZiRdZ7Vi06kbH8pyHe7cLf9ZCvHAhyZiGSdUS6MxJy2kovtrnr
         SGEHfeBRJRWO5kT9WUSigkCWZ3w6mwUI4F3RKDwVFNoB2rL515zNiqQjLPxoqjoQQD9K
         ZArdP0TL7gPhZfO9IsB95fhQEAk3X2OtkV6XjG1XkRil+fVpsjhQB850NzJHJRJBoSoO
         WhFCNrpY8RgghN6htQ6Nt42R1Ib1g6opETKfaogCuteMuM8raJhaz+rrHpKB2dn2LXdB
         jJFGOPBmQEE0iUEwabvu2vdxSiHAAw8A0vQSpRp/zZO0Xmw6QLmEFIlEf3m32xTIwIWH
         JhUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=23rhuCvKuMUJMdcj11nw7GdBV1ocjX7RQ0QUSQx8DyI=;
        fh=JvGXhnbFriCJsz4+fvnRYnu6DBw4CIMoglUaE20Qj8k=;
        b=ddfLwoF2TiW9JiaDM/fiua/VkDmHND7KV5j5v7zGNDNBocgY7ib41lOuv5PqftTnDi
         mm5nqhcjxAWXGWRW37ffy3IBW26tHL7sUoD61uXqBO/FDoJ0kfZ6Njf+jy/CCEYFiXD6
         tX2EvctlSDPMOuVqXkvc9+31BcGGw6xm+zwVkdDpSL1CyaLqiXvKk1CqjJYCHNccku4Z
         bqSgqNZ3VugmAqymrVmF0y1ELyYAAIk8BbbMA9dnqW61uPu2wp9b8QxpgUj0tezKCu0I
         7ybhQBGXHUzIViKPdH1eodAf7d3Wo9QuQxOz06/lg9S8McCX+fPC6v+BK230lJMe32Zv
         GO2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796478864; x=1797083664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=23rhuCvKuMUJMdcj11nw7GdBV1ocjX7RQ0QUSQx8DyI=;
        b=Z0+JMquVbMx2x0p2iIYdsEH3md2PNnlkIDTeKkSTvW9eRHZZtz/Mdsu8v6ZM7JG3tr
         sdSC8KhX1TIbFl1YW+V9Mje52MiVd/3luLzFsUtQ0NjfI1YB1eNMfkhelqx+lo9PKS8x
         z4kL6+Qgyroph/K9r4AYXPhriGOUobt/Ytk6q1ZpSgrsUTcxkF0suD20qZJYGMjQUCv9
         WzUpifMwnQqyrOaUdZSHbe7L4EsdDOEOSCNJ/ez0Yy2HyDi74xnMNpQwQyR0/sdPtmAL
         NMMQHnr1Ex55vaMVdY6+JmvJz0qvVKTQrzmaSSbdCC/7MaM5Hx/+vhGP5cbn2YdPqZYl
         CMAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796478864; x=1797083664;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=23rhuCvKuMUJMdcj11nw7GdBV1ocjX7RQ0QUSQx8DyI=;
        b=Rp94Yc2TH2ENzPtI3hwijHw7gh+ze4YkugtnFO+O3I1zUYehjop4q3IYOw6oki0Fhb
         pj/wWgzWyFx0aORk+JJfaRLPNw9FXz3S5ab38VO0rXe+OvY7kNPUjgMXTtxak88O5E40
         fpZY7Tcx7pp8szuVGT8/gGyL5ZwGcpPpmEaTkR5pkK2JZV3tQy2PZVfM8ySc1e6bK+qN
         Smc/CBdCSC+aaWuOlv3k97KjGKnJTkFls3qvjC0bnbi0ZK9z9GgXEv8HFhU2tCk1WM7c
         vv6hOhVKYlbfg54lTf45HbJ5VWlKW5Tsq/zwGzVPvoXHFPWA2HlchxjRqWNoDk+vUNTe
         6Btw==
X-Forwarded-Encrypted: i=1; AL+hErGHz6/mqZzFzd/lsLWyh6+7L0lUmh2kU3V6dcAOQWvDOB3fYJT1HcPnmd4eTUrJQ6meJEvL8rTpWXqqQmMId/iXqcVK@vger.kernel.org
X-Gm-Message-State: AB4q+uEwYrD+KsFt1E4Mvi14+x83DTAMTgU9xjfC33DBUEuTwpsFcjj0
	/ukeAQxc+pd/i9ea+llIAS0l+ex8gNRmw24e5U+Vwxu08ldsoSvyFg/NGF0NDsMN0sB1Ioa4xZc
	bLuJ3aLWScVyk8ep6TdWOKxF3w9nsiA==
X-Gm-Gg: AZFdTZfYj/5NA5QUZfViG6NZGmxNyXUKl148wfyZfi+eH3UMBncJxIChHtl3LmpN8jc
	P+oKoOygZ7BiafbYyYGShT58+UTpsWNQXYX+a1dV/9aXVw7Q81YDhJ17n4pdezq4fukiCg9+Rt2
	9YMkHC4pqAO6hgB7paRhRvOWkYY1E5xUIYW2HTxhY+dDCDvXqeTm8TsuRgw87Qqc50QBPF8TDQ4
	ntHSrA9aN0Ng9g32k310MeWzakh/IK9iIlUTUD8aOHJ/Loogx/v/Zyjco7JG06OQduA7YyOfLP6
	7pe5mEy4OWh2q5y3vmUAR6UrWnDEZ4WBqRScMJ2akAdSjmWk6QOpCmZUGJJ3G8TeQwhcTUDM67S
	xaazZZJjnaGL7pwN0H+Rfklc95s1wyxR0+9lgQLerfWbvjB9JPRaDeVG+SFeM/nlevAU9H6wDOP
	4dhe9SmcsQuR72eEP2qIwn85oueSISbadSI51ODajmYsowenzVVpjSDldwwHegdTU8UPIZB2niQ
	Wlv8WQyW/lCb9BJkr2HEepkf6t6d6oouenEKFT/hw==
X-Received: by 2002:a05:690e:1919:b0:679:c0f6:2c59 with SMTP id
 956f58d0204a3-67f72427e92mr2553637d50.79.1796478864271; Sat, 05 Dec 2026
 05:54:24 -0800 (PST)
Received: from 281898902764 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 05:54:22 -0800
Received: from 281898902764 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 05:37:57 -0800
From: Daniel Betz <dnlbtz@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 05:54:22 -0800
X-Gm-Features: Aa3M54oqQ2-oeiIJSX3K8jBrDMyr-bS4dk8XomVSajLVRiYppUY7JJhhlZ6-iJo
Message-ID: <CAH5ZuK96PB4dwHxHLKGA8xxL9tT_0Jr3=LuVfjWpVXK+Y_gV2Q@mail.gmail.com>
Subject: [PATCH] platform/x86/intel/pmc: Fix the register map on 100 and 200
 series PCHs
To: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, Xi Pardee <xi.pardee@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

spt_core_init() tells Kaby Lake from Coffee Lake, which has the same
CPU model but a Cannon Lake PCH, by looking for the Sunrise Point PMC.
It looks only for the Sunrise Point-LP PMC (0x9d21), so systems with a
Sunrise Point-H PCH (PMC 0xa121, the 100 series and C230 chipsets) or
a Union Point PCH (PMC 0xa2a1, the 200 series chipsets, which the
Z370, H310C and B365 boards also use with Coffee Lake CPUs) get the
Cannon Lake register map. The Sunrise Point PMC reads all-ones at the
Cannon Lake offsets: pch_ip_power_gating_status shows every IP as
"Off", ltr_show shows 0xffffffff for every IP, and
slp_s0_residency_usec shows all-ones times the counter step. On
suspend the driver writes its LTR ignore mask to 0x1b0c, which this
PMC does not decode, and not to LTR_IGNORE at 0x30c.

Add both PMCs to the IDs that select the Sunrise Point map. The 200
series datasheet (335193-006) lists the same PMC memory mapped
registers as the 100 series one (332691-003EN), with the same offsets
and defaults, and the same fields in PM_CFG, MTPMC, SLP_S0_RES,
CIR31C, PPFEAR0 and PPFEAR1. Neither documents the LTR registers. The
Cannon Lake PCHs of the other Coffee Lake systems carry other PMC IDs,
so they keep the Cannon Lake map.

Tested on a MacBookPro14,3 (Kaby Lake-H, 100 series PCH, PMC 0xa121):
with the patch, pch_ip_power_gating_status, ltr_show and
slp_s0_residency_usec show what the PWRMBASE registers hold when read
through /dev/mem; ltr_ignore and ltr_restore set and clear the IP's
bit in LTR_IGNORE at 0x30c; after a hibernation LTR_IGNORE reads as
before it. Not tested on a Union Point system.

Fixes: 661405bd817b ("platform/x86: intel_pmc_core: Special case for
Coffeelake")
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
 drivers/platform/x86/intel/pmc/core.h | 4 +++-
 drivers/platform/x86/intel/pmc/spt.c  | 5 ++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/intel/pmc/core.h
b/drivers/platform/x86/intel/pmc/core.h
index e55164e58..2981d1491 100644
--- a/drivers/platform/x86/intel/pmc/core.h
+++ b/drivers/platform/x86/intel/pmc/core.h
@@ -34,8 +34,10 @@ DEFINE_FREE(pmc_acpi_free, void *, if (_T) ACPI_FREE(_T))
 #define LPM_REG_COUNT		28
 #define LPM_MODE_OFFSET		1

-/* Sunrise Point Power Management Controller PCI Device ID */
+/* Sunrise Point and Union Point Power Management Controller PCI Device IDs */
 #define SPT_PMC_PCI_DEVICE_ID			0x9d21
+#define SPT_H_PMC_PCI_DEVICE_ID			0xa121
+#define UPT_PMC_PCI_DEVICE_ID			0xa2a1
 #define SPT_PMC_BASE_ADDR_OFFSET		0x48
 #define SPT_PMC_SLP_S0_RES_COUNTER_OFFSET	0x13c
 #define SPT_PMC_PM_CFG_OFFSET			0x18
diff --git a/drivers/platform/x86/intel/pmc/spt.c
b/drivers/platform/x86/intel/pmc/spt.c
index b50534aa2..feeaa99f7 100644
--- a/drivers/platform/x86/intel/pmc/spt.c
+++ b/drivers/platform/x86/intel/pmc/spt.c
@@ -138,6 +138,8 @@ static const struct pmc_reg_map spt_reg_map = {

 static const struct pci_device_id spt_pmc_pci_id[] = {
 	{ PCI_VDEVICE(INTEL, SPT_PMC_PCI_DEVICE_ID) },
+	{ PCI_VDEVICE(INTEL, SPT_H_PMC_PCI_DEVICE_ID) },
+	{ PCI_VDEVICE(INTEL, UPT_PMC_PCI_DEVICE_ID) },
 	{ }
 };

@@ -146,7 +148,8 @@ static int spt_core_init(struct pmc_dev *pmcdev,
struct pmc_dev_info *pmc_dev_in
 	/*
 	 * Coffee Lake has CPU ID of Kaby Lake and Cannon Lake PCH. So here
 	 * Sunrisepoint PCH regmap can't be used. Use Cannon Lake PCH regmap
-	 * in this case.
+	 * in this case. Union Point PCHs, also used with Coffee Lake, have
+	 * the Sunrise Point regmap.
 	 */
 	if (!pci_dev_present(spt_pmc_pci_id))
 		return generic_core_init(pmcdev, &cnp_pmc_dev);
-- 
2.43.0
