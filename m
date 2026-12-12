Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095652;
	b=xEb8wtUsF9/NBUnNjF4EyXP2I38eg2TSJqiPpgUVCfEi/kWz4sZdFjQ2PyQjdtiJmPOI
	 jO5gVw2PQMNY34hbtcKLbi0eRUmhc9sqmvoZTfUXs8FAdsDvcdm/ms0XtvsAIeIpsebsy
	 asWTi/foLFzsygUsDC0HBHN0NVQV7VpMcj05crfDTB9Qd8HwBAL7GBa1oAyc5dtw+9Krd
	 GqrN31qRfAlszT5JCjUh5JvQQCT8XS3lzYX0sdAcfOcbw0UqYuwfuUMui60zVCct/9zLT
	 H0+lMgfcg2RIFV5vtY+gvaxm86y5DCt78O2eqPdVk6ZsRuQuqLDCf55K+qAzJGMzwbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095652;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aMAYQfDEcNlIpLbIKiMraNEYPlW5OQzAvxNGvXqfcu8=;
	b=kMFHGwISpfLED4JJOu4TtyWmTVulOziM3tLGIXYeHpGErqpPjUMLKIVT7XDIJTWlYeFQ
	 xCGCtyhZs9b/nEtM7rY+SrHOQosHRpBF/Aq9fsfvW3Sp2MzC2dY5RCW7oJdM7Iym8PMbe
	 FGCv1vlxNNfpTznYnX+Jnr/N8BHGHVaMgJvbvmkIqu4zc1RnIJ7o1AR1wZyq5CBaftiT9
	 yzJmHSrED0RCBI/axaRwNlaGpLDvzIdRn/T9vuF05yD314rEKPdql5XcdK1ioOreTuRV9
	 8ghKnRlq7APfwjQeywgSKIECAf1BJ0UPweTWuZ8Im8wM7VnCffkELW92EByyIExYgkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=NTaHlURM;
	arc=none smtp.remote-ip=31.44.14.18
Received: from forward502d.mail.yandex.net (forward502d.mail.yandex.net [31.44.14.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11BB606A31A;
	Sat, 12 Dec 2026 17:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A11BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=NTaHlURM
Received: from mail-nwsmtp-smtp-production-main-16 (unknown)
	by forward502d.mail.yandex.net (postfix) with ESMTPS id E9457C01BA;
	Sat, 12 Dec 2026 20:14:03 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-16 with ESMTPSA id 0EZrKqfbDqM0-hF1GHoTA;
	Sat, 12 Dec 2026 20:14:03 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797095643; bh=aMAYQfDEcNlIpLbIKiMraNEYPlW5OQzAvxNGvXqfcu8=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=NTaHlURMDXSQSwcz1bPobFBA+XViePVDOjS2CLxL6JTT/0pYkPzWO980MhR+SSvkL
	 PyPVChSad5fDMyB8l7k1p3x1EvsHgWpGLYWzudZO7HEKn10o5E5j0ZqK3aTx9iXS7A
	 RAXEn7xQm1BtNKDW8aXRVau8Cc5623e6etN5nn20=
Authentication-Results: mail-nwsmtp-smtp-production-main-16; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v6 3/4] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Sat, 12 Dec 2026 20:04:46 +0300
Message-ID: <20261212170447.339840-4-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212170447.339840-1-denis@mfthesun.ru>
References: <20261212170447.339840-1-denis@mfthesun.ru>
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

From: Denis Yakovlev <mfthesun@vivaldi.net>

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
index a135c0cdd..ee7de480d 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -104,6 +104,7 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
 	/* Touchpad disabled by the EC, see 0x283 */
 	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
+	{ KE_KEY,    0x2a7, { KEY_REFRESH_RATE_TOGGLE } },
 	/* Keyboard backlight mode changed by the EC (Fn+Space) */
 	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
-- 
2.53.0

