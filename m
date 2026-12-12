Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083716;
	b=w0hr5FgOLRaWHmEwCkRBC2qtMJJ3bBf4+KUDnM7tCPRi4Lpoe/DPyG4GtWx8E/J749O6
	 x9V613zVT978UCLcMQQ5cPawu0ZxtSyobFsRivtEYBTQxpXXpvqigulqcTCb4M/cCDKLt
	 241Ppmf6NKLZjy/4PNOsje6Ou2ROL/J2ljdTxqGyhg2gYnRTz0m9jHGn7KyOa9aI+IcD8
	 mbsL8+5U7YwayVensMPkPyZiV9NLG16vWUhkV6pcexWx7A7m7qqav+xZU3N2k/6kIwvKv
	 dLl4eOL8mWVTgJYjXmhbYLWdc8llizC/jOgthQlg3sji0kcXudcSJM0iB9bfYboleag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=suYkNTKJlorE68aVx+TEs/jZmCf48OaI5E6JJTRsJHE=;
	b=lnNHqkdygG+lyiwIynUNDRqsCI807jlBoHTqTrpi+bGxdsHaVgBkT6plQ8eW8x7aPGA0
	 +zt3snsBYvwTHiSj49nqlLjuSWTePmyFujlXVQl13q4fsMjeGZ+wc/6Eo+pi9yrphmcQA
	 T/uqP5fbPS9vXWVMdYsSw5EVwiQLvMCwxPUAtqcmLpJK+ztsGN8bUaubHLDqzJKf7TiWA
	 O5+q/MeHu0KzX7j8Y7m3Z+wOdvvZSaCe2ku0Vc6IolCYWVyjm1/lIaK0T2o8owvt4o8/I
	 ryt301wANnjJhoinFqEsrLauy9nkg/XqCfM+fxb2gTQFCivkGYAqyfHZjdRVwfSJGzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUpbIQoK;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B535606A32F
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 13:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B535606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUpbIQoK
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e09aa5264so968533f8f.2
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 05:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797083715; x=1797688515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=suYkNTKJlorE68aVx+TEs/jZmCf48OaI5E6JJTRsJHE=;
        b=DUpbIQoKHRphF2vwBJQSezHoTR01KEE0Cw18aPCtyGvL5R6YA8dZ37vKgcaLpxFKwr
         TX9uQyorLdFbHw2aSRAhz3v7Kgpjd5CMrz4HEwse9vgDlu2MSh/FhGvhOKoSRHxpCeYh
         mw9hZpKhlc/MTuB5W6hnmKKpv7f8kUzCH39FRH+7QF6onjKu7Zf5G1OZZvsyNk/DfoB9
         ldfBUAnfPfPJxQsob0KmC4JhioLOZHtgiyZmKl3lH3HKLpDWrzzAnUBRpxPgyOvGpb3t
         +9WbwsrdH46Ae7Hqh4oEtQnKZhKJYubeL43St6EiW7NBTEQFtta9F0LPcy6IYIDOagyA
         ntgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797083715; x=1797688515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=suYkNTKJlorE68aVx+TEs/jZmCf48OaI5E6JJTRsJHE=;
        b=upLhosNy3hTiQhW1UE76ohhevxPY0j4Nmt4X8Ok03EdxBe8o93IvnP8InKDsGkHJih
         JnLKbqZeFMslFNP5P7IfFxKex0r58K8LgV0LMoQp6hV7O52Cu5K24npQwvg08VvLChKQ
         9svocyKQbFpcAhwssJ1TSP1owE31brs2uvh4vAxxNXFgLSA9d0Fl+6FdY6NhsnksKiSt
         Qx2BDGbEMqCbNmJCa2t0j9W5h4UAQapAXEeotWfQqt8LBKUGAoTBiraxV/D+Y2pAk97v
         ygIkPwK3yTqkJryNWFCobJ4OdZSYQvT8xn8qTxWbNfp7Rybwkz1UhXAaQPi1SgEpRNwE
         /qeA==
X-Forwarded-Encrypted: i=1; AL+hErH/ZqDHIvMd1Pz/ZRSBgoLIUWPhCMDmz1+W69y6T/F3AqZnPTO0vj/gj9ZfGyWuQUzYNwwuablUit0vEHNou9u99i42@vger.kernel.org
X-Gm-Message-State: APuU4Z8jbS0tAjkdRx4+G9LsH9M6ZFIJoXTeUPHgmeo6vGuV9vQb1u4F
	4sm6P4ouKVj5PHkXh7X4dxFeWhHejW5xkM4awzSukyTAj7rfw+y2+nDqxoznkPvknxI=
X-Gm-Gg: AZFdTZfep2WfnUzJAI1yLiOsmsfOpabBZZ0KH6pFUAehUXsUTNcN3JM0j+TnlJeC/gB
	guThVcCJmxa3z39WvV6vOJn/juJRou00kzRbUrAGWvLciW2p+h2x6w1aD/yAGf8kldn/2tVgW5O
	4x41pEURrJwHfmrz0hvCg0Qa2ai2fYgiXz3y+AiOksReV+PfXBybWUZQ3BoA0BkOf80dQB/DEZE
	cjukZM+ZGK6wYasuotgVnYoXv3QrNOOM5If3VmhDiIlb/s5o+QIF809Fk9VCHDLm+LjDyGqGsAn
	s7shYgirrYj7Mejd7y2R3ZtflvD9Ric+8HjuLt3vcFTe4kV+6s9L9IcRzyHs0sJ/wslrwI7eJgy
	xPzCMHLCR1lRrOvmMlmOL0zgKfBI8vQzVq0mNo3Iecz+HpBWGKgyeVZcW/qEIqU5dDwKeu5N1DI
	XGmEu2dT9PYjb/I0EqHdSNz74julx8jzmhVrc1b14QpyPBz/skzWnRRLmqlj1xFxZX0EJmfV/iF
	4ZPuhvRdowSOMzblecuZTyoxJ5fHB4ZFGuPQqUIbGtyHAo1V7yTcGHV7Tezf7bfCMIhadgz4pV2
	x+QYXYIG7dK0WF4HsyvcLOyFw2UiOGcs5QchaTyW3iVy+3aZCZDQCLSiIG1uzpFj67e1mzMZunu
	jeiyEP+jyxxt0X0YOzT7knCSJp0biYszRtZMenxe5u9hakiE=
X-Received: by 2002:a05:600c:83c7:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bc368f4d1cmr21556735e9.34.1797083714787;
        Sat, 12 Dec 2026 05:55:14 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774f7dsm118097175e9.3.2026.12.12.05.55.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:55:14 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Jelle van der Waa <jelle@vdwaa.nl>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: acer-wmi-battery: Enable health mode on Predator PA08-I51
Date: Sat, 12 Dec 2026 13:55:13 +0000
Message-ID: <20261212135513.55822-1-mezigore@gmail.com>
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

The Acer Predator Atlas 8 handheld (PA08-I51) supports the battery
health mode. Add it to the DMI table so the charge limit can be set
without the force module parameter.

Tested on a PA08-I51 (BIOS V1.05) with the charger connected at 87%:
selecting Long_Life in charge_types stops charging (status "Not
charging", current 0 A); selecting Standard resumes charging at about
3.35 A.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5); I reviewed it and tested it on the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
 drivers/platform/x86/acer-wmi-battery.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index 431f1bdc6..f7cb3a245 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -381,6 +381,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN517-54"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PA08-I51"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
-- 
2.56.1

