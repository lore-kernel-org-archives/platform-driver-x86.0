Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377031;
	b=m2zcnvIefgd9MhJhRsoyYc87qyIxsKaOwZ1JFI+d2PCV7XRKxVjatVBExs6567P4cACk
	 MGiWzb7sv+UPAY7ZC0b8W6mWGEsZgm62ji1z+vwjF8D++ZJCYMx0rbfSPrer/aH8eaMAw
	 oAzZIDSlq2Au6kllYMCvhcMkp0IfRV6GCfFrDJFaWQ0ZaIeKnxGsYIhPrY5noaeyTSJAz
	 Durq22AAprUwC1tO3CfL0GwwLm1uR8ce6U60JbKbJ90i81hnk0MJVUuwajS/4456e2ihi
	 pawUJKNyuSlndtcCrCyRv2vT+2VsDyf9mkfAZp3bcIT76lcAlrwzA+fBRW1mWjnW+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N4uR/jhvAlPC/i/SSJTgTKKrum8a9EFMHd+OXSKLWQo=;
	b=5lgWGS5OC+jVDwg5tHA3a7DqR1FTKedjo2QgWYgqJeYuDkNvhJVt/5ABSfT59hMV3pMg
	 rXrOeQKE5Q/o4NIplbIkXM3N37GCYEto+WNSU/M4itrJo6EllfVGe+y5lJUH5Owq7jDUf
	 wMRcVtOzEZV9aZMZW29VdBT1L/A5mwFuOcA6Z8q2A6v/D9p/5+8XhvYDt28UTD0rJJ93p
	 ECeEkwS9kb8LR6Q8DZU6YvF5Y8ogiBIPMADvzzNPakQ96YkDmBgw5pdmdxnYYSphQyQcm
	 n1KenWNi1/yXpWrZFxjLUAl1/sv7ue3tg90WWPlBEfEgBlLqTvoMnmoxurNcU7JRrcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pgl8DbNQ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8388606A6A2
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 23:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8388606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pgl8DbNQ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so10058085e9.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 15:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377029; x=1797981829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N4uR/jhvAlPC/i/SSJTgTKKrum8a9EFMHd+OXSKLWQo=;
        b=Pgl8DbNQQ881rZf3pRG8TOjbwzCcy8Zqqgh5OoeD51AYKwLpX3LLYSZG0TREPFXLYh
         UbSLhAEb/yoEPxKUibpxmeZZt6YkSQgomL06H0VnzZpdeFXJbWLJM/soX7Nb5DOBCHib
         DB5db9tvxsuWj5ta0yvgXJ/86arNA15fVipeuBUgrc3L45pxm/MM3WgSgHL+bTzMuzpH
         B7X5XZvmTjtXT6HAet2skin8avX4tO9oMgE1X8ettssjkvqQMLqEb1kExqQrN3Se59HA
         jHIG+puhnzSK4lUeS+//uBgN8eJw75FFniajzl6F5MyQ/5TscnmdbgfkBaz862wjrW+Y
         h2fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377029; x=1797981829;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N4uR/jhvAlPC/i/SSJTgTKKrum8a9EFMHd+OXSKLWQo=;
        b=UwKAm41j0sZXzdbWqD2JkQKPWAJDNuYd+GX5N0F8STDQQxHPsoD57PYKUNCjqIqEab
         eN8w0fYP2E1sn3DDybIzhJpmPIyTWIx+fNDoH/c2PiMkQSSq/dQcB6ELtko1F2JnjNy6
         V6KjiflkwjVJUpUBEUhKeQw6N4cXJzPeY/h7Z07wy8XaTi+s/FLOIhuPyP8LyluB28gA
         YIfsf/fRmqhQLwFFOz9r3r2zFhoPoeelLbKaevNTVPXd5KaAd/03vdV94q1IIkg3dhV5
         vZPCMUjYKpRVD7mwGk126dPh1x7S5CaHNgbnTIlKd1peEZe9LG9Ihx4PjL3giqpO/Qa1
         21Zg==
X-Forwarded-Encrypted: i=1; AL+hErGqTv8gIdRGR6tUrD3XroasWjlyi/Jn8vny7v1Vgm3VnKK0f7RZ3l5BNU42tNAZCaSHvb0NSWc6BEhMZ1i9/fII4/hu@vger.kernel.org
X-Gm-Message-State: AB4q+uFdOTaxjcsFYLXiyR16ThgoBlKavsdmktsjvF+HcKnuA0S3hbGX
	sH8vJSxt89V9omp4rFsKoOza/WfYYzHPOXLZbnmbOeXEqvxmeoFIsACC
X-Gm-Gg: AZFdTZeRTeR+9fOKe8V7RTy3AZCaTIgCQss7wCyieb3jIFi4Gl3iNkrdEPtEe6XHhyK
	k9V98jz9xlnQ40DPq7G++bfLgVzP8toVi1mzZt4C/gEm0LKDJp2VU90qSynYy14Su+9tdGybImu
	fAanyesHBprPrSh66mOByFsryEuBldHR9pqrE0DNPEKIjsImOL4T8JnhgcHmKN40BLj0O52BQ2J
	oVHuP4bR7a6zWO/unkHwBOBoByALI91Li6VzFtM0BXBuDzGGvZgAS6RmbK1fVbbCjnPkl6du8pd
	uNnYlXS5JhFWNCEz354qehccsNbKHAJPy/gzlpHuHU+zjUnT2Qtf4Gv+kKhZxKOG41XvJITC4zn
	jGraYCN80Uko9zCgwEkd53tad2yTsxNPwI/Vdv3mmuEMYXI3JASsFaeph3ACCpvNz7PUEl+xPhc
	H7UzOUU7h5+MlU1Lv4uMdj+S4W6wQG7Qpo965fulEKdIxEL3TYYWuacwL+dQp1A67YH9vnwlb8g
	7NNw480hmc3pYX353Op4FpnOUbM5fwFiysJaV/NFBUMbS2wuB+uwGq7XgxurVriiXvDoMzJbl2h
	WaY+2Cjsl2qy0EIqWm/53iE5NdOXwRCLB2UR2YWj/46P6K2Cd3MmVccDdQImGoMttTGXnVudnwC
	eQH3bnEgrJcY1+yTDfTYaaWPtj1aPLZhdb1lcVssKGHFLvlcMkBaBZFfQ7CCgCUNTtFqga9YYGK
	spogX9kDw4Nq8gkmwj5vfN3W61fEJFPt2dhMGXtxXIurnqNw==
X-Received: by 2002:a05:600c:4685:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bd92d0cdecmr13901145e9.11.1797377029193;
        Tue, 15 Dec 2026 15:23:49 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:48 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 5/5] platform/x86: huawei-wmi: Ignore EC events 0x380-0x385 on MateBook 16s
Date: Wed, 16 Dec 2026 00:23:41 +0100
Message-ID: <20261215232341.2420890-6-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The EC of the Huawei MateBook 16s (CREF-XX) sends the events 0x380 to
0x385 (EC queries _Q50 to _Q55) without any key being pressed, sometimes
several per minute. Their meaning is unknown, but each of them causes a
kernel message about an unknown key, so ignore them on this model.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/huawei-wmi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 6aac80e38cb7..3629d308acaa 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -66,6 +66,7 @@ struct quirk_entry {
 	bool kbd_backlight;
 	bool fans;
 	bool platform_profile;
+	bool ignore_ec_events;
 };
 
 static struct quirk_entry *quirks;
@@ -150,6 +151,7 @@ static struct quirk_entry quirk_matebook_16s = {
 	.kbd_backlight = true,
 	.fans = true,
 	.platform_profile = true,
+	.ignore_ec_events = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -1162,6 +1164,9 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		}
 	}
 
+	if (code >= 0x380 && code <= 0x385 && quirks && quirks->ignore_ec_events)
+		return;
+
 	if (code == TURBO_EVENT_REFUSED && quirks && quirks->platform_profile)
 		return;
 
-- 
2.56.1

