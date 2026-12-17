Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536563;
	b=DfdVW6Q0CZqabNu2klzWd3/dlyd0K2EqSjPqZpl67aZ7VyT8jJeAVLLQzDVJqtL42tJO
	 0YzPfK/WTAeEF9puHNQ0btk4mKE8ljVar2OtUNjjWx8tKvzveKX4Zq6VfHPGjSoIeerMF
	 DAI2u4C9xq5O0rQDx6+dmPpa8gL2dhlvTSpaOJvgUbm9l8L6fBrbLOKRZCGU5ftE3SBss
	 V6b0MGMQUAz8PZKd9Q6jhsjUG09Sib2AAX4awQNN4Gz9+LeJAMkKKFuVFJDnoAq9611D4
	 qn4Pw1+iHkVk6HmmAkWJCuLH8QRPuYFV1LdjH1Rx9SUY4mqqKycIbK76MM/CGvZ98ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QYOZ8rkvtZzeKGkeT0Str1U4T0b0DhdL8fSlm3c07Mw=;
	b=agHl6zF2f5IK4alqF3olfHbOun5uVoNB2CIR2oQcxw2ARwDgyxtgFqOwow/wl2AZVk5k
	 t0pa0KPUJ/GOmjxmGsf/4rVusyg7QKrYNCaYeIzDkT048Zz5hFf3MwB23IAJ7qec8BwSE
	 s6DFKqTTzOpl9bsd9CVle940ULeNZ/p1316rx9krzFkL+Czv7kV5W81dgi7vqM+YYR5V1
	 8/Rr9RZ2acZhCGyJ/QjH8WnSj3UG8AHVf2Gjx+3sVTq0oWxorM2GqTehUUbLXLTz+ogoO
	 0av1EjpeTNOzzDnuOw/GkGuki30vCv8rATQ7cfYl/8qXfQ/SO53tj89czpMiDXAj+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMNDoAD+;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E3A606A680
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 19:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E3A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMNDoAD+
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd81927addso9606885e9.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 11:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536561; x=1798141361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QYOZ8rkvtZzeKGkeT0Str1U4T0b0DhdL8fSlm3c07Mw=;
        b=WMNDoAD+MfEMg/3xl5mF8WHi4gLFtM8hdo5o86Fiu4PDBMRLjpZh5IJ6eEZPLCnWZn
         p4Phf/Jlh1A2hYq+zBTr70Pvodb73z2EUUpWSYNuOfk4xukCRc5PK3DGcxf/ycJyTt+/
         QGvzmsK5uaVuQkwZEWZk+xRxBfaV8tmYhg46LWVP986dhKo0e0yP7M+sUC1jKp4qKPHK
         K5bOIxh5YyMQQ86bJ8bJDMDOMxm3l3uCHh6Z8VBukC99b1exn2XLbZqvw8VbR2lmZf5s
         nw/18sIPxRzHjDB1bYbRXypfyrmF9u3D0bxiMxpnKcTK0liLfa1p29UmDsaIO2bUMZKq
         kgBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536561; x=1798141361;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QYOZ8rkvtZzeKGkeT0Str1U4T0b0DhdL8fSlm3c07Mw=;
        b=TXlw8Y2DsC9W3JdZ4lWOSTm6ODrdzCZML2pNNfa1VgEHGB4kYFs1FJVSf6/JSQYnOv
         Wf1EaG5vMIWRklE1/SrNBDJ8LWv1mp10UkJjAZjtKMGBiRMlx01Gl8wDEiy8sQNJW7UP
         4iPdOTcdx1wrClWgSPWPh2TQ10eJqeCafjRE4CJZqP0Orl7WwYYK0joe9QmE2EdCNMAE
         VqY8Be4VsxKj3vTXjnv31lBGbVy5wluncSoGTwMLHDQJrauDehrNQkqxksan9qEp8GnX
         UHhIAh4UDl5znjWnKyLhwU0T/ixlS+oEWJvrtWWAjUWe74f3wb/9RVyDNy52L5e9X0bO
         +RQw==
X-Forwarded-Encrypted: i=1; AL+hErF9My+159cse/pU2BedECQy3veyL9d98do414sELSzIQ5DWqICi83i+S3JaCrJKcUj6cJdED/yqG4iJ79S3GdWCEBl0@vger.kernel.org
X-Gm-Message-State: AB4q+uGWUZbGcRfb2y4LShTX8LtZKLfe1iZ/RyGJxJIpcWW02VNXFs9Q
	n4Yr/5I70RBsZ9wsOZZwRhXg3uzANJytH5XVz0X9AFznmFXGYGllkZiK
X-Gm-Gg: AZFdTZd3k5Tdr4yo5Cqx/0M3CCZHw/krPBOgP0Yi4/qydRM3D3zcPqWekhFnYNmqklM
	7wmPBvuHEHQFa1KdfFq/PyLTCh+0P6od7ep4AIES4zPZ+sX05oWa1lMKSRBfl4W1X1lECq6axWW
	srvwsa0XKB8nopy+TQrO8e/mEmVTtEZBHpIx/QroCL0rjP8VXlz0TKfYGTWvBJwQqVWzFl1uWKB
	Tv98Pxt8pnIyh9dqylAvRNGnn3/3PRN1VX1ELsSlqH8bJ39YboPcfs7NmradgyRM2mM2wwB8ac7
	ImslBe9a8E4PBivYIFxIZ4eJpX/dj7Yp4ZhcTVEL6zpPeqLLqqGT8YEgIQpz/G46nWVOtvOnQqF
	3loMvxTnFIO7drm18eZiwD61gyLhv9Saoa6DcDiYVYi3Dlp/KSRWnUd2Xci9vF96giUvMv56eJr
	SCWK3S+luN981KkFb4GhBO3DI8r0Amhm2FKTOUatTuwOBjpYaKMrut4dvph8CxwqgTYyzKhsv0J
	znhMSjcvCUWQaQ4rUX83nzf2z3qnMCByiyDs61rnjipv6hSUWyBPOZlEaMiL8u7bVT68ASBamza
	yxflgm1KrUT7Iq7p+BVQSwX+mrO/aCV7mfR7c0PtmI07srQT3cqRMl2TZZvGi0cxOWCcEDtADnc
	ZG/CMYf9aCwG+cNssC9GD6CJijpeoNWsOYsz5GyuSwXcUmOagB1NfIPmOjpPKRIB71c55vKk/U2
	RAKE3voHAGad8BfD/VsbJilwJTejnAklhAIFD2OhNHQK1jzQ==
X-Received: by 2002:a05:600c:350f:b0:4bd:971e:bdff with SMTP id 5b1f17b1804b1-4bd9e0dbe8amr54312475e9.20.1797536561319;
        Thu, 17 Dec 2026 11:42:41 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:40 -0800 (PST)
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
Subject: [PATCH v2 2/6] platform/x86: huawei-wmi: Use bitfields for the quirk flags
Date: Thu, 17 Dec 2026 20:42:32 +0100
Message-ID: <20261217194236.15777-3-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194236.15777-1-christophm30@gmail.com>
References: <20261217194236.15777-1-christophm30@gmail.com>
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

The quirk flags are set when the module is loaded and only read after
that, so they don't need a byte each. Turn them into bitfields before
more of them are added.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
New in v2.

 drivers/platform/x86/huawei-wmi.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 59b3f7d9def0..7518d5faf3a4 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -59,10 +59,10 @@ union hwmi_arg {
 };
 
 struct quirk_entry {
-	bool battery_reset;
-	bool ec_micmute;
-	bool report_brightness;
-	bool kbd_backlight;
+	bool battery_reset:1;
+	bool ec_micmute:1;
+	bool report_brightness:1;
+	bool kbd_backlight:1;
 };
 
 static struct quirk_entry *quirks;
-- 
2.56.1

