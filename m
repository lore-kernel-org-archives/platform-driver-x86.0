Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261788;
	b=UyJb/5SZCpAEZ6hFH1kyVNbbc9g7SrnZG5qe4plcDuSgxzQIburRAmlkkLjtsPJs0+hc
	 db2wbB/ONhELm9hGssdlvexbCDlSBf2PjlI+zHPZTMpz+/D+CYWZz6uWJNdwGWN+N6z1r
	 f8hHKD378iaoDALbjDkyOItOiou300OxNpK9klC4kpIt6HBfWJDIrwKXDqHVuZJGRxWYX
	 DsN4kLPhvZFJE3dSQVyyaEtTNWBvUu4AMfHR+9JKlrBUdhwa/4GBLh4QqEezfSLSLQZGr
	 /UeZPdX5Xn7AqM879QLvaED+KGntGkH1/QwSFhx22RL62ccILUwZW06hQeUWFiIa+4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TGJyvpjR1fXhF+nSqzswQt9hl36UbQnPh2W6yOHAzEA=;
	b=ILuvcGnHZVz6MYUtyxYEY46g2QRlJ7qaCgtFtCDLxgSn4xNIpAZWXAzFhRUMdKXlNtGf
	 Mgcwa91M8fAJ+55qY1K1tVjJG0dENkoj4mSwgq7uHR07g9yk6mq1ysYcSBnOh0Wxv2ViE
	 Dv4MwCFYsdB/SkgcZ4jq0CFOIKnjQF5aG8ZpWQQPkA1TqphD3AlcRjMfUaDUvcvNWieR+
	 uekTXuc1ELPd9UvdGRZ0LjyOJart/L/BNOwbNiNyYJG1nbIHgxSGzqKnCP8h44ZhU/eVR
	 LVja/ln+VkSCfQfOklZrSD1uripF1wAWsKVIr3pN/VD35I517z1sABzJ737Sw+BVdGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvLQKCC7;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A45606A339
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A45606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvLQKCC7
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so7931746eec.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 07:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261788; x=1797866588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGJyvpjR1fXhF+nSqzswQt9hl36UbQnPh2W6yOHAzEA=;
        b=RvLQKCC7d1HNXlzowOYaDw2o0pMUI7ZxU/jHidNszgF1K8nuIPusIVsWJRZCU4Aj7m
         e84waAQCfuYmDW/TedP9qAFVSgV6BsTmoXuYrz5Hrawt3RZVbVBzc51d1Mczub3E4sep
         +c3Fj5jPhfDVqKFFmY/EcS+SRrelVTDywKhdKBV89pm7KWf+bai9G5OFX/vSYqh0g7CW
         wRQdkWUCDLIL9z2fSctTYHGZ6VoxepLF0UyR2tC0+RjM4vFCIfUtaT8plpYlgUPKzSI1
         lcLQtAtCx2P3ZcNsMN0dgK3UEcsnZbb+JYIghAdMmNKRWuRTBoGVEZlLBZwkuSPEN0sK
         GtyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261788; x=1797866588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TGJyvpjR1fXhF+nSqzswQt9hl36UbQnPh2W6yOHAzEA=;
        b=y3pGHOCFraQc3clYp98gWHVjrlIO1ifCv/pGOwVqotwJEmiyBoGChNwtufq6xu4H7s
         l7l+hvYaYdOVPbLeaIK9P0HKXq3zagwzrm8tRCiZLAMMAvjtoELEn8S3abtbu5L1Aw5S
         X6BeKelPSASNhVhRTSAR9sEBKmNaI89uR2usc0KXE9MTgTQ8B03bjTQdfy/0LiSTMuFJ
         oVcsiuVXJFaTDWtvaLEUSBspIKwd5dowLOxPGVVlLVAKw7nwfdFFRGcsjX9eVPGLc5m4
         Mm3EzO0X6tl0G+Za5NHaSvaD+n54/5yWQeSbqIZqfy5JS9Fsz0TlKz6YdkcP6JZKY4yl
         TxjA==
X-Forwarded-Encrypted: i=1; AL+hErGzDJiR+8y2giD36lcBqVqRJs8h5z5o5AvqRGdoOEbyjQ0fgEHVPjDQbNXpSgrChu/R8N1dTQ4ZuJhtE17XJDHiC2WF@vger.kernel.org
X-Gm-Message-State: AB4q+uFtzZgEt5/fAofxNSsCJNujAOkJdaWA1+NwUqxrA6T7e0epHbaY
	w4G2wrubYBc4jOH+7S4KB+2ERDAjetExNz0+nQfBQuwM8g2w+Op5j2EO
X-Gm-Gg: AZFdTZdanFME+I/lrJsPPQI1k0dBns6ZwNS8lz7aDApWQlV/DvwgXuQD+AoJNGRFjIm
	xcygr5D1jpfZlcG+sBuCiRMWFN+UWvHB5+7bmSzGyqky4ZN9ubqyqF169eG2BvIfIGnYHRjTuk7
	dn4ZgDWidWZMCkP87bwDWPclna90x64wi+zM7O7xFpwF6JbdtUU5bf0V/J0h4jTWctunsRocZL0
	1GJkq5b3XE56SwtoQcTL32eiW/jsMkgYn5WoQmOS8SON6fMySJH0rugFAxPoUoLj7rJwuXqquob
	JaeCG1Nup6dlsrVXWGnJI/qc1+KM3xW6sw74Mii1ccWf9aNR17yaVpf6MWcjeq4dNhEjosKHeYO
	L+lUIIuGLH4arR7TVJwhjbRwLXovqNqlMHop0fvfH4H7Us4i5YpPIGpQ8Ztros/DXgAGo9n5oLj
	xAILmbBO01MIlafRj95kI7oJoguVXKAD03hZ6aIqK53tOX8XI6i5NLKb4vcz08SaA9/YhD3NvW2
	EkMq6MLQC1DKti/XhYlWM3SdsB4p/epNkbbk3wET8o2qImv0FLh4du74T5kbXhD1384BNFaGxh3
	U+kliaRR4LTIUZvMLIPuyOecENxVW/2Bd6kdThDuNEMwerDH0DDt+w==
X-Received: by 2002:a05:7300:7304:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-389fc983d47mr8192257eec.36.1797261787478;
        Mon, 14 Dec 2026 07:23:07 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm29618931eec.25.2026.12.14.07.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:23:07 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v6 3/4] platform/x86: hp-wmi: fix boot initialization order for Victus 15-fb0xxx (8A3D)
Date: Mon, 14 Dec 2026 20:50:49 +0530
Message-ID: <20261214152050.31388-4-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152050.31388-1-nonameblank007@gmail.com>
References: <20261212174803.19785-1-nonameblank007@gmail.com>
 <20261214152050.31388-1-nonameblank007@gmail.com>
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

On Victus 15-fb0xxx (8A3D) hp_wmi_hwmon_init() runs before
thermal_profile_setup() while active_platform_profile is still 0 when
PWM__MODE_AUTO runs on load, It writes 0x03 (PLATFORM_PROFILE_LOW_POWER)
to 0x95 EC offset before thermal_profile_setup() read back causing to
boot as low-power mode.

- fix this regression by reordering thermal_profile_setup() to start
  before hp_wmi_hwmon_init()

commit expects zero regression to other boards.

Reported-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Closes: https://lore.kernel.org/all/GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Tested-by: Radhey Kalra <radheykalra901@gmail.com>
Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 84d9f76139d8..cf39cd99138b 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -2852,6 +2852,8 @@ static int __init hp_wmi_bios_setup(struct platform_device *device)
 			hp_wmi_rfkill2_setup(device);
 	}
 
+	thermal_profile_setup(device);
+
 	err = hp_wmi_hwmon_init();
 
 	if (err < 0)
@@ -2861,8 +2863,6 @@ static int __init hp_wmi_bios_setup(struct platform_device *device)
 	if (err)
 		return err;
 
-	thermal_profile_setup(device);
-
 	return 0;
 }
 
-- 
2.56.1

