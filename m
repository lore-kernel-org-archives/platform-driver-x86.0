Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399441;
	b=d1md1jxwOSpVLz/Sa6r56p9bimx2okucQRjIvkqrF0wDXm8tqtqtCMgW7lQ99z1hg9sN
	 lPJStTtCmYco05P+oxO6MjrAJ2zN66EESDSD7AQR99h9ASmWPL1f+v9nyZYY/FBTdCXp+
	 ehvIp7a6WD/+sWLR1qTLn+qQANfCoeoC9esbRIcBF8bx1B/IzLblOGQRoXsNpqlxM3t2q
	 kyXF+JJ5yiGUFxlfS4o4Ap4gM+sMH4EB3Bs4dlou5fi8QfqaHwyDqc+CTC6QfxwJvleXi
	 oZ7965i7qOafu0MItiDj1GN0yncqxtHW5xkUpVxGax49pbYY63YKjTeyjI98SUmSsog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399441;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iz9q+W2qfE4ROfLl2AkEuCOHn1esT5wfPPb15dF4pU0=;
	b=vILs/tU2o4rp9xONZSooJhV7JbPujJaINm979gBZB/R/6GqZIjD/JbPwl91EfQ22AUmy
	 5BRUZx7bTLG1aierYWCMuR/DbONMX9E1HNxEZS+OYWWFEsp8z2nquRjhUMAWWmqBCnDRj
	 lLmQBlSOictt3GtS5xvvxjNi7sid9K9KrTMZnSRG9PcKpoGplQrEaWj/RG/r4EeW1zIsv
	 Xose3rP19qo4I+Cnc+5zGF430xs17cmj0PX+cWk8PL7MULQ14l21hypctinBcr6A0tgK6
	 fKqODMu4OC6b14Pmgo3xIzvYxIQXUCAo9Lu2CaBaPF4gMx7zfu0lU7l2UA76ffE5gYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b="bGNath/9";
	arc=none smtp.remote-ip=93.77.172.87
Received: from forward502e.mail.yandex.net (forward502e.mail.yandex.net [93.77.172.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEAE606A31D;
	Wed, 16 Dec 2026 05:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=bGNath/9
Received: from mail-nwsmtp-smtp-production-main-82 (unknown)
	by forward502e.mail.yandex.net (postfix) with ESMTPS id 3098B10024A;
	Wed, 16 Dec 2026 08:37:11 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-82 with ESMTPSA id 7bRpSqNauiE0-S2Gbuqi9;
	Wed, 16 Dec 2026 08:37:10 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797399430; bh=iz9q+W2qfE4ROfLl2AkEuCOHn1esT5wfPPb15dF4pU0=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=bGNath/96A2GREyKy5tqGqu9/Td6t8Tc3UvNJuiSxIAg0A/g7xb7AlNS6NG+8VfQ1
	 oLx3QZQmAYTF+rtsE5KyHjfmnxkJYqSl+CLLboySJEAz9e6DHB7/oYUvGrZrDTjZyv
	 W0r4uFOU5zZxrifR4wsTdRxRxJgVz3KccfaLDD7I=
Authentication-Results: mail-nwsmtp-smtp-production-main-82; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v9 2/5] platform/x86: huawei-wmi: add touchpad toggle keys
Date: Wed, 16 Dec 2026 08:30:50 +0300
Message-ID: <20261216053053.22756-3-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216053053.22756-1-denis@mfthesun.ru>
References: <20261216053053.22756-1-denis@mfthesun.ru>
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
index ce11ddefa..91261dad5 100644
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

