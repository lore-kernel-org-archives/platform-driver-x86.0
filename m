Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796504828;
	b=cqc3yNGCJz255WpCVw6UYOL9E+uLiJHQOn82EH+nsMhCKd18Scp1H58FTsUM2tV/e+/1
	 mQQUEkhLBmA3NqVTgHFqA0imromeOGpUy55S+PJmJmvgVE2NvQma90bCLJ1bdWxvJui1i
	 ln6reM4F3h/4HvGemkcoVA3Xymq3ZlqF+L3Ip/i60LZjszfF2q+agWHy9x8i/DLPxL5Cz
	 HNd0+iPhOpoAt6S2ie54OBsXiiNNLuQOLLHlraxGzN0majH1BsQ9sroC5R6CxOge7UN9i
	 YTmeoUVznFChOq4x7uvBT5LN54ymnyf2+fbOUjdehCZqReH44fuVmadAS5V17s01XnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796504828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=576/mJb/5Y0OY1ZxLUQcIaiY8PLP2P6odQknw/gRb80=;
	b=3JL03SOeun/HlPD4WBWw5Wher8RN8icOUWW+E0640QLKU8jtERRVEm1kixfikhTnL93d
	 6/JdJ6zhdi8Ft31Hc/dGgK/BYRbt/WL4dTZNfo+1i6nIXG9m5S7bc+je3sGsWLQixoLfT
	 IWA3d/TexYwrn/HIIwn2MqMg9qOORYCSTrqtp6AVK5jQ9fB1Jp8gTkcpBV+5SVf9enImZ
	 jVcqf6zTvfUmhE/sdExHxy5uM5nRw0dibTKnlrN2CmRzQJhGfLhaqPNdV0ac/LiKbfrhr
	 HNO83gwFVEOqA+FS7CA2BOR21rz/omPwwKlUsd/a0VLPaaUc8aYZV475ExsZPXtjHWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lkUFZyJ3;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897A9606A31F
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 21:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lkUFZyJ3
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c524b13b820so38362466b.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 05 Dec 2026 13:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796504827; x=1797109627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=576/mJb/5Y0OY1ZxLUQcIaiY8PLP2P6odQknw/gRb80=;
        b=lkUFZyJ3GoMIpYR/0RO+G8lnBgQdChKP9V2QwHHm8sIQ1xNuTBy91px20o2WA49wpR
         bzxtBKrTjESlZ5cwFvRR1Big1E8LBuTg2Iur7CybTjkT85P8FMbxvu1S+dqLleMVd+KC
         w6uE0mW4E4pfaQyLsFUHr2r+57bEDOn6Gz1ca1uielFR34ZzffNUHDVSkOyMewGrjTRf
         HgUaOQ7t3hP9hyXRRzlD1zjytiUI8yCrbqDVmKv23qRaxBB0UT5QWWOO18XZjD0okctU
         cgrodQ4ApTyIDDH7s4kB0hxQ5FCchtBwBRa0EBi3RvNdsxi8MAmQ0n2krfsKSin8ueC3
         CLJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796504827; x=1797109627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=576/mJb/5Y0OY1ZxLUQcIaiY8PLP2P6odQknw/gRb80=;
        b=USr6plwVNnJNFmmXZnE8Ctu1/HKA8ieE31pE2SUmxizsROEVIqf4dx8+SGRuPDT9Um
         wovBRJGsDS+OLWBxQevFdNIZsu9jdVJ2gRzKDvbQJJoPOaFbBxNkRjBBq7P05yZleLih
         gqgliaTcXr5OC0udk0GnA9bHpXqwoi10qvo3P/E+A4T57NbNUwfBgj1qgmnEloHPhCiA
         rGPh/etjWX6B8t3bdNXNh0eN87D49eopeML1ZJjVsTlrHdBeOYiD6Bsz152ZBvw2iHvY
         CpX/j91moX8pFcUGao3N8Aws1FAndm7UiB4EYciyxXhBsDZkbj7MH5U2AoOL44Gv3PkJ
         Yufw==
X-Forwarded-Encrypted: i=1; AL+hErFjcMXqZ2/fHC+1paUOX0NJplWjB1S1SkSJ5uRX7+h/zT8J/PXqbyxqPn9ed/4yRb154KF3vPEdWNZkdz5uhzfpb+t+@vger.kernel.org
X-Gm-Message-State: APuU4Z+CAM9W9P5GufDs3NCL7Bq5Enp4JstX+lk+K5VNsDFdqjYgdF36
	IC+sYhmnhEPDpS5mYSF06NB2vE9G9QLPkgdRYMAsNZ+vhctQx44PE6Dc
X-Gm-Gg: AZFdTZdaLzRQX6OybB9Py28D1vYk+wWg+kkoJI6nVpRQaY3BciH0514RM2eIYvYbIww
	RveRyWnACa9JuNqhwwgGl1Q5TlywMXyNJhEo5Gi08CMkwgMbv6leksFndUBZptmU9V9t3ekEmsx
	AVFkWyWoDpbdM01kqayJA6iI+FcTED8KRSHWD7tF/lnWDPTNdYppWIek8/2dbebW3za2Icz5FKK
	2hnKSl8SGJyiLTO/l6mOHqhxnSYkF8hAqOvzg0HFhSTeMxM5hXB15Uwcymhn7liJO35P+1N/Zkd
	99J2pThJB2425Q3WRgCYd8gTQIRNOixfPQ45EX2zuIgs7fUoLFdG/RBt9IOWTYlyTO8O9v+ELas
	/S+zPd8DlMAXjJYsWTC0pci9pjQb7EPFpuAhwp4cPpvONH/Ufe8eNUy/UL3rNlPuBLUb/UHYga8
	PbGx+WbsZKZa7UkeeE0iGVc4jeIiFd7U02yXvKDo2+V17g7U/K/U0HToXkjpQ1hduZkerhA8vjC
	fa8XFOCeRz+0l1m5OGnU47qgKy1RqBzu2OYjrbRL4Q7usMCPFQkZjc342v2xYLGKtzpOyxPrpFF
	sUd1cDcmAL4EuOtfKUDMLVLv9NDuXx/uN6bzGUCBaV/wcn9mdTMUy9+FMXk0O+fRTj1p6SxhXXW
	VA0slm/R9h6QIrKg6eJAvr+eogL7I5OCVAQK0
X-Received: by 2002:a17:906:a452:b0:c51:3b84:6fb8 with SMTP id a640c23a62f3a-c52a41bff67mr239532766b.4.1796504826873;
        Sat, 05 Dec 2026 13:07:06 -0800 (PST)
Received: from kekw.tail0edbdb.ts.net (c-78-82-86-71.bbcust.telenor.se. [78.82.86.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c553fd43c8dsm65249366b.62.2026.12.05.13.07.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:07:06 -0800 (PST)
Sender: Gustaf Bergqvist <gustaf.bergqvist94@gmail.com>
From: Gustaf Bergqvist <gurra.bergqvist@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>
Cc: Armandas Kvietkus <armundunelis@gmail.com>,
	Gustaf Bergqvist <gurra.bergqvist@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] platform/asus: asus-armoury: Don't warn about power limits without tunables
Date: Sat,  5 Dec 2026 22:06:54 +0100
Message-ID: <20261205210655.231747-2-gurra.bergqvist@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205210655.231747-1-gurra.bergqvist@gmail.com>
References: <20261205210655.231747-1-gurra.bergqvist@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

init_rog_tunables() prints "No matching power limits found for this
system" whenever the machine has no entry in the power_limits DMI table.
The warning exists to point owners of ROG/TUF models at the missing table
entry, which is why the ppt_* and nv_* attributes lack min/max limits.

The driver also loads on ASUS laptops whose firmware supports none of
these tunables, such as the Vivobook S 14 M5406WA. On those machines a
table entry would change nothing, because every attribute gated by
__ASUS_POWER_TUNABLE_GROUP_VISIBLE() also requires the firmware to report
the WMI device ID as present. The warning is still printed on every boot.
Users take it as a fault and file reports asking for their model to be
added.

Before warning, query the firmware for the device IDs behind those
attributes. Keep the warning if any of them is present, since that is the
case where a table entry helps. Otherwise log only at debug level.

Systems with a table entry, and systems whose firmware exposes at least
one tunable, behave exactly as before. The extra cost is at most nine
DSTS WMI calls at probe time, and only on systems without a table entry.

An earlier attempt to lower the warning to pr_debug()/pr_info() for all
systems was objected to because the warning helps users with missing
sliders [1]. This change keeps it for exactly those users.

[1] https://lore.kernel.org/platform-driver-x86/20260503175734.27795-1-armundunelis@gmail.com/T/

Tested on an ASUS Vivobook S 14 M5406WA (BIOS M5406WA.316) by booting
this tree. The firmware returns ASUS_WMI_UNSUPPORTED_METHOD for all nine
device IDs. The warning is no longer printed, the debug message appears
with asus_armoury.dyndbg=+p, and the exposed attributes are unchanged
(charge_mode, pending_reboot).

This change was developed with the help of an AI coding assistant
(Claude Code). I wrote and reviewed the code myself.

Signed-off-by: Gustaf Bergqvist <gurra.bergqvist@gmail.com>
---
 drivers/platform/asus/asus-armoury.c | 34 +++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-armoury.c b/drivers/platform/asus/asus-armoury.c
index 721121982cc5..1c38a798fd6d 100644
--- a/drivers/platform/asus/asus-armoury.c
+++ b/drivers/platform/asus/asus-armoury.c
@@ -973,6 +973,35 @@ static int asus_fw_attr_add(void)
 	return err;
 }
 
+/*
+ * WMI device IDs of all attributes gated by __ASUS_POWER_TUNABLE_GROUP_VISIBLE(),
+ * i.e. those that need a power_limits table entry. Keep in sync with the
+ * attribute declarations above.
+ */
+static const u32 rog_tunable_dev_ids[] = {
+	ASUS_WMI_DEVID_PPT_PL1_SPL,
+	ASUS_WMI_DEVID_PPT_PL2_SPPT,
+	ASUS_WMI_DEVID_PPT_PL3_FPPT,
+	ASUS_WMI_DEVID_PPT_APU_SPPT,
+	ASUS_WMI_DEVID_PPT_PLAT_SPPT,
+	ASUS_WMI_DEVID_NV_DYN_BOOST,
+	ASUS_WMI_DEVID_NV_THERM_TARGET,
+	ASUS_WMI_DEVID_DGPU_BASE_TGP,
+	ASUS_WMI_DEVID_DGPU_SET_TGP,
+};
+
+static bool armoury_has_rog_tunables(void)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(rog_tunable_dev_ids); i++) {
+		if (armoury_has_devstate(rog_tunable_dev_ids[i]))
+			return true;
+	}
+
+	return false;
+}
+
 /* Init / exit ****************************************************************/
 
 /* Set up the min/max and defaults for ROG tunables */
@@ -987,7 +1016,10 @@ static int init_rog_tunables(void)
 	/* Match the system against the power_limits table */
 	dmi_id = dmi_first_match(power_limits);
 	if (!dmi_id) {
-		pr_warn("No matching power limits found for this system\n");
+		if (armoury_has_rog_tunables())
+			pr_warn("No matching power limits found for this system\n");
+		else
+			pr_debug("Firmware exposes no ROG power tunables\n");
 		return 0;
 	}
 
-- 
2.56.1

