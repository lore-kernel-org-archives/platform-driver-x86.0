Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429282;
	b=TFhlFVxlJOoMET6DVzSYSdMHZRse6sU+oAoCJEZ10PPljvP1f/DmIrVZ0+etJuHQrwa+
	 uQvl1KAfdTFpRs9K7wMEl6LQIEuCCAV28PlURhalVAfgzYqQQdlrucR34lcC7tvj1Kb15
	 LW2WcBmhCtRTZZLGWxiQapX8nI+pPcbINTE/2b4ge0y5ZNHUunYC37+dlK8ZohA+HDPpA
	 Hv3LUZSc9M78+6zkcIdZK/H8QWZgV3pCv9key/rX83fZFVqH9CLzlF+QgfNdG06W4clCm
	 j4f+GynstWsrd7TUzrYkVU1N7KZX5j+y6nmskCOo1y2SmkRr3qgA4D2u7gOtM1KIFKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429282;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hcjls5UYialgD0oKIWYnaV3L7pGxnWcra0R/SPPmls8=;
	b=OBF1eG/o1gNeqF9HnLH6C0m12TOIxYD7z3e3biA92uJxSu9DiSNF0GDVEo8G8ZRBWtVW
	 EcNn2Rx6h9DcykCQXhZRKXpjbvgNtSfBGN9J/+4lw+1eArLW4DhLrNKX1SedizDHdj0f7
	 y+hPAleSqFitXP0A2RpCsg72Ks8Lpy7aXmZbuBva68pWtBBk3OcpD2IVKC1Nvh56JAI2I
	 74hfwM/iOyFbsPNhyO5ehXvdQHqBrg3N7FxdXWHFYHnQQoYSKGKhne3881KpkZFShXO9U
	 iWGVwQENatxgxoqNr5/wyhi/48aOJHEkTGoC2S0Xs3za5xUyvGYkLDlyXjWilwT5SKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=UFd9mq+6;
	arc=none smtp.remote-ip=31.44.14.17
Received: from forward501d.mail.yandex.net (forward501d.mail.yandex.net [31.44.14.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC279606A320;
	Wed, 16 Dec 2026 13:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC279606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=UFd9mq+6
Received: from mail-nwsmtp-smtp-production-main-98 (mail-nwsmtp-smtp-production-main-98.yp-c.yandex.net)
	by forward501d.mail.yandex.net (postfix) with ESMTPS id 03DBF819D1;
	Wed, 16 Dec 2026 16:54:34 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-98 with ESMTPSA id UsZ5mpVZra60-HbPDcJ0m;
	Wed, 16 Dec 2026 16:54:33 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797429273; bh=hcjls5UYialgD0oKIWYnaV3L7pGxnWcra0R/SPPmls8=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=UFd9mq+61MclYs+DL/eXLWc3vCPnjv1eS/dD7SRmbEVukgeFUVC8+gD6MZlXAn025
	 4NpSzkKC6f66aQCBsebZ3GmJn4P6LHf31BELQ/RjsxUXTD29hqQCy4Z2B7Vd6/bAGA
	 nlH4kQp5TNPUvShSWbTk2PgfFzyINwvhCLO1WEZ0=
Authentication-Results: mail-nwsmtp-smtp-production-main-98; dkim=pass header.i=@mfthesun.ru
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
Subject: [PATCH v10 4/5] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Wed, 16 Dec 2026 16:42:10 +0300
Message-ID: <20261216134211.61142-5-denis@mfthesun.ru>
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
index fd7fdd77d..84ccaa4af 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -123,6 +123,7 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
 	/* Touchpad disabled by the EC, see 0x283 */
 	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
+	{ KE_KEY,    0x2a7, { KEY_REFRESH_RATE_TOGGLE } },
 	/* Keyboard backlight mode changed by the EC (Fn+Space) */
 	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
-- 
2.53.0

