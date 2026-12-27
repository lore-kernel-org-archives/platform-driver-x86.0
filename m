Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798383395;
	b=z7cxI8cPlkTKgBFMIA74rGvQS67HfU3qYyYYOe2SV9IjQvuwE5anjMEb6BfinX2W60V0
	 xousQRnFcSnyrn4QYzxQvJFPO7eZmdaySYqu3+ELEEmz9O3BV7Qd7wUTkycCNLSoH5M6g
	 HmXKvpS6a4nlkZRwnzMncXKC3dTzgAssagCYkC39VOgeV9MOC6fz+dCspjWrv2amqEkGu
	 jeHJRqH4wlyaONRZbmYk8/cWyzwrZxI3CuXe05uHIrZaJqjG/Q8Rz0YntX5LHo1WoykXs
	 /oWVDQm5XjCdPwLklD7NvFEJDw6Qp4k1ml/8w2SsXYa7m5ehKocLFFphvEz1DlFxw9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383395;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3aHlyz/JV/3KiJlAmPKxxMLGpQhbysxBxfw+wkmIReI=;
	b=Gy8fwhdr6GX8JSs7KutAgy1rHTFkuX2R/grLgTrbhuCaVLMz2swgCDLvgdZ6Al9T0xny
	 7ZIGxk0Kh30m9DUAXcj+EXfdhSCipM/WzuLxqegFu0iLwOa4T/H4oPumOw3FbboCNEAgC
	 v3b93nk+OZTNVxbAdyIefY1dirr6D2eOm46EMkzs89z3z3QZUAFlX3QoHb70YhFtVAkUv
	 XXEjbGthPEtdWYYGlK+OzGqqEXAB/+CQyY+zQlyEII2NkPTriqvKqnS7PbiHV42dhar6F
	 pf4szvOcvDvUVj/P3css4BgrIVJbWX4egg/jh9ZehqnprwZAfyV7ehNGCGm7CBAeYxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=af1YD3Yr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EA4606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 14:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=af1YD3Yr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798383395;
	b=kasTYkHsMYGy3SuGfq6a8qdU1Yu7kJT7FxzUK6QXTdp3Z5EKsl0ZV0qgyA3jayBPWUFG
	 MNR/eg9e31MMPwKJTywuqLpf5gH3YTU3V2GobQfpe3LWCKQ2+DDDd4yLC3hf+y2sPHKmP
	 isc7WlvOhDzBzTjUzS2KSIo77Gr0gLjtvXZteeYxxvAhdjEpc3G+yu99NxtY9fZQ27oOz
	 ELrwTWphUiU0a8FN1oDzWhdMG0fB4tcjVuaJIOjXUZSwZgNNNKVV9x94nd//NwWBdDPpx
	 z7iO7XHSUW7ZiNTBaTOQRO2pflNM7OV9vy+R0VLYhtwRq+WyM/YbjXiS9O06CYNH9Rg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798383395;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3aHlyz/JV/3KiJlAmPKxxMLGpQhbysxBxfw+wkmIReI=;
	b=Nf5UDG1aha6Lfd4pVxY7br5J1VQcA+3gfBnjlSXIYcjJmyL0jNJO4cvWUVIKYjPGuXaP
	 Zg0MJlokYB5r1FlQ9u7k0GKVM0ZNa9d/1Zh9wNKzDB0ywr1x1eQ0jwBzVvR3siLpjY4dF
	 r048d43U2g2vKGMwfJysFgGsaAJ+oq4tLZ/gfi9QYVhkJvYIzrQ0NSO9a2g8xS17lnrCl
	 BosIDyGvnayCMkc5Z6Maa1M1wTMjnS2aHxJenjmm8jiBHq1KgJy3OS9vjFNU2tzTNTxvG
	 Kcod3a03tFEyNBMr/lmmqZNlwyL15+9jBmWZihhtq6ZX4uPge/WXdCA5ZUdXUgimElg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB0681F000D9;
	Sun, 27 Dec 2026 14:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383395;
	bh=3aHlyz/JV/3KiJlAmPKxxMLGpQhbysxBxfw+wkmIReI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=af1YD3YrX0HiOJtDpcT6Vop0Op+jL5EwdzR1WaqX6EC9TZ8fPBoxE25uyULQfjF1h
	 BQheFUO5AXeC7fcI0UDwySUUp4IidPNmGkqU4zbK5h1bJSOgQjAffGS1wCYxk9nvzG
	 FxSzKz7RquaAMLRSZisxZfOVSgcVFSlazXH35A+EsnRDL7ewAdTF00XgNOtC2AVh1M
	 Gmt5aFAMR539rE2BQQ18fPSCENXJ0hoiXdCypA+sjnYoDlgD/8okt0TbO4zpj3/VA1
	 v9ReFc4KmLZ8gDWp9fR1ensDDRsmeB3JTKopoaReVmMV3hrCbcECWhqWBQ3K+r31Jn
	 7eJBXYFh717sQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A988580DD;
	Sun, 27 Dec 2026 14:56:34 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Sun, 27 Dec 2026 15:56:06 +0100
Subject: [PATCH] platform/x86: ideapad-laptop: Drop unused SERIO_I8042
 dependency
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-ideapad-drop-serio-i8042-v1-1-b8424207e52c@how.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMPQ6DMAxA4asgz7UEBpHCVaoO+TGtO5AogQop4
 u4EGL/hvQyJo3CCscoQ+S9J/FzQPCqwXz1/GMUVA9XUN0SqkHXQDl30Ac/YozzrjlC5ljozKTs
 YCyUPkSfZrvXrfTut5sd2OX+w7wdakfCUfAAAAA==
X-Change-ID: 20261227-ideapad-drop-serio-i8042-7d324bf7c9bc
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Ike Panhc <ikepanhc@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798383394; l=1602;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=eXzJlWmT/gPdjxdLt2IGdV+12NqImkLTxLiy0cNcnPo=;
 b=SYZbbEMrJ+ovrfqjbk+OKEsZSZgOPtyuPcuOk+yJ6OtvEgArTUweHVLFWzeTCVxeJoZdEGTse
 oKaxkec1TevBBnuJ8VgpBcWgynqddqvoUBeSvioIqYGphCkuMd50VVy
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

Since ideapad-laptop switched PS/2 touchpad toggling from i8042_command()
to an input handler (ideapad_tpswitch), it no longer calls any i8042 APIs.

Remove the unused <linux/i8042.h> include and SERIO_I8042 Kconfig
dependency so the driver can be built without CONFIG_SERIO_I8042.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 drivers/platform/x86/lenovo/Kconfig          | 1 -
 drivers/platform/x86/lenovo/ideapad-laptop.c | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
index d0bfa6673b..fd0daef830 100644
--- a/drivers/platform/x86/lenovo/Kconfig
+++ b/drivers/platform/x86/lenovo/Kconfig
@@ -8,7 +8,6 @@ config IDEAPAD_LAPTOP
 	depends on ACPI
 	depends on ACPI_BATTERY
 	depends on RFKILL && INPUT
-	depends on SERIO_I8042
 	depends on BACKLIGHT_CLASS_DEVICE
 	depends on ACPI_VIDEO || ACPI_VIDEO = n
 	depends on ACPI_WMI || ACPI_WMI = n
diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 882d0e83dd..bc41e7a328 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -21,7 +21,6 @@
 #include <linux/device.h>
 #include <linux/dev_printk.h>
 #include <linux/dmi.h>
-#include <linux/i8042.h>
 #include <linux/init.h>
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>

---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261227-ideapad-drop-serio-i8042-7d324bf7c9bc

Best regards,
--  
Peter Favrholdt <linux@how.dk>


