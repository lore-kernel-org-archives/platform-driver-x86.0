Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062618;
	b=OnkbNrKJEBSjD8sF8xRHzO7G+bBRAHdPAs/bcur/25ejn3LWnn7YVvBSiclzIs95u1X+
	 b9lLs3xdwF/XHVyggOfWlGSiSWPYCYDlItLkt9ErxKlgi4dvSNidRr0ezZcMcGpf+tUWV
	 2A4UP7RFMYbkUkUKAtOmoLvnpk7YIOL7dNt9Fjr+7SYUfOgtz6DRr6Yx7/8X2UhY3YeJJ
	 hTl6p8G3SZIB8puKJQVNkz2UHGTk4HW+ZOgzXj2jHmv0bPuxBoHaRcP0isGRVdrWOFTAW
	 SKBCx8jp7jCNVnM/AEa94pWtvkPuAGLi809qeczwknFRg7TjbfjKGpt13vuuoBMWOAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062618;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=RPYyXdVqnuBEXJ8wzCvrUPm0wOFI4y+e4Z9AB7mDuLA=;
	b=RgEZQeklJbeYKv/RYSkq0paD96Feu1g+cfWLJaTX/E5nTFd8h7lHomMKiBu0pwHuj4+x
	 rpreTYrK+0458Hdtp3HQ/jMPlMTUviKsFXb9tct3TTuwSM2L9HbIq6GtqQX7osvWmj4wk
	 8IjzJpm61EkRLAlAbWB9EY/Y8cxc3BnC67im1/l09Bimp2lIWOj6HJhP0lJWfgXJWWWuw
	 AV2VHWAjsNKoahBlzSJ70CXOEYvBpkYxCSzbl12FzyMKfg4UgbxQtc7fkxlLlC1A8SRMv
	 iLZ3IL2+IkykB2xSJnCyQ4dERu0KQKU6PcHSqgc3wt/+mjqUo0T2+YUc/PTUIUrx4nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=BpwHUhk6;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB23D606A327
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 08:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB23D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=BpwHUhk6
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 06EC1FC312;
	Sat, 12 Dec 2026 08:03:28 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J4JDWZc3PXnf; Sat, 12 Dec 2026 08:03:25 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net E1508FC2C4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797062605;
	bh=RPYyXdVqnuBEXJ8wzCvrUPm0wOFI4y+e4Z9AB7mDuLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BpwHUhk6JcRkSg66cOjGfpnWf/a5H8Lnlg+myg/En7eI0gUZw6weplfvGEZlVbVXF
	 kI1O3UeuVU11fjRnK/wYKFY1g9KZbaUlM7hljte1LJa6pOsMoMX31plyUf1MyNN/Fh
	 Hp6rF+9lcSzTSI92qn3eLbjrJkEvp5efoKJwnNTy4Pl0/if91Iq7vNjlbVmu0RT1X6
	 W/5tgyro7FQTdA7euJtm2kHYA4KeyQjZZ836LJlLcFu6uGpYWzlwe0eDxk6DitcwhY
	 J7S38xTL41ewKm0ChvSM70JbA2tFAQhPeQWmPlHdSW26vR3T1f/iBD1x4pZ63nhRIh
	 6D3sWP+9ITDOw==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v4 1/4] platform/x86: huawei-wmi: add touchpad toggle keys
Date: Sat, 12 Dec 2026 11:00:18 +0300
Message-ID: <20261212080021.182584-2-mfthesun@vivaldi.net>
In-Reply-To: <20261212080021.182584-1-mfthesun@vivaldi.net>
References: <20261211223404.113450-1-mfthesun@vivaldi.net>
 <20261212080021.182584-1-mfthesun@vivaldi.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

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

