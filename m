Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102557;
	b=DaycG/ll93hMaWSQ2rAka0vlzVSvIxVo+fMnIE9dv+aRDUc2sTmxW4At/uVRpG+E0bak
	 SBmjkORtIslYSFBBF3hI+3u7/OAZWidNJogAOrCz2Js7tMcEm0tnwJM7uF+mYRPaf4lHd
	 1zN8dm4L9Qdwu/+1UdoW1/XA5B3ST67CPYi6WTWFzXQW5awj+SiB1+GzkR0BcJ0TjKIE3
	 sxSR9P1vmXcvPYSvHK+m3f+TrzD76vhEAov8SgjWdLxwBMfot1VsTg0/ml2ifTKPvqSFt
	 u3A49J3WrzfvWQkJ2HQLHqZM86kDj32FFjvCnhUk4YRO2maluomcB613OmXIMMnIreA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102557;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uxUHEK7/kLPn2Lkz1SoAg9fIC9XSflK0jowsovGCAQw=;
	b=QxXleKEMZeSAgYd61wacZQ8KxRoZe5Es37XikdD8yrNPn9BLw/eaoT95MZvgn9ctxXVO
	 h/y09WaC06UQHR+6eYxebgEl43k5roKZ1D/1lOFYpaoNaYnIwSkyucOGZLCnJlIZan8Ek
	 2ebafS3V4HkxZWOHb20fWXX9dMnz76IxG4XYBDnwNvM95t97vJgV7KNYvvaklbSofRIgY
	 0OSSJEm7XzKU2Iha5Jep1ERYDmfxR+vzZA+gVeLUYpTJEKcCLqVjtPMvf605+e0VAWv2V
	 r+DgFr8bJINp0lOghXnrArzHbyTwV6Vzsqx58SMnnfxFVJ7TYhxqBMg7+KHlJrB2Gcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=n+pFvgDp;
	arc=none smtp.remote-ip=93.77.172.88
Received: from forward503e.mail.yandex.net (forward503e.mail.yandex.net [93.77.172.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D054606A31A;
	Sat, 12 Dec 2026 19:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D054606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=n+pFvgDp
Received: from mail-nwsmtp-smtp-production-main-27 (mail-nwsmtp-smtp-production-main-27.yp-c.yandex.net)
	by forward503e.mail.yandex.net (postfix) with ESMTPS id 0F7EFC02E7;
	Sat, 12 Dec 2026 22:09:08 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-27 with ESMTPSA id 39b5fxcbFiE0-338fEi25;
	Sat, 12 Dec 2026 22:09:07 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797102547; bh=uxUHEK7/kLPn2Lkz1SoAg9fIC9XSflK0jowsovGCAQw=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=n+pFvgDpwOkK7V0NL0jME6v9oacGQsle+W9xaEDw3sNO+pt3ADnfWu+x5W/Uy8NMq
	 9NpFs098Cm5o+LPYWeHKJA8furdHBGJM8yIIBlRhzM+uJz/7GohWkQ0bfwLWAOPpNx
	 4xG03IKW+Yu8cZg7vjS6Tnsi/f83dNECNLpdiIbw=
Authentication-Results: mail-nwsmtp-smtp-production-main-27; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v8 1/4] platform/x86: huawei-wmi: add touchpad toggle keys
Date: Sat, 12 Dec 2026 22:05:57 +0300
Message-ID: <20261212190600.370177-2-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212190600.370177-1-denis@mfthesun.ru>
References: <20261212190600.370177-1-denis@mfthesun.ru>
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

On the HONOR MagicBook Pro 16 (2024, DRA-XX) the touchpad key (F3)
is handled by the embedded controller: it enables or disables the
touchpad itself and then reports the new state through the HWMI
event GUID as 0x2a3 (touchpad off) or 0x283 (touchpad on).

Map them to KEY_TOUCHPAD_ON and KEY_TOUCHPAD_OFF so userspace can
reflect the touchpad state (e.g. desktop OSD).

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/huawei-wmi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 96ee9a97c..6671bdca1 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -75,6 +75,7 @@ static struct huawei_wmi *huawei_wmi;
 static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_KEY,    0x281, { KEY_BRIGHTNESSDOWN } },
 	{ KE_KEY,    0x282, { KEY_BRIGHTNESSUP } },
+	{ KE_KEY,    0x283, { KEY_TOUCHPAD_ON } },
 	{ KE_KEY,    0x284, { KEY_MUTE } },
 	{ KE_KEY,    0x285, { KEY_VOLUMEDOWN } },
 	{ KE_KEY,    0x286, { KEY_VOLUMEUP } },
@@ -91,6 +92,8 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x293, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x294, { KEY_KBDILLUMUP } },
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
+	/* Touchpad disabled by the EC, see 0x283 */
+	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
 	// Ignore Ambient Light Sensoring
 	{ KE_KEY,    0x2c1, { KEY_RESERVED } },
 	{ KE_END,	 0 }
-- 
2.53.0

