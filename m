Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735077;
	b=zvAFsmwmz8pRF6+yRg/KFVMtVx6cgALnuCkOBjePblFLKtylJFIvOWJEJY0uKUYRtLZA
	 wAzb+LYiU5/ri0t7pMK8xCz8paT4sbp9W3VhbgQkFt1btJAFR740QOgGjajZP7xWQttv4
	 SXPzmB1fds2/VM8o/WBpJHbMWvxltJlEbVqL4b0laBgG4jN+BLVwkoj+u9/e76rs0QlwX
	 AqG4gJCY+rO6HD1V1b6ZO+ZQYxCMfQgkHCtFv9YFmsvTzMG6CJIMH4kXqA0JOFk4t2RXU
	 0GhF5zxpOSj/eEJ1076Qc/zsJee1hFvYCRHX6trt1xctUi5lXh+ay9iLvUo6dNnIc9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DN7DTKG2d3K2nYIZskAqfwV9xtPi/KglrHkbD0E1B8Q=;
	b=mhTFvdpUo73LCFITOH4TBJwHASojlJAbhiWmAsnyUBpR81SMc11B40AfNSWyfGcoIqyR
	 py5figzNVZMVyWdktxFhCZRpyE/BbnnhSjJbg081okM+3dSKY8sG6cB2LqdsAQE0YreSv
	 PXOzLNaYLGI1HH+dc8eWqrlbZSe0Kmnsk1pu7jvI5nzWMcnId/L46DFe5JyeerR+sj4ur
	 jEhKJ8rh56J3/r/kqPk+uT7WbZtIBT5isKM2XzWTlCOl7Ja73Yh0HaQXbwHgQEdzq3Nok
	 vDVESASrHHh2osveRXl0nJPaxpH7f/urLGv50PnX00y9b9LVLX5zfS6Lb+DvfzPqJVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kn9XxNcL;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A377606A334
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 13:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A377606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kn9XxNcL
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso43682635e9.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 05:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735076; x=1797339876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DN7DTKG2d3K2nYIZskAqfwV9xtPi/KglrHkbD0E1B8Q=;
        b=kn9XxNcLErYnkUJ6+RpbTW3NDJcoPYDo39WLmnGEdFo2ejp0Ynbw0A9qqGC3iKmJ2y
         4oA6L/vfrlv747dY8DpEs8+LjBD3fvV2alasAWCLwHtMLvhxagSixicIZ1UfmifbBbVH
         UnmT9iUzxbBkae+6rz/cWGysywaM8150Y0ZlDiHq1CL5O9coiBIopPXAxQHXthwjdjKU
         XrE+pvqvuDlwkPVA55gy68z7l8WAYvlrj6wqBlwhvgLFhs4Hcq+VUpv4mGZRN+C/zZ1y
         omOue7Kl8hwS1M5HfiL26fvndcf6qDpBxVo/3E36qb8d7IT72gzPdbYl4xAPB8WxHnk9
         WOFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735076; x=1797339876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DN7DTKG2d3K2nYIZskAqfwV9xtPi/KglrHkbD0E1B8Q=;
        b=Ybx/PSkTaXhr0fx/SeSSq7J6Q0sU8wN+KIcuHm6FfRotGUNbQ0luu/nKWNn7sMbEHf
         E7KE0JFQT6JV/gtwSlhQw8cVEuDSF//qdveEPvDEBdSs1GnmVH1hZpecddHkmjSp/Z55
         GgwfYBgk1tYbJcTM0U4bh/AKNpmgXvArUscTUtcB0I0U2xLD4iGusoz5xfNcxRGkbNGj
         U4XEKw267mCkacRvI1hpvbaUohbqaoOjWwHyeAQQGChkOKdHy9f4MbjrTRhJDKoXRUT1
         UJ7mhSad/3sTZcdFXPVHHlUSiuWpkDkHauer7VU4WkRFnsnMSDgsGGeS/iRFwvMAjIzP
         zrXQ==
X-Gm-Message-State: APuU4Z/ZvjjHgVFay0EeAEGO33qprGP90fn2ybK2SKilL7AflHSxo3Q8
	/TSkLW8hJeAPnvatVtIAqfB4P8fZp/FYm60Odl7ob/tAut6SOGMSOItVuw7xqS9V8wFryQ==
X-Gm-Gg: AZFdTZf16K9Sf+Hi5XIfxmkLn05Y4FJq7h6v8G4rwKnAF0ktLs3VqDrazRvkM70iHUY
	h8elJYdzrHl//O4NN+txSLLGq/LR3ogrssEInZHpxCgKhW39v09PKLjGyz/o8ThJimVYSXmPp+k
	uT7Xgg69R7IHtPGf19iighlEvza5kOvMzz+3ts1T9r2QGphfM347EcjZelTCzPhTfhzNPOalslU
	U/VGNi2q1UlGSbI6fyPFUq7kfBp4YxbqGGzbHE56T3hZmXFiJ4pzDjN+BoZwyAKBVvIhCrVb9CL
	zTjPtgd7jjfeJ8fMNfjZ//I8M6ag+lgygqDs1tDC4G5v6ZpA/xJo9jnBqLAjLnofVYt8zLsjtaB
	ZdE5fHrgccobd1eE/VDq5kp+mBGhWwGOnJidj6yqi1QtmS1dd1BTcCdhIANCf+eOLuUCD3Hh+W1
	qqspDpsEDG6UoZjuljc3bTdqBPSQTaPZ3YB94zSUQ41Rbp+akAL3rpgDLlBI9vogp0hlPk+jjZq
	YiVCz3zZ8wlYe7miFOOZn+75hRXM7YO89McYFV2Z18mViX+tEeRE5pTt3HyFsvZBhLU6mq7R5eN
	b4QDU0gxVh5Hmt7TOvULFp8=
X-Received: by 2002:a05:600c:6219:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bbeb6fced4mr262912475e9.1.1796735075370;
        Tue, 08 Dec 2026 05:04:35 -0800 (PST)
Received: from oslab.. ([23.81.37.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c126fcsm63685895e9.4.2026.12.08.05.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:04:34 -0800 (PST)
From: Tuo Li <islituo@gmail.com>
To: corentin.chary@gmail.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	Tuo Li <islituo@gmail.com>
Subject: [PATCH] platform/x86: samsung-laptop: Fix NULL pointer dereference in samsung_sabi_exit()
Date: Tue,  8 Dec 2026 21:04:16 +0800
Message-ID: <20261208130416.620682-1-islituo@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When the ioremap() call for the SABI interface fails, samsung_sabi_init() 
jumps to the error path and invokes samsung_sabi_exit().

However, samsung_sabi_exit() may call sabi_set_commandb() without checking
whether the SABI interface was successfully mapped, resulting in a NULL
pointer dereference.

Check samsung->sabi_iface before issuing the BIOS command to avoid
accessing an unmapped interface.

Signed-off-by: Tuo Li <islituo@gmail.com>
---
 drivers/platform/x86/samsung-laptop.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/samsung-laptop.c b/drivers/platform/x86/samsung-laptop.c
index 18631e96bb17..2bf1a1be7853 100644
--- a/drivers/platform/x86/samsung-laptop.c
+++ b/drivers/platform/x86/samsung-laptop.c
@@ -1402,7 +1402,7 @@ static void samsung_sabi_exit(struct samsung_laptop *samsung)
 	const struct sabi_config *config = samsung->config;
 
 	/* Turn off "Linux" mode in the BIOS */
-	if (config && config->commands.set_linux != 0xff)
+	if (config && samsung->sabi_iface && config->commands.set_linux != 0xff)
 		sabi_set_commandb(samsung, config->commands.set_linux, 0x80);
 
 	if (samsung->sabi_iface) {
-- 
2.43.0

