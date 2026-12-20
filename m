Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797803715;
	b=bSqH4YpUsKScOBhe3tPkrj4pgWSJvIyDyefuXqcG8lFe9HrSiO+dqVW5cBiUErO/2gNa
	 iDm6+U0uoRW1/HnTladHFm7mVUiNchjQJTv1k1YF1LMkJ2WFF4BRudkoQbHBWd+Dkhcac
	 jts35y3BKheScgz+5Cg9xffrDVKLMfOo1vKIgOXtXWi8AN0s0OO60yUXMTrGnOgA/gVnN
	 ZWSJB4EBEZ5N6PI/6Vn9BVCHNHlp3CRrVCX62Rb6YJlqWaQG3UAmTqxIv/yQmPxkTpGl7
	 JYRwBrf77kpif8SOTzew8famkAejrJvUWqZYbK7c6rwS0Jo/KFHl1N3suxFI+BRt9gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797803715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=jDqDg9MykjNiuEluCRF97jAI9NyJUm3Ec9wQsjnInbY=;
	b=dETbWtd457P0KU+99CPD9d03dUWG6MoMn3C43cIwZn0V88vzrKNy0LiY8kiVx9UFii5/
	 5pfN1/Gn/XF1rRbvJ3/3p6nMkPdmVBUNBluHz+b6iu32KgzNYjvEckYUpYFRqUGcaasWm
	 Eh2m3hQAlcXLSoInnPCFNEideupgHV6nnVzHL+VgQ4EC8ytGGaPkEj0XM0lwEaa3hc8fx
	 cAlBcWqvQDk2391Po0hkHScqAbnT6xIx52ZbvjWxWIMini6F/qd3o0+7DjoeW4Rr2KHwa
	 SMLBC0XAzRb5i9yFiXvpftZXVNctud9lqVlmoovx7mqERY10uprYwp1WgU7lwI6KBqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0RZY/EfR";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED250606A32F
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 21:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED250606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RZY/EfR
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso36096205e9.3
        for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 13:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797803713; x=1798408513; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jDqDg9MykjNiuEluCRF97jAI9NyJUm3Ec9wQsjnInbY=;
        b=0RZY/EfRamcoPPuWakfbliS9II/ktX7a9Vh3Ssj5ed4evhzr63wrJUEfV7rNk8broo
         EVh4K3uYbu4sKVhlNSQejZQ3JETmGrrhEBHg5OnXBzdR+TwPdF8USVT4uGoSuwJ6ZV+X
         lQdoJEtzi5VVVuAUa5voxDGf4fzConWLD7d9a4yfS5r3XWn7ch8lbxNLul+A61f049HX
         mztjv+z4I0vFu8Tvzjr6kY7w35Msv8wgRBZapCsullKz/H867f1+h/5wuZutJZMTYKRJ
         eN4kne43NKiLRqrGGmDvaqj+RtZ5M1DZDQYGGeagUz+jz0WDdteaaZ2M26hO+USlUuK4
         V1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797803713; x=1798408513;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jDqDg9MykjNiuEluCRF97jAI9NyJUm3Ec9wQsjnInbY=;
        b=v6snWkIHUdV579632weDYI/VugIirwnWy6SWLXVXLdu0ZEkkS1a1DfM316McNqiizi
         5J7bEGJuIhufRcYmXlDhIM97goF1zsHehRJaGFUspzLh2HGgDNZ8qBRTPinqSbZl7GWE
         bfeA1T/W14bUF6lkzCGMtn9aWD1oXnPEbfEIExa0arr8pj3SFzBUDQ2H+RrFSo2DbrTY
         UbR2x+x8RDb0+xlnqQIhCbGzyzVHxB3w0SsbWaotKLRl5LcBKbpNfCPzMx7Fqio9h0fR
         3UwFsZCRRgCHvX7bxda8m3qv8/MboDFi4qsx+yNdvYq7l8RsKeN3hYis8UkoPkxhE/ZW
         R3hg==
X-Gm-Message-State: AB4q+uG3OEfzsZWsp3A2XH7EyIHQh6rIghurzZFkVdRpKZLc89iKUN40
	qBAXsWgcmez9WhF25QH6XTL8Hy59I5qfBLS4WlOkLRUmvF62r3qXffc9
X-Gm-Gg: AZFdTZdW4OQ6PPxE940LKH38bfBXYePDRCR9YMNNtPgMBNDPf+AJxrO6duWA3vHUAFR
	KTOEx1HwelOjWbaWgeU2gu/Fx6si4cb01kp4uh4kGfHDsAXcBKdGufhm2mRrp87wb/mt7/kJYB6
	KmVkmRDx6lbwV3N2ML/dJiPfKYMa+V2Ax7qtxVT4H+cPt2tlW7Zn/7/Rz4ha5H6eWbodte9OLbh
	Qd1QYdJXE5Euoe9Ke6ew5GDUt6JAdwUi9P1C3Mur/KY3FksP64fIUqPgqAegqXnMVnTt83OdaKv
	EJABoQfHniZd+2ewys8/CAgeMIHfyqQB8nEGXyAZf9ZZBVBYFM+Uiy6oz4JOnfHptMj8Z6SPaQg
	sH4VlNwSzM/dwQJ7+iV4bkhByyex8E88RzqJCG2BzgMay5W4vVJMhX3uo3pWGmsUSN6ljmIYVPy
	gZE3/FFZsIjP7/StPBYXee7bEJRWmVtKX4MxBDImrRPl8L+Ob531qBc+Hu87uCUdjXJR8BNAOGb
	WFbYGb2uhHlMUfcxlHeQ0HnYzGdqluopbCn6Of2YUd6DWdYtida1EudlWjm+cx7BXABtOBY/sEt
	l6g33OoMA2IMMOAUFbrWNIElPLWpwt3AGg==
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr66828715e9.27.1797803713118;
        Sun, 20 Dec 2026 13:55:13 -0800 (PST)
Received: from [127.0.1.1] ([2a09:bac1:72a0:20::150:5b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm93902175e9.8.2026.12.20.13.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:55:12 -0800 (PST)
From: Bartu Alev <bartualev@gmail.com>
Date: Mon, 21 Dec 2026 00:55:01 +0300
Subject: [PATCH] platform/asus: asus-wmi: Move TUF kbd RGB state check out
 of deprecated attrs
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-asus-wmi-kbd-rgb-state-fix-v1-1-3c2a02f99c7e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7VEAmXoVVCHODjUrQooDi0S4
 u4EGN8f/grKUVjhUawQ+Scq45BhbgX4lxt6RumywZa2MdYadDor/r+CH+ow9oSaXGIMsqCncA9
 UB3IVQx5MkXM+5+3zss70Zp+OI2zbDoWJwSJ+AAAA
X-Change-ID: 20261221-asus-wmi-kbd-rgb-state-fix-cbf5fb4fba3e
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Ahmed Yaseen <yaseen@ghoul.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Mario Limonciello <mario.limonciello@amd.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Bartu Alev <bartualev@gmail.com>
X-Mailer: b4 0.15.2

kbd_rgb_state_available was left inside the deprecated #ifdef block,
which causes the kbd_rgb_state and kbd_rgb_state_index sysfs attributes
to disappear when CONFIG_ASUS_WMI_DEPRECATED_ATTRS is disabled.

Move the kbd_rgb_state_available detection outside
the #ifdef block, next to kbd_rgb_dev.

Fixes: c683651b6791 ("platform/x86: asus-wmi: deprecate bios features")
Cc: stable@vger.kernel.org
Signed-off-by: Bartu Alev <bartualev@gmail.com>
---
Hi all,

A few days ago, while I was scanning the codebase with AI,
it reported that there was an issue like this, and since it was a simple
change, I did it without AI. I hope I didn't do anything wrong :-)
---
 drivers/platform/asus/asus-wmi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 8b969115c1335..20329c463b7d4 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -5254,7 +5254,6 @@ static int asus_wmi_add(struct platform_device *pdev)
 
 	asus->egpu_enable_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_EGPU);
 	asus->dgpu_disable_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_DGPU);
-	asus->kbd_rgb_state_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_TUF_RGB_CMD);
 
 	if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_MINI_LED_MODE))
 		asus->mini_led_dev_id = ASUS_WMI_DEVID_MINI_LED_MODE;
@@ -5279,6 +5278,8 @@ static int asus_wmi_add(struct platform_device *pdev)
 	else if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_TUF_RGB_MODE2))
 		asus->kbd_rgb_dev = ASUS_WMI_DEVID_TUF_RGB_MODE2;
 
+	asus->kbd_rgb_state_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_TUF_RGB_CMD);
+
 	err = fan_boost_mode_check_present(asus);
 	if (err)
 		goto fail_fan_boost_mode;

---
base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
change-id: 20261221-asus-wmi-kbd-rgb-state-fix-cbf5fb4fba3e

Best regards,
--  
Bartu Alev <bartualev@gmail.com>

