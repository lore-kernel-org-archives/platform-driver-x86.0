Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102918;
	b=KXzdhzDydVfXpaAegsyOPecg0dmtcetLTFt38KUAiVxi3+UCHNzi/1TjVCHefYpczuBE
	 RIyEO57hSB8m9nVZgfuOSWpuvjhsccOaxS7ymNae4VR5dyS3+QbOfEVkjbKC9kTzfy68C
	 SCdvr8Lub1G1SmXAL8+duCBcATTofcmT5EFBsls4frL2ABui7XGaYEULB4mD36zXM4kOn
	 2B2IhGdmgO6hy8WmfIvOHmcckm4o2MU0iBAHnVEsxHhBr7xHl5/bOa4qHEbqTmHZ004la
	 0OhFGZIyu3tdJIyhSBYRHTkxhY3KmhVWH2nvFrupS4RsqK3i+SW0qY6YgP/fyiauD8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102918;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hby0FAxb+mFQjOGbSyM8MLNWhxvhRCAWO9FL+HBnRWw=;
	b=V93n9eO1Eq7cJEq3r2ssXHpau264qVZuQ2taQXvz+sEt18okimFdbSTAGXaDqjb9EEg5
	 L4QrMEtlOVS7rbS90SnGmO/8ITdXBqtf6Z/W7g6tAq9STJbsQxw8OZB1UawFG8QIp88y0
	 R8qC9rM9dWuSvgWKSO7GT33JhxZ2uzild1eiVu0q+MhlGHARAIM+2r4Lc0Hgg5x5E7OMm
	 862Ue0tgl+sCVjGrGEEePwSPQnuUHRX5EUqFf38Ud8AyOQNLkclYVi5OrVqNuLpfaRjmT
	 FnHRna749Lh+T0AHrkDqiQuGgQQ5lgqp5/kn7qW4RG6GqbqQXqQuGcwdaYRZt17Tygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=RlhSzZzz;
	arc=none smtp.remote-ip=93.77.172.88
Received: from forward503e.mail.yandex.net (forward503e.mail.yandex.net [93.77.172.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D8C606A325;
	Sat, 12 Dec 2026 19:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D8C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=RlhSzZzz
Received: from mail-nwsmtp-smtp-production-main-84 (mail-nwsmtp-smtp-production-main-84.yp-c.yandex.net)
	by forward503e.mail.yandex.net (postfix) with ESMTPS id 600A3C0322;
	Sat, 12 Dec 2026 22:15:15 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-84 with ESMTPSA id BFbIHkcYW8c0-1MRuxLmQ;
	Sat, 12 Dec 2026 22:15:14 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797102914; bh=Hby0FAxb+mFQjOGbSyM8MLNWhxvhRCAWO9FL+HBnRWw=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=RlhSzZzzA8kzE++9ZJE5a7K7D5Dj56qJKeKrwBmcGEfL5tZffLx6x8AjUS1BD3CNV
	 BrF5fclRDQ/Wyn8NALqCjm4JPnxHzq2phJqBtoWCxMVxZ3qgG4Uy/s9dcT9LXlN8gv
	 0Ob+5BlOgp+OWZzMreKWTlq6RcqJKZNV2Vt1AOkE=
Authentication-Results: mail-nwsmtp-smtp-production-main-84; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v8 3/4] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Sat, 12 Dec 2026 22:05:59 +0300
Message-ID: <20261212190600.370177-4-denis@mfthesun.ru>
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
index 13c820b41..ddc539c29 100644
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

