Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095286;
	b=jy3MkknSSHdPmXeAfmpC01epKKExOzUNm7Ur30TKCJ/TTbs2Csu57ZbWsyqADsZTzg6/
	 xT6fXNODCKsM5+WKPmubaybry4TBr64OoghbMFbTJ9PEgiYfe7+9nQRZ631rQNRu5mIke
	 cBCNmv2RQzG1xgIqug97dqNbVprTRvZ1KXbmFuDzCiGiAmamlj52JIvlbONPOwlmmouIt
	 WHv2ITAbqXBOes8FE4d7qecbLPIrik7MMyctNAv+qVRufZvkx3U37Q4qMIejevu1K2P6w
	 rmfOYPYWkL3ODvHcWGCJ5bAAbPG65ajHmcA9Vm8ziUlLW/FbpjTy/SWAyDGNYKApH0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095286;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uxUHEK7/kLPn2Lkz1SoAg9fIC9XSflK0jowsovGCAQw=;
	b=boIMyBxgXQ7ygxS9WVv78E6vwKGoVts8vVMoSjwB8gAVfjqQmA8koBPU3RQVeSoczrEI
	 iWWnzg1867kToeijxaU0tLeUw1iR7iSiyeEFYssp46MaTh3oG2y4xgfw4NZ53+gkDFyLz
	 gdMuV1GSAchVWI63+TC8ps9hdTeqbKCL4oovayAfxUU6Yg8GoFBk5VxtEpxB874eNrlUy
	 aEOy93d1dVjDE2Ati++GulYreb/o47VeL7VZYKFkKNzfxb/T67EWEctvnChAki4q4O+t0
	 3wm4HqSEMTEnCBfX1qSPW3/I6jcOtJ9Sd1Yigdwsd83OBoi4taAr7EAxdk/ZVf9GdrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=terNNVNW;
	arc=none smtp.remote-ip=31.44.14.16
Received: from forward500d.mail.yandex.net (forward500d.mail.yandex.net [31.44.14.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B4E606A31A;
	Sat, 12 Dec 2026 17:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=terNNVNW
Received: from mail-nwsmtp-smtp-production-main-28 (mail-nwsmtp-smtp-production-main-28.yp-c.yandex.net)
	by forward500d.mail.yandex.net (postfix) with ESMTPS id 2619E80782;
	Sat, 12 Dec 2026 20:07:58 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-28 with ESMTPSA id r7ZuD4gbtmI0-iu5C2AJf;
	Sat, 12 Dec 2026 20:07:57 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797095277; bh=uxUHEK7/kLPn2Lkz1SoAg9fIC9XSflK0jowsovGCAQw=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=terNNVNWFxFNbVOzpqTqwG/2KoUwwHjMrZrOxDJXVvsdByvsViuO6kIKH+bel/6j0
	 6Ms7kt85Nt3Olzbr20ShkGdJozIYxErw2hLqsvcM8yVEjjwAehpyyeeBnpELkwrHs3
	 BOaLQPkMkQILvyAWkgzT4dwjm6PvSzlHVT/lnSNk=
Authentication-Results: mail-nwsmtp-smtp-production-main-28; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v6 1/4] platform/x86: huawei-wmi: add touchpad toggle keys
Date: Sat, 12 Dec 2026 20:04:44 +0300
Message-ID: <20261212170447.339840-2-denis@mfthesun.ru>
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

