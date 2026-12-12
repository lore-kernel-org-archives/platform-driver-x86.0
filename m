Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099810;
	b=p/e8cQsqFfU6w3sGovRW5skI2Mq1ro3scNIh/oJwhMn/R98rH6cvaueM0jwyYlnkx+jX
	 ISr0axfnoaS4AKmhC4nvYx0kk1q4qEwQjAaiU7bWxDf0I0/w0MFzv+gzCQkwIepasumkm
	 nrfMinaQKxOLcu749zQPLKhPcBx+C6juCxsJaRzwhOVJNgaqD9wr2UEGnpTatjE9EZEd+
	 XoCLlXdKKMYkBUS/p0nXRVfoaRln4G+cOc8odqt0Ku+HJNa8L7QMlXLEmJR6xFw3ymZ82
	 vx/H3RnKggnLKtq3zu4172ZENjAufB+97yzePMiRmxPIMm4hqplmJkxVMa03OKxdt1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0Oc3XUqeWt2DV1E2DMxoKmwoBmqahqQ9CvyFcCTsm6E=;
	b=0N/gY00SnhOFaa/tIsf4qwxwywcSc52lkpn9Vx7gAKkcR50pVAY5m03I0Nc3mEChOH+V
	 1I6x2m9nhtiHc/Rcf1iXlOngauan+Md/9bIHuI73t7iPW+zmD49Yzj+3NCuYyEykGWRkZ
	 DN4oq8lVTm+lczl78YTR+7eQja30Zgspj+oy7uTmiTRgDAvAIa1VAYQ9BPwlVi01EHmd4
	 KTrzFBlum74qJR6qcsFPiyV5YgdkvUALW/3MDdNni8Oo785bmtHzUp6IA2bpVRdgdSbtg
	 ByDG4CoMFooADh/hKt2gRKYV9Sb4hKSPEhBxvXAWXX8W289OlfcG5WBXCLopaOMiN+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlxgfYZg;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50B6606A31D
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 18:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlxgfYZg
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso1798226e87.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 10:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099808; x=1797704608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Oc3XUqeWt2DV1E2DMxoKmwoBmqahqQ9CvyFcCTsm6E=;
        b=BlxgfYZg34P/xaLafl/n/yhJYlQjH1NvRmmEeLbH5gKjVLqnQf0v50PmRaFD7Ow3o5
         fQ6p8n1qIgSByI++ryAil/A+N89SYQYI79xXwfg6zS3Ak6DFeFjR8McyK3XTE9zfIzsS
         ouUBwPsyTa/7Dp5imKSi79jP1i2E/Ql2IKoP8K2l8VpwYh4lsceCC+JO1VUTeyocVE62
         V+zjdRggv6VYFD7t2KS0FACeMJOSn/MpGt2XIm4e2QjR9QYAN717nPo8efdIx1nZpFUp
         /2nDPRb/VJyxlG/kJ0o+EUUGbc3n2BcRuNztHlV8mxo95onXXS3r1s1Eok0Pj7T9nB35
         x42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099808; x=1797704608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Oc3XUqeWt2DV1E2DMxoKmwoBmqahqQ9CvyFcCTsm6E=;
        b=ZGe4pPL92duCIP2yMPCLQdu2JvKh5bJbUICvHqw8ldori/1TD75cSd4jHGTChHoO+A
         vVli6IljD2krfU8pKCkOeJHCoom4L0GnePyUed/V1Bm0eUYzWquIObfnPxbanBOQ+VZD
         +gbyQw90GBA+FyRXhV1e3cKN5FAS0wKY0J+FP1++2wQi6n6/w2sujkK+esms3tl/xa7J
         L/8jkcdojLBL5kJ8nG7eoZJoVLFAigotZUm8R2uslvyM6YuM2moHQLOVn3et2AT4z7YC
         vRZ6gFnPGT86oxT2AfiVE+00VwFfkKXUA+BuLGsTVfLczdLvbsgYKoFMNU2nv/6OslP3
         aqsg==
X-Gm-Message-State: AB4q+uHWrMX+zGrDCf/lhEj2amRDB2+ODAJDgUcbZ19RAjdgt0OpeCxZ
	quVEyX6vNo5n8KvlrBb7gyA7+Olx6KjDm3nebZ1lxnMfNSlgdUB8SfXD
X-Gm-Gg: AZFdTZeMcLbFYC80NiqVrhftqwX3uFge1fQDvNMguUN5pNYIQIDBFCj9hxLmd/YYStA
	pBml9JEiOTKfGyJS1p/QTFS7afAi9geN40DesAyXlyDBt1tkBTLf8XfBIYzFjFmftmIpxKm6e3r
	ZxKZpwBbNLnGejpNOL/4Kw1rfHQr7ry1lw/sHMyX0TiQQllTezDiRyS9a8J2Nurz/CMzON6L7RV
	5lRomcxnKB7EQ+M7pr/Y6k5Ds+QaYy+WDfPTlFWFpJ6nChtPPttdotngSmQPUpQhOiOyFZM141y
	9sOvjobimkgf2wYKmYzCZ8RtRr/P73c8ZLNosnA1t6OaUX3KRhvlqYCAgNzBfIuTONL26t+/oXT
	jW2DCS8Nyx4crNodBuQDM2Ep6A4irRE/U/d4Nz7+im0RlkAoRY23gpZ8YfXD+GgUQXusy39OMDA
	1LXXrysBGxCuftIMJR1n7Yun41UYn+I8eoegL98fxxe+1i8/+6Pcz5XAjm2TX/ANgUwYkLN65AU
	pVKM02u4q4qV0DvtoQ9EohLPumHVOttjCspV1sVqSMZtgcPGDNJg9uUvDv+ikBcntDRJ0uyI+HM
	ulyoHbc9WCbyEzIdjsUxye6/kEaelvW9CpN0iNZOhcMMDnbo
X-Received: by 2002:a05:6512:2310:b0:5c3:a802:4056 with SMTP id 2adb3069b0e04-5c5189209c8mr301097e87.35.1797099807948;
        Sat, 12 Dec 2026 10:23:27 -0800 (PST)
Received: from omarchy ([85.143.146.216])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13cb2sm237954e87.1.2026.12.12.10.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:23:27 -0800 (PST)
From: Fedor Rodichev <fedorrodicev@gmail.com>
To: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D . Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Fedor Rodichev <fedorrodicev@gmail.com>
Subject: [PATCH] platform/asus: asus-armoury: add power limits quirk for FX707VV
Date: Sat, 12 Dec 2026 21:23:23 +0300
Message-ID: <20261212182323.894024-1-fedorrodicev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add a power limits quirk entry for the ASUS TUF Gaming F17 FX707VV
(Intel Core i7-13620H, NVIDIA GeForce RTX 4060 Laptop GPU).

Without this entry the driver logs "No matching power limits found for
this system" and reading the PPT and NVIDIA power attributes returns
-ENODEV.

Limits and defaults were read from the ASUS Armoury Crate configuration
(ThrottleGear_FX707VV.xml, v1.0.3):
- AC: PL1 28-135 W (default 115 W), PL2 28-135 W, NVIDIA Dynamic Boost
  5-25 W, NVIDIA Thermal Target 75-87 C
- DC: PL1 25-45 W, PL2 35-60 W, NVIDIA Thermal Target 75-87 C

The issue was diagnosed and this patch was drafted with the help of an
AI coding assistant (Gemini); I reviewed and tested the result on
hardware (BIOS FX707VV.332, 2025-10-01).

Signed-off-by: Fedor Rodichev <fedorrodicev@gmail.com>
---
 drivers/platform/asus/asus-armoury.h | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/asus-armoury.h
index 8a14c1a30..12297a647 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -1227,6 +1227,33 @@ static const struct dmi_system_id power_limits[] = {
 			.requires_fan_curve = true,
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "FX707VV"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.ppt_pl1_spl_min = 28,
+				.ppt_pl1_spl_def = 115,
+				.ppt_pl1_spl_max = 135,
+				.ppt_pl2_sppt_min = 28,
+				.ppt_pl2_sppt_max = 135,
+				.nv_dynamic_boost_min = 5,
+				.nv_dynamic_boost_max = 25,
+				.nv_temp_target_min = 75,
+				.nv_temp_target_max = 87,
+			},
+			.dc_data = &(struct power_limits) {
+				.ppt_pl1_spl_min = 25,
+				.ppt_pl1_spl_max = 45,
+				.ppt_pl2_sppt_min = 35,
+				.ppt_pl2_sppt_max = 60,
+				.nv_temp_target_min = 75,
+				.nv_temp_target_max = 87,
+			},
+			.requires_fan_curve = true,
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "FX707ZC4"),
-- 
2.56.1

