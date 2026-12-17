Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536566;
	b=fVe+wENmFHnewoGzgIJMYx1Ug+pYHq8nfHeregM0YLHE5O8k912799RlRVm3tLXaDnlj
	 +kjspuw5u0kizTFkB0Rnc84FGrleJ7E4sgYvHhPEtxbu6VMvaZMGDFDRLyTXYooRGx5hb
	 E+u/y7kSx3y6+gGXacgULwXeC722Nnl5oXjIVA/Ek0zDt7njRKnm4jCPh6tE7tWz5A2Sr
	 3MmXYLx6TQWkqTPxvHgeX5Fkyt6jWoSHn4A9PkGQB4mrkOL8AqOIRBAjIvpWGztSrj5l+
	 Ge2D4zFHMlx9j2tKr7UkvOEDWhro+pvSQNJwai3Z7GS3FVDEQ2s5CWEV+3x068+XDQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mTK1oUJge9OkVgjOga4T61HPDQjFWlkaH3k4hTsQXaA=;
	b=RpUZiMAX8H6ZuGrkhHLfdi4x9DOpc9agoSqcCh/aQkcv9ZC6LUl9TAAAgTYMn1gdcQ9Y
	 vXe+0Um/sArQphpa/73S0d2jnAAWuXVH29K5QTYYIvhd5xRSv/DEC5u1Ej26zia89vq2L
	 gN+qZ/+ysiwGbuMm8T0Inp9olSZdVPRnfLTR7K2+P2roVlZTtVlLE9rMs4789waup3zIx
	 o8fMGvsnaGiN+4qV7iqPN1pXTGuPDAMzpRrOHMH2feGcyauwOUVdWli9mhT8G/+QKJ1B4
	 RbSNp7oFpRtOpP3Vu83s6IL+dubAMjKKzMCZvXZYdq9xuo/b5VLK5NRhBDASjMnVSSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vxQuYt/6";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBB5606A6A9
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 19:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBB5606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxQuYt/6
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so12102725e9.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 11:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536564; x=1798141364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mTK1oUJge9OkVgjOga4T61HPDQjFWlkaH3k4hTsQXaA=;
        b=vxQuYt/6aJcXttee6jsZuTLfrmlYhw3rzZjXkg0qu6owm4IManSyGJ99uT+UJAMeAJ
         v1kn8YBm+ERfjgCmBbM8L8PLUJ65y1Zn3PkO21qxwz7+aBFQ0mFbjNJYy2yHtQXWfTRg
         RECHFJaTP4q3Y+n+7mMluleGF5nhSFhbffFOZqRmkNe+i8mLkt9+tm3CT0gSNwsMmQc7
         /JkbrabJqS4/lHplzWfsODQTHVUOhQcugqLfkrYzH4mUiFp5xtio9KGwLViUqM0fyrtn
         9qgBdXFfiQQmxeSOl2w3UarBKROcTNUfguPKSnw+c+dKQE+OZbL4MCQOx2V8KGTJ5xPQ
         SCSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536564; x=1798141364;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mTK1oUJge9OkVgjOga4T61HPDQjFWlkaH3k4hTsQXaA=;
        b=xFo6QJLIsFiT0V/rs9cnRIi2rzmQ+JItYc1vaFxJWG8US4bC+NI83ErD2AV1WD0EHR
         uJW0lORHAwDeKk0FV9HulCbzNDmW/eWH/deariIoS1WYN9slLfeGPrHvdT9HcFAF4TUX
         Q6kJUGxmmOSYwn3KZ4I55svxrAVB8JMYFy5ib5Via/QPq8pCsbe9Eb4Y+p2Pa3me7rRn
         SwLzKHcYN1fG1r+saB17Zz9ZOGfq7sJt2+GZTwAhvUeNn/Dldhg8W0x0hicHtCwdEZnY
         QMa6aVGpk5oo+Eu6iyP1HQccds5VLBUYSqpaBRAC6LY9Q6mKi7rKkyTL3I/zABCvTnGb
         Rvow==
X-Forwarded-Encrypted: i=1; AL+hErGw+Sksh55DNOP8/cqG38jesWlXIA3j6VmVWONUvBqN8HkRAJU0b1aMSbvyeuEZfAXDgpZ8ZdyaL2vzCr6g3aL9Zu8n@vger.kernel.org
X-Gm-Message-State: AB4q+uE4WBZXNZkgeQwrWV+o73rNnnRPeaVZyPtiVB4iWGlNOrjId002
	TIF/F50ZlIyQdTJxogTmWXPPPnv9Cw8ZN3G03DGj5r//opqq7Pgbv+MU752bHA3MW9A=
X-Gm-Gg: AZFdTZcnyRqu8cuyAkX0n0riPf5XFW8M97SkjXfp5L39FRfhmmw9Th96pZoWnCMfYFD
	FwziNwrHMJEXWqUSI9EFmbzoW8YYndrsyz+9G0/TYIYkvIVSIik3IWCv0PfP2yqU576YlBjRXcJ
	0+885DQRBM/3iND1cQv0Fi9VvJjq0AC2z+edQQIyPTZhTye3JeqW7KfbHek0CoVsG4EpAbubE6t
	QLFd9UoT32b8qcpklBnfy2N7kHuX9ezXFYfiywif7nQWv7u3G6DsVsgxdpxZAK+5byhpsK1hMBU
	x4KI4ky2zomdIeHSiaSXF2Lelg5sF7YvhgAwLtKEBhtGY5cVGxhEH2HLUGNq+k4TYyqbHUzhD18
	hin5Wgv5xmhfiwdGmqkSnTMB/yaz+TOg2NnPMuLUAbVZvMyGXf6ZqJdXdleSO4aGDdICO49f3u2
	L/y9all15U1mVN48Sezp8syB6MHQQ4AwphX+x9F/xXCrJWDDgNOqXBUKpgPf8OT1uril9+gttWG
	QV26mRezLINDYGWq35iFaP5z5a30FG9KLi6q+BtlkHRRWqk4yajCazXUHh9Mw+ucepAT/jwHDm6
	iU6+QL03C7qALPYKHdFNzwiztAKKfOE3r3mrgaAqETzARP9P75J3wEROIeLhmsA1Abc01sgSSu3
	l0+oRH/VA0a65059sjCio5bY2nTRY33qBFmu9g5AvqQV/lcNZOXlizZAle3BXn5zP8GPhW7f3uU
	oj12Hra8+kaQo4eQE1EzUMXRwAhwSDOe9ScS24AzZOHfIaBQ==
X-Received: by 2002:a05:600c:4e54:b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bd9e0a6029mr55752885e9.7.1797536564385;
        Thu, 17 Dec 2026 11:42:44 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:44 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2 5/6] platform/x86: huawei-wmi: Keep the keyboard backlight level on removal
Date: Thu, 17 Dec 2026 20:42:35 +0100
Message-ID: <20261217194236.15777-6-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194236.15777-1-christophm30@gmail.com>
References: <20261217194236.15777-1-christophm30@gmail.com>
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

The LED core turns an LED off when it is unregistered. For the keyboard
backlight this means that it goes dark when the driver is unbound or the
module is removed, although the EC keeps controlling it with Fn+F3.

Set LED_RETAIN_AT_SHUTDOWN, so that the level is left alone.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2:
- Split from 2/5, as it also changes the behavior of the MateBook X Pro 2020

On the MateBook 16s without this patch: level 2, rmmod or unbind, and the
backlight is off (\GLIV returns 0x00).  With it the level stays (0x64).

 drivers/platform/x86/huawei-wmi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 22c5d7298500..e25cc35c47f2 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -506,6 +506,8 @@ static void huawei_wmi_kbd_backlight_setup(struct device *dev)
 	huawei->kbd_cdev.max_brightness = KBD_BACKLIGHT_MAX;
 	huawei->kbd_cdev.brightness_get = &huawei_wmi_kbd_backlight_get;
 	huawei->kbd_cdev.brightness_set_blocking = &huawei_wmi_kbd_backlight_set;
+	/* The EC keeps the level, so don't turn the backlight off on removal */
+	huawei->kbd_cdev.flags = LED_RETAIN_AT_SHUTDOWN;
 	if (quirks->kbd_backlight_scancode)
 		huawei->kbd_cdev.flags |= LED_BRIGHT_HW_CHANGED;
 
-- 
2.56.1

