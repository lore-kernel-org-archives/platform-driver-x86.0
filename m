Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089708;
	b=jJDMHsaRUKUbfh/lT++jj3vSxCiA+nwxmODZTDIMqLWVHE5mo/O4IFJhyPNQJJmA2XlA
	 UXsLtIxDbPxhxaAOhTms3ong6aePXa1RQClV16jvEFUEnlbLMybLRQgYMejAXXH7y2QtI
	 ZgK+Br9QjMyfytmtBoFPjJ+Up3zhoHgkPfMFMSvQWqW3bQDkGkiHFRl4H7z9hBRmH91gw
	 m2OfZCKbFUT6UiB5iDjK2aurMwJtJfSaY2DMZvGFDhwBdE/17+qxRB92oKM0pMTjUY7QD
	 vypQX++Od8eIAz8nPtZI98THJrPFcKSkYDiRTKQrHwTIrg0i93i9yF6IeK6q7oCC5UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089708;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bxzBaT5J1ybstZfsESqJ4otZcWv0oEgeaKrmTac+R8U=;
	b=LO0kV1ZzTTH9BEHxa3kqitDqcRhYiAJc95CGAzItYV2nzmvDDUz2qqzF1ZoWacqh/OIR
	 PPZchul5hCeSphxfXcMtFbvPUK6UpCaL7VgOeif27vuVu2GYVBnq8a29yU321p07t3WdP
	 nTCKgESV6wOP8td6Ma49aHqZZS6vA/IWKzKq50DJU7sviGXbvJQjg54wBtn/rhc/68YB0
	 53JLaknzrFvEiBMxOYKN7tLsL6NedNMSS8X4aV/QJiiFTJnu2UWFc7OI5FfXjrbuPtDnu
	 MvIjCyPak4bp/uWoulWix6vpccx6Yz3xN7cHHjHGcosz0++hedvvPy0+o+m8nft7M2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=CpwnWMO5;
	arc=none smtp.remote-ip=93.77.172.87
Received: from forward502e.mail.yandex.net (forward502e.mail.yandex.net [93.77.172.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C9F606A329;
	Sat, 12 Dec 2026 15:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C9F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=CpwnWMO5
Received: from mail-nwsmtp-smtp-production-main-67 (unknown)
	by forward502e.mail.yandex.net (postfix) with ESMTPS id 9946910008B;
	Sat, 12 Dec 2026 18:34:59 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-67 with ESMTPSA id uYXEJ4aaseA0-iZ6p6bTb;
	Sat, 12 Dec 2026 18:34:58 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797089698; bh=bxzBaT5J1ybstZfsESqJ4otZcWv0oEgeaKrmTac+R8U=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=CpwnWMO5id95pt+XMULWbdgIRuRJVszQnZg4jMnAXhrBt4kUT7G0Ao3k9RzLAagEE
	 QzGqeHpa67p/xhCS+LQ+QV1W7GHmNaGe5B+rcVWOhGcc1drnis/4VHk4mrfhy/nivi
	 T9l+TKJfdlT+xNMY1SlVGswkWX6SaaWgfkAQedOA=
Authentication-Results: mail-nwsmtp-smtp-production-main-67; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v5 3/4] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Sat, 12 Dec 2026 18:25:41 +0300
Message-ID: <20261212152542.309865-4-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212152542.309865-1-denis@mfthesun.ru>
References: <20261212080021.182584-1-mfthesun@vivaldi.net>
 <20261212152542.309865-1-denis@mfthesun.ru>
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
index 19c3bcbf3..2793dd541 100644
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

