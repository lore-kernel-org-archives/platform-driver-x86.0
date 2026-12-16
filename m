Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399808;
	b=XYQv0ryZPL0z496nAbjQoUcxMEXx69suOhen69sG/DDM/CCJqTkgal7s9R8dJ3H1RfQg
	 Cx93dboFe3tMtsLFbQKaQBVIeDsG6rMDMOdFVpVuzVHD8oDmHIkdfAn/jWqdXfC2z9RQq
	 yTbb2SzBTUgw7SMNGm9iJbMLY3mak/XhPL1UK+JFkI6WOw/DG48ZU8G1KeUIEbXzHCWe8
	 LT7P5e0dy7M5195tqQN1yrvqhkatrc5yUZdfQqjwrF2BUHk+c16C3cjozRWTPA8Si9qna
	 bykkDtPqFEFMmJpeeJTL+mmocEJAEohZ1MUEmcTvH5YCED6i8mtWcrdpDDZzujZk8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399808;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KJvDNvP8lGQ9XDEa82uWI4vQ3UP0f2wQe2YdWs8Snd4=;
	b=HDEXbBIOnCc1Aj7xC0/Tpbo2hoyR1TVWECZquEO0olSG9/W40WlRZ2wTtYjTCOO7iiq5
	 +xqQ8/ZWU5vaIXdVa1NncfihJoDrjSLi9HDD+EbZXjTKnwOHGpNyWH4+HJsp3k7XgAObn
	 RpT5IHCau9JTduqkaIJCCkJU80TDxtabLRP2r0YzzYl4Gw1rqV4IfZ9ExJUFjVP0ZyIFC
	 0oEuX287R40+cjLdW5EgdQ5F6FMbPBaTWtxwrMtH6XUOh3IghNFWCVn2bCMX+2DNoZ60M
	 CTBzJtTc5ACEYjEFBKvz2i3PP5LtLYfpQqEayfkpzBgMph/WdcJMm6dmGUajtzjoHpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=mftF79OQ;
	arc=none smtp.remote-ip=31.44.14.16
Received: from forward500d.mail.yandex.net (forward500d.mail.yandex.net [31.44.14.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4162606A324;
	Wed, 16 Dec 2026 05:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4162606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=mftF79OQ
Received: from mail-nwsmtp-smtp-production-main-39 (mail-nwsmtp-smtp-production-main-39.yp-c.yandex.net)
	by forward500d.mail.yandex.net (postfix) with ESMTPS id D0A6C813DE;
	Wed, 16 Dec 2026 08:43:18 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-39 with ESMTPSA id FhR0VTRb6uQ0-EnnqsiyZ;
	Wed, 16 Dec 2026 08:43:18 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797399798; bh=KJvDNvP8lGQ9XDEa82uWI4vQ3UP0f2wQe2YdWs8Snd4=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=mftF79OQgN2f3HveZ0L6bUORwnKhiPg/1+QneMwTNWDc/nZ+LaLMq23BYPQb8ioei
	 QaB/FQEsOLdLNCILPzNgEi+lInuBQj6LDJ3fqIRYuRPEp+LmjceGiK5wOKuGiqkfEo
	 WoTMaBYAONethX6FqeglF0O83IF6j7jthDHj3qJQ=
Authentication-Results: mail-nwsmtp-smtp-production-main-39; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v9 4/5] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Wed, 16 Dec 2026 08:30:52 +0300
Message-ID: <20261216053053.22756-5-denis@mfthesun.ru>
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
index bb01eabcf..f0fd0933b 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -110,6 +110,7 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
 	/* Touchpad disabled by the EC, see 0x283 */
 	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
+	{ KE_KEY,    0x2a7, { KEY_REFRESH_RATE_TOGGLE } },
 	/* Keyboard backlight mode changed by the EC (Fn+Space) */
 	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
-- 
2.53.0

