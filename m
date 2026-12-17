Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536564;
	b=D8DVCo7TO4JuOsc3Qkphox1OEsoVt0/93MYWxBrVYPgGYPv6NE9T92431RMZC30i6uSK
	 BK47A9V3zPlJhn/wGuhv/qKbL9ZJQbMu+Dp48o3BZ2hghI+Lp+pDCIUetJkNkJ7ELTZf9
	 CmTvhmKOGKG1ZfsUoROOvX6WDXpCdtToLNEeO/Oi/h284jqWfDEg+z48wjUekQ7Viufe/
	 OZMMx6Yo5il9xYc59RP4TBkoQYsQTdJzuhdIATXU0UtXllAWg6DYaVxaIgRG/enWq8FrC
	 kOnHWGkibCfJESeqP9WdqDeEZfYAzm0P7kniKB52tz2mrEPmi4tmIiEkBYIrL+SelcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Amv5x1JyzlSZh5VBshEw8nzhhynHwwEtvRnsIQHeAjg=;
	b=jUt5VBg01vGaj6ShFTRBIp01bOuYnb8xQMzFozigu13ds+HtnR8TpZj7IxqxeMtdggGG
	 2LvQ/Ody+d64qWOlRY1LPvOFiQbsKuzANS7Py+SC+MFcPpjAddoM4PxqckWU0SrFvvrfh
	 S0YPtN56FNZJhGEpPU2bzlllTwcwx/dQTnrIkJ0zR7PVA+4/1rS/3i5SQpaHo9jxW/5FL
	 RdZZDr/Jr76F4xH+pWfqxAxSCH5yVppVjWxWYsvbBK+yJpH/CGVy74n4kLkoR0+tg2+DN
	 IiXktf+Kt5L35SbHRthjozph0EYeDB5C9YN6dqusrt3xkezagAfHVDIF9wNJ6ABNc6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjyBiZJn;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B368606A697
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 19:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B368606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjyBiZJn
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so11746835e9.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 11:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536562; x=1798141362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Amv5x1JyzlSZh5VBshEw8nzhhynHwwEtvRnsIQHeAjg=;
        b=KjyBiZJnstxYCoZOqCdDMrYQV3dRQJOWfA4Eb+U9Gad/HbkLjA7WX+4TIB3khRXabS
         YmZCTGiQR+kIPr1+n7F8D7RA+vG25y8Ngrw0nfMPQnFZFj/O3MzFgopd0dikL/066ldo
         qvNa4KSgYl3+sotbAqGojuMi0Rcwb5cMoDEgDTqkmY0p92j85Pl7HkbZm5M1XkFIKW7s
         0vmxbT/dsun3SqdPTqG+t5sBnzPB+FBHyYVNhnam0gIa+FVYESHfgxcPH+RvdwJpaohJ
         y4dyBQfBVdpZq6VwnCUaCOdF/GxXXJyl4ZMWXgqjFSlYzQlm8u9eG7CxEaFLPgY4n09o
         VdaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536562; x=1798141362;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Amv5x1JyzlSZh5VBshEw8nzhhynHwwEtvRnsIQHeAjg=;
        b=Bgk3zPVPiyKnbDZZS1E7M1xFBfMfutWMUcfDB4/piORPegYQlreV7+ani58yyQw8j+
         VAQqLoeoxR4WHg4nt/m3fQmNwS9Ai9DtPKjMTTce4wlWh66gVWLe0LAtUWytq3k+1Iyn
         fkHPkHAzHSJuqGUwPhmuF626b8RzRkeXwWhQzMeqsCTZMgiL+q0l3ziLnsUgSSc2oHtb
         FOkN8t9c6cpdU3FpcF0P6ph8ixoucnChkE438YvdMBHTPjLEFyz9nGyilBXeCL7wQAZr
         YyId71qTgkMsxBr1LQWCiqx7GPpy3Fkmn9qx+ywheTMFS3PtHAKdIlmd56unNdsazIYe
         q4PQ==
X-Forwarded-Encrypted: i=1; AL+hErGFlG8zwpUDGGsjYanyMLENDk7gPHiEzbDWy2D8WpBVCbLfMvnDPDK8hd9afNG6ue7F1NHIMTR55q9qOufVnAUDQEwk@vger.kernel.org
X-Gm-Message-State: AB4q+uGk90AZszt78CR0hX81Kdk21b+zYXVDgnc+WBQTW++zy2Oy6zM/
	l0sB4UNrtORuMx4KNj+nGCP7ifOi1952ITE9ln1MKSnA1m/5VyZjaGBF
X-Gm-Gg: AZFdTZfkBqUqC5ts3OhRo/VnIxFlYkuRLW11IVPH3BgyIJBta4/MipQvkT7YpLIf+tw
	Nv7z6Mm9/2BjR53t/pnumv5x90a1wm0ZxsuS5QuwOKU5IAoS590m8pjiBD748KiItGm4oYAYh6S
	SVdUbO7T+gzRfxiMj86H+jubVfLFHzCYeOelUqo72TyxAvJoEDO8Er1nIXvdTVlCZPG5thFRRMG
	KVEY+AuFU7LiUssnjxaW6/vX/KxHCBwpgHGGq9Danaxdl5yQEd2O/9o7//3zBeteUFkYuOLNARQ
	Y3lG7lUZ0Lql4BelZUOJKFuzTph705NELxdq2u21VTFFgem/HQYg2TmE8tAAIOU05s8EMMYiIAW
	UuR4MexHpxXFXGUFlgDZIL1IDtO32VEOX4ilLa3osTbPtwkeO9TjYYyN34HWEuxnrT8MMmx5+Ui
	oAifzPS9gTYAIfqtFLzXdE8w5XHj0aCeVDhHqC+wWVZNc4Szs+t20e8B2Z+DgjXEz8gR7MD+H3k
	uBOHKmdgTYVAAMGMW3cKKLwTTu1VBP56TEtQ1szi+cQWlg7Uxe9GEdJuYP1gLoR3A6g8M34YWvC
	qmcVwepadeCeGwJzmsu9Ifo4HdfMBrALDqQcU1xxYCBnPMpcYSKIVqSLQble2BReOstyk43JumJ
	hq0MVxGjoxwWMZVaeyq/Kf0RkgaNErslweckMagGWKdTRMv4cymdTbbccB2sWbGag1w1tKKnZVe
	PN8tfx6rTEVVuGwKMI6Z7IM3oxkUCrrwVM/7vZNV260gMNWw==
X-Received: by 2002:a05:600c:3515:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd9e0bb2f6mr59638645e9.18.1797536562372;
        Thu, 17 Dec 2026 11:42:42 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:41 -0800 (PST)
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
Subject: [PATCH v2 3/6] platform/x86: huawei-wmi: Add keyboard backlight support for MateBook 16s
Date: Thu, 17 Dec 2026 20:42:33 +0100
Message-ID: <20261217194236.15777-4-christophm30@gmail.com>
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

The keyboard backlight of the Huawei MateBook 16s (CREF-XX) is controlled
with the same \GLIV and \SLIV methods as the one of the MateBook X Pro
2020. Setting the level works in the same way (0, 2 and 4), but \GLIV
returns the level in percent (0, 50 and 100). With the existing code the
brightness would be read as 0, 25 and 50.

Add a quirk for reading the level in percent, and enable the keyboard
backlight for the MateBook 16s with it.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2 (was part of 2/5):
- Rebase on commit 9568b9489f9d ("platform/x86: huawei-wmi: Add keyboard
  backlight support"), which leaves only the quirk for the level in percent
  and the DMI entry
- Trailing comma in the DMI entry (Andy)

 drivers/platform/x86/huawei-wmi.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 7518d5faf3a4..849f0df585f8 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -49,6 +49,8 @@ enum {
 /* The EC stores the keyboard backlight level doubled: off/low/high = 0/2/4. */
 #define KBD_BACKLIGHT_MAX		2
 #define KBD_BACKLIGHT_STEP		2
+/* Some models return the level in percent instead: off/low/high = 0/50/100. */
+#define KBD_BACKLIGHT_PERCENT_STEP	50
 /* Level byte in the \GLIV result (KBLL) and in the \SLIV argument (SOCP) */
 #define KBD_BACKLIGHT_GET_LEVEL_OFFSET	2
 #define KBD_BACKLIGHT_SET_LEVEL_OFFSET	2
@@ -63,6 +65,7 @@ struct quirk_entry {
 	bool ec_micmute:1;
 	bool report_brightness:1;
 	bool kbd_backlight:1;
+	bool kbd_backlight_percent:1;
 };
 
 static struct quirk_entry *quirks;
@@ -144,6 +147,11 @@ static struct quirk_entry quirk_kbd_backlight = {
 	.kbd_backlight = true,
 };
 
+static struct quirk_entry quirk_matebook_16s = {
+	.kbd_backlight = true,
+	.kbd_backlight_percent = true,
+};
+
 static const struct dmi_system_id huawei_quirks[] = {
 	{
 		.callback = dmi_matched,
@@ -172,6 +180,15 @@ static const struct dmi_system_id huawei_quirks[] = {
 		},
 		.driver_data = &quirk_kbd_backlight
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "Huawei MateBook 16s",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "HUAWEI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CREF-XX"),
+		},
+		.driver_data = &quirk_matebook_16s,
+	},
 	{  }
 };
 
@@ -358,6 +375,9 @@ static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_classdev *led
 	if (huawei_wmi_cmd(KBD_BACKLIGHT_GET, ret, sizeof(ret)))
 		return 0;
 
+	if (quirks && quirks->kbd_backlight_percent)
+		return ret[KBD_BACKLIGHT_GET_LEVEL_OFFSET] / KBD_BACKLIGHT_PERCENT_STEP;
+
 	return ret[KBD_BACKLIGHT_GET_LEVEL_OFFSET] / KBD_BACKLIGHT_STEP;
 }
 
-- 
2.56.1

