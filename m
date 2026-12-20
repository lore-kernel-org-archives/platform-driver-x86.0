Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727462;
	b=HdECHNzIaUi036wiZ2u8Ih3kyY4d2cz65Eg5+hKpHXQa8WYz57ERIQS/iKSSgz0TD4jt
	 vXkSPQOxtQvJWyB+I5OPezUuhxoGKSY0++cQSU//dCI4Rt7v67CHQDLejimaVmtFfVX3s
	 kDPogul3idtrLkDHZ5OL5icswxlUziB6WOwx5zeVKavJjP8r52+hl9/g02B++rrpHwKfZ
	 sp1Nc2jebY9ggG4i0VaJ8fc85gH/PsQ0a3qLWdPfdr3LDxaA2tZRE7Mcr/79Tgjpu1W1p
	 UtDZeP5iDgyflMC03A27+KLLZs+GrqGogtFtamn1QbmamkH1LO8bRmYLr5nSwNPTvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
	b=aIdRHmOndhrlzttL5xx+LhvPI4uMF0iU88pcqb69L/JzHzdeBpSC2oaMBVQAqg7VIBAP
	 UcvUvwuIDxQoMdLP0bk/gdkSEiYNMB91BASbXPC7HsNTmUWyvbNR0+lr/dNlFX6B/aGoH
	 g5IXMA3AvZ+rF17sUJH9NWRI+tWu9FOaH7g4zuKJ0Co+7+Te50j3ESCUpzSq95lEvOK8C
	 AYeHTaIV84v7mcIFuY58n9NTHfq/ujUcFgTJAt0bgcYnI9k0SQkNKC4PeVjl9Rh74ge/B
	 6/J4G+XwMR6u8cu6xWw3TSN3sKq2cUEjwV0rXkbhYkBUGvB19S+5J8rhyztk73nZ+dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QQOVY/w2";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF284606A32F
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 00:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF284606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQOVY/w2
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso4157075e9.3
        for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 16:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797727460; x=1798332260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
        b=QQOVY/w26t2SVFGWA1IQDtmG3tkMAifyQ8JWrOPb3WPiwq7FUpnf9mNKztUqqCr9yv
         fKJoWu3Fa49/XPSinTVqwWalTbDwqH5qrSU3wcyFLRvjRp8AkclUtRRapwdFjGksmU6N
         UEMNnkHYTBGlxkRRlsJk7yhj1a+SAN0izh6EnfK+GwBwNE5xyRpOv01uKGjZ+Uxfkrtu
         25zAJE6HpLVPJ6ROeChU+3FVBcUZTfyRZGXgI9BIAsq3JP9U1JtgrE65rOoSQOscEJAb
         lkMuyZLbP4hr0VrkS0fUXTc7dY05+lvptsFPzoYB/kaolBFm5PDFw14LmIrWXwZc++MT
         /XDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727460; x=1798332260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
        b=05GKvsCNIKPfHK3ABEciXPL9KfNr28NW1vJdiBXV0+9KUO6nxsVTTL5jg/Wdws9L/Y
         tYRHcAfPN+dnwXPv4fzNmfS3aMvSAO1R/cQ8uF9oer7KKh+Wu+NDnmohXzdoNrvQL9re
         Zf8FjS62MJsreseLnh+cjCpxSeFjxaZwMAAzE1DJs90XooH1QSPETm6mIGmm6o77QnfB
         ZeqliJfuAOLJmsvjkfqzl+n5coPWtG+A0MgVe1im4GSSIFAdnvN2t9hOutn8CxhNxpMY
         66mYaSzQK73F7taeGsJYUmXpf2SqkwdkRAK9OQVa2yBdHMxT40aFEA3BaEqzsv0BkgiH
         vf2w==
X-Gm-Message-State: AB4q+uFyylQI0VZJvdHuyVEf3AZiHUBz+ULr43nja4hJbakARSb6c18W
	TRqSXYIJPPb39lQwgjq3jXHjBEmaX9tnLUnxRCXf/jo1KBswYFDfW6vN
X-Gm-Gg: AZFdTZdYS1kvprP6roH5VSxfyS32fV3zg6CRGuXGuXCQo8mh6QHOlqb3e1M8KIinT0W
	9Ihy/bAI2Li96Ccuqo+bxKVnTlvVTcRGQpY5DEwl2WPmUeaj/rS2BQula0HSVDRoWsZjNHHgOJx
	u5GiAjaxgkj3+LVhhHoJQ7nacjw9f+VD4SibxWp1dvGzNqiog4NhKy+RImlqCEJE2mcAnr3RPbK
	Jb6WGgATUKV9pxeMZhYb6zxVAG7pec0MP0kBX9PArr98IVcrEwscYe2bwJvNXetFK3U7As3NpjX
	RhDG/hn1GL9bmnVPR6OINnR+jsRAxhp7cxpcYWQ4GQ/dxKUbJ2wfuRDgIW/srxFCLUV2zPg1NsR
	pwo2ybb+ImsWQ2K+ruCLYp60pBKQLA3+QUJdoC24qhgzzxGlys1D4atxwl6essuMhalo8kKL3ik
	iRX76+ZcV3fa8+2UOTRX8MZGxSsU+Du251A7LnbkS1iCuDkkBinXnqhUaGSfd+SCiTbiYBdCwJa
	7iVIH3O6Ul/Qp1cp4PhwPcroZnBDdhPzuYb9CDgPHfI+2F+E4ovfCkVWBJBBK2A68FH3TQhoynK
	iADwEl1SveFtfL5foIQ30uHXhGjcIAbWj3gA7ee3vVtJKCeN++N9R+q6gBmP4zXxo8j0jGMg4N8
	=
X-Received: by 2002:a05:600c:a47:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bdb248611amr54883885e9.0.1797727459971;
        Sat, 19 Dec 2026 16:44:19 -0800 (PST)
Received: from localhost.localdomain ([37.167.135.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36873absm114220895e9.0.2026.12.19.16.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:44:19 -0800 (PST)
From: Luc Bertho <luc.bertho.kernel@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	wsa+renesas@sang-engineering.com,
	Luc Bertho <luc.bertho.kernel@gmail.com>
Subject: [PATCH RESEND] platform/x86: dell-lis3lv02d: Add Dell Latitude E5510
Date: Sun, 20 Dec 2026 01:44:15 +0100
Message-Id: <20261220004415.55748-1-luc.bertho.kernel@gmail.com>
X-Mailer: git-send-email 2.39.5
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

Add the Dell Latitude E5510 to the dell-lis3lv02d driver's allowlist for
the LIS3LV02D accelerometer. This enables proper sensor initialization
and functionality on this model.

Signed-off-by: Luc Bertho <luc.bertho.kernel@gmail.com>
---
--- a/drivers/platform/x86/dell/dell-lis3lv02d.c
+++ b/drivers/platform/x86/dell/dell-lis3lv02d.c
@@ -37,6 +37,7 @@
 	 */
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5250",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5450",     0x29),
+	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5510",     0x1d),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5550",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E6440",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E6440 ATG", 0x29),

