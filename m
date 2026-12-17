Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536561;
	b=up5EBxPomNtls4IvqtdLmNNHlkZfCzX0yZwATq/ftRgrAJ7+cOjX9xMD2Dthk1K6ONku
	 hBk87IzfuL0FDNpAUewYtyl21/kT+mGBaw4UCG3zEGkPH4Mh9FIrMXRkP+NIwg0VckzTa
	 CT0ptpUbbU1eONb6uFLyvSub5cbJVvwiMCdXszyXdtPW8GzRUhyCDbX2RS3c8gm5+erEZ
	 TvrCSLtIV4xO8GVC120S3n9Me0FJHihNylsVc4Ss5lRUODxd+/XFoW+Egzusrrukf5NMS
	 W2ZdhWCEOXbD99ozY5d2mJCQp2zDn+9hM9Pv5s8Uzp0bH7uOO6XX3fMEXzlXhpFQAgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rAU5hD0jpD7WipUAjlC8el0dsaZi3okbUa8Cf1omx0c=;
	b=VDBh/QOL7BJ107uk/Ot0D3VxJFpLp9mG9TcxeD0/z8FSBWpFtBq5qGmXvoxnYiQhlH2s
	 CWF/fNNHHKyg5kIF3fLCTLVYcYR2qfaWcIJ2ONjY4WG5s/kx0ZSeM+eeFz++foPMjFDkF
	 +yKmm77/IDSwI3fuxn5iIDnr3ZPpBlGQMwkiVL74ThT8s9sZLtt5WLl+JJNAH+cCJgBb+
	 aN8/D5RvkK9Ac8ZRjiOHTL0xKZJiNnWR8pmqKKLIfutmeXbqlmSdPaMEvLgaWcOujYisB
	 0ZopDveMmAEZFa4uwXdyUTatRgwosttikIyttCWP4jJU4K0+glbY4rpPrPaJC86XrwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAFHsIq+;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54FE606A31D
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 19:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAFHsIq+
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso11127395e9.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 11:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536559; x=1798141359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rAU5hD0jpD7WipUAjlC8el0dsaZi3okbUa8Cf1omx0c=;
        b=nAFHsIq+quegwv3GK8F2mL+OmUZGR6ytJt+fXi11X8U60kkwT56Q8F0c2EM0mZ+bJ8
         Z6k3BFtTr+ZeumLmqIuzk9qvZkWdVhbPXoM+0y+fnkGSiUCNLdzOQUMia79w5jtrVWNA
         EEI3De0V97pnpjSl0KEIsoaF8ihP876VdML4Zw9KX5+TqivPgqmPZ7TssFGpYD+AL0py
         YlzknebXyI9LClVc4+Rq/r51STKT7KnGKU25lJ5pVxIwxG+OmOosHoGq7tXHfkoPTJEu
         7ZngUmOZETnP3+CmHCFB6SmtFlgZI5l5hiHrmHJ0murN5HKlvZXRrBlkkchVi0P2rJh7
         5geQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536559; x=1798141359;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rAU5hD0jpD7WipUAjlC8el0dsaZi3okbUa8Cf1omx0c=;
        b=Z68Z1c4kh+p4luASbRTiWGro830tJp52wL8im0hJuNShviSs4eiQs2pzA4sbwQwina
         2sTTrHYWFB2PmSQ/xbK14asu1or84zA1qV/gDxKqkMe8IqdpZHgufDsfa35wPcRyHVQQ
         gZfqYPxvK55ftkXwpHEQCwoydSmIPnDev2a9GVU41h3nMQM+Q0ioNQaVoF4YoGkPB5bD
         XskB9JKkt70/qpo9u8h/zC+XuNGqmR4dqTw91h7/3Ky7mL2lYAG2dXO5qwNqfFtsp+ZA
         CgNaKXZYZImlytvpcEceRCwmIsOH6kEKJN2VkIZ+IYJ4GLcUDkptYhbc04H3kt69oEaG
         9igg==
X-Forwarded-Encrypted: i=1; AL+hErHizqf/8qWCXSwJm75DmsouU6zF/wGxtGwKhr0eAN199BGUuQCgFs/3oIg5S6jI5Aq7w3U870MSZLT5TxO41Hsr5UBG@vger.kernel.org
X-Gm-Message-State: AB4q+uEozTq5YMJi8atWJdyhMzlRS7wYe2Ft5rpRVnuT0BJtaImpaSW7
	p65d7GP3vZyVLd8CXPeqzz9nDSmWvv5EDjL1wQVR32Mb6FNqMq5YVjW1
X-Gm-Gg: AZFdTZduHNsmSa8yxOeABroIyaxg606bBmRiYapcMzJ1T0GYUtIofAfiNXt2H6ZEm2F
	0cipK4Vv8s2ZkWD9k+4K84IQJvix+KH/t/rUmyHD7d6cIjVYGY2NLA4GuheILttJtISpMPrBjRl
	sIimJpZmLBOAIDER1LmU0YJPmyDQWVgsAgj+By/M5HtdooSky4wRU3QNnckUR7Ki5vwyvBQM6gd
	a8OBjFqSHeDgFFLTW8bazTbr1Px7Lkbq7Jrx4nRUGb/c51uUhBwK31aDrc1jjHZAD4TdSsCxrYM
	3CU7nEXWXMdpjB0TJqlZjjtEEiYEUTDF1rUBRGTDTHovO3Jy2ty8O2tIUjOMlXVgwuINK5lpKWh
	wxKjBhTruxL/58zxu/Xr23Jyzf8Dbh7hZrWK3NbDRcq3s9qjDJhZgOVA0ZUUqYZRpI9FzWMqI8K
	j+VvKPcL17kVlv9y8mNq0BkpaQj+9RKBV5uxo6T33OntJJ5uhj+sonN35c9FTTHSXECTqCsrHJc
	AOCdpPFwH+c9yM12k9N1a98oFBlEYwDUKDA4zC1iqI0gU2geA5VxK4iqw6gFHfECsnThv8+Eg3C
	kTwXWHopx8sH2isIZa9gDJg5B9OMET36nIJf073DEwAHN3iQv0o83N43GdK/qGklxvG7MorJA8t
	3Z7J/q0bk4SsCI4ZzGZMwqfg6eJD7ZA4NnMEUlyVWIzMpCYadxzriy0MemdI6fGa++lVRQuaT80
	dMdWq4uZ1BJMFog7j6f19aHzap5e2dgrED7TCuox8+1FGkjQ==
X-Received: by 2002:a05:600c:621b:b0:4bd:957a:b3cc with SMTP id 5b1f17b1804b1-4bd9e0db140mr50652465e9.30.1797536559175;
        Thu, 17 Dec 2026 11:42:39 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:38 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2 0/6] platform/x86: huawei-wmi: Keyboard backlight of the MateBook 16s
Date: Thu, 17 Dec 2026 20:42:30 +0100
Message-ID: <20261217194236.15777-1-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series enables the keyboard backlight of the Huawei MateBook 16s
(CREF-XX) and reports the changes that the EC makes when Fn+F3 is pressed.
The last patch silences unknown EC events of this model.

It is based on for-next and builds on commit 9568b9489f9d ("platform/x86:
huawei-wmi: Add keyboard backlight support").  It also applies to
review-ilpo/next.

Patch 5 isn't specific to the MateBook 16s: it also changes what happens
on the MateBook X Pro 2020 when the driver is unbound.  It can be dropped
without affecting the others.

Tested with 7.4.0-rc5 on a MateBook 16s with an i7-12700H and BIOS 1.25:
setting and reading the level (sysfs and UPower), Fn+F3 (one notification
per key press with the right level, none for the other hotkeys of the EC),
the other keys with an e0 prefix, suspend (s2idle), and unbinding and
binding the driver in a loop while keys were pressed, also with lockdep
enabled.

Changes in v2:
- Rebase on for-next
- Keyboard backlight (2/5): reduce to what differs on this model, and
  split into three patches
- Drop "Fix stale charge thresholds" (1/5).  This code was changed by
  commit bc1e05a16227 ("platform/x86: huawei-wmi: Set battery charge
  thresholds through \SBCM"), and Eren Özen has posted the fix that
  this model needs on top of it
- Drop the fan speeds (3/5): they are the same EC interface as in
  honor-fmi, so this model will be added there
- Drop the platform profile (4/5): Fuwei Xie's series for this works on
  the MateBook 16s as it is
- New patches 1 and 2, and the other changes that Andy asked for; see the
  notes in the patches

v1: https://lore.kernel.org/r/20261215232341.2420890-1-christophm30@gmail.com/

Christoph Müllner (6):
  platform/x86: huawei-wmi: List the features one per line in Kconfig
  platform/x86: huawei-wmi: Use bitfields for the quirk flags
  platform/x86: huawei-wmi: Add keyboard backlight support for MateBook
    16s
  platform/x86: huawei-wmi: Report keyboard backlight changes on
    MateBook 16s
  platform/x86: huawei-wmi: Keep the keyboard backlight level on removal
  platform/x86: huawei-wmi: Ignore EC events 0x380-0x385 on MateBook 16s

 drivers/platform/x86/Kconfig      |  10 +-
 drivers/platform/x86/huawei-wmi.c | 151 ++++++++++++++++++++++++++++--
 2 files changed, 150 insertions(+), 11 deletions(-)


base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
-- 
2.56.1

