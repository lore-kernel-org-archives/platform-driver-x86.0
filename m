Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929076;
	b=UZbO8MwcNW+AWSCqe1H2JvZEnNTPidV60UEVr+YaXHCAf9CGfLfdV7bvejCI0lLhAvSD
	 lE3awiixMq9L4f7uGneJwKCvvmEPkf+4cnBJyVEG+D8glXUR663DnJNAq7YH/RHTh152n
	 booMGGmSc5Tt8aXQZbBe/nPHf1mGgd1Mb+IcLNB4GSNAIBMpNAu+O6OC1uktQL7kEjk3b
	 n8IBnKHoNEHL1/neBnj/vn+s6zmmIM5wLsp1YiUdhZRGLna1HKW5Z9nzYIoN+1E4LCzjL
	 heLakOWdaN+NWmyv6MscSsDwGahTtRJGl1LU9jZSVYPF7pHMq6nHbZl1tio8m7bRdbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929076;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=ofEr1EPGODLqlEJJIRJBpXD06YdGamOrRPhG372py2s=;
	b=r0NB/Ti9wv6YvzlLlhQWPLg2xYTUteaWdYzkixUjmShjtBBq4WA+nZH8i2/1HQk4EZby
	 gbSDYRhbvbUL/6RFAUCgrRCxLgsVP8ynLVwbIB5tHQxJ2XfWGLybec828HKjHk00Nve4q
	 R0YRm9g2EPVp98mpNvSF5578EUziknWJDbPPP8v6SKk0f2jpEtaFU+9pZvX3MV6k5cs39
	 Y24MtIngaMXIfd0ti0PUrH+v/Ikf9JO3HjIwDI0qo2tmu+cw5n8exduHxhcLfgUhGkE8K
	 1xxmLtcbErBdjOeLPEaYBD6L0vZlUo0GMpiCxQ24fYA7SN3cK9mBQmnlXFfvuGVGvbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b="ty4v2v/z";
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24076606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 18:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24076606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=ty4v2v/z
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id B54A6FC0B7;
	Thu, 10 Dec 2026 18:57:46 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2zE4UrtTuGC8; Thu, 10 Dec 2026 18:57:44 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 73D28FCE35
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1796929064;
	bh=ofEr1EPGODLqlEJJIRJBpXD06YdGamOrRPhG372py2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ty4v2v/z2eS4bRnIKhbcwZj+i063RgMuhwc7rAduQeqlkpVsuzfdO/1A2it8PayFc
	 83/k2ByrHMb74y+w5T6+FpAiLADOmOiKpqlYwuh29ZuXMHNUimnmo/p4QE8AjxQaBT
	 Y1detpmZuc0U9nIQk/KHxPOZNyWqeFwuxqVckSReHCQsm8G3VqJI+Sam4wJZ1D+frE
	 VSf9PM2Irld1eXG9cIBNplVdk5bKQ8inFvmjnZQz0ATYY3G3c/40YLtHLgYTMIW1kc
	 ITHenN77xRnUeDEKWxMNZNvVNf76z8aLGNA9pcTVN2ck5ofSbzU7wexcQieqVzTzrq
	 lgcVDk6NISRkQ==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH 3/5] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Thu, 10 Dec 2026 21:57:39 +0300
Message-ID: <20261210185741.22939-1-mfthesun@vivaldi.net>
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

On the HONOR MagicBook Pro 16 (2024, DRA-XX) pressing Fn+R emits
HWMI event 0x2a7 to toggle the display refresh rate.

Map 0x2a7 to KEY_REFRESH_RATE_TOGGLE so userspace can switch
panel refresh rates.

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/huawei-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 059d808e2..48db6e19b 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -100,6 +100,7 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
 	/* Touchpad disabled by the EC, see 0x283 */
 	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
+	{ KE_KEY,    0x2a7, { KEY_REFRESH_RATE_TOGGLE } },
 	/* Keyboard backlight mode changed by the EC (Fn+Space) */
 	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
-- 
2.53.0

