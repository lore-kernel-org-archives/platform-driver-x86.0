Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153552;
	b=yqjXn/TeCrwErxtneGpBxxrsmEYsEcXBkLsfSEGodvCElCHxR+MoKx2m6s/Hb+8ZyLwg
	 aAIbimYULi6O6QJuTSVXZ01InphZAPh1SSJYl3W47nx6D+DjIHztvuizHEiFiCmbIY6Fx
	 9dF82khMbw9Cm36iZL71DACsQxi0zh+5aoQKaQU9jPj5pQaX3Torr+2nQZOLwKEVwlPuo
	 ApOz81/VZtYDvoc/lhZ9d5dlBHz4AI5j+bwP1W/hUTOQkMm2oDWMA5f3GuYOQeKl7dTFT
	 4SjHNqhvb/+ioz65fs4gL1ysRJOLE13K+5jlIJkJqXQDKRDLiqtB4iApGvfw4XTG0eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jYIByl1nUYCKmLwQ+ewsJefcmn0AYMY19zFs2nNHMxY=;
	b=JitViRb3E4G6Ztz2EOxA7eemDhluGROHHn4c1uiNPzHwUsVkaYldRFhaeiOZq8OTul9w
	 R8w/FmrtISpyLDP44nhFYVcm3Bu4QwuxlT4XUthjJjwZZL9G13FK9d0A8Qe0c23GaRAif
	 jaFG/8dhvJ2xn2y1L4iW4q2aKyBTf1wdfRyczc2zHJNz26WZMKpe8I9UbC0GpTvCgSzpR
	 dgiRTbdHgwHoDdZASW1fkSkTFQpU4GW3d/3kBYy76ITwplHXhbap8KWT5M2IWoJLfQDGw
	 xnYTFzSrJu4xkS9ExWYvXjx2R8q4KXSDs6EsnRsxhnZdC/Ia/uedlhr8VJXuo0jQcUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/92Jh/t";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FE9606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 19:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/92Jh/t
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38644aedba1so20527399eec.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 11:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796153551; x=1796758351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jYIByl1nUYCKmLwQ+ewsJefcmn0AYMY19zFs2nNHMxY=;
        b=R/92Jh/tZ90WlfT92FH78EJS4MtjuMoRv4iXQUrnb7r5nqdmVnk3cEgdUv8fwVWCH/
         aclEtFdmS/2CXSnCGY53xXL5YlTxUfmhaz47k88mwz8zQUXPY5SFbWj5lXTdeFDCfm17
         ldznSqD6bVUHoAky2JHjnmbHzy+fsZkFp7t8V35YybsQBDOVwHf2PXziy2ijmCo7vSgV
         2YoUj7aR0iQnkQGa8FW3QSVNKHArarX8Zegab1aZtxgjGbwLFpiNfkoMBVxteHVqJkqL
         RZu9oN92EU/i1zDY8im3Ef0kiQgY2qxp5tDG07oDum0G7pWTh1pNot+LaRt4Vt9No9Oe
         2e9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153551; x=1796758351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jYIByl1nUYCKmLwQ+ewsJefcmn0AYMY19zFs2nNHMxY=;
        b=cp+wZG+f9eTbVlCNpwOHlZGI9SeK4ZJxc8HWbXWeo/7N/OCP4rLCoCkqTWutVLUPP6
         iCRUQOym3YHkhyRsirqrdiIM/9G/UXheM6b5I+5cTnHjoVHLfpxphivikza7col1OmFy
         Lj/+Ci0VRfVTWkmt19vCTEmr/BcJh2r1PefmNql0cX3NY3tDjWzkxf9YELA/dzyzOo2J
         MLWSe4PfAxAmQch6iJdJUQO4ftr6YScqDryTrjC2qNHYFA001gnQbigWKJElhlDaflXJ
         opvEoIMqo59O6FaV2b0eYCzRJ3Blp9DM0FjWoKeeQaOZtrdUkVtlyd6vUBWEkiG6eWNQ
         DA5w==
X-Gm-Message-State: APuU4Z+8dVu1Cp8+iaE3FhidlE4RE93N4dxXCpBoPyXXRytQElP5oGY+
	Sujmtu9FbFhcFbHkEM9McAEtoGbTw8b7Gp9iQXW0qfRg3VsLsevEpYqhG5xpgUll
X-Gm-Gg: AZFdTZfFXfhywp31QiEiRbyErIrYVZ6/MpUPjs75OWbqXbHlIC8QahWrUQUx3/h+kHD
	hNOxbgLtVayHLeHAFH9gEC9HHl7cuaLH2A+4rpkLZR3xVePbu1f8MD5sw2U5T/lsRF/qyUFjj16
	unGeft27vmcdLEZZfrb8a7NzZsGK/d8A26Zb7OSLvMxXXeYDw+H5x+SwCmpPPnXoXbOhxjbyTQ6
	rKe2LVwLnL1HH9F6PdF2YNHMrA1KltFzkcVLdWkBZ4CaJ1zY547ZzWtI1J+UcceCZEcvTnXvg+Y
	bXmQ80wj1ipo04rbXxZcbz6s/CYLAg0cm1CmvNk48WSGvvLg2csgIMpSTSca5FzhIJxmgJBL2Zb
	XG69qUuUP1Dg/Glwe2D1ghJH/PChWSTECmwHJjDDQkcHMdbHSLRZGOlevmrEaAqWiljjXj+/tF1
	bt2HqJWV6HK61I+vM3d7cfhOOFFPFqJdeo7YgWgXaBYkgi2vc9NzsSJPy0XDNalEYW9eoCY3E2P
	cigz2rDVvF/kWB33KnpWwNNU0s3s1+437owDszCnT12+on4JFAauBYnFRMmmC0ReomYr0ZWRKy+
	pX9u6CEtplJXyQfePI7pM65MorsGhGAbNBiM/P7GQ/794zVIRZ51Kw1b2YNJ8SaCPopxkvrO6Fr
	18l8yDtuiS3ISgAgI
X-Received: by 2002:a05:7300:d205:b0:36a:1f8:a56e with SMTP id 5a478bee46e88-3856fe564a1mr36315088eec.23.1796153551148;
        Tue, 01 Dec 2026 11:32:31 -0800 (PST)
Received: from JARVIS.tail593191.ts.net ([2a09:bac1:36a0:208::3ef:bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm123720223eec.26.2026.12.01.11.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:32:30 -0800 (PST)
From: Akshaj Tiwari <akshajtiwari9a@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Akshaj Tiwari <akshajtiwari9a@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Add Victus 16-r1xxx board 8C9A support
Date: Wed,  2 Dec 2026 01:02:21 +0530
Message-ID: <20261201193221.387578-1-akshajtiwari9a@gmail.com>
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

The HP Victus 16-r1xxx (board 8C9A) is not in hp_wmi_feature_boards,
so it falls back to the generic thermal profile handling. At probe the
firmware rejects HPWMI_THERMAL_PROFILE_QUERY ("hp_wmi: query 0x4c
returned error 0x6"), no platform profile is registered, and writing 0
(full speed) to pwm1_enable is accepted but the fans never spin up.

The neighbouring boards 8C99 and 8C9C are already handled as Victus S.
Add 8C9A with the same victus_s_board_params.

Tested on HP Victus 16-r1xxx (board 8C9A, BIOS F.19) with this entry
added to v7.2.4 and v7.3.6:
- the platform profile handler registers and offers low-power,
  balanced and performance
- pwm1_enable 0 runs both fans at full speed (about 5300 and 5600 RPM),
  and 2 returns them to automatic control
- fan1_input and fan2_input report the fan speeds

Not tested: the effect of switching between platform profiles. The EC
offset of the thermal profile is not known for this board, so the
driver still warns that profile readback is disabled, as it does for
8C99 and 8C9C.

Assisted-by: claude-opus-5-5
Signed-off-by: Akshaj Tiwari <akshajtiwari9a@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 16cfac5..a1ebd75 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -321,6 +321,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C99") },
 		.driver_data = (void *)&victus_s_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C9A") },
+		.driver_data = (void *)&victus_s_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C9C") },
 		.driver_data = (void *)&victus_s_board_params,
-- 
2.56.1

