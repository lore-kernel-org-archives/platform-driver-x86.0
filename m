Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231613;
	b=3pveiwuEvB5u5oVhYo1udH9K/txa0yFawLqC+QHe3Mm16jTT4wXn2VUqA2KR2CcPWAX2
	 9jfL1rcDE0exhHgMpRljjdKHEprewnAR5huTS7M1VGomihtCtqIjTBLqUjNTxwQn9P3ol
	 IzrUeKJEEo7uh/Fc99X4b8rYuw9yfDnAlVLG2iwpW+BdlxiFfmSk0qOk7h4n+YqHSaYlD
	 EulhanW8OevkFW3SNGX5aFIIJIdYvbB3TjMBrqR7/NZHgGiH3pmaIcDOZHekDFyuIL+jZ
	 gIWO9GoUN4DqTCjC3ZMKwus2fpKyVCnaT+lYK2I//T59G1TB21ZfJqbBqwP+82xyfFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uz1kBPllKoJ8T5EFVu/nOvSEq5IrrOhwqatUWARSwBA=;
	b=WaxYmrYUIB+h3cS5vRREPtlKdas3lkW8yQalVDNliGT7es8PWCpiL4ZXCRfIJJ1yLN8+
	 /LZPbkIK1NpLFCmFqafg6rgmxGY4hD1+ovdcMDs7coiwT1sX8w784w7wa8H0AfhIYtujn
	 +Z3ItOlDsKypkrojx/Sb03N4WK5I5QuCB3J082ixNFPlUAqkeghLmzg1epWnLWYgdOAXg
	 et+hlZC2HjzlAmXgclmORLLzF5LfFkojtwQQhXL0A3WJZn4YVhtXVKpZzWqWmk371pYKa
	 4HBk3nXci2Dwlzgnv9C3A8/BoTyRO+13qWvR7/QdiLm91UILuIhdRnTKEvgPTjkiyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW7tsWLP;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0498B606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri, 25 Dec 2026 20:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0498B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW7tsWLP
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so25054895e9.3
        for <platform-driver-x86@vger.kernel.org>; Fri, 25 Dec 2026 12:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231611; x=1798836411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uz1kBPllKoJ8T5EFVu/nOvSEq5IrrOhwqatUWARSwBA=;
        b=FW7tsWLPbu5uXCmudZzrmphUzjKXewmL7941aPUnkE/KEVfgMWOwIXRdPv8AMpCMcG
         oQbPAn5dyll39X5uGyKiXHOwlU92LT+tIXhnoWo3MTov4DXsZGPBBvo7YhxU+N9d0lj8
         kFD1m4cwieyJGxk81FEK1Vj75v1yucSBK0o5/frmGe8VOeYXkbjUx4HRWJMyagJooqkq
         Yv6jiyPuWHBei/twIGJf0DNUT2xj40oIDD4Ziee6tXYqVVQdwwmIkVzYOkWrgUkya08D
         KuR8U8s+TjVtDLG3RBf67eDfZGZgdiQeiVVOb2d1Z/VbSf5mf9Uc2fUHpve0HKAGeiWS
         pcvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231611; x=1798836411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uz1kBPllKoJ8T5EFVu/nOvSEq5IrrOhwqatUWARSwBA=;
        b=ONUE07W20ezRRPI2id7S+EHCM9jVLeSp92TaNH6u107vdXQ/DFa9lcM7njm1cnQiyo
         4uANPvmY6XSoT3L3Ba1+lfFsFq+nXzllD+Jf5WSUPp7UJwPbESdikCyLCM9Adk7Nfm0/
         lff9cRO37WMicwJLRp5Nv1nlaD9dAYvjYERcI46Z2sFeBDxkE9lttKp1YUsHgEwTWo87
         ANNKqPKD56zAUp9vSnyyCyoTGL30k7VN3UsZx+LddxeycMzyPJTAiYM4vtzEWQNmze7d
         mK3LXD8gn4b1om3haTiPQBn/lyUSj02M4Eor045HkK+Cd4O9jsaeislSc4lLN84+gdOp
         +PMg==
X-Gm-Message-State: AB4q+uFFCP11rvzBOvoQBW7uUiOyMceKaWP2zgowvhhUv3cu3HJo3s7v
	wb92H7+ochsOtWt+Doc/+uy2YmhAW+1JrLAqJtxyhkFtBKJO91JpzJyD
X-Gm-Gg: AZFdTZczq6LfV9YIbANN+tdxN834WuApVdffG/qnwzXCrIVsNJU+DF32BVCEZBtt4oW
	pczsAOO2dmy4ZAKm6+SsXP3BY+EFuaK8P3zwL7XnCnqh6PqB7jcoNEmHnvRzAUmm5uV2eUzpMNZ
	BwQg3XSDCDhsrlwBhnyWL+erSFCiZIgUFvXXHOQ6IF4UPeHl1q0EeprDzJAI7ENh1JMgnW3fQvB
	KI0udiI9QnMMg0SQbLopOk0Jw3agIwohWs0c4r/e4OFBIWmIvud4/NRagOubBKwdpmluy3eixXt
	GXd4elmT16TV65HQ7oeUKz/UhKfpXf2OkVcrmapQHSSB6/Fjsv7GlAsHcNqvyrvQvGilmddG4T4
	jYG4vIsr82pzUGvn/DrpJF3mzcxQxP59uBo9fxAEdcMmdk1PLL+VV/nuUN7/Hn1/Si31MAlSMC6
	TMmNUH9b12hH2vWdugSvooPq/K1tHBdd5Xv1UvdkryPzxNdC1Xp3a85tt4EiIQzVIBcW9z+4Cgu
	A+18+cuzpDw6arEOOgdTXymoLcrHID2yk8S39Hk5fh861PVuC9y2ET55T+m5lrPpLBxjjGpLi2W
	MQt5m8MGe7hi8fYXiBjkECRnQlKQMGkzEDNakEyrhis6z/YmXWd/r0PHQy0CZf1KDu4k4hxn24N
	sd2o5mWhNrgA3ets3OVkEUfkdjLI=
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr195406365e9.31.1798231611237;
        Fri, 25 Dec 2026 12:46:51 -0800 (PST)
Received: from hp-omnibook-14t-fm000 ([2.176.23.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm517434495e9.11.2026.12.25.12.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:46:51 -0800 (PST)
From: Alireza Ahani <alirezaahani1386@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alireza Ahani <alirezaahani1386@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Add HP OmniBook X Flip 14-fm0xxx and use SBCO mode 0x04 for auto
Date: Sat, 26 Dec 2026 00:16:46 +0330
Message-ID: <20261225204646.762103-1-alirezaahani1386@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On the HP OmniBook X Flip 14-fm0xxx (board vendor "HP", board name
"8D9F", BIOS F.20), the firmware implements HP WMI 0x2B (\GBCO / \SBCO)
with:

  - mode 0x05 (inhibit-charge): writes EC OCMD 0x51 = 0x81,
    OCMD 0x58 = 0x80, BCCO = 1
  - mode 0x00 (current HPWMI_CHARGE_MODE_AUTO): writes EC OCMD 0x51 = 0x81,
    OCMD 0x50 = 0x81, BCCO = 0 (does NOT reset OCMD 0x58)
  - mode 0x04: writes EC OCMD 0x51 = 0x81, OCMD 0x50 = 0x81,
    OCMD 0x58 = 0x81, BCCO = 0

Because mode 0x00 does not clear OCMD 0x58, writing "auto" after
"inhibit-charge" (0x05) leaves the battery stuck in "Not charging"
(power_now = 0 uW) on board 8D9F. Mode 0x04 is a strict superset of mode
0x00 that also clears OCMD 0x58 and cleanly resumes charging without
reconnecting AC.

Switch HPWMI_CHARGE_MODE_AUTO to 0x04 and add board 8D9F to
hp_wmi_charge_control_quirks.

Tested on HP OmniBook X Flip Laptop 14t-fm000 (board 8D9F, BIOS F.20):
  - GBCO initial read returned 0x00
  - inhibit-charge (0x05) -> BAT0/status = "Not charging", power_now = 0 uW
  - auto (0x00) -> remained "Not charging", power_now = 0 uW
  - auto (0x04) -> cleanly resumed "Charging" (~27 W) without replugging AC
  - force-discharge (0x02) -> BAT0/status = "Discharging"

Signed-off-by: Alireza Ahani <alirezaahani1386@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 111111111111..222222222222 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -593,7 +593,7 @@
  * GBCO returns literal status values in bits 7:0.
  */
 #define HPWMI_CHARGE_MODE_MASK			GENMASK(15, 8)
-#define HPWMI_CHARGE_MODE_AUTO			0x00
+#define HPWMI_CHARGE_MODE_AUTO			0x04
 #define HPWMI_CHARGE_MODE_FORCE_DISCHARGE	0x02
 #define HPWMI_CHARGE_MODE_INHIBIT		0x05
 
@@ -715,6 +715,13 @@ static const struct dmi_system_id hp_wmi_charge_control_quirks[] __initconst = {
 			DMI_MATCH(DMI_BOARD_NAME, "8E3B"),
 		},
 	},
+	{
+		/* HP OmniBook X Flip 14-fm0xxx */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8D9F"),
+		},
+	},
 	{}
 };
 #endif
-- 
2.48.1
