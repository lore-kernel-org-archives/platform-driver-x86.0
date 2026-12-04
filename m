Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426713;
	b=O5gqhuIkXq6rr/rxKChF0P7tm7q1vAQ4dHOrdpu1fVhwns4jtZ6ZPbRNtyGZQM8kHBnS
	 i2iiqvY4ut9q1uffvBNBbw5hVyZzn7galrpmZ1Mz4NueJ4BpfbGcAKNRai6I1A2p5q843
	 4F+dqs6XWj44ybJ2r4ls4ToZYGyvepLypREV/JzOK6QpSkqPnHvf2HCQxiu6rpHGlzVoE
	 OERti8bVRMLmoAQzr+eg1R3iYSpm94mb5+xolilWNMkVfGC2YbH4pzEN8jfiPKZLS4eRj
	 wYosG0F/Ku4rFy+3kz3cvoRGMDCg670g9i4nURIyiU5Quh6wEmkTWvxgpAIPth20lBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bLIU+61B2vTmWw3kprDqg4NmU/8vMagjXRzmEFpdNfU=;
	b=CdYpCQIIMEo1AJdpmxmC3QXdechdTq5MvGlcVF6bdW5v5VYcU9foxZ4GJCh0E04QP9qu
	 H/ofHDCAsXy/vb95nYSEPTFTT9hvGG2fWDhCbp3WpVq+RPB5Qti2Tmmig5G+NnXIFrOly
	 9Eaq/ZbqmBeKp4d7RSFv0bpxH/ULX3ocx0kbZdN4mrwP1ZaA2ycLvvsLQPnSW9y87YWeE
	 ukHoOC267uX9zoyR6utYsGRlY6FBrXkuzODf9mU3DzSsJV1X3PEJIpmZWI571GhhAIcFW
	 mca7IZMu2whoVEKxOnWx+jhirdq73C0wtAj0+mBF1z91q4ac0GSbrCnOcKbuohAb5Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQf+Kjzc;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59A8606A322
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 23:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59A8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQf+Kjzc
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b60552bebaso14396757b3.3
        for <platform-driver-x86@vger.kernel.org>; Fri, 04 Dec 2026 15:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796426712; x=1797031512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLIU+61B2vTmWw3kprDqg4NmU/8vMagjXRzmEFpdNfU=;
        b=YQf+KjzcKWJOFQ0mUYG7rZtQy7D80uiLwwMqX8xX7UMZeF7X+xGGBW/THw1GIhhuGa
         /wkm78HASemdOlyGJv8UZbMdVSKNoTJv709vDxXNrxMMXKWgALj9qmUkoVzaPJ487jlG
         IhNkXSVH5I7URoJKIQdzbvj4/EeZ2MCrZgSfMTFrueTyf39Ynwl69QqlrypAKqaVaL2G
         hI/Ww1BSJ1GMHWWEo4c6fltXS4uNQy8fFuNaV13WYn1XxhMaFqpZK39jjB5wzmVYN18D
         Y6cea9zQXuOokJPzsnr+qFVqKn4lTAY7BjUqM9J9o7K6LaH+Ji5O/BHeYxLR+YEVIE5H
         UgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426712; x=1797031512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLIU+61B2vTmWw3kprDqg4NmU/8vMagjXRzmEFpdNfU=;
        b=tPeH7b5JpTYSYnmyhac5joLOU0tcYiJkoaLI/7IHyKxIyLzvyx/uhi4p2wzWA64B8h
         Oodgb6pRac4AjbhBcdehQ4/4c9jIKTASENV3G5k7tzAt86IQ+ERwoorzZreyrhYLmDut
         PCO+DJEZ4GZNBZhczSaPjc9lynOAI+oPnYB6dzrilSleO8zV241ZZ4dnW8NbCo4JO9rv
         KZGg6N7D41l7BOYlZCBcQHr1SyHThstftdNfMF67Nr7QqYD3x0JdDT+yzgftgtyL1L/J
         YO+LBHAGF3pGGOF8IMxjyFhiVcC6ejVIXO3FVoHVv+Hy1vsfE7W19T7vEJdl5BMfMJ8O
         sO8g==
X-Gm-Message-State: AB4q+uG2CfXOaSvPPFLuQFduR+LTGHEiAk6KysqigEvfb8iyOVj64nj9
	/6E76z9Sk1X1kYNNSa2BpdfXzeOgw6mT8dvAyZMFwgpLudIaA8aD4Fq6
X-Gm-Gg: AZFdTZesteOygSj3GKULbOjHbq8t0kkS1PEyElH+aKCqpZMQfawEXP7xc0oLNw4gzQu
	BvuF/oqNA7XX52ngr38d9MYrvEBwxyGq23aylyHWM1ym4WhrwzPqdAZmTi0nMzIYJtYBz6QSYbR
	rg08Ax2tWTRVbGWd93XhLBrZYEvjOFiuWIfYTYMlZR6qLI+G+ApkimY7dh8i9JsvwrsJFZLr/D1
	6svVQAYoqQdfVZBUo/0QLDsR16o2hh+MqSzUJ3GxRCG3EpuhaPIOatyt+8/NskemLdvngoSnPpH
	ZCQgDoiNQdV0+B2toHIH+R9C1jxo0MGm9PMxdOT64SYwVl6dika6DXugLWYv/TrLkHuiqUCwxEf
	TquM7QfkGq9sc5XfySB+vsniWy57u8914v5OKxJ3bBEr4jegKUCTaiNhkasNo0qpKZ5TAuB/dt6
	4A3lbTgJS5PQVaSMSTqYKDdLwdacgg3iwbdtt/Si8ITdOjcojQxiP6se2OEfpAy625x80Gmjz8I
	nhePVJsg1VYDwxMORJAp+UmV3KXKeeU7RmxAeaIwRIwPFn4D8Wjd7ku/2H3zgpkZcloq9Tdn19c
	xFZCndUfmtxQjPH1z/SUys5laIp4exjo+d+iWArfwftJ9ai3W4aWdP9ZgWtcwajbZDfvzNkxR4c
	JjCCL5J5wbftnNQIgBAjPvlVopWUYwsyI+9ZK2l3KsU21szD0ojMg4TcJkE9oQ6pHFFcGePoGNP
	84dGq9E2qY
X-Received: by 2002:a05:690c:e3d1:b0:8b3:4b5d:b26f with SMTP id 00721157ae682-8b660da0ef6mr19256367b3.50.1796426711653;
        Fri, 04 Dec 2026 15:25:11 -0800 (PST)
Received: from ogremagi-omarchy.lan (108-252-173-47.lightspeed.hstntx.sbcglobal.net. [108.252.173.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6608668f9sm16216937b3.9.2026.12.04.15.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:25:11 -0800 (PST)
From: Nick Myers <nickbmyers217@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nick Myers <nickbmyers217@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Add HP HyperX OMEN 16-ap1xxx (8F21)
Date: Fri,  4 Dec 2026 17:23:57 -0600
Message-ID: <20261204232357.694549-1-nickbmyers217@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The HP HyperX OMEN Gaming Laptop 16-ap1xxx (DMI board 8F21, AMD Ryzen 9
8940HX + NVIDIA GeForce RTX 5060 Laptop GPU, BIOS F.04) is missing from
hp_wmi_feature_boards[], so platform_profile is not exposed and the EC
stays in its default balanced power limit.

Reading EC offset 0x95 via ec_sys confirms it reflects the OMEN v1
thermal profile (0x30 in balanced, 0x31 in performance), matching its
sibling board 8F1C. Add board 8F21 to hp_wmi_feature_boards[] using
omen_v1_legacy_board_params.

Tested on an HP HyperX OMEN Gaming Laptop 16-ap1xxx (board 8F21, kernel
7.2.15): after loading the patched hp-wmi module, platform_profile
exposes low-power, balanced, and performance profiles, fan RPM reporting
and pwm1_enable controls work without kernel errors, and switching to
performance unlocks GPU dynamic boost above the 80W base limit
(observed up to 113W limit and ~95W sustained draw at 2535 MHz).

Signed-off-by: Nick Myers <nickbmyers217@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 16cfac5..b86f6b8 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -377,6 +377,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8F21") },
+		.driver_data = (void *)&omen_v1_legacy_board_params,
+	},
 	{},
 };
 
-- 
2.56.0

