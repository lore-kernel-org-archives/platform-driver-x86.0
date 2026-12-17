Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536567;
	b=iMmHBv22YB5q5rv7bWe8IriTbli8rCRjAh2UAZK1rhzyIxdC1ktsd29u2DFM9lsipJMa
	 5iispshmxQ7Ea4JE7bz54hPUvsXnmeJApxCG5flx6cIeA6yg0TztrZ/q0IMsEmK8FbZpY
	 TdV44XFDS07fg7dZNfmaTi//dlhXnaolqAFN1+dJP8fJww0z8vNOX/n8WJspNYZdxTQnh
	 chxNK2T6fBR3cwAmFo+1fX7cSYlgyR7BVf2smCweF4r2DnJGTFAlHpAH0lawjVjs8Dykn
	 cfM8axsZ7u5RLKy7RmvCItllfP2A4ynF784zv3rUGGofnAL6uX1tRyn3FyulRC8PG6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8ujvrap1eIVCdVTvriZx7d3YtXbsLyvzOngIRTjdh4w=;
	b=KuMAnQ9Y45W+9pSSCm0bRQxu1UQK2VNGnjm9PtYaKJagXnlsI5/SNLZaW2y7Ls5NQHFR
	 poD8DaOKsWle14jaDP8pA7DFTUNAMKNal36y9jqUVk4zl9bjPRMU25VmONVSkarMamrGr
	 vW47RVOaQSh6jQH/WgLEKZwsuTt3vIHjE1uN7IVmrvXoZx9P0iH01W6JAoHqXLfWG2pgK
	 V2/NcChXpw1dgJViQlCr6K4Nj6J4r+IxxXW6NjZaZAHLWES/+cbF+86nGZBsWmb6Ip7LT
	 URA2DnKY7GaGJJZBJsg0uNu2VNXr4g0feXF2z24345pJ6CJVPz3GuNWRCb1rOyhv8dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lG6AJ/vs";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF05606A6AE
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 19:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF05606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lG6AJ/vs
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so10137815e9.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 11:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536565; x=1798141365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ujvrap1eIVCdVTvriZx7d3YtXbsLyvzOngIRTjdh4w=;
        b=lG6AJ/vsi+RKe+6VMHNAtlq4W/QLE3eDt4JKGYgfzO+TxKc5KaRyWSfwtVTI3rotLw
         uYvaqwWMLdOVRT1+Eo6OnTtwssTBAppypLb7lVlGYq2UftFFrQGKEdr0KioUwVYdLZjf
         SBFhk/lQuny8QlT2FV8URdF8vcGLucqWqyhHTewwYX4IT6K1M3Sa0KGoxBAvDVUWjbP0
         ETV+n9cBn5xJ8edcz48cV1C/1ng6IcJUVh5DfheKU5ZW7bkSRDebPv+PVq26HolVEZwb
         DCtYYyXirj05Cx9e5YOXyLsOmdYqR31qsc65aP5yAOVpA633MDjrE3U+0x5cnyHOPHoV
         ivcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536565; x=1798141365;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ujvrap1eIVCdVTvriZx7d3YtXbsLyvzOngIRTjdh4w=;
        b=n3kTN9Us4RQ5MsOzOHs6UVlm2skAfrFCRiZWNF7X2NYVgkrtnhYb8hvjJwH3RezMLg
         0Ww/vVs/bBHOOM1xMxLi046BLLcTTYRw20EUFE5fRudyg9mU4pRS6kss+sfCoYGljfF5
         H9t5WBTOCMNMNqdiwXcUVqWOcM6mxOfil0L4l8YnVlFgXWv4yWVIdBbPZopZsjKgEATe
         3E/7AmLoHdJAYvlMizsHuLOgkwK1gaNeefe6pHPZJF7gCcAbsFa0p4R+610OpubVcPXC
         3os58ulJ2U74OBUlYM+PpLqY4TtaWFE86ZRcakX+3l3ClO5l9yjlxp8x9cxbNL5O4++4
         EiLw==
X-Forwarded-Encrypted: i=1; AL+hErE8SY+PN7plyBA2SlMMQlwqlzwyYLNajvHQFOYRRyq39e2XCdr0esSquas1XDxUdTqODnahyJW1fTLk19dlvqk6hcOE@vger.kernel.org
X-Gm-Message-State: AB4q+uG8m8VZ1Z+TKwJMvA5lbUBAwtchT9dzEtVBTn6oGTnKo8hEaOwI
	2QEK814UN9emLygk3hqNclU+7T9dufv6zQWtPWYl79DPHuamQxWZLAyJ
X-Gm-Gg: AZFdTZdr2+9Fy5jar7O+M/4WMFH1tu0KRIp82x2T0Dfa3RZFEKrf8AYeydK9084nZ7B
	Jhug30rz26z5BAVQ3I5A0DGMOba0KbV14py0U24oXfyEbLYZouu0JpU1lOdMuJnBqqashilK/1S
	baxwFtUJ3Wr+xITdZPohfcgW+RvCM/iDlnpBagFWA8mDZZ8eZwKBIyV+m9FHFJ0w1/HJgbQFAMY
	88HqkWRQuYdgMmbTsg/oDOt6xiggW3vSpfge1Q2AQcfFVmKwwDnaeGB0MsOwjADafnwlZsG7pB5
	HlazRd42Vae0AEr8ezqmSELuINL/zIzrdlSE+gBqTP1DvKRDrUBd49gn57TAY90lmGkVGFZC8qA
	hwoPIf5SRevbFQJSgNLQqtABIjTVY1NnKqbA0v3SyWDXLa89szsQ14L1SipXfO9p+ssKMhyEGrI
	C3+GOSh8evjQ0Ft4QR3UcdxAlcHVjqBRQkmjCLMTOvZAChXSNxxazSD8ERVIRKOQQ/FzTDtY4C4
	aM3N91L3I3xVfwpWO/aSrFhJpm08M799S3rtgTiyt8x8u5BYlVLV1zeP27Y/A0xbLr9jlzV5Fuu
	j8soXEvHyG3QgAqLitOS2v7vnzteqBWxgdcZv1ZHJ41/1otpXmtGO8fs7uBTI5LNYo+B5618veN
	+iExbIviY1q1zy3LzG748mpkorusKuu5GORbeq8gOGSoz8KvQ9daL6OCUSoKUXH4sNcn6yBV5SK
	DlqKJckEYGqGYbse44k9mlseVkG2DYu5GHeUEnxSbO0jzIpQ==
X-Received: by 2002:a05:600c:4686:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd9e0b406bmr56130225e9.9.1797536565403;
        Thu, 17 Dec 2026 11:42:45 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.44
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
Subject: [PATCH v2 6/6] platform/x86: huawei-wmi: Ignore EC events 0x380-0x385 on MateBook 16s
Date: Thu, 17 Dec 2026 20:42:36 +0100
Message-ID: <20261217194236.15777-7-christophm30@gmail.com>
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

The EC of the Huawei MateBook 16s (CREF-XX) sends the events 0x380 to
0x385 (EC queries _Q50 to _Q55) without any key being pressed, sometimes
several per minute. Their meaning is unknown, but each of them causes a
kernel message about an unknown key, so ignore them on this model.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2 (was 5/5):
- Bitfield for the quirk flag

 drivers/platform/x86/huawei-wmi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index e25cc35c47f2..a0ea4014983c 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -75,6 +75,7 @@ struct quirk_entry {
 	bool kbd_backlight:1;
 	bool kbd_backlight_percent:1;
 	bool kbd_backlight_scancode:1;
+	bool ignore_ec_events:1;
 };
 
 static struct quirk_entry *quirks;
@@ -163,6 +164,7 @@ static struct quirk_entry quirk_matebook_16s = {
 	.kbd_backlight = true,
 	.kbd_backlight_percent = true,
 	.kbd_backlight_scancode = true,
+	.ignore_ec_events = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -1020,6 +1022,9 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		kfree(response.pointer);
 	}
 
+	if (code >= 0x380 && code <= 0x385 && quirks && quirks->ignore_ec_events)
+		return;
+
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
 		dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n", code);
-- 
2.56.1

