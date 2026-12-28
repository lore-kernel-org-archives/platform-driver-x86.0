Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455437;
	b=MepK3CmxbrQJBBz8QhYd/zFGe63BGDI7EhZqWKUfZYXjyCwNbxyRGqZHTBv8cKN/+EBR
	 z5bsW7vr+sD24AoxYfAP0B4ug6+LrxVz3iBMJLGvcCEE1HLb32MC6Jw1GlvUuu4kkv1uP
	 P1XX7s4YPoGqFgMwopPa9zU4PHhWGa8m96gFYXQll+r8ycQsAuIHuJRmDmYIOL+jVs49G
	 JGsVkLq2TEPYyQorgoUu4ukD4ISjXxaWqJU4k/q0HzUEC+dOwTmJKc+YdFbubNTGiNhqj
	 o2HEKVkCwBXhqrkbJh/GP83amagCF+rfyxNdcRTctgRKvZ1/+ZwO/L2dZH0uxhOqJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sO3Mu1jGYgxvjYQMzE3azGzG6abdV9mC2I7j5dMBxPI=;
	b=tB0eFc72h3Xl/1mdsK2b5h0aVVvVmgxQHGXj2ZBQ8XDnrvkT6E0pVFa877FqAfsIdd6L
	 PQU6EdQdZC21Y52XGx5mIcaMrVPfeF0F6farjvVPJ5OZOzU9jV0V9kNfLd3BoDuUeR4x6
	 +rDS91vtxxeBLCm9NwiYzwOE2SNqwCBMZlszW+truPTevBZX36AJzBWFpqxslft3k64Ev
	 cqqoVDOugmMByoAxPyzKWTn13PGtNbY8TzYJwEDMgSZwvDZTXQoWI4+Djok6+LNbDQ1Ku
	 HL4YTXKwvJ7meih4wBpmNDg7mTBW7JQ4Wz2jMGFdF4kwl1iX7Nxd8xwyvDIqubgJSkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxGTA6CZ;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A6E606A69E
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 10:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A6E606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxGTA6CZ
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so2822064a91.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 02:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455436; x=1799060236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sO3Mu1jGYgxvjYQMzE3azGzG6abdV9mC2I7j5dMBxPI=;
        b=DxGTA6CZRCF7vQ+8ojrnww3TgMUwmpuExDsY9ucd+2d7dPnPyKJITX1dAcFr39tBun
         9LZdjhWB2tThlKGcC/NsawhcGVLyxucuBSb4PcqOrxYidkDZvepA+JkCwLnZvA4Ug1o5
         9wliWJjGP5lLbFf0L1bXZ23vmIJp3GDSNCaxegLIFoQ6tY1hfTSoZLcvsYbEBG+AsHw9
         Zh73POXdY3R/exjS8av/TQW1dnK/OtSonrc2wiGiCg7yw0B0vA0CICNuAuMjl+LCQyJI
         gOrYDvcxvjJ07wP+o0AHGvwkCW6PouSQj6W5z3aFbbk/7NzijBa4X5o5SJ0LkDMagoGt
         yW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455436; x=1799060236;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sO3Mu1jGYgxvjYQMzE3azGzG6abdV9mC2I7j5dMBxPI=;
        b=goS+AlCOcFtxDZOvBi5tw28RQ/ecCMn8FYfthCdN7A6uzYYaCb9y+FTvyS86paEkj4
         P+7NkaXiWM8LVohOj49uOujPojDLeNNu+txYrvLgasCsJbCsZsrzWTwif/7K3bN6k2bw
         xbOWRT93tqSVw/R6TlADYP6jHh6xKX4anguXY0jdv++3TnJY1W1PMtFZ6dImxZirtvYq
         iMcC9rVaDA9JV64vgl8xlTQsfaEskbjN5fQjnpjTIGJ8KLVHWrfetPy7Fq6a4V6o3h0g
         TFUErO+Egx4EIGAz6dqdC7y7DVEcv0EfNBySLf60Mnc+AjYLtQndQmZLlk8bHlcYMpT9
         GD3A==
X-Forwarded-Encrypted: i=1; AL+hErHXYakXh8atlINf6Jn4Tr/WAqwKizP20DxWg0DhOoOoTT0bDmjSVaKHk3NWUdwIRNekOnKJ4fmsKcOBYMZI5TWCO+PI@vger.kernel.org
X-Gm-Message-State: AB4q+uHzpYmzUjheXDX6wnc+cqNea+qj3uuBTFMy+fkg8Tqq0UaANLFK
	/iRIqlIhpFrg1Xes9Q3klyzdsFs3qOGM43jNH2LkHlueTQYj7eMSKgsL
X-Gm-Gg: AZFdTZd+aQcfKhM4fgYQ21DwqyBYIcV4a1cn9VE5WqRTqpZyDjntGjF59kF5p5L3YY2
	rnbBj70Of02p6F02iJpIjKAu7PWqMgovNmrkUt7P6FkZsXU71D2979FMVu/+U0tee+QzqtMUUB+
	/PBrCueZ9ta6CbRW1XFi8rc5qC7xzjuAi/tJ8PYon7C0pikfvzOeghkcm9tZyXGAmU+aL6Qn4uN
	Smz2tBOuzSf/6/1TllPI2BZ3PVvLf51D5z89/3o40cDioAyxqch2KERiC/azcv3ZJKHMLns54mB
	3rxuM+rWlOFFekyDJr3+0tbudKZm2F9EjzdhVoZJ6FTQyWogkatjJXaKNVY2B6i3GgpHITd6Zgb
	VjD8SmZhdcqVkawk861fbWWzmF7f1KLc43GAAg74fy2D1cS6gip/1c2O5STeZWTTg0I70exVjpl
	ddO4oKHxM03YV2oes4rsQaUty4R3o4vD9O62SlEq8HXdzbY6SFJQLFdVr9aKrgFEk5gV0E3furp
	E1Ru47qHEQiCJAvTTzXDKsMloRJsPbrr9QbxKpTwtm4I/Pfdb1lu1hsW0mEtNlJUZt7E4mvskNu
	8c2lyge38wbTJiU6gosthdA1zlIhX81fdxD1jbOi0RSoBL81zjGDuoBMWIhGCdiAOrN+8TAzR1S
	9Pbigwq99GWL1KzCZfdMhj/KLR1u1vxEtUxP6Rn0=
X-Received: by 2002:a17:90b:55c6:b0:3bc:5228:73d8 with SMTP id 98e67ed59e1d1-3bc52287482mr4999045a91.23.1798455436201;
        Mon, 28 Dec 2026 02:57:16 -0800 (PST)
Received: from localhost ([2401:4900:1c71:7340:2ae8:8339:45e5:3eef])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm16352158a91.0.2026.12.28.02.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:57:15 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH] platform/x86: lenovo-wmi-gamezone: Init lock before profile registration
Date: Mon, 28 Dec 2026 16:26:59 +0530
Message-ID: <20261228105659.17254-1-punnaysharma805@gmail.com>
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
Content-Transfer-Encoding: 8bit

lwmi_gz_probe() registers the platform profile first and only then sets
up gz_mode_lock. But once the profile is registered, a program can
already read it, and lwmi_gz_profile_get() takes that lock. So if the
read comes too early, lockdep prints this and turns itself off:

  INFO: trying to register non-static key.

After that it cannot find any other locking bug until the next reboot.
Without lock debugging I have not seen any harm from it, because the
lock is in zeroed memory, and zero already means unlocked.

Move spin_lock_init() before the registration, so the lock is ready
when somebody reads the profile.

Fixes: 22024ac5366f ("platform/x86: Add Lenovo Gamezone WMI Driver")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
I found this while I was testing a debug kernel for another patch.

I tested it in QEMU with a small fake GameZone firmware, and on a Lenovo
LOQ 15IRX10 with v7.4. Programs read the profile while the driver is
unbound and bound again. Without the patch, the message came on both
within the first few rounds. On the LOQ I slowed the bind down with a busy
program to hit the race more easily. One boot in text mode, with the power
profile services off, did not show it.

With the patch there is no message in 3000 rounds on the LOQ and 1000 in
QEMU, and switching the profiles still works. Without lock debugging I
tested only in QEMU.

 drivers/platform/x86/lenovo/wmi-gamezone.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-gamezone.c b/drivers/platform/x86/lenovo/wmi-gamezone.c
index 94a57b0160cb..c2d64f5265d8 100644
--- a/drivers/platform/x86/lenovo/wmi-gamezone.c
+++ b/drivers/platform/x86/lenovo/wmi-gamezone.c
@@ -363,14 +363,13 @@ static int lwmi_gz_probe(struct wmi_device *wdev, const void *context)
 
 	priv->wdev = wdev;
 	dev_set_drvdata(&wdev->dev, priv);
+	spin_lock_init(&priv->gz_mode_lock);
 
 	priv->ppdev = devm_platform_profile_register(&wdev->dev, "lenovo-wmi-gamezone",
 						     priv, &lwmi_gz_platform_profile_ops);
 	if (IS_ERR(priv->ppdev))
 		return -ENODEV;
 
-	spin_lock_init(&priv->gz_mode_lock);
-
 	ret = lwmi_gz_thermal_mode_get(wdev, &priv->current_mode);
 	if (ret)
 		return ret;

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
-- 
2.56.1

