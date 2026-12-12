Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099490;
	b=z/vvAqA2RPBaNVqf3VOxPRlh7++ZUrOJFBf3QOflt5CT5EYPELtzaC9eXtZdJZwanc8I
	 DayjLuGKardumumEwlJ4pA7SmjpS5zKfIayV/AtyyXsb9SVJKpxxh/q4HNIfsw8e2eKd0
	 j7TO4BY6yYrj7mclwTKjAgdYTQ+3Uj6xSxT7DXeHSMAHUz6OsSdYtEi0ci+M5vGjfXog2
	 8C+EK6IDgikFMM4nIqVqF3F6TyBiH8Q35YZEQEa5lwTl8yCiR+kfTcHHwYpaCsHSdiWWj
	 Q+c1+qw9KlQ71klnop9g97YnVbt9Ph2HG0pGbUTbF6dV9k4Um2nhHrWPQfQGvHvI67w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099490;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e3Zy9g63FXzywN6+c7kFlOSdThtVC5c8Je3RMX7IBaI=;
	b=C/ojNN7LxGdWJwICF6RYznxpjkATvcaD6CN8mqvR1dRjS59Hi3cmS9/aguJlUQBT6Uqs
	 Y45Yn3R0FiftLf3DBT3+uuZwhZKVJ6hmNTOvJBtdWWHOkeAmnZ3c38ESBmd9BBxwPA7dg
	 ZI2zrGYnypPBU9exSknrLqigs59aK6NRjRdlCbRwAdJg2rDjalvuRym/m2Jd8RktMEVQi
	 hFktF1pdWgYB3WbUMKMpzxb2z/nVWuNLmem0GYQD11jE2NUXYwkFQPtoG0zF+MKkFhCjK
	 8POWnnAH3Qivss4T0rQfTxjEXvIyRj5W7cbjDEmSkzdpcmzML09nzBwnsEVSXyD1KnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=W5Tzn2vl;
	arc=none smtp.remote-ip=31.44.14.20
Received: from forward504d.mail.yandex.net (forward504d.mail.yandex.net [31.44.14.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEE1606A31D;
	Sat, 12 Dec 2026 18:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=W5Tzn2vl
Received: from mail-nwsmtp-smtp-production-main-93 (mail-nwsmtp-smtp-production-main-93.yp-c.yandex.net)
	by forward504d.mail.yandex.net (postfix) with ESMTPS id 9ED661003AE;
	Sat, 12 Dec 2026 21:18:07 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-93 with ESMTPSA id 4IaODege4Gk0-jQVWIywk;
	Sat, 12 Dec 2026 21:18:07 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797099487; bh=e3Zy9g63FXzywN6+c7kFlOSdThtVC5c8Je3RMX7IBaI=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=W5Tzn2vlbSNXpjWKnGhD7BemJnQJ/m1FopYBlO7iNnPmMtF+694AL1MyaqT6sXmKO
	 WT9KYAl3tWgypgls5fqNoAf23URArXaCluOxOUHwJdfpVWgfipxFU1lYUzIARS+dTO
	 gLA66ItTp4iZIgwQjercWI2XZnCJVy1J7pDp8q6A=
Authentication-Results: mail-nwsmtp-smtp-production-main-93; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v7 3/4] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Sat, 12 Dec 2026 21:08:42 +0300
Message-ID: <20261212180843.352993-4-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212180843.352993-1-denis@mfthesun.ru>
References: <20261212180843.352993-1-denis@mfthesun.ru>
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
index 2305d8b5a..39caf50c2 100644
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

