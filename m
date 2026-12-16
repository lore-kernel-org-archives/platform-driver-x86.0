Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.174.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428923;
	b=lFjNzo+1Ez0NKQpyPv6OFC9jCyn6QiuUevVnS+NH2HwJk6XTE+mWaiW0CZgpZyn4R/S4
	 7RXy0dwrz5H6l2KOdfoBa/7+zEht0grDNeJE1EZrigFH4N5iqG+rzIo1QC8rMQwtDCDeL
	 6K7brbTpXtKBvGY3ZZCGgiUYqwTIHMg2/ZY3ueTdEsK1exiy2NA8axn4QZDkwp99otV9S
	 CwW33YnJQdLOTyWEWilR37ulxQ8sh/GF3c//Ai2eDalYlJ8WrLdz9dpP3DmaxQ8D4GmDd
	 tCXq+YvPeI2JX9I1Ozww9TGSP5VffeGF5lDs4WcXOsyG51sjJhJOH2P8748N+VWdHeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428923;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+qgDXkVvGnMn4QKXWbrHZLj/vUjN9xlkf7YOfSMA1F8=;
	b=lKmKfl+WvRAHLPROgovqQm5zb1K9G/A0VYLFBH147XC6zeblSPyc/woZsizhGbacT1hY
	 ObJbqcydeIIfDVPzHGl54FwFnoHjbl2aQffq8KYrZEIUn4I+9Xc1zyUbmAYEykM97sf6t
	 X3Bce0rdHCG3wZ3PzOdqAyGXyq0EWGbZrcKYxCnpt5tfjGFIU7vuBoZ87joxRz1XNyBBN
	 yu1LGJ2mLSFYYkKeq64Th111hqXkqFsmigS59tTlAn/CLwS/h4tVaugQ/Ok6rM8NIFdDK
	 Z62VkhjJr+sjvBvXd2zXnJk00SkPBr+NfId1F7BewUOSmdsUMLs8K5h05KkW4qs2LRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=l1O4iNRz;
	arc=none smtp.remote-ip=37.230.174.43
Received: from forward503a.mail.yandex.net (forward503a.mail.yandex.net [37.230.174.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C44606A32D;
	Wed, 16 Dec 2026 13:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=l1O4iNRz
Received: from mail-nwsmtp-smtp-production-main-11 (mail-nwsmtp-smtp-production-main-11.yp-c.yandex.net)
	by forward503a.mail.yandex.net (postfix) with ESMTPS id D9A191400E9;
	Wed, 16 Dec 2026 16:48:26 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-11 with ESMTPSA id LmZuoHSZD0U0-PddlyGQD;
	Wed, 16 Dec 2026 16:48:26 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797428906; bh=+qgDXkVvGnMn4QKXWbrHZLj/vUjN9xlkf7YOfSMA1F8=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=l1O4iNRz71im1OiRHHppGP023dXJtyecbDJtPawA8k6xIEBQzt/Ctc55PuE0sBL2l
	 wsym6NNDtYwyIateOdErMe0US844GY9a3ZKZ9GXD6h2sN9sGuA9QCx+gt82K93cziu
	 ooD16pc5e4JefPHV+dhWePHmLPpFGCF2DOnDsk3c=
Authentication-Results: mail-nwsmtp-smtp-production-main-11; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v10 2/5] platform/x86: huawei-wmi: add touchpad toggle keys
Date: Wed, 16 Dec 2026 16:42:08 +0300
Message-ID: <20261216134211.61142-3-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216134211.61142-1-denis@mfthesun.ru>
References: <20261216134211.61142-1-denis@mfthesun.ru>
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
index ac20ff53d..1c7453890 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -89,6 +89,7 @@ static struct huawei_wmi *huawei_wmi;
 static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_KEY,    0x281, { KEY_BRIGHTNESSDOWN } },
 	{ KE_KEY,    0x282, { KEY_BRIGHTNESSUP } },
+	{ KE_KEY,    0x283, { KEY_TOUCHPAD_ON } },
 	{ KE_KEY,    0x284, { KEY_MUTE } },
 	{ KE_KEY,    0x285, { KEY_VOLUMEDOWN } },
 	{ KE_KEY,    0x286, { KEY_VOLUMEUP } },
@@ -105,6 +106,8 @@ static const struct key_entry huawei_wmi_keymap[] = {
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

